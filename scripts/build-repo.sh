#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
base=https://nokia-guy123.github.io/repo
temp=$(mktemp -d)
trap 'rm -rf "$temp"' EXIT HUP INT TERM
: > "$temp/Packages"
for package in debs/*.deb; do
 [ -f "$package" ] || continue
 # Superseded IDs remain downloadable for history, but are no longer listed.
 package_id=$(dpkg-deb --field "$package" Package)
 [ "$package_id" != local.islandcompat ] || continue
 dpkg-deb --field "$package" | sed '/^Icon:/d; /^Depiction:/d' >> "$temp/Packages"
 if [ "$(dpkg-deb --field "$package" Package)" = com.nokiaguy.vizbletouch ]; then
  printf 'Icon: %s/icons/vizbletouch.png\nDepiction: %s/depictions/vizbletouch/\n' "$base" "$base" >> "$temp/Packages"
 fi
 if [ "$package_id" = com.nokiaguy.pwnedisland ]; then
  printf 'Icon: %s/icons/islandcompat.png\nDepiction: %s/depictions/islandcompat/\n' "$base" "$base" >> "$temp/Packages"
 fi
 printf 'Filename: %s\nSize: %s\nMD5sum: %s\nSHA1: %s\nSHA256: %s\n\n' "$package" "$(wc -c < "$package" | tr -d ' ')" "$(md5sum "$package" | cut -d ' ' -f 1)" "$(sha1sum "$package" | cut -d ' ' -f 1)" "$(sha256sum "$package" | cut -d ' ' -f 1)" >> "$temp/Packages"
done
cp "$temp/Packages" Packages
gzip -n -9 -c Packages > Packages.gz
{
 printf "Origin: Nokia'z repozity\nLabel: Nokia'z repozity\nIcon: https://nokia-guy123.github.io/repo/CydiaIcon.png\nSuite: stable\nVersion: 1.0\nCodename: vizble\nArchitectures: iphoneos-arm64\nComponents: main\nDescription: Home of the slop slop slop sahur tweaks (aka tweaks built with artificial idiot)\n"
 printf 'Date: %s\n' "$(LC_ALL=C date -u '+%a, %d %b %Y %H:%M:%S +0000')"
 for algorithm in MD5Sum SHA1 SHA256; do
  printf '%s:\n' "$algorithm"
  case "$algorithm" in MD5Sum) command=md5sum;; SHA1) command=sha1sum;; SHA256) command=sha256sum;; esac
  for file in Packages Packages.gz; do
   printf ' %s %s %s\n' "$("$command" "$file" | cut -d ' ' -f 1)" "$(wc -c < "$file" | tr -d ' ')" "$file"
  done
 done
} > Release
printf 'Repository indexes rebuilt.\n'
