# Takes private links and row values out of an error report before it leaves the app.
class ErrorReportRedactor
  # Anyone holding one of these links can open the page, so it is as secret as a password.
  LINK = %r{(/(?:donations)/)[^/?#]+}

  # Postgres quotes the offending row here, whatever columns it holds.
  ROW_DETAIL = /DETAIL:.*/m

  def self.call(event)
    new(event).call
  end

  def initialize(event)
    @event = event
  end

  def call
    @event.transaction = _redact(@event.transaction)
    _redact_exceptions
    _redact_request
    _redact_breadcrumbs
    _redact_spans
    @event
  end

  private

  def _redact(value)
    value.is_a?(String) ? value.gsub(LINK, '\1[FILTERED]') : value
  end

  def _redact_exceptions
    return unless @event.respond_to?(:exception)

    @event.exception&.values&.each do |exception|
      exception.value = _redact(exception.value)&.gsub(ROW_DETAIL, "DETAIL: [FILTERED]")
    end
  end

  def _redact_request
    return unless @event.request

    @event.request.url = _redact(@event.request.url)
    @event.request.headers = @event.request.headers&.transform_values { |value| _redact(value) }
  end

  def _redact_breadcrumbs
    @event.breadcrumbs&.each do |crumb|
      crumb.data = crumb.data.transform_values { |value| _redact(value) } if crumb.data.is_a?(Hash)
    end
  end

  def _redact_spans
    return unless @event.respond_to?(:spans)

    @event.spans&.each do |span|
      span[:description] = _redact(span[:description])
      span[:data] = span[:data].transform_values { |value| _redact(value) } if span[:data].is_a?(Hash)
    end
  end
end
