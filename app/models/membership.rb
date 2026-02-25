class Membership < ApplicationRecord
  belongs_to :user
  belongs_to :company
  enum role: { admin: 0, manager: 1, user: 2 }
end
