class ProjectSerializer
  include JSONAPI::Serializer
  attributes :title, :description, :created_at, :updated_at
  belongs_to :user
  has_many :tasks
end
