# Kalton--Peck rank-parity obstruction

This repository is a thin Palomar wrapper around
[`adas1236/KaltonPeck`](https://github.com/adas1236/KaltonPeck) at the exact public commit
`f4d2ef05b138c20e41eb2027a9565331895f879e`. It is neither a fork nor a copy of the proof
development. `Challenge.lean` is the compact statement of record; `Solution.lean` imports the
proved declarations from that pinned dependency; and `comparator.json` selects all three results.

## Compared results

- `KaltonPeck.rankParityGeneral` says that, for a bounded operator `T` on a strong symplectic real
  Banach space, the finite rank of `T² + I` is congruent modulo two to the nullity of
  `I + T⁺T`, provided the latter operator is Fredholm.
- `KaltonPeck.rankParityZ2` specializes the obstruction to a presented real Kalton--Peck space:
  whenever `T² + I` has finite rank, that rank is even.
- `KaltonPeck.noHyperplaneComplexStructure` concludes that no hyperplane of a presented real
  Kalton--Peck space supports a bounded real-linear complex structure.

## Definition guide

A `StrongSymplecticForm` is an alternating continuous bilinear form whose induced map to the
continuous dual is a continuous linear equivalence. `IsFredholm` means finite-dimensional kernel,
closed range, and finite-dimensional quotient by the range. `HasFiniteRank` means that the
algebraic range is finite-dimensional.

`RealKaltonPeckPresentation` does not select one concrete Lean type. It equips any complete real
normed space with injective and surjective linear coordinates onto admissible Kalton--Peck pairs,
together with two-sided comparison bounds between the ambient norm and the standard quasi-norm.
A hyperplane is a closed real submodule whose quotient has finrank one. A complex structure is a
bounded real-linear endomorphism whose square is `-I`.

## Scope and fidelity

The two Kalton--Peck theorems are conditional on `RealKaltonPeckPresentation`. The wrapper records
the exact factor-two centralizer, summability, admissible-pair, and norm-comparison vocabulary used
by the substantive development. The general theorem uses the project's explicit definitions of
strong symplectic form, adjoint, Fredholmness, rank, and nullity.

These three declarations do not formalize every statement in the manuscript abstract. In
particular, this submission selects absence of complex structures on hyperplanes; it does not
select or independently check the further implication that the real Kalton--Peck space is or is
not isomorphic to its hyperplanes. This wrapper makes no novelty claim; novelty is unknown.

## Sources and proof architecture

The result statements are taken from the commit-pinned manuscript
[`paper.tex`](https://github.com/adas1236/KaltonPeck/blob/f4d2ef05b138c20e41eb2027a9565331895f879e/paper.tex),
currently titled *Preliminary Kalton--Peck (for your eyes only)* and attributed there to
V. Ferenczi and Ch. Rosendal. The source title, names, relationship, and endorsement status remain
subject to the checklist in `HUMAN_REVIEW.md`.

The mathematical background includes Kalton--Peck's 1979 construction of the twisted sequence
space, Kalton--Swanson's 1982 symplectic structure, Castillo--González--Pino's operator theory for
`Z₂`, and Li--Zhu's mod-two theory for skew-adjoint Fredholm relations. Full citations are recorded
in `formalization.yaml` and the pinned manuscript.

In the imported proof, `rankParityGeneral` combines a finite-rank polynomial-kernel package, an
auxiliary alternating Fredholm form, finite-codimensional parity, and evenness of a restricted
radical. `rankParityZ2` transports the Kalton--Swanson form, obtains the needed graph/Fredholm
kernel result, applies the general theorem, and cancels an even nullity. The last theorem extends a
hypothetical hyperplane complex structure to an ambient operator for which `T² + I` has rank one,
contradicting `rankParityZ2`.

## Production and review

The manuscript discloses GPT-5.5 Pro assistance for exploration and literature discovery. The
substantive repository records agent-assisted Lean development and separate read-only agent
review of statement fidelity, dependency structure, source use, builds, sorries, and axioms. The
provisional registry status is therefore `agent-reviewed`; no human-expert peer review is claimed.
Exact AI roles and any additional human review must be confirmed in `HUMAN_REVIEW.md`.

## Build

The project uses Lean 4.31.0 and a full commit pin for every Git dependency. From the repository
root, run:

```bash
lake update
lake env lean Challenge.lean
lake build
lake env lean Solution.lean
```

The Challenge is expected to emit exactly three deliberate `sorry` warnings. The Solution and
substantive dependency must contain no unresolved proof holes. Palomar's verifier separately
runs Comparator with a protected configuration and requires both Lean-kernel and NanoDa checks.

## Licence

The wrapper is licensed under the MIT License; see `LICENSE`.
