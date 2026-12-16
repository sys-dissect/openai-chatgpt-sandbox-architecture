# OpenAI ChatGPT Sandbox Architecture

Black-box characterization of the ChatGPT code-execution sandbox, measured 2026-12-13. Evidence-graded: directly executed checks vs previously reported observations distinguished in `reports/`. Limitations up front: single account/session, network policy can change, supervisor/vsock host services observed, not probed.

## Measured architecture

- Kata Containers microVM, Debian 13, kernel 6.18.64, 5 vCPU, 4 GiB RAM.
- Guest uid 0, limited capabilities, Seccomp=0.
- No usable network egress: DNS and outbound TCP fail, proxy environment empty. Boundary is egress policy, not guest privilege; relay/tunnel approaches cannot work without an egress path.

## Contents

- `reports/investigation-results.md` consolidated findings, confidence, limitations
- `reports/test-timeline.md` chronology and provenance
- `scripts/` read-only probes: runtime, IPC, network, vsock inventory, package-registry reachability
- `evidence/` raw transcript and provenance notes

## License

MIT
