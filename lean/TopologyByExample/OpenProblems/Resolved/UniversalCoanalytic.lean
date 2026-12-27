/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniversalCoanalytic.Universal
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# TBE-OP-0999 under difference-of-analytic determinacy

Apply the universal-set theorem to Baire space. The game hypothesis is a
fragment of projective determinacy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set MeasureTheory
open TopologyByExample.UniversalCoanalytic

namespace TopologyByExample.OpenProblems.Solutions

open PorterWoodsMonkSetTheory

private theorem analytic_iff_analyticSet {X : Type} [TopologicalSpace X] {S : Set X} :
    IsAnalyticSet S ↔ AnalyticSet S := by
  constructor
  · rintro (rfl | ⟨f, hf, rfl⟩)
    · exact analyticSet_empty
    · exact analyticSet_range_of_polishSpace hf
  · intro h
    obtain ⟨Y, tY, hY, g, hg, hr⟩ := analyticSet_iff_exists_polishSpace_range.mp h
    cases isEmpty_or_nonempty Y with
    | inl hi => exact Or.inl (hr.symm.trans (range_eq_empty g))
    | inr hn =>
      obtain ⟨f, hf, hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
      exact Or.inr ⟨g ∘ f, hg.comp hf, (hs.range_comp g).trans hr⟩

/-- A positive answer to Mauldin's question assuming determinacy for games
whose payoffs are differences of analytic sets. -/
theorem tbeOp0999_of_determinacy (hd : DifferenceDeterminacy) :
    UniversalPiOneOneSetForNonBorelPiOneOneSets := by
  obtain ⟨U, hU, hs, he⟩ := universal hd not_countable_baire
  exact ⟨U, analytic_iff_analyticSet.mpr hU,
    fun p ↦ ⟨analytic_iff_analyticSet.mpr (hs p).1,
      fun h ↦ (hs p).2 (IdealForcing.borel_iff.mp h)⟩,
    fun A hA hn ↦ he A (analytic_iff_analyticSet.mp hA)
      fun h ↦ hn (IdealForcing.borel_iff.mpr h)⟩

end TopologyByExample.OpenProblems.Solutions
