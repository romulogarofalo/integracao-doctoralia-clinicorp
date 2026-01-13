import Config

config :log_receiver, LogReceiverWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "test_secret_key_base_min_64_chars_long_12345678901234567890123456789",
  server: false

config :logger, level: :warning
config :phoenix, :plug_init_mode, :runtime
