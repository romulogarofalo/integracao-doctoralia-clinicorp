import Config

if config_env() == :prod do
  secret_key_base =
    System.get_env("SECRET_KEY_BASE") ||
      "prod_secret_key_base_min_64_chars_long_1234567890123456789012345678"

  port = String.to_integer(System.get_env("PORT") || "8080")

  config :log_receiver, LogReceiverWeb.Endpoint,
    http: [ip: {0, 0, 0, 0}, port: port],
    secret_key_base: secret_key_base,
    server: true
end
