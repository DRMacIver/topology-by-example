/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteTreeCompact
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Two steps of sequential closure in the tree of cofinite blocks

Convergence along a block detects openness. All grandchildren together
accumulate at the root, but every convergent sequence has a range with
only finitely many parents.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteTree

private theorem converge {x y : Space} {b : Bool} (h : y ∈ block x b) :
    Tendsto (child x b) atTop (𝓝 y) :=
  tendsto_nhds.mpr fun _ ho hu ↦ ho x b ⟨y, h, hu⟩

/-- A sequence of siblings converges both to the parent and to each sibling. -/
theorem not_unique : ¬ UniqueSequentialLimitsSpace Space := by
  intro h
  let root : Space := []
  have he := h.eq_of_tendsto (converge (self_mem_block root true))
    (converge (child_mem_block root true 0))
  simp [root, child] at he

instance : SequentialSpace Space where
  isClosed_of_seq s hs := by
    refine isOpen_compl_iff.mp ?_
    rintro x b ⟨y, hy, hys⟩
    by_contra h
    have hf : ∃ᶠ n in atTop, child x b n ∈ s := h
    obtain ⟨a, ha, hm⟩ := subseq_forall_of_frequently (x := id)
      (p := fun n ↦ child x b n ∈ s) tendsto_id hf
    exact hys (hs hm ((converge hy).comp ha))

private def origin : Space := []

private def grandchildren : Set Space :=
  {z | ∃ n m, z = child (child origin true n) true m}

private theorem root_mem : origin ∈ closure grandchildren := by
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨n, hn⟩ := (ho origin true ⟨_, self_mem_block _ _, hu⟩).exists
  obtain ⟨m, hm⟩ := (ho (child origin true n) true ⟨_, self_mem_block _ _, hn⟩).exists
  exact ⟨_, hm, n, m, rfl⟩

private theorem avoid_parents {S : Set Space} (hs : S.Finite) :
    IsOpen {z | z ∉ S ∧ parent z ∉ S} := by
  rintro x b ⟨y, hy, h₁, h₂⟩
  have hx : x ∉ S := by
    rcases hy with rfl | ⟨n, rfl⟩
    · exact h₁
    exact h₂
  have ht : ∀ᶠ n in atTop, ∀ z ∈ S, child x b n ≠ z :=
    (eventually_all_finite hs).mpr fun z _ ↦ eventually_ne _ _ z
  exact ht.mono fun n hn ↦ ⟨fun h ↦ hn _ h rfl, hx⟩

/-- No sequence of grandchildren converges to the root. -/
theorem not_frechet : ¬ FrechetUrysohnSpace Space := by
  intro _
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp root_mem
  have hs : (parent '' range u).Finite :=
    (finite_parents ht.isCompact_insert_range).subset (image_mono (subset_insert _ _))
  have hn : origin ∉ parent '' range u := by
    rintro ⟨_, ⟨n, rfl⟩, he⟩
    obtain ⟨i, j, hij⟩ := hu n
    rw [hij] at he
    cases he
  obtain ⟨n, _, h⟩ := (ht.eventually ((avoid_parents hs).eventually_mem
    (show origin ∈ {z | z ∉ parent '' range u ∧ parent z ∉ parent '' range u}
      from ⟨hn, hn⟩))).exists
  exact h (mem_image_of_mem _ (mem_range_self n))

end TopologyByExample.CofiniteTree
