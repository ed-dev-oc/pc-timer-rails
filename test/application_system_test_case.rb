require "test_helper"

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  if ENV["CI"] || system("which google-chrome > /dev/null 2>&1")
    driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]
  elsif (chrome_binary = Dir.glob(File.expand_path("~/.cache/selenium/chrome/linux64/*/chrome")).first) && !system("ldd #{chrome_binary} 2>&1 | grep -q 'not found'")
    driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ] do |options|
      options.binary = chrome_binary
    end
  else
    driven_by :rack_test
  end
end
