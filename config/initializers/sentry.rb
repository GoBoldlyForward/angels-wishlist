return if ENV["SENTRY_DSN"].blank?

Sentry.init do |config|
  config.dsn = ENV["SENTRY_DSN"]
  config.breadcrumbs_logger = %i[active_support_logger http_logger]
  config.send_default_pii = false
  config.traces_sample_rate = ENV.fetch("SENTRY_TRACES_SAMPLE_RATE", 0.1).to_f
  config.enabled_environments = %w[production staging]
  config.rails.register_error_subscriber = true
  config.before_send = ->(event, _hint) { ErrorReportRedactor.call(event) }
  config.before_send_transaction = ->(event, _hint) { ErrorReportRedactor.call(event) }
end
