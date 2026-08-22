# Kalton--Peck rank-parity obstruction

This repository is a Palomar wrapper around
[`adas1236/KaltonPeck`](https://github.com/adas1236/KaltonPeck) at the exact public commit
`752dec47b173d05df3eeb579c1cd392335b87b60`. `Challenge.lean` is the compact statement of record;
`Solution.lean` contains the exact project-level definitions, theorem statements, and proof bodies;
the supporting development remains in the pinned dependency; and `comparator.json` selects all
three results.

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

The result statements are Theorem 5.1, the introductory rank-parity obstruction obtained from
Theorem 5.1 and Proposition 6.3, and Corollary 7.1 of
[*Kalton-Peck space is not isomorphic to its hyperplanes*](https://arxiv.org/abs/2608.02126), by
Avik Das, Valentin Ferenczi, and Christian Rosendal.

The mathematical background includes Kalton--Peck's 1979 construction of the twisted sequence
space, Kalton--Swanson's 1982 symplectic structure, Castillo--González--Pino's operator theory for
`Z₂`, and Li--Zhu's mod-two theory for skew-adjoint Fredholm relations. The paper supplies the full
bibliographic context.

In the proof, `rankParityGeneral` combines a finite-rank polynomial-kernel package, an
auxiliary alternating Fredholm form, finite-codimensional parity, and evenness of a restricted
radical. `rankParityZ2` transports the Kalton--Swanson form, obtains the needed graph/Fredholm
kernel result, applies the general theorem, and cancels an even nullity. The last theorem extends a
hypothetical hyperplane complex structure to an ambient operator for which `T² + I` has rank one,
contradicting `rankParityZ2`.

## Production and review

GPT-5.5 Pro was used in the initial proofs, and Codex with GPT-5.6 Sol was used in the Lean
formalization. Avik Das has verified that the Lean statements faithfully match the paper. OpenAI
Codex agents separately reviewed statement fidelity, dependency structure, source use, builds,
sorries, and axioms. The registry status is `author-verified`; no human-expert peer review of the
internal Lean proofs is claimed.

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
