# Cheti artifacts

![Hero demo](demo.gif)

Launch pack for [Cheti](https://github.com/Linky-Link-Linky/Cheti).

The GIF above is a real `vhs demo.tape` render from 2026-12-29
([demo.tape](demo.tape)). It shows the development-key warning, then
`valid_evaluation`, then `FAIL TREE_MISMATCH` after `tree_digest` is edited.

- [transcript.md](transcript.md) — measured CLI and curl run
- [samples/](samples/) — hero files and the argocd-example-apps pack
- [teardown.md](teardown.md) — comparison against vendor docs fetched 2026-12-29
- [demo.tape](demo.tape) — VHS script

The measured hero verify printed
`ok verdict=valid_evaluation reason=EVALUATION_TIER_RECEIPT receipt_id=341edc48ff1eb69c13121a17486e30e3e2be34e7eaa0245258f5e0c8839b985c`
([transcript.md](transcript.md), [samples/hero/verify.txt](samples/hero/verify.txt)).
Editing `review.tree_digest` then printed `FAIL TREE_MISMATCH`
([transcript.md](transcript.md), [samples/hero/denial.txt](samples/hero/denial.txt)).
That receipt id is the one pinned for this bundle and development key
([Cheti `docs/DEMO.md`](https://github.com/Linky-Link-Linky/Cheti/blob/master/docs/DEMO.md)).

## Limitations

This pack was produced with the development default key and no license, so
every receipt here is `tier=evaluation` and verify labels that on stderr
([transcript.md](transcript.md);
[Cheti `docs/CONFIG_REFERENCE.md`](https://github.com/Linky-Link-Linky/Cheti/blob/master/docs/CONFIG_REFERENCE.md)).
`cheti report` excluded the evaluation receipt from the evidence pack
([samples/argocd-example-apps/report.txt](samples/argocd-example-apps/report.txt);
[Cheti `tests/test_cheti.py` `test_report_excludes_evaluation`](https://github.com/Linky-Link-Linky/Cheti/blob/master/tests/test_cheti.py)).
The argocd-example-apps sample hashes a public demo checkout plus a local
hotfix; it is not a live cluster admission and not a company's production
history ([samples/argocd-example-apps/SOURCE.md](samples/argocd-example-apps/SOURCE.md)).
Revocation is as fresh as the cached epoch, and a mutation that never
traverses the webhook is outside the receipt binding. The full limitation
block is in the main repo:
[docs/LIMITATIONS.md](https://github.com/Linky-Link-Linky/Cheti/blob/master/docs/LIMITATIONS.md).

## License

These artifacts are CC0-1.0 ([LICENSE](LICENSE)). The source repo remains
BUSL-1.1.
