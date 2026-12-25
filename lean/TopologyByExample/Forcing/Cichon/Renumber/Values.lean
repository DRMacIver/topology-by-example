/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Renumber.Interval
public import TopologyByExample.Forcing.Cichon.Reflection.Patterns

/-!
# Erasing exactly the gaps in one interval

An adjacent strict inequality survives if its left endpoint is below
the interval or its right endpoint is above it. All equalities persist.
If at least one strict gap is erased, every resulting extension is proper.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet Cichon Thinning

/-- Retain comparisons above θ. Below it apply the cutoff at κ. -/
def intervalGaps (κ θ : ZFSet.{u}) (v : Fin 10 → ZFSet.{u}) (e : Pattern 4) : Pattern 4 := by
  classical
  exact fun i => if θ ∈ v i.succ then e i else surviving κ v e i

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {κ θ K : ZFSet.{u}}
variable {v : Fin 10 → ZFSet.{u}} {e : Pattern 4}

namespace IntervalCollapse

theorem smaller (h : IntervalCollapse M Q κ θ) (ho : K.IsOrdinal) :
    intervalValue κ θ K ⊆ K := by
  by_cases he : θ ∈ K
  · rw [interval_of_above he]
  rw [interval_of_not_above he]
  exact fun _ hx => ((mem_cutoff h.cardinal.1 ho).mp hx).2

theorem ground (h : IntervalCollapse M Q κ θ) (hk : K ∈ M.carrier ∧ IsCardinalIn M.carrier K) :
    intervalValue κ θ K ∈ M.carrier ∧ IsCardinalIn M.carrier (intervalValue κ θ K) := by
  by_cases he : θ ∈ K
  · rwa [interval_of_above he]
  rw [interval_of_not_above he]
  by_cases hl : K ∈ κ
  · rwa [cutoff_of_mem hl]
  rw [cutoff_of_notMem hl]
  exact ⟨h.mem, h.cardinal⟩

theorem gaps (h : IntervalCollapse M Q κ θ) (ho : ExactIn M.carrier v) (hg : Gaps v e) :
    Gaps (intervalValue κ θ ∘ v) (intervalGaps κ θ v e) := by
  intro i
  simp only [Function.comp_apply]
  by_cases hi : θ ∈ v i.succ
  · have he : intervalGaps κ θ v e i = e i := ite_eq_left hi
    rw [he, interval_of_above hi]
    specialize hg i
    split at hg
    · rename_i he
      rw [ite_eq_left he]
      have hs := h.smaller (entry_cardinal ho i.castSucc).2.1
      exact (h.ground (entry_cardinal ho i.castSucc)).2.1.mem_of_subset_of_mem
        (entry_cardinal ho _).2.1 hs hg
    · rename_i he
      rw [ite_eq_right he, hg, interval_of_above hi]
  have hj : θ ∉ v i.castSucc :=
    fun ht => hi (entry_mono ho hg (Fin.castSucc_le_succ i) ht)
  have he : intervalGaps κ θ v e i = surviving κ v e i := ite_eq_right hi
  rw [he, interval_of_not_above hi, interval_of_not_above hj]
  exact cutoff_gaps ho hg h.cardinal.1 i

theorem values (h : IntervalCollapse M Q κ θ) (ho : ExactIn M.carrier v) (hg : Gaps v e)
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) :
    ExactIn (M.extend Q hG).carrier (intervalValue κ θ ∘ v) := by
  apply (h.reals hG).map_values ho
  · rw [Function.comp_apply, ho.one, (h.short _ hG).aleph1 h.uncountable]
    by_cases he : θ ∈ aleph1In M.carrier
    · rw [interval_of_above he]
    rw [interval_of_not_above he]
    exact cutoff_of_subset h.cardinal.1 isOrdinal_aleph1In
      (successor_subset TransitiveModel.omega_mem h.cardinal h.uncountable)
  · intro i
    have hi := entry_uncountable ho hg i
    rw [Function.comp_apply]
    by_cases he : θ ∈ v i
    · rwa [interval_of_above he]
    rw [interval_of_not_above he]
    exact (mem_cutoff h.cardinal.1 (entry_cardinal ho i).2.1).mpr ⟨h.uncountable, hi⟩
  · intro _ _ _ he hm
    exact h.minimum hG he hm

/-- The old poset forces both the capped values and their precise diagram sentence
whenever the calculation changes a gap. -/
theorem step (h : IntervalCollapse M Q κ θ) (ht : HasTables M.carrier)
    (ho : ExactIn M.carrier v) (hg : Gaps v e) (hne : intervalGaps κ θ v e ≠ e) :
    DiagramStep M Q (intervalValue κ θ ∘ v) (intervalGaps κ θ v e) := by
  refine ⟨ht, fun i => h.ground (entry_cardinal ho i), h.gaps ho hg, fun _ hG => ?_⟩
  have he := h.values ho hg hG
  have hs := (h.short _ hG).subset
  refine ⟨⟨hs, fun hn => ?_⟩, he⟩
  have hp : PatternIn (M.extend Q hG).carrier (intervalGaps κ θ v e) := ⟨_, he, h.gaps ho hg⟩
  have hm : M = M.extend Q hG := CTM.eq_of_carrier_eq (hs.antisymm hn)
  have hx : PatternIn M.carrier (intervalGaps κ θ v e) := hm.symm ▸ hp
  exact hne (hx.unique ⟨v, ho, hg⟩)

end IntervalCollapse

end TopologyByExample.Forcing.Reflection
