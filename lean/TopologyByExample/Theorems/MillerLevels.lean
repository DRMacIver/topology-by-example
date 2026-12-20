/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Data.Set.Lattice.Indexed
import Mathlib.Data.Nat.Pairing

/-!
# Finite levels over a Boolean algebra of sets

Write a positive level as the countable unions of complements of the previous level.
The dual classes can then be handled simply by taking complements.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
Extended by Codex (GPT-6, OpenAI's AI model) under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Miller

variable {X : Type*}

/-- A Boolean algebra of subsets. -/
structure Algebra (R : Set (Set X)) : Prop where
  empty : ∅ ∈ R
  compl : ∀ ⦃A⦄, A ∈ R → Aᶜ ∈ R
  union : ∀ ⦃A B⦄, A ∈ R → B ∈ R → A ∪ B ∈ R
  inter : ∀ ⦃A B⦄, A ∈ R → B ∈ R → A ∩ B ∈ R

/-- The additive levels of the finite hierarchy over a family of sets. -/
def Lev (R : Set (Set X)) : ℕ → Set (Set X)
  | 0 => R
  | n + 1 => {A | ∃ f : ℕ → Set X, (∀ i, f i ∈ Lev R n) ∧ A = ⋃ i, (f i)ᶜ}

variable {R : Set (Set X)} {n : ℕ} {A B : Set X}

/-- An algebra contains the whole space. -/
theorem Algebra.univ (h : Algebra R) : Set.univ ∈ R := by
  simpa only [compl_empty] using h.compl h.empty

/-- Complements are available at the next level. -/
theorem lev_compl (_h : Algebra R) (ha : A ∈ Lev R n) : Aᶜ ∈ Lev R (n + 1) :=
  ⟨fun _ ↦ A, fun _ ↦ ha, by ext x; simp⟩

/-- The finite levels are increasing. -/
theorem lev_mono (h : Algebra R) : Monotone (Lev R) := by
  apply monotone_nat_of_le_succ
  intro k
  induction k with
  | zero =>
    intro A ha
    simpa only [compl_compl] using lev_compl h (n := 0) (A := Aᶜ) (h.compl ha)
  | succ k ih =>
    rintro A ⟨f, hf, rfl⟩
    exact ⟨f, fun i ↦ ih (hf i), rfl⟩

private theorem lattice (h : Algebra R) (k : ℕ) :
    ∀ ⦃A B : Set X⦄, A ∈ Lev R k → B ∈ Lev R k →
      A ∪ B ∈ Lev R k ∧ A ∩ B ∈ Lev R k := by
  induction k with
  | zero =>
    intro A B ha hb
    exact ⟨h.union ha hb, h.inter ha hb⟩
  | succ k ih =>
    rintro A B ⟨f, hf, rfl⟩ ⟨g, hg, rfl⟩
    constructor
    · refine ⟨fun i ↦ f i ∩ g i, fun i ↦ (ih (hf i) (hg i)).2, ?_⟩
      ext x
      simp only [mem_union, mem_compl_iff, mem_iUnion, mem_inter_iff, not_and_or, exists_or]
    · refine ⟨fun i ↦ f i.unpair.1 ∪ g i.unpair.2, fun i ↦ (ih (hf _) (hg _)).1, ?_⟩
      ext x
      simp only [mem_inter_iff, mem_iUnion, mem_compl_iff, mem_union, not_or]
      constructor
      · rintro ⟨⟨i, hi⟩, ⟨j, hj⟩⟩
        exact ⟨Nat.pair i j, by simpa only [Nat.unpair_pair] using And.intro hi hj⟩
      · rintro ⟨i, hi, hj⟩
        exact ⟨⟨_, hi⟩, ⟨_, hj⟩⟩

/-- Every finite level is closed under binary unions. -/
theorem lev_union (h : Algebra R) (ha : A ∈ Lev R n) (hb : B ∈ Lev R n) : A ∪ B ∈ Lev R n :=
  (lattice h n ha hb).1

/-- Every finite level is closed under binary intersections. -/
theorem lev_inter (h : Algebra R) (ha : A ∈ Lev R n) (hb : B ∈ Lev R n) : A ∩ B ∈ Lev R n :=
  (lattice h n ha hb).2

/-- A positive additive level is already closed under countable unions. -/
theorem lev_iUnion (f : ℕ → Set X) (hf : ∀ i, f i ∈ Lev R (n + 1)) :
    (⋃ i, f i) ∈ Lev R (n + 1) := by
  simp only [Lev, mem_ofPred_eq] at hf
  choose g hg he using hf
  refine ⟨fun i ↦ g i.unpair.1 i.unpair.2, fun _ ↦ hg _ _, ?_⟩
  ext x
  simp only [he, mem_iUnion]
  constructor
  · rintro ⟨i, j, h⟩
    exact ⟨Nat.pair i j, by simpa only [Nat.unpair_pair] using h⟩
  · rintro ⟨i, h⟩
    exact ⟨_, _, h⟩

/-- Pulling back generators suffices to pull back every additive level. -/
theorem pull_lev {Y : Type*} {E : Set (Set Y)} (f : Y → X) (hf : ∀ s ∈ R, f ⁻¹' s ∈ E)
    (hs : A ∈ Lev R n) : f ⁻¹' A ∈ Lev E n := by
  induction n generalizing A with
  | zero => exact hf A hs
  | succ n ih =>
    obtain ⟨g, hg, rfl⟩ := hs
    exact ⟨fun i ↦ f ⁻¹' g i, fun i ↦ ih (hg i), by simp⟩

end TopologyByExample.Miller
