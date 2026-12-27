/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TsabanDSpace

/-!
# Blocks of rows in the cube on the first uncountable ordinal

We enumerate the rows in countable blocks. The stage of each label
is at most the label itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.DiamondRows

open Tsaban

/-- A surjective labelling by block and position in that block. -/
structure Slots where
  /-- The block and position assigned to a label. -/
  slot : Ω → Ω × ℕ
  /-- Every position in every block occurs. -/
  onto : Function.Surjective slot
  /-- Every block occurs only at or after its stage. -/
  le : ∀ i, (slot i).1 ≤ i
  /-- The union of the blocks below any given stage is countable. -/
  small : ∀ a, {i | (slot i).1 < a}.Countable

/-- Give each position one reserved label at least as large as its block.
An unreserved label points to the start of the block of its own rank. -/
theorem exists_slots : Nonempty Slots := by
  classical
  have hs : #((Ω × ℕ) × Ω) ≤ #Ω := by
    simp only [mk_prod, lift_id, mk_nat, card_Omega, mul_aleph0_eq aleph0_lt_aleph_one.le,
      mul_eq_self aleph0_lt_aleph_one.le]
    exact le_rfl
  obtain ⟨e⟩ := hs
  have large (p : Ω × ℕ) : ∃ i, p.1 ≤ e (p, i) := by
    by_contra! h
    have hi : Function.Injective (fun i ↦ e (p, i)) :=
      fun i j hij ↦ congrArg Prod.snd (e.injective hij)
    exact not_countable_univ (((OmegaOne.countable_Iio p.1).preimage hi).mono fun i _ ↦ h i)
  choose k hk using large
  let g (p : Ω × ℕ) := e (p, k p)
  have hi : Function.Injective g := fun _ _ h ↦ congrArg Prod.fst (e.injective h)
  let s (i : Ω) := if i ∈ range g then Function.invFun g i else (i, 0)
  have hg (p) : s (g p) = p := by
    simp only [s, ite_eq_left (mem_range_self p), Function.leftInverse_invFun hi p]
  refine ⟨⟨s, fun p ↦ ⟨g p, hg p⟩, ?_, ?_⟩⟩
  · intro i
    by_cases h : i ∈ range g
    · obtain ⟨p, rfl⟩ := h
      rw [hg]
      exact hk p
    simp only [s, ite_eq_right h, le_refl]
  intro a
  have hc := OmegaOne.countable_Iio a
  refine (hc.union ((hc.prod (countable_univ : (univ : Set ℕ).Countable)).image g)).mono ?_
  intro i hi
  by_cases h : i ∈ range g
  · obtain ⟨p, rfl⟩ := h
    change (s (g p)).1 < a at hi
    rw [hg] at hi
    exact Or.inr (mem_image_of_mem _ ⟨hi, trivial⟩)
  change (s i).1 < a at hi
  rw [show s i = (i, 0) from ite_eq_right h] at hi
  exact Or.inl hi

end TopologyByExample.DiamondRows
