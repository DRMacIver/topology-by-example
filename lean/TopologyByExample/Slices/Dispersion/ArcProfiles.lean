/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.FamilyRules
public import TopologyByExample.Slices.Dispersion.DisjointChoices
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Countable dispersion profiles with local or global arcs

In the connected families the last interval bridge gives a cut point.
Separate these according to local arc connectedness. The remaining family
consists of disconnected locally arc-connected sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Pilot

private theorem preserve {ts : List (List ℕ)} {i j : ℕ} {p q : Prop}
    (hi : p ↔ ¬∃ t ∈ ts, i ∈ t) (hj : q ↔ ¬∃ t ∈ ts, j ∈ t)
    (h : ∀ t ∈ ts, j ∈ t → i ∈ t) : p → q := by
  intro hp
  apply hj.mpr
  rintro ⟨t, ht, he⟩
  exact hi.mp hp ⟨t, ht, h t ht he⟩

namespace LocalRows

/-- In these locally arc-connected bridges, failure of Baireness forces failure of
the fixed point property. -/
abbrev seed (t : List ℕ) : Prop :=
  (2 ∈ t → 15 ∈ t) ∧ (14 ∈ t → 15 ∈ t) ∧ (12 ∈ t → 15 ∈ t) ∧
    (5 ∈ t → 12 ∈ t) ∧ (8 ∈ t → 5 ∈ t) ∧ (13 ∈ t → 9 ∈ t ∧ 14 ∈ t)

/-- Realise the locally arc-connected bridges with a countable dispersion set. -/
theorem realise : UnionProfileFamily 16 property seed [] [3, 4, 6, 7, 10, 11, 16] := by
  apply certifyWith (accept := arcAccepts) arcRows
  intro ts hs hf r h
  let d := fun j : ℕ ↦ ∃ t ∈ ts, j ∈ t
  have hb : r.b = true ↔ ¬d 2 := h 1
  have hg : r.g = true ↔ ¬d 5 := h 4
  have hm : r.m = true ↔ ¬d 8 := h 7
  have hs' : r.s = true ↔ ¬d 9 := h 8
  have hh : r.h = true ↔ ¬d 12 := h 11
  have hw : r.w = true ↔ ¬d 13 := h 12
  have ha : r.A = true ↔ ¬d 14 := h 13
  have he : r.F = true ↔ ¬d 15 := h 14
  refine ⟨(h 2).mpr (hf 3 (by decide)), (h 3).mpr (hf 4 (by decide)),
    (h 5).mpr (hf 6 (by decide)), (h 9).mpr (hf 10 (by decide)),
    (h 10).mpr (hf 11 (by decide)), (h 15).mpr (hf 16 (by decide)), ?_,
    preserve hh hg (fun t ht ↦ (hs t ht).2.2.2.1),
    preserve hg hm (fun t ht ↦ (hs t ht).2.2.2.2.1), ?_⟩
  · intro f
    exact ⟨preserve he ha (fun t ht ↦ (hs t ht).2.1) f,
      preserve he hh (fun t ht ↦ (hs t ht).2.2.1) f,
      fun _ ↦ preserve he hb (fun t ht ↦ (hs t ht).1) f⟩
  · intro hn
    obtain ⟨t, ht, h₁₃⟩ := not_not.mp (mt hw.mpr hn)
    obtain ⟨h₉, h₁₄⟩ := (hs t ht).2.2.2.2.2 h₁₃
    exact ⟨fun s ↦ hs'.mp s ⟨t, ht, h₉⟩, fun a ↦ ha.mp a ⟨t, ht, h₁₄⟩⟩

/-- Add the countable weak star. -/
theorem alpha : seed [1] := by simp [seed]
/-- Use the meagre tree and the line. -/
theorem tree : seed [2, 15] := by simp [seed]
/-- Add the uniform bouquet. -/
theorem bouquet : seed [5, 12, 15] := by simp [seed]
/-- Add the Hawaiian earring. -/
theorem earring : seed [5, 8, 12, 15] := by simp [seed]
/-- Insert the noncompact metric star. -/
theorem strong : seed [9] := by simp [seed]
/-- Add a circle. -/
theorem circle : seed [12, 15] := by simp [seed]
/-- Use more than continuum many origins. -/
theorem origins : seed [9, 13, 14, 15] := by simp [seed]
/-- Double an endpoint and attach the line. -/
theorem double : seed [14, 15] := by simp [seed]
/-- Add the real line. -/
theorem fixed : seed [15] := by simp [seed]

assert_standard_axioms realise

end LocalRows

namespace GlobalRows

/-- In this family Baireness is independent of the fixed point sign. -/
abbrev seed (t : List ℕ) : Prop :=
  (12 ∈ t → 15 ∈ t) ∧ (5 ∈ t → 12 ∈ t) ∧ (8 ∈ t → 5 ∈ t)

