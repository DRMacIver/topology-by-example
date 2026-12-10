/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Solutions.IllanesContinuum.Hyper

/-!
# Transporting a strictly increasing diameter to the subcontinuum hyperspace

The Vietoris topology on all nonempty compact sets induces the topology used by the
catalogue's hyperspace. A compatible metric transfers along homeomorphisms on these spaces.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0932

/-- If a metric model of the pseudo-arc has diameter given by a continuous function that
strictly increases under inclusions of subcontinua, it answers Illanes's question negatively. -/
theorem disproved_of_model {Y : Type} [MetricSpace Y] (e : PseudoArcConstruction.Space ≃ₜ Y)
    (w : NonemptyCompacts PseudoArcConstruction.Space → ℝ) (hw : Continuous w)
    (hdiam : ∀ K : NonemptyCompacts Y,
      Metric.diam (K : Set Y) = w (K.map e.symm e.symm.continuous))
    (hstrict : ∀ A B : NonemptyCompacts PseudoArcConstruction.Space,
      IsConnected (A : Set PseudoArcConstruction.Space) →
      IsConnected (B : Set PseudoArcConstruction.Space) → A < B → w A < w B) :
    ¬ IllanesDiameterWhitneyMapImpliesArc := by
  intro hc
  have := e.compactSpace
  have := e.surjective.connectedSpace e.continuous
  have : Nontrivial Y := e.injective.nontrivial
  have hcont : IsMetricContinuum Y :=
    ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩
  suffices hWhit : IsWhitneyMapOnSubcontinua (fun K : SubcontinuumHyperspace Y ↦
      Metric.diam K.val.val) by
    obtain ⟨g⟩ := hc Y hcont hWhit
    exact PseudoArcConstruction.not_locallyConnectedSpace
      ((Homeomorph.locallyConnectedSpace_iff (e.trans g)).mpr
        locallyConnectedSpace_of_orderTopology)
  refine ⟨?_, ?_, ?_⟩
  · change Continuous (fun K : SubcontinuumHyperspace Y ↦
      Metric.diam (IllanesContinuum.toNC K : Set Y))
    simp_rw [hdiam]
    exact hw.comp (e.symm.continuous.nonemptyCompacts_map.comp IllanesContinuum.continuous_toNC)
  · intro x K hK
    exact (congrArg Metric.diam hK).trans Metric.diam_singleton
  · intro A B hAB
    change Metric.diam (IllanesContinuum.toNC A : Set Y) <
      Metric.diam (IllanesContinuum.toNC B : Set Y)
    rw [hdiam, hdiam]
    apply hstrict
    · exact A.property.image _ e.symm.continuous.continuousOn
    · exact B.property.image _ e.symm.continuous.continuousOn
    · change e.symm '' A.val.val ⊂ e.symm '' B.val.val
      exact lt_of_le_not_ge (image_mono hAB.le) fun h ↦
        hAB.not_ge ((image_subset_image_iff e.symm.injective).mp h)

end TopologyByExample.OpenProblems.Solutions.TbeOp0932
