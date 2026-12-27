/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchFinite

/-!
# Finite unions of paths dominate all supports

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP
open scoped symmDiff

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

instance (B : Set (ℕ → I)) : Nonempty (Space B) := ⟨⟨∅, span_zero⟩⟩

theorem paths_cover (x : Space B) :
    ∃ A : Set (ℕ → I), A.Finite ∧ x.val ⊆ ⋃ a ∈ A, path a := by
  obtain ⟨xs, he⟩ := x.mem
  rw [← he]
  clear he
  induction xs with
  | nil => exact ⟨∅, finite_empty, empty_subset _⟩
  | cons y ys ih =>
    obtain ⟨A, hA, hs⟩ := ih
    have h : ∃ a, y.val ⊆ path a := by
      rcases y.mem with (⟨t, ht⟩ | ⟨a, _, ha⟩)
      · rw [← ht]
        exact ⟨extend t, image_subset_range _ _⟩
      exact ⟨a, ha.ge⟩
    obtain ⟨a, ha⟩ := h
    refine ⟨insert a A, hA.insert _, symmDiff_subset_union.trans ?_⟩
    rw [biUnion_insert]
    exact union_subset_union ha hs

theorem finite_level (x : Space B) (n : ℕ) : {t ∈ x.val | t.1 = n}.Finite := by
  obtain ⟨A, hA, hs⟩ := paths_cover x
  apply (hA.image (fun a ↦ seg a n)).subset
  rintro t ⟨ht, hn⟩
  obtain ⟨a, ha, j, rfl⟩ := mem_iUnion₂.mp (hs ht)
  exact ⟨a, ha, congrArg (seg a) (Eq.symm hn)⟩

theorem finite_paths (x : Space B) : {a | path a ⊆ x.val}.Finite := by
  obtain ⟨A, hA, hs⟩ := paths_cover x
  apply hA.subset
  intro a ha
  by_contra h
  have ht : ∀ᶠ n in atTop, ∀ b ∈ A, seg a n ≠ seg b n := by
    apply (eventually_all_finite hA).mpr
    intro b hb
    have hne : a ≠ b := by rintro rfl; exact h hb
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
    exact (eventually_gt_atTop i).mono fun n hn he ↦ hi (seg_eq.mp he i hn)
  obtain ⟨n, hn⟩ := ht.exists
  obtain ⟨b, hb, j, he⟩ := mem_iUnion₂.mp (hs (ha (mem_range_self (f := seg a) n)))
  obtain rfl : j = n := congrArg Sigma.fst he
  exact hn b hb he.symm

end TopologyByExample.ThinBranch
