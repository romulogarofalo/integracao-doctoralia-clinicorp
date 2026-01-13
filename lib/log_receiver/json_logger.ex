defmodule LogReceiver.JSONLogger do
  @moduledoc """
  Custom JSON logger formatter for structured logging to stdout.
  """

  def format(level, message, timestamp, metadata) do
    log_entry = %{
      timestamp: format_timestamp(timestamp),
      level: level,
      message: IO.chardata_to_string(message),
      metadata: format_metadata(metadata)
    }

    case Jason.encode(log_entry) do
      {:ok, json} -> [json, "\n"]
      {:error, _} -> [message, "\n"]
    end
  end

  defp format_timestamp({date, {hour, minute, second, millisecond}}) do
    {year, month, day} = date

    :io_lib.format("~4..0B-~2..0B-~2..0BT~2..0B:~2..0B:~2..0B.~3..0BZ", [
      year,
      month,
      day,
      hour,
      minute,
      second,
      div(millisecond, 1000)
    ])
    |> IO.iodata_to_binary()
  end

  defp format_metadata(metadata) do
    metadata
    |> Enum.into(%{})
    |> Map.drop([:mfa, :file, :line, :domain, :gl, :time])
  end
end
