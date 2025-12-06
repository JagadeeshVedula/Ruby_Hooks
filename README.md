# Ruby Cucumber Listeners Project

This project demonstrates how to configure listeners and hooks in a Ruby + Cucumber + Capybara project.

## Prerequisites

1.  Ruby installed.
2.  `bundler` gem installed (`gem install bundler`).

## Setup

1.  Install dependencies:
    ```bash
    bundle install
    ```

## Usage

### 1. Using Standard Hooks (Wait/After/Before)
The `features/support/hooks.rb` file contains standard Cucumber hooks which act as listeners for scenario lifecycle events.

Run the tests normally:
```bash
cucumber
```

You will see output from `Before`, `After`, `AfterStep`, and `Around` hooks in the console.

### 2. Using a Custom Formatter/Listener
To use the custom listener defined in `lib/custom_listener.rb`, run:

```bash
cucumber --require lib/custom_listener.rb --format CustomListener
```

This will output additional logs defined in the `CustomListener` class for events like `test_case_started` and `step_finished`.

## Project Structure

- `features/support/hooks.rb`: Contains `Before`, `After`, `AfterStep`, `Around` hooks.
- `lib/custom_listener.rb`: Contains a class implementing the Cucumber formatter API for advanced listening.
- `features/support/env.rb`: Capybara configuration.
