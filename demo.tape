# 15s hero: seal, epoch, verify, tamper tree_digest, FAIL TREE_MISMATCH
# Hidden setup uses a clean checkout. Dev default key warning is expected.

Output demo.gif

Require python
Set Shell cmd
Set FontSize 16
Set Width 1200
Set Height 640
Set Padding 16
Set TypingSpeed 35ms
Set Theme "Builtin Dark"

Hide
Type "cd /d C:\WINDOWS\TEMP\cheti-vhs && set PYTHONPATH=src && del /q receipt.json epoch.json tampered.json 2>nul && cls"
Enter
Sleep 500ms
Show

Type "python -m cheti seal examples/demo_bundle.json > receipt.json"
Enter
Sleep 1200ms

Type "python -m cheti epoch > epoch.json"
Enter
Sleep 1200ms

Type "python -m cheti verify receipt.json --epoch epoch.json"
Enter
Sleep 2s

Type `python -c "import json; r=json.load(open('receipt.json')); r['review']['tree_digest']='11'*32; json.dump(r, open('tampered.json','w'))"`
Enter
Sleep 800ms

Type "python -m cheti verify tampered.json --epoch epoch.json"
Enter
Sleep 2500ms
