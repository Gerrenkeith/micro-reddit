class AddPostRefToComments < ActiveRecord::Migration[8.0]
def change
    # 1. Add the column, but temporarily allow NULL values.
    add_reference :comments, :post, foreign_key: true

    # 2. UPDATE existing records with a valid post_id.
    # You would replace 1 with the ID of an existing, valid post.
    # This assumes you want all old comments tied to one specific "legacy" post.
    Comment.where(post_id: nil).update_all(post_id: 1)

    # 3. Add the NOT NULL constraint to enforce the rule from now on.
    change_column_null :comments, :post_id, false
  end
end
