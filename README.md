# Kalton--Peck rank-parity obstruction

This repository is a Palomar wrapper around
[`adas1236/KaltonPeck`](https://github.com/adas1236/KaltonPeck) at the exact public commit
`752dec47b173d05df3eeb579c1cd392335b87b60`.

## General overview

This project formalizes results about the real Kalton--Peck space `Z_2` and (strong) symplectic Banach spaces.
It develops the functional-analytic and symplectic machinery needed to prove a
rank-parity theorem for finite-rank perturbations of operators on `Z_2`.  The
main result specializes this parity theorem to show that the rank of `T^2 + 1`
is even whenever it is finite.  As a consequence, a hyperplane of `Z_2` cannot
carry a complex structure.

The top-level theorem statements are in `KaltonPeck.lean`:

- `rankParityGeneral` proves the abstract symplectic Fredholm rank-parity result.
- `rankParityZ2` applies it to `Z_2`.
- `noHyperplaneComplexStructure` derives the hyperplane obstruction.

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



