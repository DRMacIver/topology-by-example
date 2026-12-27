/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Markers

/-!
# Choosing a disjoint sequence eventually contained in a neighbourhood

For a fixed target subspace, well-order all sequences of disjoint patches. The
least sequence eventually contained in a set remains the least after deletion of
one marker. The deletion index is recovered from its last missing patch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X I : Type} [TopologicalSpace X] {Y U V : Set X}

/-- A disjoint sequence of patches meeting a fixed set. -/
abbrev PatchSeq (Y : Set X) :=
  {s : ℕ → Patch Y // Pairwise fun i j ↦ Disjoint (s i).val (s j).val}

/-- The sequence lies inside a set from an indicated threshold onwards. -/
def Fits (s : PatchSeq Y) (n : ℕ) (U : Set X) : Prop := ∀ k ≥ n, (s.val k).val ⊆ U

/-- The earliest sequence that is eventually inside the set.
The witnessing threshold itself need not be the earliest one. -/
def First (s : PatchSeq Y) (n : ℕ) (U : Set X) : Prop :=
  Fits s n U ∧ ∀ t m, Fits t m U → ¬WellOrderingRel t s

theorem first_sequence [RegularSpace X] [T1Space X] (hu : IsOpen U)
    (h : (U ∩ Y).Infinite) : ∃ s : PatchSeq Y, ∃ n, First s n U := by
  obtain ⟨P, hp, hd⟩ := infinite_patches hu h
  let s : PatchSeq Y := ⟨fun n ↦ ⟨P n, (hp n).1, (hp n).2.2⟩, hd⟩
  have hs : Fits s 0 U := fun i _ ↦ (hp i).2.1
  obtain ⟨t, ⟨m, ht⟩, hmin⟩ := WellOrderingRel.isWellOrder.wf.has_min
    {s : PatchSeq Y | ∃ n, Fits s n U} ⟨s, 0, hs⟩
  exact ⟨t, m, ht, fun _ k hk ↦ hmin _ ⟨k, hk⟩⟩

variable {s t : PatchSeq Y} {n m : ℕ} {i j : I} {M : Markers Y I}

theorem First.succ (h : First s n U) : First s (n + 1) U :=
  ⟨fun k hk ↦ h.1 k (Nat.le_of_succ_le hk), h.2⟩

theorem First.later (h : First s n U) (M : Markers Y I) (i : I) :
    Fits s (n + 1) (U \ M.hole (s.val n) i) := by
  intro k hk x hx
  exact ⟨h.1 k (Nat.le_of_succ_le hk) hx, fun ht ↦
    disjoint_left.mp (s.property (Nat.ne_of_lt hk)) (M.inside _ i ht) hx⟩

theorem First.compare (h : First s n U) (h' : First t m V)
    (hl : U \ M.hole (s.val n) i ⊆ V \ M.hole (t.val m) j) :
    s = t ∨ WellOrderingRel t s := by
  rcases trichotomous_of WellOrderingRel s t with ht | ht | ht
  · exact (h'.2 s (n + 1) (fun k hk ↦ ((h.later M i k hk).trans hl).trans sdiff_subset)
      ht).elim
  · exact Or.inl ht
  · exact Or.inr ht

theorem First.index (h : First s n U)
    (hl : U \ M.hole (s.val n) i ⊆ V \ M.hole (s.val m) j) : n = m ∨ m < n := by
  rcases lt_trichotomy n m with ht | ht | ht
  · obtain ⟨x, hx⟩ := M.nonempty (s.val m) j
    exact ((hl (h.later M i m ht (M.inside _ j hx))).2 hx).elim
  · exact Or.inl ht
  · exact Or.inr ht

end TopologyByExample.NoetherianBase
