#!/bin/bash
# simple health check for a web server
URL=${1:-http://localhost}
if curl -s --max-time 5 -o /dev/null -w "%{http_code}" "$URL" | grep -q 200;then
	echo "ok:$URL is up"
else
	echo "FAIL:$URL is down"
exit 1
fi

