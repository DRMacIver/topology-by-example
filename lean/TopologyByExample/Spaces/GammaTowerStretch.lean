/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerStrips

/-!
# Stretching a chain in blocks of length ω

The stretched trace at the first ordinal of a block is the full inverse
image of the original trace. This cofinal family detects hitting.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Order Blocks PsiPartitions GammaTowers.Tree


variable (C : Chain) (r : OmegaOne → Bits)

/-- The assignment at the ordinal indexed by a block and a position. -/
def stretchedPart (a : OmegaOne) :=
  let p := ofLex (Blocks.order.symm a)
  C.blockStage r p.1 p.2

theorem stretched_at (i : OmegaOne) (m : ℕ) :
    C.stretchedPart r (place i m) = C.blockStage r i m := by
  simp only [stretchedPart, place, OrderIso.symm_apply_apply, ofLex_toLex]

theorem stretched_mono {a b : OmegaOne} (h : a ≤ b) :
    C.stretchedPart r a ⊆* C.stretchedPart r b := by
  obtain ⟨i, m, rfl⟩ := occurs a
  obtain ⟨j, n, rfl⟩ := occurs b
  rw [stretched_at, stretched_at]
  exact C.block_mono r h

theorem stretched_next (i : OmegaOne) (m : ℕ) :
    C.stretchedPart r (succ (place i m)) \ C.stretchedPart r (place i m) = C.strip r i m := by
  rw [place_succ, stretched_at, stretched_at, block_next]

/-- Replace each successor increment by a countable block of word traces. -/
def stretch : Chain where
  part := C.stretchedPart r
  infinite a := by
    obtain ⟨i, n, rfl⟩ := occurs a
    rw [stretched_at]
    exact (words.preimage_infinite (C.infinite i)).mono subset_union_left
  mono _ _ h := C.stretched_mono r h
  strict a b h := by
    obtain ⟨i, n, rfl⟩ := occurs a
    intro he
    have hf := C.strip_infinite r i n
    rw [← stretched_next] at hf
    apply hf
    apply (he.union (C.stretched_mono r (succ_le_of_lt h))).subset
    intro k hk
    by_cases hb : k ∈ C.stretchedPart r b
    · exact Or.inl ⟨hb, hk.2⟩
    exact Or.inr ⟨hk.1, hb⟩

theorem stretch_start (i : OmegaOne) :
    (C.stretch r).part (place i 0) = wordLabel ⁻¹' C.part i :=
  (C.stretched_at r i 0).trans (C.block_zero r i)

theorem stretch_inc (i : OmegaOne) (n : ℕ) :
    (C.stretch r).inc (place i n) = C.strip r i n := C.stretched_next r i n

theorem hit_later {i j : OmegaOne} (h : i ≤ j) {S : Set ℕ}
    (hi : (S ∩ C.part i).Infinite) : (S ∩ C.part j).Infinite := by
  intro hf
  apply hi
  apply (hf.union (C.mono h)).subset
  intro k hk
  by_cases hb : k ∈ C.part j
  · exact Or.inl ⟨hk.1, hb⟩
  exact Or.inr ⟨hk.2, hb⟩

theorem stretch_hits : (C.stretch r).Hits ↔ C.Hits := by
  constructor
  · intro h S hs
    obtain ⟨a, ha⟩ := h _ (words.preimage_infinite hs)
    obtain ⟨i, m, rfl⟩ := occurs a
    have hi := (C.stretch r).hit_later
      (show place i m ≤ place (succ i) 0 from place_le.mpr (Or.inl (lt_succ i))) ha
    rw [stretch_start] at hi
    exact ⟨succ i, fun hf ↦ hi (words.preimage_finite hf)⟩
  intro h S hs
  obtain ⟨i, hi⟩ := words.pull_hits C h S hs
  refine ⟨place i 0, ?_⟩
  rw [stretch_start]
  exact hi

end TopologyByExample.GammaTowers.Chain
