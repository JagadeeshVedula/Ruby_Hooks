Given("I perform an action") do
  puts "    (Step Code) Executing Action"
end

Then("the listener should catch it") do
  puts "    (Step Code) Verifying Action"
  expect(true).to be true
end
