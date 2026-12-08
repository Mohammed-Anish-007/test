# Security rules tests

Runs 46 checks against `firestore.rules` on the local Firebase emulator (no real project needed; Java required).

```sh
cd tests
npm i firebase-tools@13.29.1 @firebase/rules-unit-testing@3.0.4
npx firebase emulators:exec --only firestore --project demo-techfos --config ../firebase.json "node rules.test.mjs ../firestore.rules"
```
Expected last line: `rules tests: 46 passed, 0 failed`.
