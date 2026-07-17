Feature: Trailing slash normalization

  Background:
    Given bucket "trail-bucket" exists
    And object "trail-bucket/foo/bar.txt" contains "hello"

  Scenario: Listing objects with a trailing slash before the query string succeeds
    When I send a raw GET request to "/trail-bucket/?list-type=2&prefix=foo/"
    Then the raw response status should be 200
    And the raw response body should contain "<Key>foo/bar.txt</Key>"

  Scenario: Listing objects without a trailing slash still succeeds
    When I send a raw GET request to "/trail-bucket?list-type=2&prefix=foo/"
    Then the raw response status should be 200
    And the raw response body should contain "<Key>foo/bar.txt</Key>"

  Scenario: Head bucket with a trailing slash succeeds
    When I send a raw HEAD request to "/trail-bucket/"
    Then the raw response status should be 200

  Scenario: Object keys that legitimately end in a slash are preserved
    When I send a raw PUT request to "/trail-bucket/folder/marker/" with an empty body
    Then the raw response status should be 200
    When I send a raw GET request to "/trail-bucket?list-type=2"
    Then the raw response body should contain "<Key>folder/marker/</Key>"
