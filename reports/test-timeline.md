# Test timeline and evidence provenance

## Earlier investigation (historical; dates not fully available in the retained summary)

- Tailcat archive and binaries inspected; archive and patched binary hashes recorded.
- Original and patched Tailcat help/CLI behavior and Go build metadata inspected.
- Local TLS fixture used to compare ALPN/protocol behavior. This was not a real DERP handshake.
- Runtime, cgroup, namespace, interface, route, resolver, process, socket, VSOCK, and package-cache observations collected in earlier turns. Consolidated in `investigation-results.md`; not freshly repeated during this packaging step.
- Earlier outbound DNS/TCP/UDP tests reportedly failed for multiple destinations.

## 2026-12-13 — local proxy probe (directly executed)

- Probed `127.0.0.1:8082` with Bash `/dev/tcp`: connection refused.
- Tried curl through `http://127.0.0.1:8082`: connection refused.
- Listed TCP listeners; no listener on 8082.

## 2026-12-13 — package registry probe (directly executed)

Commands:

```sh
curl -sI --max-time 10 https://pypi.org/simple/ | head -3
curl -sI --max-time 10 https://files.pythonhosted.org/ | head -3
pip download --no-deps -d /tmp/piptest six 2>&1 | tail -3
```

- Both curl requests failed with `curl: (6) Could not resolve host`.
- pip reported temporary failure in name resolution and did not download `six`.

## 2026-12-13 — bundle assembly

- Copied the Tailcat archive and the separate AI Mode probe archive into this bundle.
- Authored reproducible read-only scripts based on the reported test scope. These are reconstructed utilities, not original captured scripts.
- No fresh network or platform probing was performed as part of ZIP creation.
