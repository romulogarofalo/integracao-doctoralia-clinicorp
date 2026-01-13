defmodule LogReceiverWeb.HealthController do
  use LogReceiverWeb, :controller

  def index(conn, _params) do
    json(conn, %{
      status: "ok",
      service: "log_receiver",
      timestamp: DateTime.utc_now() |> DateTime.to_iso8601()
    })
  end
end
