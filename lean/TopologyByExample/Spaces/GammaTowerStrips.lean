/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerWords
public import TopologyByExample.Spaces.GammaTowerBlocks

/-!
# Successive traces within a countable block

The extra integer m separates the m-th increment from all other
increments within its block. Each such increment is exact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Filter Order Blocks PsiPartitions GammaTowers.Tree


variable (C : Chain) (r : OmegaOne → Bits)

/-- A strip of the words associated with a single increment. -/
def strip (i : OmegaOne) (m : ℕ) :=
  markedCode (r (place i m)) m '' (C.inc i ∩ Ici m)

theorem strip_infinite (i : OmegaOne) (m : ℕ) : (C.strip r i m).Infinite := by
  refine Infinite.image (marked_injective _ _).injOn ?_
  intro h
  apply C.inc_infinite i
  apply (h.union (finite_Iio m)).subset
  intro n hn
  rcases le_or_gt m n with hm | hm
  · exact Or.inl ⟨hn, hm⟩
  exact Or.inr hm

theorem strip_inside {i : OmegaOne} {m k : ℕ} (h : k ∈ C.strip r i m) :
    wordLabel k ∈ C.inc i := by
  obtain ⟨n, ⟨hn, hm⟩, rfl⟩ := h
  rwa [label_marked _ hm]

theorem strip_index {i j : OmegaOne} {m n k : ℕ}
    (h : k ∈ C.strip r i m) (h' : k ∈ C.strip r j n) : m = n := by
  obtain ⟨a, _, rfl⟩ := h
  obtain ⟨b, _, he⟩ := h'
  exact index_eq he.symm

/-- Earlier strips of the same block adjoined to a lifted trace. -/
def blockStage (i : OmegaOne) (m : ℕ) : Set ℕ :=
  (wordLabel ⁻¹' C.part i) ∪ {k | ∃ n < m, k ∈ C.strip r i n}

theorem block_zero (i : OmegaOne) : C.blockStage r i 0 = wordLabel ⁻¹' C.part i := by
  ext k
  exact ⟨fun h ↦ h.elim id fun ⟨n, hn, _⟩ ↦ (Nat.not_lt_zero _ hn).elim, Or.inl⟩

theorem block_next (i : OmegaOne) (m : ℕ) :
    C.blockStage r i (m + 1) \ C.blockStage r i m = C.strip r i m := by
  ext k
  constructor
  · rintro ⟨h | ⟨n, hn, hh⟩, hm⟩
    · exact (hm (Or.inl h)).elim
    rcases (Nat.le_of_lt_succ hn).eq_or_lt with rfl | he
    · exact hh
    exact (hm (Or.inr ⟨n, he, hh⟩)).elim
  intro h
  refine ⟨Or.inr ⟨m, Nat.lt_succ_self _, h⟩, ?_⟩
  rintro (hm | ⟨n, hn, hh⟩)
  · exact (C.strip_inside r h).2 hm
  exact hn.ne (C.strip_index r hh h)

theorem block_mono {i j : OmegaOne} {m n : ℕ} (h : place i m ≤ place j n) :
    C.blockStage r i m ⊆* C.blockStage r j n := by
  rcases place_le.mp h with hij | ⟨rfl, hmn⟩
  · have hf := (C.mono hij.le).union (C.mono (succ_le_of_lt hij))
    apply (words.preimage_finite hf).subset
    rintro k ⟨hk | ⟨l, _, hl⟩, hh⟩
    · exact Or.inl ⟨hk, fun h' ↦ hh (Or.inl h')⟩
    exact Or.inr ⟨(C.strip_inside r hl).1, fun h' ↦ hh (Or.inl h')⟩
  refine AlmostSubset.subset_trans ?_ AlmostSubset.rfl
  rintro k (hk | ⟨l, hlt, hl⟩)
  · exact Or.inl hk
  exact Or.inr ⟨l, hlt.trans_le hmn, hl⟩

end TopologyByExample.GammaTowers.Chain
