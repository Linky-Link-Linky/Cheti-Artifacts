# Samples

Two measured runs from 2026-12-29 on this machine. Both used the
development key (`signing with dev default key`) and an unlicensed
evaluation tier.

## Hero (`examples/demo_bundle.json`)

[`hero/`](hero/) holds the receipt, epoch, tampered receipt, and verify
lines from the clean Cheti checkout used for [`../transcript.md`](../transcript.md).
Receipt id `341edc48ff1eb69c13121a17486e30e3e2be34e7eaa0245258f5e0c8839b985c`
([`hero/verify.txt`](hero/verify.txt)). Denial: [`hero/denial.txt`](hero/denial.txt).

## argocd-example-apps

[`argocd-example-apps/`](argocd-example-apps/) is one evidence pack from a
local copy of the public Argo CD demo apps, with an injected guestbook
hotfix. Assembly notes: [`argocd-example-apps/SOURCE.md`](argocd-example-apps/SOURCE.md).
Receipt, epoch, verify transcript, and the `TREE_MISMATCH` denial are in
that folder.
