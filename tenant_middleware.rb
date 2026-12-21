# frozen_string_literal: true



class TenantMiddleware
  def initialize(app)
    @app = app
  end

  def call(env)
    @current_tenant = env['HTTP_X_TENANT_ID']
    request_tenant = env['HTTP_X_TENANT_ID']

    thread_id = Thread.current.object_id

    puts "[START] Tenant: #{request_tenant}"
    puts "  Thread ID: #{thread_id}"
    puts "  Middleware ID: #{object_id}"
    puts "  Environment ID: #{env.object_id}"

    sleep 3

    env["current_tenant"] = @current_tenant

    puts "[END] Tenant: #{request_tenant}"
    puts "  Expected tenant: #{request_tenant}"
    puts "  Actual tenant: #{@current_tenant}"

    @app.call(env)
  end
end
