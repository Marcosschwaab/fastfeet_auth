class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :jwt_authenticatable, jwt_revocation_strategy: Devise::JWT::RevocationStrategies::Null

  validates :cpf, presence: true, uniqueness: true

  def self.find_for_database_authentication(warden_conditions)
    where(cpf: warden_conditions[:cpf]).first
  end

  def email_required?; false; end
  def will_save_change_to_email?; false; end
  def email_changed?; false; end
  def email; ""; end
end
