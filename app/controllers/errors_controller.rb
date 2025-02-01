class ErrorsController < ApplicationController
  def internal_server_error
    exception = request.env['action_dispatch.exception']
    wrapped_exception = ActionDispatch::ExceptionWrapper.new(request.env, exception)

    logger.error("[#{self.class}] ERROR: #{exception.message}")
    logger.error("[#{self.class}] Backtrace: #{exception.backtrace.reject { |s| s =~ /gems/ }}")

    respond_to do |format|
      format.html { render status: wrapped_exception.status_code, layout: false }
    end
  end
end
