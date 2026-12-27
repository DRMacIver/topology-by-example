/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.LocalDensity
public import TopologyByExample.Theorems.BanachCK.VectorClassification
public import TopologyByExample.Theorems.BanachCK.Restriction

/-!
# Classifying spaces of functions vanishing at infinity

For infinite locally compact Hausdorff domains, adjoining infinity
does not change the homeomorphism type of the function space. This
includes vector-valued functions with any real Banach range.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.BanachCK.C0

open Cardinals Banach Cardinal Module

universe u v w z

open scoped ZeroAtInfty

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]
  [TopologicalSpace Y] [T2Space Y] [WeaklyLocallyCompactSpace Y]
  {E : Type w} [NormedAddCommGroup E] [NormedSpace ℝ E]

omit [WeaklyLocallyCompactSpace X] in
/-- The finite-dimensional formula on a finite domain. -/
theorem finrank_zeroAtInfty [Finite X] :
    finrank ℝ C₀(X, E) = Nat.card X * finrank ℝ E := by
  rw [← (vectorCompactEquivZeroAtInfty (K := X) E).toLinearEquiv.finrank_eq,
    finrank_continuousMap]

/-- No other finite-dimensional cases occur for nonzero spaces. -/
theorem finiteDimensional_zeroAtInfty_iff [Nonempty X] [Nontrivial E] :
    FiniteDimensional ℝ C₀(X, E) ↔ Finite X ∧ FiniteDimensional ℝ E := by
  constructor
  · intro h
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨i, _⟩ := exists_eval_section (E := E) x
    have he := FiniteDimensional.of_injective i.toLinearMap i.injective
    refine ⟨not_infinite_iff_finite.mp fun _ ↦ ?_, he⟩
    let e : C(OnePoint X, E) ≃L[ℝ] C₀(X, E) × E := onePointEquiv
    exact infiniteDimensional_continuousMap (FiniteDimensional.of_injective
      e.toLinearEquiv.toLinearMap e.injective)
  rintro ⟨hx, he⟩
  let e := (vectorCompactEquivZeroAtInfty (K := X) E).symm
  have : FiniteDimensional ℝ C(X, E) := finiteDimensional_continuousMap_iff.mpr ⟨hx, he⟩
  exact FiniteDimensional.of_injective e.toLinearEquiv.toLinearMap e.injective

/-- The value at infinity can be absorbed topologically for infinite domains. -/
theorem homeomorph_onePoint [Infinite X] [CompleteSpace E] :
    Nonempty (C₀(X, E) ≃ₜ C(OnePoint X, E)) := by
  cases subsingleton_or_nontrivial E with
  | inl h =>
    have : Subsingleton C₀(X, E) := ⟨fun f g ↦
      ZeroAtInftyContinuousMap.ext fun _ ↦ Subsingleton.elim _ _⟩
    exact ⟨⟨⟨fun _ ↦ 0, fun _ ↦ 0, fun _ ↦ Subsingleton.elim _ _,
      fun _ ↦ Subsingleton.elim _ _⟩, continuous_const, continuous_const⟩⟩
  | inr h =>
    have hi : ¬ FiniteDimensional ℝ C₀(X, E) :=
      fun h ↦ not_finite_iff_infinite.mpr (inferInstance : Infinite X)
        (finiteDimensional_zeroAtInfty_iff.mp h).1
    exact (homeomorph_iff_density_eq hi infiniteDimensional_continuousMap).mpr
      density_onePoint_eq.symm

/-- The scalar space is finite-dimensional exactly on finite domains. -/
theorem finiteDimensional_zeroAtInfty_real_iff :
    FiniteDimensional ℝ C₀(X, ℝ) ↔ Finite X := by
  cases isEmpty_or_nonempty X with
  | inr h =>
    rw [finiteDimensional_zeroAtInfty_iff, and_iff_left (inferInstance : FiniteDimensional ℝ ℝ)]
  | inl h =>
    have : Subsingleton C₀(X, ℝ) := ⟨fun f g ↦
      ZeroAtInftyContinuousMap.ext fun x ↦ isEmptyElim x⟩
    exact iff_of_true inferInstance inferInstance

/-- The full scalar classification, including finite and empty domains. -/
theorem zeroAtInfty_real_homeomorph_iff :
    Nonempty (C₀(X, ℝ) ≃ₜ C₀(Y, ℝ)) ↔
      (Finite X ∧ Finite Y ∧ Nonempty (X ≃ Y)) ∨
      (Infinite X ∧ Infinite Y ∧ lift.{v} (weight (OnePoint X)) =
        lift.{u} (weight (OnePoint Y))) := by
  rw [banach_homeomorph_iff_lift, finiteDimensional_zeroAtInfty_real_iff,
    finiteDimensional_zeroAtInfty_real_iff, not_finite_iff_infinite, not_finite_iff_infinite,
    density_zeroAtInfty_real, density_zeroAtInfty_real]
  apply or_congr_left
  apply and_congr_right
  intro hx
  apply and_congr_right
  intro hy
  rw [finrank_zeroAtInfty, finrank_zeroAtInfty, finrank_self, mul_one, mul_one]
  let := Fintype.ofFinite X
  let := Fintype.ofFinite Y
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Fintype.card_eq]

end TopologyByExample.BanachCK.C0
