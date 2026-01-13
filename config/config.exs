import Config

config :log_receiver, LogReceiverWeb.Endpoint,
  url: [host: "localhost"],
  render_errors: [
    formats: [json: LogReceiverWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: LogReceiver.PubSub,
  live_view: [signing_salt: "log_receiver"]

config :logger, :console,
  format: {LogReceiver.JSONLogger, :format},
  metadata: [:request_id]

config :phoenix, :json_library, Jason

import_config "#{config_env()}.exs"
