/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Readings.Levels

/-!
# Coded arrays cheap along a test

The sum of the probabilities on the graph is bounded by a geometric
series. Since each event can be put at one level of the tree, we need
only a single set of words of finite weight.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter MeasureTheory
open scoped ENNReal

namespace TopologyByExample.Alpha.Transversal.Readings

open Forcing PartitionTight FairBits OldReals

open RandomGuess (weight weight_mono weight_diagonal_ne_top le_length)

variable {D : Set (Set ℕ)} {E : ℕ × ℕ → Set Stream} {z : Stream}

/-- The graph of a function as a predicate. -/
def Graph {α β : Type} (f : α → β) (p : α × β) : Prop := f p.1 = p.2

/-- A graph across a strictly increasing sequence of columns. -/
structure Test (D : Set (Set ℕ)) where
  /-- The points of the graph. -/
  t : ℕ → ℕ × ℕ
  /-- The column numbers strictly increase. -/
  strict : StrictMono (fun j ↦ (t j).1)
  /-- The entire graph can be read arithmetically. -/
  old : Ar D (Graph t)

theorem Coded.avoids (h : Coded D E) (hD : ArithClosed D) (hz : Passes D z)
    (T : Test D) (hc : ∀ᶠ i in atTop, bits (E (T.t i)) ≤ 2⁻¹ ^ i) :
    {i | z ∈ E (T.t i)}.Finite := by
  obtain ⟨S, hs, hm, he⟩ := h.words hD
  obtain ⟨N, hn⟩ := eventually_atTop.mp hc
  let W := {s : Str | ∃ i, N ≤ i ∧ s ∈ S (T.t i)}
  have hw : Ar D (fun s ↦ s ∈ W) := by
    obtain ⟨Q, hQ, hq⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar D Q ∧
        ∀ d s, s ∈ S d ↔ Q (d, s) := ⟨_, hs, fun _ _ ↦ Iff.rfl⟩
    have ha : Ar D fun s : Str ↦ ∃ i d, N ≤ i ∧ Graph T.t (i, d) ∧ Q (d, s) := by
      arith hD [T.old, hQ]
    exact ha.of_iff fun s ↦ by simp [W, Graph, hq]
  have hs' (i) (hi : N ≤ i) : weight (S (T.t i)) ≤ 2⁻¹ ^ i :=
    (he _).trans_le (hn i hi)
  let F (_ i : ℕ) := if N ≤ i then S (T.t i) else ∅
  have hf (i j) : weight (F i j) ≤ 2⁻¹ ^ j := by
    unfold F
    split
    · exact hs' _ ‹_›
    simp [weight]
  have hu : weight W ≠ ∞ := by
    refine ne_top_of_le_ne_top (weight_diagonal_ne_top hf) (weight_mono ?_)
    rintro s ⟨i, hi, hsi⟩
    exact ⟨i, i, le_rfl, by simpa only [F, ite_eq_left hi] using hsi⟩
  obtain ⟨M, hM⟩ := eventually_atTop.mp (hz W hw hu)
  refine (finite_Iio (max N M)).subset fun i hi ↦ ?_
  change i < max N M
  refine lt_of_not_ge fun he ↦ ?_
  have hi' : z ∈ hits (S (T.t i)) := (hm _).symm ▸ hi
  obtain ⟨l, hl⟩ := hi'
  have hN := (le_max_left _ _).trans he
  have hg := le_length hl (hs' i hN)
  rw [length_seg] at hg
  exact hM l (((le_max_right _ _).trans he).trans hg) ⟨i, hN, hl⟩

end TopologyByExample.Alpha.Transversal.Readings
