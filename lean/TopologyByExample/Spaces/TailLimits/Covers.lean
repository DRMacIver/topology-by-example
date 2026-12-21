/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TailLimits
public import TopologyByExample.Theorems.Refinements
import Mathlib.Analysis.Real.Cardinality

/-!
# Refinements for the upper chain with many limits

By shortening all tails simultaneously we obtain a sequence of refinements
eventually of order one at each point. A single point-countable refinement
cannot in general separate all the limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TailLimits

open Space

/-- At stage `n` retain the open chain and start every limit's tail at or after `n`. -/
theorem subparacompact : SubparacompactSpace Space := by
  constructor
  intro U hu hc
  obtain ⟨W, hw, hzero⟩ := Refinements.member hc (step 0)
  choose A ha ht using fun r ↦ Refinements.member hc (tip r)
  choose f hf using fun r ↦ (hu _ (ha r)).2 r (ht r)
  let B (n : ℕ) (r : ℝ) := basic r (max n (f r))
  let V (n : ℕ) := insert (tail 0) (range (B n))
  refine ⟨V, fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (rfl | ⟨r, rfl⟩)
    · exact tail_open 0
    · exact basic_open _ _
  · apply eq_univ_of_forall
    rintro (k | r)
    · exact ⟨tail 0, .inl rfl, step_mem.mpr (Nat.zero_le k)⟩
    · exact ⟨B n r, .inr (mem_range_self r), .inl rfl⟩
  · rintro _ (rfl | ⟨r, rfl⟩)
    · exact ⟨W, hw, (hu W hw).1 0 hzero⟩
    · exact ⟨A r, ha r, insert_subset (ht r) ((tail_anti (le_max_right _ _)).trans (hf r))⟩
  · rintro (k | r)
    · refine ⟨k + 1, (subsingleton_singleton (a := tail 0)).anti ?_⟩
      rintro _ ⟨(rfl | ⟨s, rfl⟩), hm⟩
      · exact rfl
      · simp [B, basic] at hm
    · refine ⟨0, (subsingleton_singleton (a := B 0 r)).anti ?_⟩
      rintro _ ⟨(rfl | ⟨s, rfl⟩), hm⟩
      · exact (tip_notMem hm).elim
      · obtain rfl : r = s := by simpa [B, basic] using hm
        exact rfl

/-- The same refinements attain finite order at each point. -/
theorem submetacompact : SubmetacompactSpace Space := by
  have := subparacompact
  exact submeta_of_subpara

/-- The cover by one set per limit admits no point-countable open refinement. -/
theorem not_metaLindelof : ¬MetaLindelofSpace Space := by
  intro h
  let U := fun r ↦ basic r 0
  have hc : ⋃₀ range U = univ := by
    rw [sUnion_range]
    apply eq_univ_of_forall
    rintro (k | r)
    · exact mem_iUnion.mpr ⟨0, .inr (step_mem.mpr (Nat.zero_le k))⟩
    · exact mem_iUnion.mpr ⟨r, .inl rfl⟩
  obtain ⟨V, hv, hn⟩ := h.refineCover (range U) (forall_mem_range.mpr fun r ↦ basic_open r 0) hc
  choose A ha ht using fun r ↦ Refinements.member (hv 0).cover (tip r)
  have hi : Function.Injective A := by
    intro r s he
    obtain ⟨_, ⟨t, rfl⟩, hs⟩ := (hv 0).refines _ (ha s)
    have hr : r = t := by simpa [U, basic] using hs (he ▸ ht r : tip r ∈ A s)
    have hs' : s = t := by simpa [U, basic] using hs (ht s)
    exact hr.trans hs'.symm
  apply Cardinal.not_countable_real
  refine ((countable_iUnion fun n ↦ hn (step n)).preimage hi).mono ?_
  intro r _
  obtain ⟨n, hsub⟩ := ((hv 0).isOpen _ (ha r)).2 r (ht r)
  exact mem_iUnion.mpr ⟨n, ha r, hsub (step_mem.mpr le_rfl)⟩

end TopologyByExample.TailLimits
