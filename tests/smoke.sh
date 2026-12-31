#!/bin/sh
set -eu
image=${1:?usage: smoke.sh IMAGE}
test "$(docker image inspect "$image" --format '{{.Config.User}}')" = "1000:1000"
docker run --rm -i --network none --read-only --cap-drop ALL --security-opt no-new-privileges --tmpfs /tmp:rw,exec,nodev,nosuid,mode=1777,size=512m --entrypoint /bin/sh "$image" -s <<'SCRIPT'
set -eu
test "$(id -u):$(id -g)" = 1000:1000
if touch /work/denied; then echo "unexpected root filesystem write" >&2; exit 1; fi
: > /tmp/ok
php -r 'if (PHP_VERSION !== "8.6.1" || ini_get("expose_php") || ini_get("display_errors") || ini_get("allow_url_include") || ini_get("session.use_strict_mode")!=="1" || strlen(hash("sha256","hhf"))!==64 || json_decode("{\"ok\":true}",true)["ok"]!==true) exit(1); echo "php-cli-ok\n";'
echo 'PASS: application function, rootless identity, read-only root, writable tmp'
SCRIPT
