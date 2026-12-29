# Transcript

Measured on this machine on 2026-12-29. Python 3.11.9. Clean checkout of
[Linky-Link-Linky/Cheti](https://github.com/Linky-Link-Linky/Cheti) at
`b5dbf9aee50694d4859ff404bd7ec4e6e03ea825be11b9b6104f0972cd2a83ba`.
`PYTHONPATH=src`. No license file. No signing seed in the environment.
The CLI and the API both printed `signing with dev default key`. The seed
was not printed.

CLI wall times below are `subprocess` elapsed times from the same run.
curl wall times include process start on Windows.

Receipt files: [`samples/hero/`](samples/hero/).

## CLI

```
$ python -m cheti pubkey
signing with dev default key
ok key_id=cheti1:10ba682c8ad13513 pubkey=d04ab232742bb4ab3a1368bd4615e4e6d0224ab71a016baf8520a332c9778737
```
Measured: 819.426 ms.

```
$ python -m cheti seal examples/demo_bundle.json > receipt.json
signing with dev default key
```
Measured: 524.937 ms. Receipt: [`samples/hero/receipt.json`](samples/hero/receipt.json).

```
$ python -m cheti epoch > epoch.json
signing with dev default key
```
Measured: 465.609 ms. Epoch `issued_at=1798558571`: [`samples/hero/epoch.json`](samples/hero/epoch.json).

```
$ python -m cheti verify receipt.json --epoch epoch.json
signing with dev default key
TIER: evaluation (unlicensed deployment)
ok verdict=valid_evaluation reason=EVALUATION_TIER_RECEIPT receipt_id=341edc48ff1eb69c13121a17486e30e3e2be34e7eaa0245258f5e0c8839b985c
```
Measured: 619.787 ms.

```
$ python -c "import json; r=json.load(open('receipt.json')); r['review']['tree_digest']='11'*32; json.dump(r, open('tampered.json','w'))"
```
Measured: 381.765 ms. Tampered file: [`samples/hero/tampered.json`](samples/hero/tampered.json).

```
$ python -m cheti verify tampered.json --epoch epoch.json
signing with dev default key
TIER: evaluation (unlicensed deployment)
FAIL TREE_MISMATCH
```
Measured: 505.740 ms. Process exit code 1.

The receipt id matches the pinned demo transcript in the main repo
([Cheti `docs/DEMO.md`](https://github.com/Linky-Link-Linky/Cheti/blob/master/docs/DEMO.md)).
Evaluation labeling is covered by
[Cheti `tests/test_cheti.py` `test_evaluation_verdict`](https://github.com/Linky-Link-Linky/Cheti/blob/master/tests/test_cheti.py).
Hop substitution to `TREE_MISMATCH` is covered by
[Cheti `tests/test_cheti.py` `test_hop_substitution`](https://github.com/Linky-Link-Linky/Cheti/blob/master/tests/test_cheti.py).

## HTTP

Started with `python -m cheti.api` on `127.0.0.1:8787`. API stderr:

```
signing with dev default key
signing with dev default key
```

`GET /epoch` returns a health object. Verify takes the inner `epoch`
field ([`samples/hero/http-epoch-health.json`](samples/hero/http-epoch-health.json),
[`samples/hero/http-epoch.json`](samples/hero/http-epoch.json)).

```
$ curl.exe -sS -X POST http://127.0.0.1:8787/seal -H "Content-Type: application/json" --data-binary "@examples/demo_bundle.json"
{"admission":{"admission_request_digest":"cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc","artifact_digest":"bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb","cluster_id":"c1","decision":"audit","policy_version":"p1"},"chain_digest":"57bc69018b3734fa6379b4297091f843f5364a057956f4fcb4445bbca55ba15e","format_version":2,"issued_at":1733310000,"provenance":{"builder":{"id":"https://example.invalid/builder"},"predicateType":"https://slsa.dev/provenance/v1","source":{"digest":{"sha256":"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"}},"subject":[{"digest":{"sha256":"bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"}}]},"review":{"issuer_type":"github-app-webhook","merge_id":"pr-1","review_event_digest":"dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd","reviewer_id_hashes":["d05917b987cdbc21717c4f459a47a5fbcb80f9ddd79467f661d48f40d244234e","eb77ab5753a2f4cfa2add83c87fd34bf8cc5d73368c785c9ae910e1e1ef2f783"],"threshold":{"m":2,"n":3,"satisfied":true},"tree_digest":"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"},"tier":"evaluation","trailer":{"format_version":2,"key_id":"cheti1:10ba682c8ad13513","sig":"b3f29681dcebf020f030bcfd49d21f82c3e1539ab6b6549b6bca4170cbe85347132892f19d338005a4dbefc4c9fe2b7197b17fa43c96f9cf316ed393bc7bd10f"}}
```
Measured curl wall time: 809.518 ms. Body also saved as [`samples/hero/http-receipt.json`](samples/hero/http-receipt.json).

```
$ curl.exe -sS http://127.0.0.1:8787/epoch
{"epoch":{"epoch_digest":"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855","epoch_number":0,"format_version":1,"issued_at":1798558605,"revoked":[],"sig":"d25c51b7a06dd5287de82ebff2e995de5da0cb88009648f00d5c25dab419c23434b11ff15172da668f214ce146bfba8dd974d63637f6a69271c18cb7e6c5fa0e"},"format_version":2,"metering":"none","status":"ok","version":"0.1.0"}
```
Measured curl wall time: 92.085 ms.

Verify body was `{"receipt": <seal body>, "epoch": <inner epoch>}` written to a local file, then:

```
$ curl.exe -sS -X POST http://127.0.0.1:8787/verify -H "Content-Type: application/json" --data-binary "@http-verify-body.json"
{"ok":true,"reason":"EVALUATION_TIER_RECEIPT","verdict":"valid_evaluation"}
```
Measured curl wall time: 186.813 ms. Saved: [`samples/hero/http-verify.json`](samples/hero/http-verify.json).

The deny body used the same receipt with `review.tree_digest` set to `11` repeated:

```
$ curl.exe -sS -X POST http://127.0.0.1:8787/verify -H "Content-Type: application/json" --data-binary "@http-deny-body.json"
{"ok":false,"reason":"TREE_MISMATCH","verdict":"invalid"}
```
Measured curl wall time: 123.155 ms. Saved: [`samples/hero/http-deny.json`](samples/hero/http-deny.json).

HTTP verify returns `{ok, reason, verdict}` and does not print `receipt_id`
([Cheti `docs/SURFACES.md`](https://github.com/Linky-Link-Linky/Cheti/blob/master/docs/SURFACES.md)).
The CLI receipt id for this bundle and development key is the value above.

## Sample pack

The argocd-example-apps pack is separate: [`samples/argocd-example-apps/SOURCE.md`](samples/argocd-example-apps/SOURCE.md).
That receipt id is `9ba2e49279844ad2f985a8940fc9d395c6f6a9080b1ab9a19a05c8d8d391e48f`.
