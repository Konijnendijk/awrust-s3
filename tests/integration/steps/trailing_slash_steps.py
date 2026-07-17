import requests
from behave import when, then


@when('I send a raw GET request to "{path}"')
def step_raw_get(context, path):
    context.raw_response = requests.get(f"{context.base_url}{path}")


@when('I send a raw HEAD request to "{path}"')
def step_raw_head(context, path):
    context.raw_response = requests.head(f"{context.base_url}{path}")


@when('I send a raw PUT request to "{path}" with body "{body}"')
def step_raw_put(context, path, body):
    context.raw_response = requests.put(f"{context.base_url}{path}", data=body.encode())


@when('I send a raw PUT request to "{path}" with an empty body')
def step_raw_put_empty(context, path):
    context.raw_response = requests.put(f"{context.base_url}{path}", data=b"")


@then("the raw response status should be {code:d}")
def step_raw_status(context, code):
    assert context.raw_response.status_code == code, (
        f"expected {code}, got {context.raw_response.status_code}: "
        f"{context.raw_response.text}"
    )


@then('the raw response body should contain "{needle}"')
def step_raw_body_contains(context, needle):
    assert needle in context.raw_response.text, (
        f"expected {needle!r} in response body: {context.raw_response.text}"
    )
