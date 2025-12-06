# Helper to output events
class CustomListener
  def initialize(config)
    # Register for events of interest
    config.on_event :test_run_started, :on_test_run_started
    config.on_event :test_case_started, :on_test_case_started
    config.on_event :test_step_finished, :on_step_finished
    config.on_event :test_run_finished, :on_test_run_finished
  end

  def on_test_run_started(event)
    puts "\n--- [Listener] Test Run Started ---\n"
  end

  def on_test_case_started(event)
    puts "--- [Listener] Scenario Started: #{event.test_case.name} ---"
  end

  def on_step_finished(event)
    if event.test_step.is_a?(Cucumber::Core::Test::Step)
      # Cucumber < 4 usage might differ, but this is standard for recent versions
      puts "    [Listener] Step processed: #{event.result}" 
    end
  end

  def on_test_run_finished(event)
    puts "\n--- [Listener] Test Run Finished ---\n"
  end
end
