class TaskSerializer
  include JSONAPI::Serializer
  attributes :title, :description, :status, :priority, :due_date, :created_at, :updated_at
end
