/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedReal
public import TopologyByExample.Theorems.PolarizedSmall
public import TopologyByExample.Theorems.PolarizedDominating
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# The critical cardinal for polarized ω-cover partitions

The ultrafilter number gives the exact threshold for splitting finite
blocks. Combining with the dominating number gives the polarized threshold.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

open Cardinal CardinalCharacteristics SelectionPrinciples

/-- The least size of a set of reals failing to split finite blocks of an
ω-cover is the ultrafilter number. -/
theorem critical_splits :
    criticalRealCardinal (fun S ↦ Splits S) = ultrafilterNumber := by
  refine criticalRealCardinal_eq (fun _ h ↦ splits_of_small h) ?_
  obtain ⟨p, B, hb, he⟩ := exists_base
  obtain ⟨S, hs, hS⟩ := hb.real
  exact ⟨S, hs.trans he, hS⟩

/-- Below both bounds every second-countable space admits polarized
partitions of ω-covers. -/
theorem small_polarized {X : Type} [TopologicalSpace X] [SecondCountableTopology X]
    (h : #X < min dominatingNumber ultrafilterNumber) : Polarized X :=
  sufficient (small_omega_menger (lt_min_iff.mp h).1) (splits_of_small (lt_min_iff.mp h).2)

/-- The critical cardinality of the polarized partition relation for
subsets of the reals. -/
theorem critical :
    criticalRealCardinal (fun S ↦ Polarized S) = min dominatingNumber ultrafilterNumber := by
  refine criticalRealCardinal_eq (fun _ h ↦ small_polarized h) ?_
  rcases le_total dominatingNumber ultrafilterNumber with hl | hr
  · rw [min_eq_left hl]
    exact dominating_counterexample
  · rw [min_eq_right hr]
    obtain ⟨p, B, hb, he⟩ := exists_base
    obtain ⟨S, hs, hS⟩ := hb.real
    exact ⟨S, hs.trans he, fun h ↦ hS h.splits⟩

/-- If the ultrafilter number is smaller than the dominating number,
Menger finite powers do not suffice for the polarized relation. -/
theorem menger_counterexample (h : ultrafilterNumber < dominatingNumber) :
    ∃ S : Set ℝ, #S = ultrafilterNumber ∧
      (∀ n : ℕ, Wins .point .fin .sequence (Fin n → S)) ∧ ¬ Polarized S := by
  obtain ⟨p, B, hb, he⟩ := exists_base
  obtain ⟨S, hs, hS⟩ := hb.real
  have hcard := hs.trans he
  exact ⟨S, hcard, omega_selection_iff_fin.mp (small_omega_menger (hcard.trans_lt h)),
    fun h ↦ hS h.splits⟩

end TopologyByExample.PolarizedCovers
