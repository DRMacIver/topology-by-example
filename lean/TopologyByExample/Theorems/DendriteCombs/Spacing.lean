/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteCombs.Blocks

/-!
# Shifting blocks forward and freeing space before each image

Move every block to a later one by a labelled order embedding,
reserving any prescribed finite number of whole blocks before each
image. Points before all blocks or beyond all blocks stay fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.DendriteCombs

variable {I : Type} [LinearOrder I] {a : ℕ → I} {R : I → I → Prop}

/-- A labelled re-embedding leaving w blocks vacant before each block start. -/
structure Spacing (R : I → I → Prop) (a : ℕ → I) (w : ℕ) where
  /-- Re-embedding of the underlying order. -/
  map : I → I
  /-- The order is preserved. -/
  mono : StrictMono map
  /-- Labels increase. -/
  label : ∀ i, R i (map i)
  /-- First free block before each block image. -/
  start : ℕ → ℕ
  /-- The original first block is the first free one. -/
  zero : start 0 = 0
  /-- Earlier images fall strictly below the free space. -/
  lower : ∀ n i, i < a n → map i < a (start n)
  /-- The block image begins strictly above the free space. -/
  upper : ∀ n, a (start n + w) < map (a n)

private theorem splice (ha : StrictMono a) (hr : ∀ i, R i i)
    (v : ℕ → ℕ) (g : ∀ n, block a n → block a (v n))
    (hg : ∀ n (x : block a n), R x.val (g n x).val) :
    ∃ f : I → I, (∀ i, R i (f i)) ∧ (∀ i, (¬ ∃ n, i ∈ block a n) → f i = i) ∧
      ∀ n i (h : i ∈ block a n), f i = (g n ⟨i, h⟩).val := by
  have h (i : I) : ∃ j, R i j ∧ ((¬ ∃ n, i ∈ block a n) → j = i) ∧
      ∀ n (h : i ∈ block a n), j = (g n ⟨i, h⟩).val := by
    by_cases hm : ∃ n, i ∈ block a n
    · obtain ⟨n, hn⟩ := hm
      refine ⟨_, hg n ⟨i, hn⟩, fun he ↦ (he ⟨n, hn⟩).elim, fun m hu ↦ ?_⟩
      obtain rfl := block_unique ha hn hu
      rfl
    exact ⟨i, hr i, fun _ ↦ rfl, fun _ hu ↦ (hm ⟨_, hu⟩).elim⟩
  choose f hf he hs using h
  exact ⟨f, hf, he, fun n i ↦ hs i n⟩

/-- A repeating sequence of blocks admits embeddings with arbitrarily
wide gaps before all its blocks. -/
theorem Repeats.spacing (h : Repeats R a) (ha : StrictMono a) (hr : ∀ i, R i i)
    (w : ℕ) : Nonempty (Spacing R a w) := by
  choose k hk he using h
  let u : ℕ → ℕ := Nat.rec 0 fun n t ↦ k n (t + w) + 1
  let v (n : ℕ) := k n (u n + w)
  have hv (n) : u n + w < v n := hk _ _
  have hu : StrictMono u := strictMono_nat_of_lt_succ fun n ↦
    show u n < v n + 1 by have := hv n; omega
  choose g hg hl using fun n ↦ he n (u n + w)
  obtain ⟨f, hf, hfix, heq⟩ := splice ha hr v g hl
  have hm (n i) (hi : i ∈ block a n) : f i ∈ block a (v n) := by
    rw [heq n i hi]
    exact (g n _).property
  have lo (n i) (hi : i < a n) : f i < a (u n) := by
    by_cases hi' : ∃ m, i ∈ block a m
    · obtain ⟨m, hm'⟩ := hi'
      have hmn := ha.lt_iff_lt.mp (hm'.1.trans_lt hi)
      have hmn' : v m + 1 ≤ u n := hu.monotone hmn
      exact (hm m _ hm').2.trans_le (ha.monotone hmn')
    rw [hfix _ hi']
    exact hi.trans_le (ha.monotone (hu.id_le n))
  have up (n i) (hi : i ∈ block a n) : a (u n + w) < f i :=
    (ha (hv n)).trans_le (hm n i hi).1
  refine ⟨f, ?_, hf, u, rfl, lo, fun n ↦ up n _ (block_start ha n)⟩
  intro i j hij
  by_cases hj : ∃ n, j ∈ block a n
  · obtain ⟨n, hn⟩ := hj
    by_cases hi : i < a n
    · exact (lo _ _ hi).trans ((ha.monotone (Nat.le_add_right _ _)).trans_lt (up _ _ hn))
    have hni : i ∈ block a n := ⟨le_of_not_gt hi, hij.trans hn.2⟩
    rw [heq _ _ hni, heq _ _ hn]
    exact hg n (show (⟨i, hni⟩ : block a n) < ⟨j, hn⟩ from hij)
  rw [hfix _ hj]
  by_cases hi : ∃ n, i ∈ block a n
  · obtain ⟨n, hn⟩ := hi
    have hj' := (ha.monotone (Nat.zero_le _)).trans (hn.1.trans hij.le)
    exact (hm _ _ hn).2.trans_le (beyond_blocks hj' hj _)
  rwa [hfix _ hi]

end TopologyByExample.DendriteCombs
