defmodule LogReceiverWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :log_receiver

  @session_options [
    store: :cookie,
    key: "_log_receiver_key",
    signing_salt: "log_receiver",
    same_site: "Lax"
  ]

  plug Plug.Static,
    at: "/",
    from: :log_receiver,
    gzip: false,
    only: []

  if code_reloading? do
    plug Phoenix.CodeReloader
  end

  plug Plug.RequestId
  plug Plug.Telemetry, event_prefix: [:phoenix, :endpoint]

  plug Plug.Parsers,
    parsers: [:json],
    pass: ["*/*"],
    json_decoder: Phoenix.json_library()

  plug Plug.MethodOverride
  plug Plug.Head
  plug Plug.Session, @session_options
  plug LogReceiverWeb.Router
end
