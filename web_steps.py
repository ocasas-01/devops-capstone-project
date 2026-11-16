# features/steps/web_steps.py
from behave import given, when, then
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options
import time

# --- Setup and teardown helpers ---
def init_browser():
    """Initialize a Chrome WebDriver with safe defaults."""
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run without opening a window
    chrome_options.add_argument("--disable-gpu")
    chrome_options.add_argument("--no-sandbox")
    service = Service()  # Uses default chromedriver in PATH
    return webdriver.Chrome(service=service, options=chrome_options)

@given("the browser is open")
def step_open_browser(context):
    try:
        context.browser = init_browser()
    except Exception as e:
        raise RuntimeError(f"Failed to start browser: {e}")

@when('I navigate to "{url}"')
def step_navigate_to_url(context, url):
    if not hasattr(context, "browser"):
        raise RuntimeError("Browser not initialized.")
    context.browser.get(url)
    time.sleep(1)  # Small wait for page load

@then('the page title should be "{expected_title}"')
def step_check_title(context, expected_title):
    if not hasattr(context, "browser"):
        raise RuntimeError("Browser not initialized.")
    actual_title = context.browser.title
    assert actual_title == expected_title, \
        f"Expected title '{expected_title}', but got '{actual_title}'"

@then('I should see text "{expected_text}" on the page')
def step_check_text(context, expected_text):
    if not hasattr(context, "browser"):
        raise RuntimeError("Browser not initialized.")
    page_source = context.browser.page_source
    assert expected_text in page_source, \
        f"Expected text '{expected_text}' not found on page."

@then("I close the browser")
def step_close_browser(context):
    if hasattr(context, "browser"):
        context.browser.quit()
