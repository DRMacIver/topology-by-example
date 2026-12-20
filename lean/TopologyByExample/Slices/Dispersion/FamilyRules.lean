/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Expanded
public import TopologyByExample.Theorems.UnionProfileFamily

/-!
# Dispersion constructions as catalogue profile families

The dispersion sign separates two union-closed families. With countable
dispersion both arc signs are negative. Without it, only one combination
of the arc, semilocal contractibility and fixed-point signs is omitted.

The catalogue uses one-based labels for changes and zero-based property indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Pilot

/-- The property predicate in the order required by the catalogue. -/
def property (X : Type) [TopologicalSpace X] (i : Fin 16) : Prop := (prop i).Holds X

/-- Read a sign after reversing the listed positions in the initial assignment. -/
def target (neg : List ℕ) (d : ℕ → Prop) (i : Fin 16) : Prop :=
  if i.val + 1 ∈ neg then d (i.val + 1) else ¬d (i.val + 1)

/-- Pass a recognition theorem to the catalogue in terms of sets of changes. -/
theorem certifyWith {accept : Signs → Prop}
    (realize : ∀ {r : Signs}, accept r → ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X)
    {seed : List ℕ → Prop} {neg fixed : List ℕ}
    (h : ∀ (ts : List (List ℕ)), (∀ t ∈ ts, seed t) →
      (∀ j ∈ fixed, ¬∃ t ∈ ts, j ∈ t) →
      ∀ r : Signs, (∀ i, r.toRow i = true ↔ target neg (fun j ↦ ∃ t ∈ ts, j ∈ t) i) →
        accept r) : UnionProfileFamily 16 property seed neg fixed := by
  classical
  intro ts hs hf
  let p := target neg (fun j ↦ ∃ t ∈ ts, j ∈ t)
  let r : Slices.Row 16 := fun i ↦ decide (p i)
  have hr : ∀ i, (fromRow r).toRow i = true ↔ p i := by
    rw [show (fromRow r).toRow = r from rowEquiv.apply_symm_apply r]
    exact fun _ ↦ decide_eq_true_iff
  obtain ⟨X, top, hx⟩ := realize (h ts hs hf _ hr)
  exact ⟨X, top, fun i ↦ (matches_iff.mp hx i).trans (hr i)⟩

namespace Undispersed

/-- Losing arc connectedness requires at least one of the other three changes. -/
abbrev seed (t : List ℕ) : Prop := 14 ∈ t → 7 ∈ t ∨ 8 ∈ t ∨ 15 ∈ t

/-- Realise all unions of changes without countable dispersion. -/
theorem realise : UnionProfileFamily 16 property seed [6] [6] := by
  apply certifyWith (accept := Expanded.accepts) Expanded.realize_of_accepts
  intro ts hs hf r h
  let d := fun j : ℕ ↦ ∃ t ∈ ts, j ∈ t
  have hd : r.D = true ↔ d 6 := h 5
  have hl : r.l = true ↔ ¬d 7 := h 6
  have hm : r.m = true ↔ ¬d 8 := h 7
  have ha : r.A = true ↔ ¬d 14 := h 13
  have hF : r.F = true ↔ ¬d 15 := h 14
  refine .inl ⟨Bool.eq_false_iff.mpr (mt hd.mp (hf 6 (by decide))), ?_⟩
  intro l m f
  apply ha.mpr
  rintro ⟨t, ht, u⟩
  rcases hs t ht u with v | v | v
  · exact hl.mp l ⟨t, ht, v⟩
  · exact hm.mp m ⟨t, ht, v⟩
  · exact hF.mp f ⟨t, ht, v⟩

/-- Change α₁. -/
theorem alpha : seed [1] := by simp [seed]
/-- Change Baireness. -/
theorem baire : seed [2] := by simp [seed]
/-- Change countable dimension. -/
theorem dimension : seed [3] := by simp [seed]
/-- Change countable π-weight. -/
theorem piWeight : seed [4] := by simp [seed]
/-- Change finite generation. -/
theorem generation : seed [5] := by simp [seed]
/-- Change local arc connectedness. -/
theorem localArcs : seed [7] := by simp [seed]
/-- Change semilocal contractibility. -/
theorem semilocal : seed [8] := by simp [seed]
/-- Change strong paracompactness. -/
theorem strong : seed [9] := by simp [seed]
/-- Change subparacompactness. -/
theorem subpara : seed [10] := by simp [seed]
/-- Change torsion-freeness. -/
theorem torsion : seed [11] := by simp [seed]
/-- Change first homology. -/
theorem homology : seed [12] := by simp [seed]
/-- Change the weight bound. -/
theorem weight : seed [13] := by simp [seed]
/-- Change the fixed-point sign. -/
theorem fixed : seed [15] := by simp [seed]
/-- Change the cut point sign. -/
theorem cut : seed [16] := by simp [seed]
/-- Lose both arc signs. -/
theorem product : seed [7, 14] := by simp [seed]
/-- Lose arc connectedness and semilocal contractibility. -/
theorem restricted : seed [8, 14] := by simp [seed]
/-- Lose arc connectedness and the fixed-point property. -/
theorem double : seed [14, 15] := by simp [seed]

