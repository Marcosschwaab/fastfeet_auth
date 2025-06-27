class Users::SessionsController < Devise::SessionsController
  respond_to :json

  def create
    user = warden.authenticate!(auth_options)
    sign_in(resource_name, user)

    token = request.env["warden-jwt_auth.token"]

    if token && user
      render json: {
        message: "Login realizado com sucesso!",
        user: {
          id: user.id,
          cpf: user.cpf,
          created_at: user.created_at,
          updated_at: user.updated_at
        },
        token: token
      }, status: :ok
    else
      render json: { error: "Falha na autentica\u00E7\u00E3o ou gera\u00E7\u00E3o de token" }, status: :unauthorized
    end
  end
end
