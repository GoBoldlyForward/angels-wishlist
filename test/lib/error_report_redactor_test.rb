require "test_helper"

class ErrorReportRedactorTest < ActiveSupport::TestCase
  Request = Struct.new(:url, :headers)
  Crumb = Struct.new(:data)
  Event = Struct.new(:transaction, :request, :breadcrumbs, :spans, :exception)
  Raised = Struct.new(:value)
  ExceptionList = Struct.new(:values)

  test "removes the private part of a link everywhere an event carries it" do
    event = Event.new(
      "/donations/s3cret-token",
      Request.new("https://example.com/donations/s3cret-token", { "Referer" => "https://example.com/donations/s3cret-token" }),
      [ Crumb.new({ path: "/donations/s3cret-token", status: 500 }) ],
      [ { description: "/donations/s3cret-token", data: { path: "/donations/s3cret-token" } } ]
    )

    ErrorReportRedactor.call(event)

    assert_not_includes event.to_s, "s3cret-token"
    assert_equal "/donations/[FILTERED]", event.transaction
    assert_equal "https://example.com/donations/[FILTERED]", event.request.url
    assert_equal 500, event.breadcrumbs.first.data[:status]
  end

  test "removes the row Postgres quotes in an error" do
    message = "PG::NotNullViolation: null value\nDETAIL:  Failing row contains (7, Sam, peanuts)."
    event = Event.new("PagesController#home", nil, nil, nil, ExceptionList.new([ Raised.new(message) ]))

    ErrorReportRedactor.call(event)

    assert_equal "PG::NotNullViolation: null value\nDETAIL: [FILTERED]", event.exception.values.first.value
  end

  test "leaves other pages readable" do
    event = Event.new("PagesController#home", Request.new("https://example.com/privacy", {}), nil, nil)

    assert_equal "https://example.com/privacy", ErrorReportRedactor.call(event).request.url
  end
end
