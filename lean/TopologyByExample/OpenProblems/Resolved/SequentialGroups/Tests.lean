/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Avoid
public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Index
import Mathlib.Data.Nat.Pairing

/-!
# Index tests for nowhere density in a subgroup

Approach each point in the interior of the closure by a sequence
eventually avoiding the closure of each cover member. This excludes the
recurring-piece alternative for the index tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

namespace OrderTwo

namespace Avoidance

variable {G : Type} [Group G] [TopologicalSpace G] [SequentialSpace G]
  {H : Subgroup G} (ha : Avoidance H)

include ha

theorem tested {S : ℕ → Set H} (hS : ∀ j, IsNowhereDense (S j)) {x : H}
    (hx : x ∈ interior (closure (⋃ j, S j))) :
    TestedAt (fun j ↦ (Subtype.val : H → G) '' S j) x.val := by
  obtain ⟨u, -, ht, hn⟩ := ha x (fun j ↦ closure (S j))
    fun j ↦ (hS j).closure
  have hu : ∀ᶠ n in atTop, u n ∈ closure (⋃ j, S j) :=
    ht.eventually (eventually_mem_set.mpr (mem_interior_iff_mem_nhds.mp hx))
  refine (tested_or_recurring (S := fun j ↦ (Subtype.val : H → G) '' S j)
    (tendsto_subtype_rng.mp ht) ?_).resolve_right ?_
  · filter_upwards [hu] with n h
    apply tested_or_piece
    rw [← image_iUnion]
    exact closure_subtype.mp h
  · rintro ⟨j, hj⟩
    exact hj ((hn j).mono fun n h hm ↦ h (closure_subtype.mpr hm))

/-- For any cover of a somewhere dense set by nowhere dense sets, choose
countably many infinite sets of indices testing all nowhere dense sets. -/
theorem tests [Countable H] {X : Set H} (hx : ¬ IsNowhereDense X)
    (N : ℕ → Set H) (hn : ∀ j, IsNowhereDense (N j)) (hc : X ⊆ ⋃ j, N j) :
    ∃ Z : ℕ → Set ℕ, (∀ i, (Z i).Infinite) ∧
      ∀ Y : Set H, IsNowhereDense Y → ∃ i, (Z i \ {j | ∃ k ∈ X \ Y, k ∈ N j}).Finite := by
  let S := fun j ↦ X ∩ N j
  have he : (⋃ j, S j) = X := by rw [show S = fun j ↦ X ∩ N j from rfl, ← inter_iUnion,
    inter_eq_left.mpr hc]
  let U := interior (closure X)
  have hu : U.Nonempty := ne_empty_iff_nonempty.mp hx
  have : Nonempty U := hu.to_subtype
  obtain ⟨x, hsur⟩ := exists_surjective_nat U
  have hS (j) : IsNowhereDense (S j) := (hn j).mono inter_subset_right
  have hh (i : ℕ) := ha.tested hS (x := (x i).val) (by rw [he]; exact (x i).property)
  choose Z hi hz using hh
  refine ⟨fun n ↦ Z n.unpair.1 n.unpair.2, fun _ ↦ hi _ _, fun Y hy ↦ ?_⟩
  by_contra h
  have hsub : U ⊆ closure Y := by
    intro y hY
    obtain ⟨i, e⟩ := hsur ⟨y, hY⟩
    have hh : (x i).val ∈ closure Y := by
      refine closure_subtype.mpr (hz i (Subtype.val '' Y) fun j ↦ ?_)
      intro hj
      refine h ⟨Nat.pair i j, ?_⟩
      simp only [Nat.unpair_pair]
      refine hj.subset fun k hk ↦ ⟨hk.1, image_mono ?_⟩
      exact fun a ha ↦ Classical.byContradiction fun h' ↦ hk.2 ⟨a, ⟨ha.1, h'⟩, ha.2⟩
    simpa only [e] using hh
  have h' : U ⊆ interior (closure Y) := interior_maximal hsub isOpen_interior
  rw [show interior (closure Y) = ∅ from hy] at h'
  exact hu.ne_empty (eq_empty_of_subset_empty h')

end Avoidance

end OrderTwo

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
