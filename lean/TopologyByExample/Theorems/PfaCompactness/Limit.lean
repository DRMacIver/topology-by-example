/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.Union

/-!
# Upper bounds for countably many tower stages

Form disjoint increments modulo finite sets, then join them after trimming each
increment finitely. Every initial term is almost contained in the result. The extra
indices after a given term accumulate only in the corresponding tail closure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactHausdorff.FreeTower

variable {X : Type*} [TopologicalSpace X] (B : Blocks X) (d : ℕ → X)

/-- Two levels are increasing modulo finite with an infinite difference that accumulates
only in the tail corresponding to the earlier level. -/
structure Extends (α : OmegaOne) (S T : Set ℕ) : Prop where
  /-- Increasing modulo finite. -/
  finite : (S \ T).Finite
  /-- Strict increase. -/
  infinite : (T \ S).Infinite
  /-- Accumulation in the tail closure. -/
  tail : clusterSet d (T \ S) ⊆ B.tail α

variable {B d}

/-- Composition of the extension requirements. -/
theorem Extends.trans {α β : OmegaOne} {S T U : Set ℕ} (h : Extends B d α S T)
    (k : Extends B d β T U) (hle : α ≤ β) : Extends B d α S U := by
  have hsub (A C D : Set ℕ) : A \ D ⊆ (A \ C) ∪ (C \ D) := by
    intro n hn
    by_cases hc : n ∈ C
    · exact Or.inr ⟨hc, hn.2⟩
    · exact Or.inl ⟨hn.1, hc⟩
  refine ⟨(h.finite.union k.finite).subset (hsub S T U), ?_, ?_⟩
  · refine (h.infinite.sdiff k.finite).mono ?_
    intro n hn
    exact ⟨Classical.byContradiction fun hu ↦ hn.2 ⟨hn.1.1, hu⟩, hn.1.2⟩
  · refine (clusterSet_mono d (hsub U T S)).trans ?_
    rw [clusterSet_union]
    exact union_subset (k.tail.trans (B.anti hle)) h.tail

private def piece (A : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => A 0
  | i + 1 => A (i + 1) \ A i

private theorem piece_subset (A : ℕ → Set ℕ) (i : ℕ) : piece A i ⊆ A i := by
  cases i with
  | zero => exact Subset.rfl
  | succ => exact sdiff_subset

private theorem covers {A S : ℕ → Set ℕ} (h : ∀ i, (piece A i \ S i).Finite) (i : ℕ) :
    (A i \ ⋃ j, S j).Finite := by
  induction i with
  | zero => exact (h 0).subset fun _ hn ↦ ⟨hn.1, fun hs ↦ hn.2 (mem_iUnion.mpr ⟨0, hs⟩)⟩
  | succ i ih =>
    refine (ih.union (h (i + 1))).subset fun n hn ↦ ?_
    by_cases hA : n ∈ A i
    · exact Or.inl ⟨hA, hn.2⟩
    exact Or.inr ⟨⟨hn.1, hA⟩, fun hs ↦ hn.2 (mem_iUnion.mpr ⟨i + 1, hs⟩)⟩

/-- Join an increasing sequence of tower terms at a common upper index. -/
theorem upper [CountablyCompactSpace X] [CompletelyNormalSpace X]
    {α : OmegaOne} (b : ℕ → OmegaOne) (hb : StrictMono b) (hlt : ∀ i, b i < α)
    (A : ℕ → Set ℕ) (ha : ∀ i, clusterSet d (A i) ⊆ B.initial (b i))
    (he : ∀ i j, i < j → Extends B d (b i) (A i) (A j)) :
    ∃ T : Set ℕ, T.Infinite ∧ clusterSet d T ⊆ B.initial α ∧
      ∀ i, Extends B d (b i) (A i) T := by
  have hp (i) := (clusterSet_mono d (piece_subset A i)).trans (ha i)
  have hj (j i : ℕ) (h : j < i) : clusterSet d (piece A i) ⊆ B.tail (b j) := by
    cases i with
    | zero => exact (Nat.not_lt_zero _ h).elim
    | succ i =>
      exact (he i (i + 1) (Nat.lt_succ_self i)).tail.trans
        (B.anti (hb.monotone (Nat.le_of_lt_succ h)))
  obtain ⟨S, hs, hinit, htail⟩ := join B d b (fun i ↦ (hlt i).le) (piece A) hp hj
  let T := ⋃ i, S i
  have hfin (i) : (A i \ T).Finite := covers (fun j ↦ (hs j).2) i
  have hinf (i) : (T \ A i).Infinite := by
    have h := he i (i + 1) (Nat.lt_succ_self i)
    refine (h.infinite.sdiff (hfin (i + 1))).mono ?_
    intro n hn
    exact ⟨Classical.byContradiction fun hu ↦ hn.2 ⟨hn.1.1, hu⟩, hn.1.2⟩
  refine ⟨T, (hinf 0).mono sdiff_subset, hinit, fun i ↦ ⟨hfin i, hinf i, ?_⟩⟩
  have hpre : (⋃ j ∈ Iic i, A j \ A i).Finite := by
    refine (finite_Iic i).biUnion fun j hj ↦ ?_
    rcases (mem_Iic.mp hj).eq_or_lt with rfl | h
    · simp
    exact (he _ _ h).finite
  refine (clusterSet_mono_mod d ?_).trans (htail i)
  refine hpre.subset fun n hn ↦ ?_
  obtain ⟨j, hj⟩ := mem_iUnion.mp hn.1.1
  have hji : j ≤ i := le_of_not_gt fun h ↦ hn.2 (mem_iUnion₂.mpr ⟨j, h, hj⟩)
  exact mem_iUnion₂.mpr ⟨j, hji, piece_subset A j ((hs j).1 hj), hn.1.2⟩

end TopologyByExample.CompactHausdorff.FreeTower
