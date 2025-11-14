class Comment < ApplicationRecord
  include Visible
  belongs_to :user
  belongs_to :post
  validates :commenter, presence: true  
  validates :body, presence: true
end
