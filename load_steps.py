# features/steps/load_steps.py
from behave import given, when, then
import os

# Simulated data store
DATA_STORE = {}

@given("a file named '{filename}' exists with content")
def step_given_file_exists(context, filename):
    """Create a file with the provided content from the feature file."""
    content = context.text.strip() if context.text else ""
    with open(filename, "w", encoding="utf-8") as f:
        f.write(content)
    context.filename = filename

@when("I load the file into memory")
def step_when_load_file(context):
    """Load file content into a simulated data store."""
    filename = getattr(context, "filename", None)
    if not filename or not os.path.exists(filename):
        raise FileNotFoundError(f"File '{filename}' not found.")
    with open(filename, "r", encoding="utf-8") as f:
        DATA_STORE[filename] = f.read()
    context.loaded_content = DATA_STORE[filename]

@then("the content should match the expected text")
def step_then_content_matches(context):
    """Verify that loaded content matches expected text from feature file."""
    expected = context.text.strip() if context.text else ""
    actual = getattr(context, "loaded_content", None)
    assert actual == expected, f"Expected '{expected}', but got '{actual}'"

@then("the file should be removed")
def step_then_remove_file(context):
    """Clean up the file after test."""
    filename = getattr(context, "filename", None)
    if filename and os.path.exists(filename):
        os.remove(filename)
