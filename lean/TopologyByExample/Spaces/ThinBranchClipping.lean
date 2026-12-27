/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchFinite

/-!
# Restriction to a set of nodes closed under prefixes

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP
open scoped symmDiff

variable {I : Type} {T : Set (Node I)}

/-- Closure under taking shorter initial segments. -/
def Lower (T : Set (Node I)) : Prop :=
  ∀ (x : ℕ → I) (m n : ℕ), m ≤ n → seg x n ∈ T → seg x m ∈ T

theorem lower_over (S : Set I) : Lower (over S) :=
  fun _ _ _ h ht i ↦ ht ⟨i.val, i.isLt.trans_le h⟩

theorem lower_iUnion {J : Type} {f : J → Set (Node I)} (h : ∀ j, Lower (f j)) :
    Lower (⋃ j, f j) := by
  intro x m n hm ht
  obtain ⟨j, hj⟩ := mem_iUnion.mp ht
  exact mem_iUnion.mpr ⟨j, h j x m n hm hj⟩

variable [Nonempty I] {B : Set (ℕ → I)}

theorem clip_chain (h : Lower T) {s : Set (Node I)} (hs : s ∈ chains B) :
    s ∩ T ∈ span (chains B) := by
  by_cases ha : s ⊆ T
  · rw [inter_eq_left.mpr ha]
    exact span_contains hs
  apply finite_mem
  rcases hs with ⟨t, rfl⟩ | ⟨x, _, rfl⟩
  · exact (initial_finite t).inter_of_left T
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := Set.not_subset.mp ha
  apply (cut_finite x n).subset
  rintro _ ⟨⟨m, rfl⟩, hm⟩
  exact ⟨m, le_of_not_gt (fun hg ↦ hn (h x n m hg.le hm)), rfl⟩

theorem Lower.clip (h : Lower T) (x : Space B) : x.val ∩ T ∈ span (chains B) := by
  obtain ⟨xs, he⟩ := x.mem
  rw [← he]
  clear he
  induction xs with
  | nil => exact finite_mem (finite_empty.inter_of_left _)
  | cons y ys ih =>
    have he : add (y :: ys) ∩ T = (y.val ∩ T) ∆ (add ys ∩ T) := by
      ext i
      simp only [add, mem_inter_iff, mem_symmDiff]
      tauto
    rw [he]
    exact span_difference _ (clip_chain h y.mem) _ ih

end TopologyByExample.ThinBranch
