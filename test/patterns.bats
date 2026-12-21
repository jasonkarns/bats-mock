#!/usr/bin/env bats

setup() {
  load test_helper
}

@test "matches a quoted argument containing spaces" {
  stub ssh "'a b' : echo matched"

  run ssh "a b"
  [ "$output" == 'matched' ]

  unstub ssh
}

@test "matches glob patterns" {
  stub curl "-o * http://example.com/* : echo matched"

  run curl -o file http://example.com/file
  [ "$output" == 'matched' ]

  unstub curl
}

@test "matches glob characters literally" {
  stub aws "--query Snapshots[*] : echo matched"

  run aws --query 'Snapshots[*]'
  [ "$output" == 'matched' ]

  unstub aws
}