end Undispersed

namespace Bridges

/-- Dependencies among changes in the countable-dispersion constructions. -/
abbrev seed (t : List ℕ) : Prop :=
  (11 ∈ t → 10 ∈ t) ∧ (12 ∈ t → 10 ∈ t ∨ 15 ∈ t) ∧
  (5 ∈ t → 8 ∈ t ∨ 15 ∈ t ∧ (16 ∈ t ∨ 10 ∈ t ∨ 12 ∈ t)) ∧ (16 ∈ t → 15 ∈ t)

/-- Realise all unions of changes by bridges and sums. -/
theorem realise : UnionProfileFamily 16 property seed [7, 14] [6, 7, 14] := by
  apply certifyWith (accept := Expanded.accepts) Expanded.realize_of_accepts
  intro ts hs hf r h
  let d := fun j : ℕ ↦ ∃ t ∈ ts, j ∈ t
  have hg : r.g = true ↔ ¬d 5 := h 4
  have hd : r.D = true ↔ ¬d 6 := h 5
  have hl : r.l = true ↔ d 7 := h 6
  have hm : r.m = true ↔ ¬d 8 := h 7
  have hc : r.c = true ↔ ¬d 10 := h 9
  have ht : r.t = true ↔ ¬d 11 := h 10
  have hh : r.h = true ↔ ¬d 12 := h 11
  have ha : r.A = true ↔ d 14 := h 13
  have hF : r.F = true ↔ ¬d 15 := h 14
  have hC : r.C = true ↔ ¬d 16 := h 15
  refine .inr ⟨hd.mpr (hf 6 (by decide)), Bool.eq_false_iff.mpr (mt hl.mp (hf 7 (by decide))),
    Bool.eq_false_iff.mpr (mt ha.mp (hf 14 (by decide))), ?_, ?_, ?_, ?_⟩
  · intro hn u
    obtain ⟨t, e, v⟩ := not_not.mp (mt ht.mpr hn)
    exact hc.mp u ⟨t, e, (hs t e).1 v⟩
  · intro hn
    obtain ⟨t, e, v⟩ := not_not.mp (mt hh.mpr hn)
    rcases (hs t e).2.1 v with k | k
    · exact .inl fun u ↦ hc.mp u ⟨t, e, k⟩
    · exact .inr fun u ↦ hF.mp u ⟨t, e, k⟩
  · intro hn
    obtain ⟨t, e, v⟩ := not_not.mp (mt hg.mpr hn)
    rcases (hs t e).2.2.1 v with k | ⟨k, q⟩
    · exact .inl fun u ↦ hm.mp u ⟨t, e, k⟩
    refine .inr ⟨fun u ↦ hF.mp u ⟨t, e, k⟩, ?_⟩
    rcases q with j | j | j
    · exact .inl fun u ↦ hC.mp u ⟨t, e, j⟩
    · exact .inr (.inl fun u ↦ hc.mp u ⟨t, e, j⟩)
    · exact .inr (.inr fun u ↦ hh.mp u ⟨t, e, j⟩)
  · intro hn u
    obtain ⟨t, e, v⟩ := not_not.mp (mt hC.mpr hn)
    exact hF.mp u ⟨t, e, (hs t e).2.2.2 v⟩

/-- Change α₁. -/
theorem alpha : seed [1] := by simp [seed]
/-- Change Baireness. -/
theorem baire : seed [2] := by simp [seed]
/-- Change countable dimension. -/
theorem dimension : seed [3] := by simp [seed]
/-- Change countable π-weight. -/
theorem piWeight : seed [4] := by simp [seed]
/-- Change semilocal contractibility. -/
theorem semilocal : seed [8] := by simp [seed]
/-- Insert the noncompact metric star. -/
theorem strong : seed [9] := by simp [seed]
/-- Lose subparacompactness. -/
theorem subpara : seed [10] := by simp [seed]
/-- Change the weight bound. -/
theorem weight : seed [13] := by simp [seed]
/-- Lose the fixed-point property. -/
theorem fixed : seed [15] := by simp [seed]
/-- Add an isolated point. -/
theorem point : seed [15, 16] := by simp [seed]
/-- Add the finite torsion example. -/
theorem torsion : seed [10, 11] := by simp [seed]
/-- Add the finite disc example. -/
theorem disc : seed [10, 12] := by simp [seed]
/-- Attach a circle. -/
theorem circle : seed [12, 15] := by simp [seed]
/-- Use a shrinking sine bouquet. -/
theorem fan : seed [5, 8] := by simp [seed]
/-- Add infinitely many isolated points. -/
theorem naturals : seed [5, 15, 16] := by simp [seed]
/-- Use the double suspension of a countable antichain. -/
theorem suspension : seed [5, 10, 15] := by simp [seed]
/-- Use a bouquet of circles. -/
theorem bouquet : seed [5, 12, 15] := by simp [seed]

end Bridges

end TopologyByExample.Pilot
