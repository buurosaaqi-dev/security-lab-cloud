#!/usr/bin/env bash
set -e

TARGET="$1"

if [ -z "$TARGET" ]; then
    echo "Usage: ./scripts/recon.sh <target-domain.com>"
    exit 1
fi

OUT_DIR="results/$TARGET"
mkdir -p "$OUT_DIR"

echo "[1/4] Running Subfinder on $TARGET..."
subfinder -d "$TARGET" -silent -all | anew "$OUT_DIR/subdomains.txt"

echo "[2/4] Probing active HTTP/HTTPS endpoints with httpx..."
httpx -l "$OUT_DIR/subdomains.txt" -silent -title -tech-detect -status-code -o "$OUT_DIR/live_hosts.txt"

echo "[3/4] Crawling endpoints with Katana..."
katana -list "$OUT_DIR/live_hosts.txt" -silent -d 3 -jc -o "$OUT_DIR/endpoints.txt"

echo "[4/4] Running Nuclei template audit against live hosts..."
nuclei -l "$OUT_DIR/live_hosts.txt" -severity low,medium,high,critical -silent -o "$OUT_DIR/nuclei_findings.txt"

echo "[✓] Recon completed. Findings saved to $OUT_DIR/"
