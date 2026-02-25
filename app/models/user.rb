class User < ApplicationRecord
    has_many :memberships
  has_many :companies, through: :memberships
end
