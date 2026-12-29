# Sample source

This pack was built on 2026-12-29 from the public demo repository
[argoproj/argocd-example-apps](https://github.com/argoproj/argocd-example-apps),
not from a company's production history.

Cheti seals a JSON bundle. It does not scrape GitHub reviews or a live
cluster ([Cheti `docs/ACTION.md`](https://github.com/Linky-Link-Linky/Cheti/blob/master/docs/ACTION.md),
[Cheti `docs/LIMITATIONS.md`](https://github.com/Linky-Link-Linky/Cheti/blob/master/docs/LIMITATIONS.md)).
The bundle fields below were hashed on this machine from a local copy.

## Checkout

- Origin: `https://github.com/argoproj/argocd-example-apps.git`
- Base commit: `8088f4c0d970abb09e250248cc97e35623447cb5` (2026-05-19)
- Base git tree (SHA-1): `a1406daf3670ecfce0fc082c48172a201936acbd`
- Local injected hotfix, never pushed: `guestbook/guestbook-ui-deployment.yaml` `replicas: 1` → `replicas: 2`
- Hotfix commit (local only): `c56db7ce57b4fabfde3bc0c46464a82ca01abf80`
- Hotfix git tree (SHA-1): `5db47761c47165aad40f59895a42f01d74f4a6bc`

The hotfix file is [`guestbook-ui-deployment.yaml`](guestbook-ui-deployment.yaml).

## Digests placed in the bundle

Cheti `tree_digest` is 64 lowercase hex characters
([Cheti `src/cheti/chain.py`](https://github.com/Linky-Link-Linky/Cheti/blob/master/src/cheti/chain.py)).
The git tree ids above are SHA-1, so they are recorded here and are not
copied into the receipt.

| Field | How it was measured | Value |
| --- | --- | --- |
| `tree_digest` | SHA-256 of `git ls-tree -r --full-tree HEAD` after the hotfix, newlines normalized to LF. Listing: [`tree-listing.txt`](tree-listing.txt) | `1717295c62e582e397d73db84db35db6e76534c6b06474e7d28f7d5dd85344ae` |
| `artifact_digest` | SHA-256 of [`guestbook-ui-deployment.yaml`](guestbook-ui-deployment.yaml) | `83464f18a3c481766fd89974ff75df924288a043bc5a8f4a441d05d19be955dd` |
| `admission_request_digest` | SHA-256 of canonical JSON of [`pod-spec.json`](pod-spec.json) (`sort_keys`, compact separators). This is a documented stand-in; no cluster admitted a pod. | `90f05735b6413ff9ef693cb35c17d93dd6614981e073c2f91869c5b287bd45b6` |
| `review_event_digest` | SHA-256 of [`review-note.txt`](review-note.txt) | `d55ace4ae492e4442413f06da4d4814f9aaaca10e60a0bd60f3b2c0c5d0956a7` |

Reviewer ids `demo-reviewer-a` and `demo-reviewer-b` are demo placeholders.
They are not claimed as reviewers of the upstream argoproj repository.
The receipt stores only org-salted hashes
([`receipt.json`](receipt.json)).

`issuer_type` is `github-app-webhook` because that is an allowed bundle
value. No GitHub App delivered this event. `builder.id` is
`local-demo://cheti-artifacts`. `cluster_id` is `demo-local`.
`decision` is `audit`.

## Run

Clean Cheti checkout commit
`b5dbf9aee50694d4859ff404bd7ec4e6e03ea825be11b9b6104f0972cd2a83ba`.
Development key. Unlicensed, so the receipt tier is `evaluation`.

- Bundle: [`bundle.json`](bundle.json)
- Receipt: [`receipt.json`](receipt.json) id `9ba2e49279844ad2f985a8940fc9d395c6f6a9080b1ab9a19a05c8d8d391e48f`
- Epoch: [`epoch.json`](epoch.json)
- Verify: [`verify.txt`](verify.txt)
- Denial: [`tampered.json`](tampered.json) changes `review.tree_digest` to `11` repeated; [`denial.txt`](denial.txt) is `FAIL TREE_MISMATCH`
- `cheti report`: [`report.txt`](report.txt) and [`evidence-pack.jsonl`](evidence-pack.jsonl). Evaluation receipts are excluded
  ([Cheti `tests/test_cheti.py` `test_report_excludes_evaluation`](https://github.com/Linky-Link-Linky/Cheti/blob/master/tests/test_cheti.py)).
