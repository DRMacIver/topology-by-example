/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Clopen
public import Mathlib.Data.Set.Countable

/-!
# Separating closed sets with countably many nonisolated points

In a space in which every point has arbitrarily small clopen neighbourhoods, two disjoint closed
sets `A` and `B` such that only countably many points of `A ∪ B` are nonisolated have disjoint
open neighbourhoods. Enumerate those points; at each step cover the current point by a clopen
set that misses the other closed set and everything chosen so far for the other side. The
isolated points of `A` and of `B` are added at the end.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4268

variable {X : Type*} [TopologicalSpace X]

/-- One step of the separation: given the current pair of sets and a point `p`, enlarge the
first set by a clopen neighbourhood of `p` missing `B` and the second set if `p ∈ A`, and
symmetrically if `p ∈ B`. -/
noncomputable def sepStep (A B : Set X) (UV : Set X × Set X) (p : X) : Set X × Set X := by
  classical
  exact if h : p ∈ A ∧ ∃ W, IsClopen W ∧ p ∈ W ∧ Disjoint W (B ∪ UV.2) then
      (UV.1 ∪ h.2.choose, UV.2)
    else if h' : p ∈ B ∧ ∃ W, IsClopen W ∧ p ∈ W ∧ Disjoint W (A ∪ UV.1) then
      (UV.1, UV.2 ∪ h'.2.choose)
    else UV

/-- The pairs of sets built by iterating `sepStep` along the sequence `f`. -/
noncomputable def sepSeq (A B : Set X) (f : ℕ → X) : ℕ → Set X × Set X
  | 0 => (∅, ∅)
  | n + 1 => sepStep A B (sepSeq A B f n) (f n)

/-- The invariant of the separation: both sets are clopen, the first misses `B`, the second
misses `A`, and they are disjoint. -/
def SepInv (A B : Set X) (UV : Set X × Set X) : Prop :=
  IsClopen UV.1 ∧ IsClopen UV.2 ∧ Disjoint UV.1 B ∧ Disjoint UV.2 A ∧ Disjoint UV.1 UV.2

/-- A step preserves the invariant and enlarges both sets. -/
theorem sepStep_spec (A B : Set X) (UV : Set X × Set X) (p : X) (h : SepInv A B UV) :
    SepInv A B (sepStep A B UV p) ∧ UV ≤ sepStep A B UV p := by
  classical
  obtain ⟨h1, h2, h1B, h2A, h12⟩ := h
  unfold sepStep
  split_ifs with hA hB
  · obtain ⟨hWc, -, hWd⟩ := hA.2.choose_spec
    rw [disjoint_union_right] at hWd
    refine ⟨⟨h1.union hWc, h2, disjoint_union_left.2 ⟨h1B, hWd.1⟩, h2A,
      disjoint_union_left.2 ⟨h12, hWd.2⟩⟩, subset_union_left, le_rfl⟩
  · obtain ⟨hWc, -, hWd⟩ := hB.2.choose_spec
    rw [disjoint_union_right] at hWd
    refine ⟨⟨h1, h2.union hWc, h1B, disjoint_union_left.2 ⟨h2A, hWd.1⟩,
      disjoint_union_right.2 ⟨h12, hWd.2.symm⟩⟩, le_rfl, subset_union_left⟩
  · exact ⟨⟨h1, h2, h1B, h2A, h12⟩, le_rfl⟩

/-- Every stage of the construction satisfies the invariant. -/
theorem sepSeq_inv (A B : Set X) (f : ℕ → X) (n : ℕ) : SepInv A B (sepSeq A B f n) := by
  induction n with
  | zero => exact ⟨isClopen_empty, isClopen_empty, disjoint_bot_left, disjoint_bot_left,
      disjoint_bot_left⟩
  | succ n ih => exact (sepStep_spec A B _ _ ih).1

/-- The stages of the construction increase. -/
theorem sepSeq_mono (A B : Set X) (f : ℕ → X) : Monotone (sepSeq A B f) :=
  monotone_nat_of_le_succ fun n ↦ (sepStep_spec A B _ (f n) (sepSeq_inv A B f n)).2

/-- If every point has arbitrarily small clopen neighbourhoods, then each point of `A` (resp.
`B`) lies in the first (resp. second) set after its own step. -/
theorem mem_sepSeq_succ
    (hb : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ W, IsClopen W ∧ x ∈ W ∧ W ⊆ U)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) (f : ℕ → X) (n : ℕ) :
    (f n ∈ A → f n ∈ (sepSeq A B f (n + 1)).1) ∧ (f n ∈ B → f n ∈ (sepSeq A B f (n + 1)).2) := by
  classical
  obtain ⟨h1, h2, h1B, h2A, h12⟩ := sepSeq_inv A B f n
  simp only [sepSeq, sepStep]
  constructor
  · intro hpA
    have hex : ∃ W, IsClopen W ∧ f n ∈ W ∧ Disjoint W (B ∪ (sepSeq A B f n).2) := by
      obtain ⟨W, hW, hpW, hWU⟩ := hb (f n) (B ∪ (sepSeq A B f n).2)ᶜ
        (hB.union h2.isClosed).isOpen_compl
        (by simp [disjoint_left.1 hAB hpA, disjoint_left.1 h2A.symm hpA])
      exact ⟨W, hW, hpW, subset_compl_iff_disjoint_right.1 hWU⟩
    rw [dite_eq_left ⟨hpA, hex⟩]
    exact Or.inr (⟨hpA, hex⟩ : f n ∈ A ∧ _).2.choose_spec.2.1
  · intro hpB
    have hpA : f n ∉ A := fun h ↦ disjoint_left.1 hAB h hpB
    have hex : ∃ W, IsClopen W ∧ f n ∈ W ∧ Disjoint W (A ∪ (sepSeq A B f n).1) := by
      obtain ⟨W, hW, hpW, hWU⟩ := hb (f n) (A ∪ (sepSeq A B f n).1)ᶜ
        (hA.union h1.isClosed).isOpen_compl
        (by simp [hpA, disjoint_left.1 h1B.symm hpB])
      exact ⟨W, hW, hpW, subset_compl_iff_disjoint_right.1 hWU⟩
    rw [dite_eq_right (fun h ↦ hpA h.1), dite_eq_left ⟨hpB, hex⟩]
    exact Or.inr (⟨hpB, hex⟩ : f n ∈ B ∧ _).2.choose_spec.2.1

