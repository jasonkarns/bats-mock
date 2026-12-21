#!/usr/bin/env bats

setup() {
  load test_helper
}

@test "keeps stubs in the test's own folder" {
  stub foo "echo stubbed"

  [ "$BATS_MOCK_BINDIR" == "$BATS_TEST_TMPDIR/bin" ]
  [ -L "$BATS_TEST_TMPDIR/bin/foo" ]
  run foo
  [ "$output" == 'stubbed' ]

  unstub foo
}

@test "falls back to BATS_TMPDIR outside a test" {
  # shellcheck disable=SC2016 # expanded by the inner shell
  run env -u BATS_TEST_TMPDIR BATS_TMPDIR=/fallback bash -c \
    'source "$1" && echo "$BATS_MOCK_BINDIR"' _ "$BATS_TEST_DIRNAME/../src/stub.bash"

  [ "$output" == '/fallback/bin' ]
}
