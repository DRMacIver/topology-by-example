/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProperCoanalytic.Transport
public import TopologyByExample.Theorems.DescriptiveSetTheory.VidnyanszkyFromL
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# TBE-OP-0999 under constructibility

Under the axiom of constructibility, coanalytic induction rules out the proposed
universal set for the non-Borel coanalytic subsets of Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set MeasureTheory
open TopologyByExample.Forcing TopologyByExample.DescriptiveSetTheory

namespace TopologyByExample.OpenProblems.Solutions

open PorterWoodsMonkSetTheory

private theorem analytic_iff {X : Type} [TopologicalSpace X] {S : Set X} :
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

/-- Hjorth's negative answer to the Mauldin–Miller question in the constructible universe. -/
theorem tbeOp0999 (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}) :
    ¬UniversalPiOneOneSetForNonBorelPiOneOneSets := by
  have hx : ¬Countable (ℕ → ℕ) := by
    intro h
    obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → ℕ)
    obtain ⟨n, hn⟩ := hf fun i ↦ f i i + 1
    exact Nat.succ_ne_self _ (congrFun hn n).symm
  rintro ⟨U, hU, hu, h⟩
  apply ProperCoanalytic.not_universal (vidnyanszkyCoanalyticInduction_of_satisfies_axL hL) hx
  exact ⟨U, analytic_iff.mp hU, fun p hm ↦ (hu p).2 (IdealForcing.borel_iff.mpr hm),
    fun B hB hn ↦ h B (analytic_iff.mpr hB) fun hb ↦ hn (IdealForcing.borel_iff.mp hb)⟩

end TopologyByExample.OpenProblems.Solutions
