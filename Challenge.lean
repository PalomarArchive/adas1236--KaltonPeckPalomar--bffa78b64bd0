/-
Copyright (c) 2026 Avik Das. All rights reserved.
Released under MIT license as described in the file LICENSE.
Authors: Avik Das
-/
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.Normed.Operator.NormedSpace
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.InnerProductSpace.Dual

/-!
# Kalton--Peck rank-parity challenge

This small statement module records a general rank-parity theorem for operators on strong
symplectic real Banach spaces, its specialization to the real Kalton--Peck space, and the resulting
obstruction to complex structures on hyperplanes. The definitions and theorem signatures agree
with the substantive formalization pinned by this repository.
-/

namespace KaltonPeck

noncomputable section

/-- A strong continuous alternating form on a real normed space. -/
structure StrongSymplecticForm (X : Type*) [NormedAddCommGroup X] [NormedSpace ℝ X] where
  /-- The continuous linear equivalence induced by the strong symplectic form. -/
  toDual : X ≃L[ℝ] StrongDual ℝ X
  alternating : ∀ x, toDual x x = 0

/-- The transpose of a bounded linear map between real normed spaces. -/
def transpose {X Y : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y] (T : X →L[ℝ] Y) :
    StrongDual ℝ Y →L[ℝ] StrongDual ℝ X :=
  (ContinuousLinearMap.flip (ContinuousLinearMap.compL ℝ X Y ℝ)) T

/-- The adjoint of a bounded operator with respect to a strong symplectic form. -/
def StrongSymplecticForm.adjoint {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    (ω : StrongSymplecticForm X) (T : X →L[ℝ] X) : X →L[ℝ] X :=
  ω.toDual.symm.toContinuousLinearMap.comp
    ((transpose T).comp ω.toDual.toContinuousLinearMap)

/-- A bounded linear map is Fredholm when it has finite-dimensional kernel, closed range,
and finite-dimensional cokernel. -/
def IsFredholm {X Y : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y] (T : X →L[ℝ] Y) : Prop :=
  FiniteDimensional ℝ T.toLinearMap.ker ∧
    IsClosed (T.toLinearMap.range : Set Y) ∧
      FiniteDimensional ℝ (Y ⧸ T.toLinearMap.range)

/-- A bounded linear map has finite rank when its algebraic range is finite-dimensional. -/
def HasFiniteRank {X Y : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y] (T : X →L[ℝ] Y) : Prop :=
  FiniteDimensional ℝ T.toLinearMap.range

/-- The rank of a bounded linear map, used when its range is finite-dimensional. -/
def operatorRank {X Y : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y] (T : X →L[ℝ] Y) : ℕ :=
  Module.finrank ℝ T.toLinearMap.range

/-- The dimension of the kernel of a bounded linear map, used when the kernel is
finite-dimensional. -/
def nullity {X Y : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y] (T : X →L[ℝ] Y) : ℕ :=
  Module.finrank ℝ T.toLinearMap.ker

/-- A complex structure on a real normed space is a bounded operator squaring to `-I`. -/
def IsComplexStructure {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    (J : X →L[ℝ] X) : Prop :=
  J ^ 2 = -1

/-- A closed codimension-one linear subspace. -/
def IsHyperplane {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    (H : Submodule ℝ X) : Prop :=
  IsClosed (H : Set X) ∧ Module.finrank ℝ (X ⧸ H) = 1

/-- A real sequence is square-summable. -/
def IsSquareSummable (x : ℕ → ℝ) : Prop :=
  Summable fun n ↦ x n ^ 2

/-- The usual `ℓ₂` norm, defined on all real sequences and used on square-summable ones. -/
def l2Norm (x : ℕ → ℝ) : ℝ :=
  Real.sqrt (∑' n, x n ^ 2)

/-- The Kalton--Peck centralizer, with Lean's `Real.log 0 = 0` supplying the zero convention. -/
def centralizer (x : ℕ → ℝ) (n : ℕ) : ℝ :=
  2 * x n * Real.log (|x n| / l2Norm x)

/-- The admissible coordinate pairs in the usual real Kalton--Peck presentation. -/
def IsAdmissiblePair (p : (ℕ → ℝ) × (ℕ → ℝ)) : Prop :=
  IsSquareSummable p.2 ∧ IsSquareSummable (p.1 - centralizer p.2)

/-- The standard quasi-norm used to present the real Kalton--Peck space. -/
def kaltonPeckQuasiNorm (p : (ℕ → ℝ) × (ℕ → ℝ)) : ℝ :=
  l2Norm (p.1 - centralizer p.2) + l2Norm p.2

/-- A real Banach space carrying the standard Kalton--Peck coordinate presentation. -/
structure RealKaltonPeckPresentation (X : Type*) [NormedAddCommGroup X]
    [NormedSpace ℝ X] where
  /-- Linear coordinates identifying the space with the admissible Kalton--Peck pairs. -/
  coordinates : X →ₗ[ℝ] (ℕ → ℝ) × (ℕ → ℝ)
  coordinates_injective : Function.Injective coordinates
  coordinates_mem : ∀ z, IsAdmissiblePair (coordinates z)
  coordinates_surjective : ∀ p, IsAdmissiblePair p → ∃ z, coordinates z = p
  norm_equivalent : ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ z,
    c * kaltonPeckQuasiNorm (coordinates z) ≤ ‖z‖ ∧
      ‖z‖ ≤ C * kaltonPeckQuasiNorm (coordinates z)

/-- For a real symplectic Banach space (X, ω) and T ∈ L(X), if rank(T^2 + I) is finite
and I + T^+ T is Fredholm, then rank(T^2 + I) = dim ker (I + T^+ T) (mod 2). -/
theorem rankParityGeneral {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [CompleteSpace X] (ω : StrongSymplecticForm X) (T : X →L[ℝ] X)
    (hFredholm : IsFredholm (1 + ω.adjoint T * T))
    (hFiniteRank : HasFiniteRank (T ^ 2 + 1)) :
    Nat.ModEq 2 (operatorRank (T ^ 2 + 1)) (nullity (1 + ω.adjoint T * T)) := by
  sorry

/-- For T ∈ L(Z_2), if rank(T^2 + I) is finite, then rank(T^2 + I) is even. -/
theorem rankParityZ2 {Z₂ : Type*} [NormedAddCommGroup Z₂] [NormedSpace ℝ Z₂]
    [CompleteSpace Z₂] (_hZ₂ : RealKaltonPeckPresentation Z₂) (T : Z₂ →L[ℝ] Z₂)
    (hFiniteRank : HasFiniteRank (T ^ 2 + 1)) : Even (operatorRank (T ^ 2 + 1)) := by
  sorry

/-- No hyperplane of Z_2 has a complex structure. -/
theorem noHyperplaneComplexStructure {Z₂ : Type*} [NormedAddCommGroup Z₂]
    [NormedSpace ℝ Z₂] [CompleteSpace Z₂] (_hZ₂ : RealKaltonPeckPresentation Z₂) :
    ∀ H : Submodule ℝ Z₂, IsHyperplane H → ¬∃ J : H →L[ℝ] H, IsComplexStructure J := by
  sorry

end

end KaltonPeck
