/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients.CoordinateImage

/-!
# Simultaneous closure of paired countable families

A recursion alternates algebra operations, forward and inverse images, and the addition
of countably many prescribed coordinates. The unions of the two sequences are
carried to one another by the given equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

/-- One step in closing a family under countably many constants and two binary operations. -/
def nextSet {α : Type} (c : ℚ → α) (s t : α → α → α) (A : Set α) : Set α :=
  A ∪ range c ∪ image2 s A A ∪ image2 t A A

private theorem next_count {α : Type} (c : ℚ → α) (s t : α → α → α) {A : Set α}
    (h : A.Countable) : (nextSet c s t A).Countable :=
  ((h.union (countable_range c)).union (h.image2 h s)).union (h.image2 h t)

private theorem le_next {α : Type} (c : ℚ → α) (s t : α → α → α) (A : Set α) :
    A ⊆ nextSet c s t A := fun _ ha ↦ Or.inl (Or.inl (Or.inl ha))

/-- From the one-step algebra inclusions of an increasing sequence one gets
closure of its union under the constants and both binary operations. -/
theorem union_algebra {α : Type} (c : ℚ → α) (s t : α → α → α)
    (A : ℕ → Set α) (up : Monotone A) (ha : ∀ i, nextSet c s t (A i) ⊆ A (i + 1)) :
    (∀ q, c q ∈ ⋃ i, A i) ∧ (∀ x ∈ ⋃ i, A i, ∀ y ∈ ⋃ i, A i, s x y ∈ ⋃ i, A i) ∧
      (∀ x ∈ ⋃ i, A i, ∀ y ∈ ⋃ i, A i, t x y ∈ ⋃ i, A i) := by
  refine ⟨fun q ↦ mem_iUnion.mpr ⟨1, ha 0 (Or.inl (Or.inl (Or.inr (mem_range_self q))))⟩,
    ?_, ?_⟩
  · intro x hx y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨max i j + 1, ha _ (Or.inl (Or.inr
      ⟨x, up (le_max_left i j) hi, y, up (le_max_right i j) hj, rfl⟩))⟩
  · intro x hx y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨max i j + 1, ha _ (Or.inr
      ⟨x, up (le_max_left i j) hi, y, up (le_max_right i j) hj, rfl⟩)⟩

/-- Simultaneously close two countable families under their algebra operations,
the forward and inverse images of an equivalence, and the dimension witnesses on the input. -/
theorem paired_tower {α β : Type} (e : α ≃ β) (S : Set β) (hS : S.Countable)
    (ac : ℚ → α) (as am : α → α → α) (bc : ℚ → β) (bs bm : β → β → β)
    (extra : (A : Set α) → A.Countable → Set α) (he : ∀ A hA, (extra A hA).Countable) :
    ∃ (A : ℕ → Set α) (B : ℕ → Set β) (hA : ∀ i, (A i).Countable),
      (∀ i, (B i).Countable) ∧ Monotone A ∧ Monotone B ∧ S ⊆ B 0 ∧
      (∀ i, nextSet ac as am (A i) ⊆ A (i + 1)) ∧ (∀ i, nextSet bc bs bm (B i) ⊆ B (i + 1)) ∧
      (∀ i, extra (A i) (hA i) ⊆ A (i + 1)) ∧ e '' (⋃ i, A i) = ⋃ i, B i := by
  let stage : ℕ → {A : Set α // A.Countable} × {B : Set β // B.Countable} :=
    Nat.rec (⟨∅, countable_empty⟩, ⟨S, hS⟩) (fun _ z ↦
      (⟨nextSet ac as am z.1.val ∪ extra z.1.val z.1.prop ∪ e.symm '' z.2.val,
        ((next_count _ _ _ z.1.prop).union (he _ _)).union (z.2.prop.image _)⟩,
       ⟨nextSet bc bs bm z.2.val ∪ e '' z.1.val,
        (next_count _ _ _ z.2.prop).union (z.1.prop.image _)⟩))
  let A (i : ℕ) := (stage i).1.val
  let B (i : ℕ) := (stage i).2.val
  have h₁ (i : ℕ) : nextSet ac as am (A i) ⊆ A (i + 1) := fun _ hx ↦ Or.inl (Or.inl hx)
  have h₂ (i : ℕ) : nextSet bc bs bm (B i) ⊆ B (i + 1) := fun _ hx ↦ Or.inl hx
  refine ⟨A, B, fun i ↦ (stage i).1.prop, fun i ↦ (stage i).2.prop,
    monotone_nat_of_le_succ fun i ↦ (le_next ac as am (A i)).trans (h₁ i),
    monotone_nat_of_le_succ fun i ↦ (le_next bc bs bm (B i)).trans (h₂ i), Subset.rfl,
    h₁, h₂, fun _ _ hx ↦ Or.inl (Or.inr hx), ?_⟩
  apply Subset.antisymm
  · rintro _ ⟨x, hx, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨i + 1, Or.inr ⟨x, hi, rfl⟩⟩
  · intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    refine ⟨e.symm y, mem_iUnion.mpr ⟨i + 1, Or.inr ⟨y, hi, rfl⟩⟩, e.apply_symm_apply y⟩
end TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients
