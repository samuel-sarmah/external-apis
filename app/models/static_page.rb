class StaticPage < ApplicationRecord
  validates :collection_id, presence: true
end
