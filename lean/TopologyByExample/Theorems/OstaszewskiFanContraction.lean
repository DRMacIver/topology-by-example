/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OstaszewskiFan

/-!
# Contracting the compact fan

Height is not continuous at the apex when the base is noncompact.
Instead truncate heights on the product that maps onto the fan.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OstaszewskiFan

open OnePoint
open scoped unitInterval

variable {X : Type*}

/-- At time `r`, truncate every ray at height `1 - r`. -/
noncomputable def shrink (r : I) (z : OnePoint (X × Height)) : Fan X :=
  match z with
  | ∞ => ∞
  | OnePoint.some p => fold (↑p.1, min (σ r) (full p.2))

theorem shrink_fold (r : I) (x : OnePoint X) (t : I) :
    shrink r (fold (x, t)) = fold (x, min (σ r) t) := by
  cases x with
  | infty => simp [shrink]
  | coe x =>
    rcases cases_time t with rfl | ⟨s, rfl⟩
    · rw [min_eq_right unitInterval.nonneg', fold_zero]
      rfl
    · rw [fold_full]
      rfl

variable [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]

theorem continuous_shrink : Continuous (uncurry (shrink (X := X))) := by
  let q : I × (OnePoint X × I) → I × Fan X := Prod.map id fold
  have hq : IsQuotientMap q := by
    have h : Continuous q := continuous_fst.prodMk (continuous_fold.comp continuous_snd)
    exact h.isClosedMap.isQuotientMap h (Surjective.prodMap surjective_id fold_surjective)
  rw [hq.continuous_iff]
  have he : uncurry shrink ∘ q =
      fun z ↦ fold (z.2.1, min (σ z.1) z.2.2) := by
    ext1 z
    exact shrink_fold _ _ _
  rw [he]
  exact continuous_fold.comp ((continuous_fst.comp continuous_snd).prodMk
    ((unitInterval.continuous_symm.comp continuous_fst).min (continuous_snd.comp continuous_snd)))

/-- The one-point compactification of the half-open cylinder admits a
contraction fixing its apex. -/
theorem pointed :
    (ContinuousMap.id (Fan X)).HomotopicRel (ContinuousMap.const _ ∞) {∞} := by
  refine ⟨⟨⟨⟨uncurry shrink, continuous_shrink⟩, ?_, ?_⟩, ?_⟩⟩
  · intro z
    obtain ⟨⟨x, t⟩, rfl⟩ := fold_surjective z
    exact (shrink_fold 0 x t).trans (by
      rw [unitInterval.symm_zero, min_eq_right unitInterval.le_one']
      rfl)
  · intro z
    obtain ⟨⟨x, t⟩, rfl⟩ := fold_surjective z
    exact (shrink_fold 1 x t).trans (by
      rw [unitInterval.symm_one, min_eq_left unitInterval.nonneg', fold_zero]
      rfl)
  · intro t z hz
    rw [mem_singleton_iff.mp hz]
    rfl

theorem contractible : ContractibleSpace (Fan X) := by
  obtain ⟨h⟩ := pointed (X := X)
  exact (contractible_iff_id_nullhomotopic _).mpr ⟨∞, ⟨h.toHomotopy⟩⟩

end TopologyByExample.OstaszewskiFan
