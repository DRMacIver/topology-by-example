/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchTraces
public import TopologyByExample.Spaces.RankedPStages

/-!
# Closing the alphabet under tests on finite nodes

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

variable {I : Type}

/-- Every countable test at a retained node is entirely over the same
countable alphabet. -/
theorem calibrate (K : Node I → Set (Node I)) (hk : ∀ t, (K t).Countable) :
    ∃ S : Set I, S.Countable ∧ ∀ t ∈ over S, K t ⊆ over S := by
  let f (S : Set I) := ⋃ t ∈ over S, ⋃ u ∈ K t, range u.2
  have hf (S : Set I) (hs : S.Countable) : (f S).Countable :=
    (over_countable hs).biUnion fun t _ ↦ (hk t).biUnion fun u _ ↦ countable_range _
  have hcount (n : ℕ) : (stage f n).Countable := by
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      rw [stage_eq]
      have h : (before f n).Countable := countable_iUnion fun j : Iio n ↦ ih _ j.property
      exact h.union (hf _ h)
  refine ⟨⋃ n : ℕ, stage f n, countable_iUnion hcount, fun t ht ↦ ?_⟩
  have hsub : range t.2 ⊆ ⋃ n : ℕ, stage f n := by
    rintro _ ⟨j, rfl⟩
    exact ht j
  obtain ⟨n, hn⟩ := stage_capture hsub (by
    intro g
    have h : (range t.2).Finite := finite_range _
    have := h.to_subtype
    obtain ⟨m, hm⟩ := (finite_range g).bddAbove
    exact ⟨m + 1, fun i ↦ Nat.lt_succ_of_le (hm (mem_range_self i))⟩)
  have ht' : t ∈ over (before f n) := fun j ↦ hn (mem_range_self j)
  intro u hu j
  apply mem_iUnion.mpr
  refine ⟨n, ?_⟩
  rw [stage_eq]
  exact Or.inr (mem_biUnion ht' (mem_biUnion hu (mem_range_self j)))

end TopologyByExample.ThinBranch
