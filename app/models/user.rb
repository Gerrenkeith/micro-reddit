class User < ApplicationRecord
    include Visible
    has_many :posts, dependent: :destroy
    has_many :comments, dependent: :destroy
   
    validates :name, presence: true
    validates :username, presence: true, uniqueness: true, length: { minimum: 4, maximum: 15 } 
   
end
