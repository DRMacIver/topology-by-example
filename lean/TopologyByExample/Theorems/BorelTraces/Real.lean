/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelTraces.Gap
public import Mathlib.Topology.Instances.CantorSet

/-!
# Transport of the bounded Borel rank example to the real line

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BorelTraces

open Set Topology TopologicalSpace

open MeasureTheory Cardinal

variable {S A : Set Cantor}

/-- For every embedding of Cantor space the trace remains non-Borel. -/
theorem AnalyticGap.image_not_borel {X : Type*} [TopologicalSpace X]
    {e : Cantor → X} (h : AnalyticGap S A) (he : IsEmbedding e) :
    ¬ MeasurableSet[borel ↥(e '' S)] {x : e '' S | x.val ∈ e '' A} := by
  intro hb
  apply h.not_borel
  have hpre := (he.homeomorphImage S).continuous.borel_measurable hb
  convert hpre using 1
  ext x
  exact (he.injective.mem_set_image).symm

/-- All relative Borel sets on the image have rank at most three. -/
theorem CollapseOn.image_sigmaThree {X : Type*} [TopologicalSpace X]
    {e : Cantor → X} (h : CollapseOn S) (he : IsEmbedding e)
    (D : Set ↥(e '' S)) (hd : MeasurableSet[borel ↥(e '' S)] D) : SigmaThree D := by
  let r : ↥(e '' S) → Cantor := Subtype.val ∘ (he.homeomorphImage S).symm
  have hr : IsInducing r := IsInducing.subtypeVal.comp (he.homeomorphImage S).symm.isInducing
  have hs : range r ⊆ S := by
    rintro _ ⟨x, rfl⟩
    exact ((he.homeomorphImage S).symm x).property
  exact (h.trace hr hs hd).sigmaThree hr.continuous

/-- With the two trace hypotheses there is a subspace of the line on which
all relative Borel sets are third additive, but an analytic trace is non-Borel. -/
theorem real_example {κ : Cardinal.{0}} (hg : AnalyticGapAtMost κ) (ht : TestTraces κ) :
    ∃ S A : Set ℝ, ℵ₁ ≤ #S ∧ #S ≤ κ ∧
      (∀ D : Set S, MeasurableSet[borel S] D → SigmaThree D) ∧
      AnalyticSet A ∧ ¬ MeasurableSet[borel S] {x : S | x.val ∈ A} := by
  obtain ⟨S, A, hs, h⟩ := hg
  let e : Cantor → ℝ := Subtype.val ∘ cantorSetHomeomorphNatToBool.symm
  have he : IsEmbedding e :=
    IsEmbedding.subtypeVal.comp cantorSetHomeomorphNatToBool.symm.isEmbedding
  refine ⟨e '' S, e '' A, ?_, mk_image_le.trans hs, (ht.collapse hs).image_sigmaThree he,
    h.1.image_of_continuous he.continuous, h.image_not_borel he⟩
  rw [mk_image_eq he.injective]
  exact h.uncountable

end TopologyByExample.BorelTraces
