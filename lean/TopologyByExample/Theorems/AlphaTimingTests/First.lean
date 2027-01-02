/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTimingTests.Subunions

/-!
# Exact ideal timing at a point of the first gap

With dual q as cofinite ideal and both other ideals full, optimal
selection fails precisely for the maximal ideals corresponding to
free Rudin–Keisler images of q.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal
open scoped Cardinal

namespace TopologyByExample.Alpha.Timing.Ultra

open CardinalCharacteristics SetTheory Triple Choice

variable {p q : Ultrafilter ℕ} {J : Set (Set ℕ)} {X : Type*} [TopologicalSpace X] {x : X}

/-- Read every ideal timing rule for tails from a single maximal ideal. -/
theorem first_tails (ho : Optimal x (dual q) univ univ) (hj : Law J) :
    StaticTails x (· ∉ J) ↔ ¬ ∃ p, J = dual p ∧ RK p q := by
  rw [ho.tails_iff, ← subunions_iff hj]
  exact ⟨fun h ↦ (h.resolve_left fun ⟨_, hn, hf⟩ ↦ hn (hj.finite hf)).2,
    fun h ↦ .inr ⟨rfl, h⟩⟩

/-- At this point the failed ultrafilter tests are exactly the free
images of q. -/
theorem first_mem (ho : Optimal x (dual q) univ univ) (hp : IsFreeUltrafilter p) :
    StaticTails x (· ∈ p) ↔ ¬ RK p q := by
  rw [← positive p, first_tails ho (law hp)]
  exact not_congr ⟨fun ⟨_, he, h⟩ ↦ (dual_injective he).symm ▸ h, fun h ↦ ⟨p, rfl, h⟩⟩

/-- Under maximal pseudointersection number every free ultrafilter
specifies an exact family of failed timing rules in the first gap. -/
theorem first_model (h : pseudoIntersectionNumber = 𝔠) (hq : IsFreeUltrafilter q) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Model y ∧ Space .half Y ∧
      ¬ Space .one Y ∧ Optimal y (dual q) univ univ := by
  have hc : Nested (dual q) univ univ :=
    ⟨weak hq, full, full, subset_univ _, Subset.rfl⟩
  obtain ⟨Y, t, y, hm, ho⟩ := tall_model h hc fun A ha ↦ ⟨A, Subset.rfl, ha, mem_univ _⟩
  have he (k) := (space_iff_at hm.isolated k).trans (ho.selects_iff k)
  refine ⟨Y, t, y, hm, (he .half).mpr ⟨rfl, subunions_infinite q⟩, ?_, ho⟩
  intro h₁
  have hu : dual q = univ := (he .one).mp h₁
  exact (law hq).proper (hu.symm ▸ mem_univ _)

end TopologyByExample.Alpha.Timing.Ultra
