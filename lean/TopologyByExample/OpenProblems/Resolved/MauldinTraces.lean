/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Theorems.BorelTraces.Real

/-!
# The descriptive-set reduction of Mauldin's question

The last step of A. W. Miller, *On relatively analytic and Borel
subsets*, Theorem 8, with the two model-dependent hypotheses explicit.
This gives the catalogue witness conditional on those hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.MauldinTraces

open Set Topology MeasureTheory Cardinal BorelTraces EncyclopediaAndHandbook

private theorem measurable {X : Type} [TopologicalSpace X] {D : Set X}
    (h : IsBorelSet D) : MeasurableSet[borel X] D := by
  let : MeasurableSpace X := borel X
  have : BorelSpace X := ⟨rfl⟩
  exact h {A | MeasurableSet A} (fun _ ho ↦ ho.measurableSet)
    (fun A hc ↦ (show MeasurableSet A from hc).compl) (fun f hu ↦ MeasurableSet.iUnion (f := f) hu)

/-- Open sets start at rank zero in the catalogue convention. -/
theorem rank_two {X : Type} [TopologicalSpace X] {D : Set X} (h : SigmaThree D) :
    IsBorelAdditiveOfRank X 2 D := by
  intro H h0 hstep
  obtain ⟨U, hu, rfl⟩ := h
  apply hstep
  intro n
  refine ⟨1, one_lt_two, ?_⟩
  obtain ⟨V, hv, e⟩ := (hu n).eq_iInter_nat
  rw [e, compl_iInter]
  apply hstep
  intro j
  refine ⟨0, zero_lt_one, ?_⟩
  rw [compl_compl]
  exact h0 _ (hv j)

private theorem analytic {A : Set ℝ} (h : AnalyticSet A) : IsAnalyticSet A := by
  obtain ⟨X, tX, pX, f, hf, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp h
  cases isEmpty_or_nonempty X
  · exact Or.inl (range_eq_empty _)
  · obtain ⟨g, hg, hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective X
    exact Or.inr ⟨f ∘ g, hf.comp hg, hs.range_comp f⟩

/-- The hypotheses of the descriptive-set argument give the requested
subspace of the real line. This implication carries no consistency claim. -/
theorem mauldin_of_traces {κ : Cardinal.{0}} (hg : AnalyticGapAtMost κ) (ht : TestTraces κ) :
    MauldinBoundedBaireOrderNonRelativelyBorelAnalytic := by
  obtain ⟨S, A, _, _, hr, ha, hm⟩ := real_example hg ht
  refine ⟨S, ⟨2, ?_, fun D hD ↦ rank_two (hr D (measurable hD))⟩,
    A, analytic ha, fun h ↦ hm (measurable h)⟩
  simpa only [Nat.cast_ofNat] using
    (Ordinal.natCast_lt_omega0 2).trans Ordinal.omega0_lt_omega_one

/-- TBE-OP-3016 under the two trace hypotheses at ℵ₁. -/
theorem mauldin_aleph_one (hg : AnalyticGapAtMost ℵ₁) (ht : TestTraces ℵ₁) :
    MauldinBoundedBaireOrderNonRelativelyBorelAnalytic :=
  mauldin_of_traces hg ht

end TopologyByExample.OpenProblems.Solutions.MauldinTraces
