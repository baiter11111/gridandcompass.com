#!/bin/sh
# Fails while [Play link] is in any page, or while a "Get Due on Google Play" button goes anywhere but Google Play.
bad=0
if grep -rniE --include='*.html' '(\[|%5B)Play( |%20)link(\]|%5D)' .; then
  echo "FAIL: [Play link] is still there. Put the open test's link from Play Console in its place."
  bad=1
fi
if grep -rn --include='*.html' 'play\.google\.com/apps/internaltest' .; then
  echo "FAIL: that is the Internal testing link. Use the open test's link."
  bad=1
fi
good=$(grep -oE '<a [^>]*href="https://play\.google\.com/[^" ]+"[^>]*>Get Due on Google Play</a>' due/test/index.html | wc -l)
if [ "$good" -ne 2 ]; then
  echo "FAIL: due/test/index.html should have 2 'Get Due on Google Play' buttons with a https://play.google.com/ link. It has $good."
  bad=1
fi
[ "$bad" -eq 0 ] && echo "OK: both buttons go to Google Play."
exit $bad
