/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphOrdered
public import TopologyByExample.Theorems.SparseTwin012

/-!
# The injection graph on the first uncountable ordinal

At every label β inject its predecessors into the natural numbers.
These injections give high crossings between all uncountable subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Injections

open Set Cardinal DowkerAlephTwo

/-- Number the predecessors of each countable ordinal. -/
def number (y : Omega1) : Iio y ↪ ℕ :=
  ((Cardinal.le_def _ _).mp (by
    rw [mk_nat]
    exact le_aleph0_iff_set_countable.mpr (countable_Iio_omega1 y))).some

/-- The level recorded on an increasing pair. -/
def level (x y : Omega1) : ℕ :=
  if h : x < y then number y ⟨x, h⟩ else 0

/-- One edge from each predecessor, placed at its assigned level at both ends. -/
def graph : Data Omega1 := ordered level

theorem crossings : graph.Crossings ℵ₀ := by
  apply ordered_crossings
  intro S T hs ht n
  obtain ⟨s⟩ := (Cardinal.le_def ℕ S).mp (by rw [mk_nat]; exact hs.le)
  have hc (i : ℕ) : (Iic (s i).val).Countable := by
    rw [← insert_Iio]
    exact (countable_Iio_omega1 _).insert _
  have hy : ∃ y ∈ T, ∀ i, (s i).val < y := by
    by_contra! h
    apply ht.not_ge
    refine le_aleph0_iff_set_countable.mpr ((countable_iUnion hc).mono fun y h' ↦ ?_)
    obtain ⟨i, hi⟩ := h y h'
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨y, hy, hb⟩ := hy
  let u (i : ℕ) : Iio y := ⟨(s i).val, hb i⟩
  have h : Function.Injective u := fun i j h ↦
    s.injective (Subtype.ext (congrArg (fun z : Iio y ↦ z.val) h))
  have hi : ∃ i, n ≤ number y (u i) := by
    by_contra! hn
    have : Finite ℕ := Finite.of_injective (fun i ↦ (⟨number y (u i), hn i⟩ : Fin n))
      fun _ _ he ↦ h ((number y).injective (congrArg Fin.val he))
    exact _root_.not_finite ℕ
  obtain ⟨i, hi⟩ := hi
  refine ⟨_, (s i).property, _, hy, hb i, ?_⟩
  simpa only [level, dite_eq_left (hb i)] using hi

end TopologyByExample.MooreGraphs.Injections
