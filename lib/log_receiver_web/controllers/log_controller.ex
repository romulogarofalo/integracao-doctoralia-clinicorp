defmodule LogReceiverWeb.LogController do
  use LogReceiverWeb, :controller
  require Logger

  def create(conn, params) do
    timestamp = DateTime.utc_now() |> DateTime.to_iso8601()

    # Prepare structured log entry
    log_entry = %{
      timestamp: timestamp,
      source: Map.get(params, "source", "unknown"),
      level: Map.get(params, "level", "info"),
      message: Map.get(params, "message", ""),
      metadata: Map.get(params, "metadata", %{})
    }

    # Log to stdout in JSON format
    case Jason.encode(log_entry) do
      {:ok, json_log} ->
        Logger.info(json_log)

        conn
        |> put_status(:created)
        |> json(%{
          status: "received",
          timestamp: timestamp,
          log: log_entry
        })

      {:error, reason} ->
        Logger.error("Failed to encode log entry: #{inspect(reason)}")

        conn
        |> put_status(:bad_request)
        |> json(%{
          status: "error",
          message: "Invalid log format",
          timestamp: timestamp
        })
    end
  end
end
