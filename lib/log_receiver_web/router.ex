defmodule LogReceiverWeb.Router do
  use LogReceiverWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", LogReceiverWeb do
    pipe_through :api

    post "/logs", LogController, :create
    get "/", HealthController, :index
  end
end
