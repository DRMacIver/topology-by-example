/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.General.Classification
public import TopologyByExample.Theorems.Banach.Sequence.Density
public import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# The Hilbert model of a Fréchet space

The index of a Hilbert model can be any set of cardinality equal
to the density character. The same set works for every ℓᵖ model
of finite exponent. For a Banach space one can preserve norms and
positive scalar multiplication.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals Frechet

universe u v w z

open Cardinal
open scoped lp ENNReal

variable {I : Type u} {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- The density character of a real scalar sum over a nonempty set. -/
theorem density_real_lp (I : Type u) [Nonempty I] (hp : p ≠ ∞) :
    density ℓ^p(I, ℝ) = card I := by
  rw [density_lp I ℝ hp, lift_uzero, density_eq_aleph0_iff.mpr
    (inferInstance : SeparableSpace ℝ), lift_aleph0, max_comm]
  rfl

theorem density_hilbert (I : Type u) [Infinite I] : density ℓ²(I, ℝ) = #I :=
  (density_real_lp I (by norm_num : (2 : ℝ≥0∞) ≠ ∞)).trans (card_eq_mk I)

variable {X : Type u} [AddCommGroup X] [Module ℝ X] [TopologicalSpace X]
  [IsTopologicalAddGroup X] [ContinuousSMul ℝ X] [LocallyConvexSpace ℝ X]
  [IsCompletelyMetrizableSpace X]

/-- All infinite-dimensional Fréchet spaces have scalar ℓᵖ models on
any index set of the correct size. -/
theorem frechet_homeomorph_lp (hx : ¬ FiniteDimensional ℝ X)
    (hp : p ≠ ∞) (h : #I = density X) :
    Nonempty (X ≃ₜ ℓ^p(I, ℝ)) := by
  have : Infinite I := aleph0_le_mk_iff.mp (h.symm ▸ aleph0_le_density X)
  apply (frechet_homeomorph_iff_density_eq hx infiniteDimensional_lp).mpr
  rw [density_real_lp I hp, card_eq_mk, h]

/-- The Hilbert model theorem for Fréchet spaces of arbitrary density. -/
theorem frechet_homeomorph_hilbert (hx : ¬ FiniteDimensional ℝ X) :
    Nonempty (X ≃ₜ ℓ²((density X).out, ℝ)) :=
  frechet_homeomorph_lp hx (by norm_num) (mk_out _)

/-- The Hilbert model of an infinite-dimensional Banach space may
be prescribed on all positive rays by a homeomorphism of spheres. -/
theorem homogeneous_hilbert_model {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] (hi : ¬ FiniteDimensional ℝ E) :
    ∃ e : E ≃ₜ ℓ²((density E).out, ℝ), (∀ x, ‖e x‖ = ‖x‖) ∧
      ∀ r : ℝ, 0 ≤ r → ∀ x, e (r • x) = r • e x := by
  have : Infinite (density E).out := aleph0_le_mk_iff.mp
    ((aleph0_le_density E).trans_eq (mk_out _).symm)
  exact homogeneous_of_density_eq hi infiniteDimensional_lp
    ((density_hilbert _).trans (mk_out _)).symm

end TopologyByExample.Banach
