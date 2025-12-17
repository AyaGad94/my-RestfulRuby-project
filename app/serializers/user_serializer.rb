class UserSerializer
  include JSONAPI::Serializer

  attributes :name, :email, :created_at
  has_many :projects
end