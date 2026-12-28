/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.LudwigRows

/-!
# Matching the finite tests at a later point

Apply the stationary root lemma from TBE-OP-0838 to the **cutoffs**,
not to the labels. Low cutoffs are all below a fixed bound. For the
others choose one interpolation parameter realizing the desired bits.
Since there are fewer colours than indices, this parameter can be
fixed on a stationary set. The block colouring supplies a pair realizing it.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Ludwig.Data

open TopologyByExample.OpenProblems.Solutions.TbeOp0838 Set Order
open Cardinal hiding univ

variable (D : Data)

/-- An earlier member of any high family realizes the tests prescribed
at some later member of a second high family. -/
theorem match_later (x y : Index → Index) (hx : ∀ i, i ≤ x i) (hy : ∀ i, i ≤ y i)
    (F : Index → Finset Label) :
    ∃ i j, x i < j ∧ ∀ l ∈ F j, D.Match (x i) (y j) l := by
  classical
  let C (i : Index) := (fun l : Label ↦ l.1) '' (F i : Set Label)
  have hc (i) : (C i).Countable := (F i).countable_toSet.image _
  obtain ⟨S, -, hs, R, hr, hR⟩ := stationary_root countable_power_M C hc
    stationary_E (Subset.refl _)
  obtain ⟨b, hb⟩ := gt_countable hr
  choose q hq using fun i ↦ D.hit (F i) (fun l ↦ y i ∈ D.target l)
  obtain ⟨p, hp⟩ := stationary_fiber hs ((mk_ix M).trans_lt (lt_succ M)) q
  let B (i : Index) := insert i (insert (x i) (C i ∩ Ici i))
  let P (A : Set Index) := ∃ i ∈ S, b < i ∧ q i = p ∧ A = B i
  have small (A : Set Index) (h : P A) : A.Countable := by
    obtain ⟨i, -, -, -, rfl⟩ := h
    exact (((hc i).mono inter_subset_left).insert _).insert _
  have high (a : Index) : ∃ A, P A ∧ ∀ z ∈ A, a < z := by
    obtain ⟨s, hs'⟩ := exists_gt (max a b)
    obtain ⟨i, hi, hsi⟩ := hp.isCofinal s
    have hai := (le_max_left a b).trans_lt (hs'.trans_le hsi)
    have hbi := (le_max_right a b).trans_lt (hs'.trans_le hsi)
    refine ⟨B i, ⟨i, hi.1, hbi, hi.2, rfl⟩, ?_⟩
    rintro z (rfl | rfl | hz)
    · exact hai
    · exact hai.trans_le (hx _)
    exact hai.trans_le hz.2
  obtain ⟨A, B', ha, hb', hcol⟩ := D.blocks P small high p
  obtain ⟨i, -, hi, -, rfl⟩ := ha
  obtain ⟨j, hj, hj', hjp, rfl⟩ := hb'
  have hxB : x i ∈ B i := mem_insert_of_mem _ (mem_insert _ _)
  refine ⟨i, j, (hcol _ hxB j (mem_insert _ _)).1, ?_⟩
  intro l hl
  have hlc : l.1 ∈ C j := mem_image_of_mem _ hl
  rcases lt_or_ge l.1 j with h | h
  · have hlb := hb l.1 ((hR j hj).subset ⟨hlc, h⟩)
    exact Or.inr (Or.inl ⟨hlb.trans (hi.trans_le (hx i)), hlb.trans (hj'.trans_le (hy j))⟩)
  have hmem : l.1 ∈ B j := mem_insert_of_mem _ (mem_insert_of_mem _ ⟨hlc, h⟩)
  obtain ⟨hlt, he⟩ := hcol _ hxB _ hmem
  refine Or.inr (Or.inr ⟨hlt, ?_⟩)
  unfold bit
  rw [he, ← hjp, hq j l hl]

/-- Two disjoint closed sets cannot both be unbounded. -/
theorem bounded_or {U : Set Index} (hu : D.Allowed U) :
    (∃ b, U ⊆ Iio b) ∨ ∃ b, Uᶜ ⊆ Iio b := by
  by_contra! h
  have large {A : Set Index} (hn : ∀ b : Index, ¬ A ⊆ Iio b) :
      ∀ i : Index, ∃ x ∈ A, i ≤ x := fun i ↦ by
    obtain ⟨x, hx, hx'⟩ := not_subset.mp (hn i)
    exact ⟨x, hx, le_of_not_gt hx'⟩
  choose x hx gx using large h.2
  choose y hy gy using large h.1
  choose F hf using fun i ↦ hu _ (hy i)
  obtain ⟨i, j, -, hm⟩ := D.match_later x y gx gy F
  exact hx i (hf j (x i) hm)

end TopologyByExample.OpenProblems.Resolved.Ludwig.Data
