# 15s hero: seal, epoch, verify, tamper tree_digest, FAIL TREE_MISMATCH
# Run from a clean Cheti checkout with PYTHONPATH=src and Python 3.11.
# Dev default key warning is expected and honest.

Output demo.gif

Set FontSize 16
Set Width 1200
Set Height 640
Set Padding 16
Set TypingSpeed 35ms
Set Theme "Builtin Dark"

Type "python -m cheti seal examples/demo_bundle.json > receipt.json"
Enter
Sleep 800ms

Type "python -m cheti epoch > epoch.json"
Enter
Sleep 800ms

Type "python -m cheti verify receipt.json --epoch epoch.json"
Enter
Sleep 1500ms

Type "python -c \"import json; r=json.load(open('receipt.json')); r['review']['tree_digest']='11'*32; json.dump(r, open('tampered.json','w'))\""
Enter
Sleep 400ms

Type "python -m cheti verify tampered.json --epoch epoch.json"
Enter
Sleep 2s
