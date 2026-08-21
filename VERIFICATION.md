# Verification record

Local verification was completed on 2026-08-21 against substantive commit
`f4d2ef05b138c20e41eb2027a9565331895f879e` and Lean 4.31.0.

## Results

- The substantive repository was clean, its local `HEAD` matched `origin/main`, and the commit was
  publicly resolvable over credential-free HTTPS.
- `lakefile.toml`, `lake-manifest.json`, and `formalization.yaml` contain the same full substantive
  SHA. All 16 resolved Git packages in the generated manifest have public GitHub HTTPS URLs and
  full lowercase 40-character revisions.
- JSON, TOML, and YAML parsing passed. `formalization.yaml` passed the upstream v0.4 JSON Schema and
  the current Palomar `submission_contract.load_formalization_metadata` provenance checks.
- A cold `lake update` followed by `lake env lean Challenge.lean`, dependency build,
  `lake env lean Solution.lean`, and full `lake build` passed. The cold build completed 2,418 jobs.
- `Challenge.lean` has 127 lines and 6,027 bytes. It emits exactly the three deliberate theorem
  `sorry` warnings and contains no other holes. The substantive development has zero sorries.
- The copied vocabulary and the three theorem headers are textually identical to the pinned
  substantive root, apart from the deliberate Challenge proof bodies.
- Palomar's pinned Comparator commit `575674928e239f5bc452aab72d1dd7b0f1326494`, with the
  Lean-4.31.0 `lean4export` release commit `8554815c2dc6b7abe99ec1f08849c9759ba77947`, accepted all
  three declarations and their definition closure.
- Palomar's pinned NanoDa commit `68d5ca9db226849b41a6fff59d796ff19d0a8840` independently
  accepted the exported Solution. Lean's default kernel accepted it as well.
- Each selected Solution theorem uses exactly `propext`, `Classical.choice`, and `Quot.sound`.
- The Challenge imports only Lean core and four Mathlib modules. Its direct dependency listing
  contains no substantive KaltonPeck module.
- The wrapper has exactly one conventional root licence, byte-for-byte equal to the substantive
  MIT licence. Local scans found no submodules, Git LFS pointers, selected-file symlinks, or
  compiled artifacts outside `.lake`; the tracked wrapper source is far below 500 MiB.

## Local-check boundary

Comparator was run with its documented development `fake-landrun.sh`, so this record does not
claim that the local process was sandboxed. The same pinned Comparator, NanoDa, and lean4export
components did perform the declaration, axiom, and kernel checks. Palomar's hosted preliminary
check still requires a public wrapper `owner/name` and public wrapper commit; it was intentionally
not requested, and no registration action was taken.
