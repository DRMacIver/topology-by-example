/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2248.ProbeMetric
public import TopologyByExample.OpenProblems.Solutions.TbeOp2248.ProbeSingletons
public import TopologyByExample.OpenProblems.Solutions.TbeOp2248.ChoquetComplete
public import TopologyByExample.OpenProblems.Solutions.TbeOp2248.ChoquetInheritance

/-!
# Complete metrizability detected by a family of distance probes

The singleton embedding is G-delta for the specially chosen metric. A winning strong
Choquet strategy on its hyperspace therefore implies completeness of the target subspace.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

/-- When all compatible Wijsman hyperspaces are strongly Choquet, any closed subspace
admitting enough disjoint discrete probes is completely metrizable. -/
theorem complete_target {X : Type} [old : MetricSpace X] {P Y : Set X}
    (hP : IsClosed P) (hY : IsClosed Y) (hd : Disjoint Y P) [DiscreteTopology P]
    (c : P → Y) (hc : DenseRange c)
    (h : ∀ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace =
        old.toUniformSpace.toTopologicalSpace →
      @QagtPartQ2.IsStronglyChoquet (@VietorisHyperspace X m.toUniformSpace.toTopologicalSpace)
        (@QagtPartQ2.wijsmanTopology X m)) :
    IsCompletelyMetrizableSpace Y := by
  obtain ⟨m, hm, hu, hl⟩ := exists_probe_metric hP hY hd c
  let D := @dist X m.toDist
  have hD (p : X) : @Continuous X ℝ old.toUniformSpace.toTopologicalSpace _ (D p) := by
    rw [← hm]
    exact continuous_const.dist continuous_id
  have hn (p x : X) : 0 ≤ D p x := @dist_nonneg X m.toPseudoMetricSpace p x
  obtain ⟨f, he, hr⟩ := @singleton_target X old Y P hY c hc D hD hn hu hl
  let _ := old
  let m' := @MetricSpace.replaceTopology X old.toUniformSpace.toTopologicalSpace m hm.symm
  have ch := h m' rfl
  exact complete_of_stronglyChoquet
    (@stronglyChoquet_of_embedding Y (VietorisHyperspace X) _ (distanceTopology D) f he hr ch)

end TopologyByExample.OpenProblems.Solutions.TbeOp2248
