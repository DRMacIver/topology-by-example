/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.BanachStoneDiscrete
public import Mathlib.Analysis.Normed.Lp.LpEquiv

/-!
# Isometries of real ℓ∞ spaces

A linear isometry onto a real ℓ∞ space is a signed permutation.
An arbitrary metric isometry onto the space is a signed permutation
followed by a translation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open scoped ENNReal lp

namespace TopologyByExample.BanachCK

variable {I J : Type*}

/-- The coordinate formula for arbitrary real ℓ∞ spaces. -/
theorem exists_signed_permutation_lInfty (T : ℓ^∞(I, ℝ) ≃ₗᵢ[ℝ] ℓ^∞(J, ℝ)) :
    ∃ (e : J ≃ I) (a : J → ℝ), (∀ j, ‖a j‖ = 1) ∧ ∀ f j, T f j = a j * f (e j) := by
  let : TopologicalSpace I := ⊥
  let : TopologicalSpace J := ⊥
  have := discreteTopology_bot I
  have := discreteTopology_bot J
  let i := lpBCFₗᵢ (α := I) ℝ ℝ
  let j := lpBCFₗᵢ (α := J) ℝ ℝ
  let U := (i.symm.trans T).trans j
  obtain ⟨e, ha, he⟩ := exists_signed_permutation_bounded U
  exact ⟨e, U 1, ha, fun f k ↦ he (i f) k⟩

/-- The metric formula includes an arbitrary translation. -/
theorem exists_signed_permutation_lInfty_metric (T : ℓ^∞(I, ℝ) ≃ᵢ ℓ^∞(J, ℝ)) :
    ∃ (e : J ≃ I) (a : J → ℝ), (∀ j, ‖a j‖ = 1) ∧
      ∀ f j, T f j = a j * f (e j) + T 0 j := by
  obtain ⟨e, a, ha, he⟩ := exists_signed_permutation_lInfty T.toRealLinearIsometryEquiv
  simp_rw [IsometryEquiv.toRealLinearIsometryEquiv_apply] at he
  exact ⟨e, a, ha, fun f j ↦ sub_eq_iff_eq_add.mp (he f j)⟩

/-- The metric isometry type of real ℓ∞ determines the cardinality of its index set. -/
theorem nonempty_isometryEquiv_lInfty_iff_equiv :
    Nonempty (ℓ^∞(I, ℝ) ≃ᵢ ℓ^∞(J, ℝ)) ↔ Nonempty (I ≃ J) := by
  let : TopologicalSpace I := ⊥
  let : TopologicalSpace J := ⊥
  have := discreteTopology_bot I
  have := discreteTopology_bot J
  let i := (lpBCFₗᵢ (α := I) ℝ ℝ).toIsometryEquiv
  let j := (lpBCFₗᵢ (α := J) ℝ ℝ).toIsometryEquiv
  rw [← nonempty_isometryEquiv_bounded_iff_equiv]
  exact ⟨fun ⟨T⟩ ↦ ⟨(i.symm.trans T).trans j⟩, fun ⟨T⟩ ↦ ⟨(i.trans T).trans j.symm⟩⟩

end TopologyByExample.BanachCK