/-- Realise arc-connected bridges which fail local arc connectedness. -/
theorem realise :
    UnionProfileFamily 16 property seed [7] [3, 4, 6, 7, 10, 11, 13, 14, 16] := by
  apply certifyWith (accept := arcAccepts) arcRows
  intro ts hs hf r h
  let d := fun j : ℕ ↦ ∃ t ∈ ts, j ∈ t
  have hg : r.g = true ↔ ¬d 5 := h 4
  have hl : r.l = true ↔ d 7 := h 6
  have hm : r.m = true ↔ ¬d 8 := h 7
  have hh : r.h = true ↔ ¬d 12 := h 11
  have he : r.F = true ↔ ¬d 15 := h 14
  refine ⟨(h 2).mpr (hf 3 (by decide)), (h 3).mpr (hf 4 (by decide)),
    (h 5).mpr (hf 6 (by decide)), (h 9).mpr (hf 10 (by decide)),
    (h 10).mpr (hf 11 (by decide)), (h 15).mpr (hf 16 (by decide)), ?_,
    preserve hh hg (fun t ht ↦ (hs t ht).2.1), preserve hg hm (fun t ht ↦ (hs t ht).2.2),
    fun hn ↦ (hn ((h 12).mpr (hf 13 (by decide)))).elim⟩
  exact fun f ↦ ⟨(h 13).mpr (hf 14 (by decide)), preserve he hh (fun t ht ↦ (hs t ht).1) f,
    fun l ↦ (hf 7 (by decide) (hl.mp l)).elim⟩

/-- Add the countable weak star. -/
theorem alpha : seed [1] := by simp [seed]
/-- Add the rational cone. -/
theorem baire : seed [2] := by simp [seed]
/-- Add the uniform bouquet. -/
theorem bouquet : seed [5, 12, 15] := by simp [seed]
/-- Add the Hawaiian earring. -/
theorem earring : seed [5, 8, 12, 15] := by simp [seed]
/-- Insert the noncompact metric star. -/
theorem strong : seed [9] := by simp [seed]
/-- Add a circle. -/
theorem circle : seed [12, 15] := by simp [seed]
/-- Add the real line. -/
theorem fixed : seed [15] := by simp [seed]

assert_standard_axioms realise

end GlobalRows

namespace SumRows

/-- Large weight comes either from a large discrete summand or from many origins. -/
abbrev seed (t : List ℕ) : Prop :=
  (4 ∈ t → 5 ∈ t) ∧ (8 ∈ t → 5 ∈ t ∧ 12 ∈ t) ∧ (13 ∈ t → 4 ∈ t ∨ 9 ∈ t)

/-- Realise the locally arc-connected disconnected sums. -/
theorem realise :
    UnionProfileFamily 16 property seed [14, 15, 16] [3, 6, 7, 10, 11, 14, 15, 16] := by
  apply certifyWith (accept := sumAccepts) sumRows
  intro ts hs hf r h
  let d := fun j : ℕ ↦ ∃ t ∈ ts, j ∈ t
  have hp : r.p = true ↔ ¬d 4 := h 3
  have hg : r.g = true ↔ ¬d 5 := h 4
  have hm : r.m = true ↔ ¬d 8 := h 7
  have hs' : r.s = true ↔ ¬d 9 := h 8
  have hh : r.h = true ↔ ¬d 12 := h 11
  have hw : r.w = true ↔ ¬d 13 := h 12
  have ha : r.A = true ↔ d 14 := h 13
  have he : r.F = true ↔ d 15 := h 14
  have hc : r.C = true ↔ d 16 := h 15
  refine ⟨(h 2).mpr (hf 3 (by decide)), (h 5).mpr (hf 6 (by decide)),
    (h 9).mpr (hf 10 (by decide)), (h 10).mpr (hf 11 (by decide)),
    Bool.eq_false_iff.mpr (mt ha.mp (hf 14 (by decide))),
    Bool.eq_false_iff.mpr (mt he.mp (hf 15 (by decide))),
    Bool.eq_false_iff.mpr (mt hc.mp (hf 16 (by decide))),
    preserve hg hp (fun t ht ↦ (hs t ht).1), ?_, ?_⟩
  · intro hn
    obtain ⟨t, ht, h₈⟩ := not_not.mp (mt hm.mpr hn)
    obtain ⟨h₅, h₁₂⟩ := (hs t ht).2.1 h₈
    exact ⟨fun g ↦ hg.mp g ⟨t, ht, h₅⟩, fun a ↦ hh.mp a ⟨t, ht, h₁₂⟩⟩
  · rintro ⟨p, s⟩
    apply hw.mpr
    rintro ⟨t, ht, h₁₃⟩
    rcases (hs t ht).2.2 h₁₃ with e | e
    · exact hp.mp p ⟨t, ht, e⟩
    · exact hs'.mp s ⟨t, ht, e⟩

/-- Add the countable weak star. -/
theorem alpha : seed [1] := by simp [seed]
/-- Add the meagre tree. -/
theorem baire : seed [2] := by simp [seed]
/-- Add continuum many isolated points. -/
theorem uncountable : seed [4, 5] := by simp [seed]
/-- Add countably infinitely many isolated points. -/
theorem naturals : seed [5] := by simp [seed]
/-- Add the Hawaiian earring. -/
theorem earring : seed [5, 8, 12] := by simp [seed]
/-- Insert the noncompact metric star. -/
theorem strong : seed [9] := by simp [seed]
/-- Add a circle. -/
theorem circle : seed [12] := by simp [seed]
/-- Add a discrete summand larger than the continuum. -/
theorem large : seed [4, 5, 13] := by simp [seed]
/-- Use more than continuum many origins. -/
theorem origins : seed [9, 13] := by simp [seed]

assert_standard_axioms realise

end SumRows

end TopologyByExample.Pilot
