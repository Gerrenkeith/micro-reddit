class User < ApplicationRecord
    validates :name, presence: true
    validates :username, presence: true, uniqueness: true, length: { minimum: 4, maximum: 15 }
end
