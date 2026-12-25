# frozen_string_literal: true

require 'json'
require_relative 'tenant_middleware'

use TenantMiddleware

app = lambda do |env|
  response = {
    requested_tenant: env['HTTP_X_TENANT_ID'],
    resolved_tenant: env['current_tenant'],
    thread_id: Thread.current.object_id,
    environment_id: env.object_id
  }

  [
    200,
    { "content-type" => 'application/json' },
    [JSON.generate(response)]
  ]
end

run app
