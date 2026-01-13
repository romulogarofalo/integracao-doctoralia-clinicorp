import Config

config :log_receiver, LogReceiverWeb.Endpoint,
  http: [ip: {0, 0, 0, 0}, port: {:system, "PORT"}],
  url: [host: nil, port: 443, scheme: "https"],
  secret_key_base: "prod_secret_key_base_min_64_chars_long_1234567890123456789012345678",
  server: true

config :logger, level: :info