/-- The set of isolated points of a set is open. -/
theorem isOpen_isolated (A : Set X) : IsOpen {x | x ∈ A ∧ IsOpen ({x} : Set X)} :=
  isOpen_iff_forall_mem_open.2 fun x hx ↦
    ⟨{x}, fun _ hy ↦ (mem_singleton_iff.1 hy) ▸ hx, hx.2, rfl⟩

/-- In a space in which every point has arbitrarily small clopen neighbourhoods, two disjoint
closed sets whose union has only countably many nonisolated points have disjoint open
neighbourhoods. -/
theorem exists_open_separation_of_countable
    (hb : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ W, IsClopen W ∧ x ∈ W ∧ W ⊆ U)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B)
    (hc : ((A ∪ B) ∩ {x | ¬ IsOpen ({x} : Set X)}).Countable) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨∅, ∅, isOpen_empty, isOpen_empty, fun x ↦ isEmptyElim x, fun x ↦ isEmptyElim x,
      disjoint_bot_left⟩
  obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.1 hc
  let s := sepSeq A B f
  have hmem := mem_sepSeq_succ hb hA hB hAB f
  refine ⟨(⋃ n, (s n).1) ∪ {x | x ∈ A ∧ IsOpen ({x} : Set X)},
    (⋃ n, (s n).2) ∪ {x | x ∈ B ∧ IsOpen ({x} : Set X)},
    (isOpen_iUnion fun n ↦ (sepSeq_inv A B f n).1.isOpen).union (isOpen_isolated A),
    (isOpen_iUnion fun n ↦ (sepSeq_inv A B f n).2.1.isOpen).union (isOpen_isolated B),
    ?_, ?_, ?_⟩
  · intro x hx
    by_cases ho : IsOpen ({x} : Set X)
    · exact Or.inr ⟨hx, ho⟩
    · obtain ⟨n, rfl⟩ := hf ⟨Or.inl hx, ho⟩
      exact Or.inl (mem_iUnion.2 ⟨n + 1, (hmem n).1 hx⟩)
  · intro x hx
    by_cases ho : IsOpen ({x} : Set X)
    · exact Or.inr ⟨hx, ho⟩
    · obtain ⟨n, rfl⟩ := hf ⟨Or.inr hx, ho⟩
      exact Or.inl (mem_iUnion.2 ⟨n + 1, (hmem n).2 hx⟩)
  · rw [disjoint_union_left, disjoint_union_right, disjoint_union_right]
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
    · rw [disjoint_iUnion_left]
      intro m
      rw [disjoint_iUnion_right]
      intro n
      have h := (sepSeq_inv A B f (max m n)).2.2.2.2
      exact h.mono ((sepSeq_mono A B f (le_max_left m n)).1)
        ((sepSeq_mono A B f (le_max_right m n)).2)
    · rw [disjoint_iUnion_left]
      exact fun m ↦ (sepSeq_inv A B f m).2.2.1.mono_right fun x hx ↦ hx.1
    · rw [disjoint_iUnion_right]
      exact fun n ↦ ((sepSeq_inv A B f n).2.2.2.1.mono_right fun x hx ↦ hx.1).symm
    · exact hAB.mono (fun x hx ↦ hx.1) (fun x hx ↦ hx.1)

end TopologyByExample.OpenProblems.Solutions.TbeOp4268
