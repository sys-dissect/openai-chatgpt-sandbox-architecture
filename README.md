# OpenAI ChatGPT Sandbox Architecture

> Part of the sys-dissect empirical sandbox series by Onkar Badve. Comparison matrix and sibling teardowns: [github.com/sys-dissect](https://github.com/sys-dissect). Siblings: [Meta Muse](https://github.com/sys-dissect/meta-muse-sandbox-architecture), [Gemini Spark](https://github.com/sys-dissect/gemini-spark-sandbox-architecture), [Gemini Notebook (NotebookLM)](https://github.com/sys-dissect/gemini-notebook-sandbox-architecture).

| Runtime | Isolation | CPU / RAM | Kernel | Egress | Persistence | Measured |
|---|---|---|---|---|---|---|
| Kata Containers microVM | hardware VM; guest uid 0, limited caps, Seccomp=0 | 5 vCPU, 4 GiB | Linux 6.18.64 (Debian 13) | no usable egress; DNS/TCP fail | not measured | 2026-12-13 |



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

## Cite this

```bibtex
@misc{badve2026openai,
  author = {Badve, Onkar (sys-dissect)},
  title  = {OpenAI ChatGPT sandbox architecture},
  year   = {2026},
  url    = {https://github.com/sys-dissect/openai-chatgpt-sandbox-architecture}
}
```
