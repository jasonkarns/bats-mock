# shellcheck shell=bash

# Give each test its own stub folder, so a failed test can't leave stubs behind.
BATS_TMPDIR="$BATS_TEST_TMPDIR" load ../load

# this is the "code under test"
# it would normally be in another file
format_date() {
  date -r 222
}
