class HardWorkerJob < ApplicationJob
  queue_as :default

  def perform(name)
    puts "🔥 Procesando trabajo pesado para #{name}..."
    sleep 3
    puts "✅ Trabajo terminado para #{name}"
  end
end
