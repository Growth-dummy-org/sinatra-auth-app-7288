# Ruby Sinatra auth app (build variant 5)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-auth-123"

ITEMS = []

get "/auths" do
  ITEMS.join("\n")
end

post "/auths" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
