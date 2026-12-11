#!/usr/bin/env sh

echo 'The following command runs the tests once (CI=true disables watch mode):'
set -x
CI=true npm test
