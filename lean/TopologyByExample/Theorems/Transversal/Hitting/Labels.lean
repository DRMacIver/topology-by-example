/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Hull
public import TopologyByExample.Theorems.Transversal.Hitting.Unions
public import TopologyByExample.Theorems.Transversal.Hitting.EscapingGraphs
public import TopologyByExample.Theorems.Transversal.Hitting.StringModel
public import TopologyByExample.Theorems.AlphaTriple.Realization
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaTriple.Basic
import Mathlib.Tactic.TypeStar

/-!
# Which ideals can be cofinite row ideals?

When 𝔟 = 𝔠 the double orthogonal condition is sharp, even with both
other row ideals full. This yields an exact array formulation of the
small hitting principle for nonmeagre families and an obstruction to
the universal realisation of triples.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

open Triple TallIdeal

variable {X : Type*} [TopologicalSpace X] {x : X} {B H T : Set (Set ℕ)}

/-- The necessary closure condition applies to the first coordinate of every triple. -/
theorem Triple.Displays.closed (h : Displays x B H T) : ClosedBelowBounding B := by
  obtain ⟨s, hs, -, rfl, -⟩ := h
  exact rowIdeal.closedBelowBounding hs

/-- The exact condition on the cofinite ideal under 𝔟 = 𝔠. -/
theorem display_cofinite_iff (hbc : boundingNumber = 𝔠) (B : Set (Set ℕ)) :
    (∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y),
      Ground y ∧ Displays y B Set.univ Set.univ) ↔ ClosedBelowBounding B := by
  refine ⟨?_, RowGraphs.display hbc⟩
  rintro ⟨_, _, _, -, hd⟩
  exact hd.closed

/-- Nonmeagreness on just one array already implies fullness under the
small hitting principle for nonmeagre families. -/
theorem NonmeagreHittingBelowBounding.full (h : NonmeagreHittingBelowBounding)
    {s : ℕ → Set X} (hs : Rows x s) (hn : ¬ IsMeagre (codes (rowIdeal .cofinite x s))) :
    rowIdeal .cofinite x s = Set.univ :=
  nonmeagre_iff_full.mp h _ (rowIdeal.closedBelowBounding hs) hn

/-- In the converse it suffices to consider countable one-point extensions
and arrays with the two weaker ideals full. -/
theorem nonmeagre_iff_display (hbc : boundingNumber = 𝔠) :
    NonmeagreHittingBelowBounding ↔
      ∀ (Y : Type) [TopologicalSpace Y] (y : Y), Ground y → ∀ I : Set (Set ℕ),
        Displays y I Set.univ Set.univ → ¬ IsMeagre (codes I) → I = Set.univ := by
  rw [nonmeagre_iff_full]
  constructor
  · exact fun h _ _ _ _ I hd ↦ h I hd.closed
  intro h I hi
  obtain ⟨Y, t, y, hy, hd⟩ := RowGraphs.display hbc hi
  exact h Y y hy I hd

/-- The Cohen hypothesis rules out the nonmeagre hitting hypothesis
even though both imply the first collapse. -/
theorem cohen_not_nonmeagre (h : SetTheory.CohenRowTraces.Hypothesis) :
    ¬ NonmeagreHittingBelowBounding := by
  intro hn
  exact (hn.p_lt.trans_eq h.bounding).not_ge aleph_one_le_pseudoIntersectionNumber

/-- The positive clause in the string extension forces the strict inequality. -/
theorem StringPrinciples.p_lt (h : StringPrinciples) :
    pseudoIntersectionNumber < boundingNumber :=
  h.separation.1.p_lt

/-- Universality even for the first coordinate of a triple implies 𝔭 = 𝔟.
The other two coordinates need not be prescribed. -/
theorem p_eq_b_of_all_cofinite
    (h : ∀ I : Set (Set ℕ), WeakLaw I → ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y)
      (s : ℕ → Set Y), Rows y s ∧ rowIdeal .cofinite y s = I) :
    pseudoIntersectionNumber = boundingNumber := by
  apply RowPseudo.all_iff.mp
  intro I hi
  obtain ⟨Y, t, y, s, hs, rfl⟩ := h I hi
  exact rowIdeal.closedBelowBounding hs

/-- Universality of the three coordinates, without the extra optimality requirement,
is already equivalent to 𝔭 = 𝔠 when 𝔟 = 𝔠. -/
theorem all_triples_iff (hbc : boundingNumber = 𝔠) :
    (∀ B H T : Set (Set ℕ), Nested B H T →
      ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Displays y B H T) ↔
      pseudoIntersectionNumber = 𝔠 := by
  constructor
  · intro h
    refine Eq.trans (RowPseudo.all_iff.mp ?_) hbc
    intro I hi
    obtain ⟨_, _, _, hd⟩ := h I I I ⟨hi, hi, hi, Subset.rfl, Subset.rfl⟩
    exact hd.closed
  exact fun he B H T ↦ (displays_iff he B H T).mpr

end TopologyByExample.Alpha
