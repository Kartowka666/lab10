#!/usr/bin/env sh

echo 'The following command terminates the "npm start" process using its PID'
echo '(written to .pidfile by deliver.sh), so the dev server is stopped:'
set -x
kill $(cat .pidfile)
