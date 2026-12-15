/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.DoubleArrow
public import Mathlib.Analysis.Real.Cardinality

/-!
# Open subsets of the double arrow are uncountable

Every nonempty open subset of `TopologyByExample.DoubleArrow` contains an interval whose endpoints
have different projections to the unit interval; the projection of that interval contains an
open interval of real numbers, which is uncountable.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DoubleArrow

/-- Every nonempty open subset of the double arrow is uncountable. -/
theorem not_countable_of_isOpen {U : Set DoubleArrow} (hU : IsOpen U)
    (hne : U.Nonempty) : ¬U.Countable := by
  intro hUc
  obtain ⟨p, hp⟩ := hne
  -- An interval `(a, b)` inside `U` with `proj a < proj b`.
  obtain ⟨a, b, hab, hsub⟩ : ∃ a b : DoubleArrow, DoubleArrow.proj a < DoubleArrow.proj b ∧
      Ioo a b ⊆ U := by
    induction p using DoubleArrow.induction with
    | lower x hx =>
      obtain ⟨l, hl, hlU⟩ := exists_Ioc_subset_of_mem_nhds (hU.mem_nhds hp)
        ⟨DoubleArrow.upper 0 zero_lt_one, by simpa using hx⟩
      have hlx : DoubleArrow.proj l < x := by
        induction l using DoubleArrow.induction <;> simpa using hl
      exact ⟨l, _, by simpa using hlx, Ioo_subset_Ioc_self.trans hlU⟩
    | upper x hx =>
      obtain ⟨u, hu, huU⟩ := exists_Ico_subset_of_mem_nhds (hU.mem_nhds hp)
        ⟨DoubleArrow.lower 1 zero_lt_one, by simpa using hx⟩
      have hxu : x < DoubleArrow.proj u := by
        induction u using DoubleArrow.induction <;> simpa using hu
      exact ⟨_, u, by simpa using hxu, Ioo_subset_Ico_self.trans huU⟩
  have hT : (Ioo (DoubleArrow.proj a) (DoubleArrow.proj b)).Countable := by
    refine (hUc.image DoubleArrow.proj).mono fun y hy ↦ ?_
    obtain ⟨q, rfl⟩ := DoubleArrow.surjective_proj y
    exact ⟨q, hsub ⟨DoubleArrow.lt_of_proj_lt hy.1, DoubleArrow.lt_of_proj_lt hy.2⟩, rfl⟩
  have hR : (Ioo (DoubleArrow.proj a : ℝ) (DoubleArrow.proj b)).Countable := by
    refine (hT.image Subtype.val).mono fun r hr ↦ ?_
    have h0 : 0 ≤ r := (DoubleArrow.proj a).property.1.trans hr.1.le
    have h1 : r ≤ 1 := hr.2.le.trans (DoubleArrow.proj b).property.2
    exact ⟨⟨r, h0, h1⟩, ⟨hr.1, hr.2⟩, rfl⟩
  rw [Cardinal.Real.Ioo_countable_iff] at hR
  exact (not_le.2 (Subtype.coe_lt_coe.2 hab)) hR

end TopologyByExample.DoubleArrow
