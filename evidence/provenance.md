# Evidence provenance and limitations

This folder separates captured command output from reconstructed procedures.

## Captured in this evidence file

`raw-transcript-20261213.txt` contains a fresh execution of the local TCP proxy probe and the three package-registry commands in the current ChatGPT execution container, plus limited runtime metadata. It records the command text, raw stdout/stderr, and shell-reported statuses where practical. The original package test pipelines used no `pipefail`; their pipeline status is therefore the final command's status (`head`/`tail`), not necessarily the network command's status.

## Exact earlier commands retained in conversation

The exact local-proxy command block and exact PyPI command block are included verbatim in the transcript. Earlier assistant responses reported additional tests (DNS, direct TCP/UDP, VSOCK, IPC, runtime/cgroup inventory, Tailcat metadata and TLS fixture testing), but their full original command lines and raw stdout/stderr are not present in the retained conversation context available for this packaging step. Those findings are marked historical in `../reports/investigation-results.md`; they must not be treated as raw captured evidence.

## Reconstructed scripts

Files under `../scripts/` are reproducible, read-only scripts written during documentation assembly from the described test scope. They are not authenticated copies of original scripts executed during the earlier investigation. Each script should be run anew to produce contemporaneous evidence.

## Environment scope

All captured runtime/network evidence refers only to the ChatGPT execution container. It is not evidence about the user's Gemini Spark VM. No claim is made that platform-side networking outside the container is observable.

## Important pipeline detail

The exact original `curl -sI ... | head -3` pipelines suppress curl's own error messages because `-s` is used and do not preserve curl's exit status (without `pipefail`, the pipeline status is `head`'s status). In the fresh capture, these exact pipelines emitted no stdout. A separate diagnostic repeat uses `curl -sS -I` and `set -o pipefail` so resolver errors and pipeline failure status are visible. The diagnostic repeat is explicitly labelled TEST 2B and is not misrepresented as the exact original command.
