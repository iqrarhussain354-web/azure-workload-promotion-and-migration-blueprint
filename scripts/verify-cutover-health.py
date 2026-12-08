"""Post-deployment endpoint health verification for Staging and Production cutovers."""

import argparse
import sys
import urllib.error
import urllib.request


def check_endpoint(url: str, timeout: int = 10) -> tuple[str, int, str]:
    """Perform an HTTP GET health check and return (url, status_code, status_label)."""
    req = urllib.request.Request(url, method="GET")
    try:
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            return url, resp.status, "HEALTHY" if 200 <= resp.status < 300 else "DEGRADED"
    except urllib.error.HTTPError as exc:
        return url, exc.code, "UNHEALTHY"
    except urllib.error.URLError as exc:
        return url, 0, f"UNREACHABLE ({exc.reason})"


def main() -> int:
    parser = argparse.ArgumentParser(description="Verify Staging/Production cutover endpoint health.")
    parser.add_argument("--endpoints", nargs="+", required=True, help="Health check URLs to probe.")
    parser.add_argument("--timeout", type=int, default=10, help="Request timeout in seconds.")
    args = parser.parse_args()

    failed = False
    for endpoint in args.endpoints:
        url, code, status = check_endpoint(endpoint, timeout=args.timeout)
        print(f"[{status}] {url} (HTTP {code})")
        if status != "HEALTHY":
            failed = True

    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
