class PostNotificationJob < ApplicationJob
  queue_as :default
  sidekiq_options retry: 3

  def perform(post)
    sleep 5

    raise "¡Fallo intencional para probar reintentos!"
    puts "Notificando sobre el nuevo post: #{post.title} escrito por #{post.author.name}"
  end
end
