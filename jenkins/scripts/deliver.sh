#!/usr/bin/env sh

echo 'The following command builds the production bundle of the app'
echo '(it is placed in the "build" directory):'
set -x
npm run build
set +x

echo 'The following command starts the app in development mode in the background'
echo 'and saves its process ID (PID) to the .pidfile file:'
set -x
export BROWSER=none
npm start &
sleep 1
echo $! > .pidfile
set +x

echo 'Now...'
echo 'Visit http://localhost:3000 to see your Node.js/React application in action.'
echo '(This is why you specified the "args ..." parameter when you'
echo 'created your initial Pipeline. You may have to wait for the dev server to start.)'
