/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0932.Baire
public import TopologyByExample.OpenProblems.Solutions.TbeOp0932.Perturb
public import TopologyByExample.OpenProblems.Solutions.TbeOp0932.Transfer

/-!
# TBE-OP-0932: a metric on the pseudo-arc for which diameter is a Whitney map

We disprove `Opit2Ch18To37.IllanesDiameterWhitneyMapImpliesArc`, Illanes's question (*Open
Problems in Topology II*, Chapter 32, Problem 1) whether the arc is the only continuum admitting
a metric for which the diameter map on the hyperspace `C(X)` of subcontinua is a Whitney map.

The pseudo-arc admits such a metric. Since it is hereditarily indecomposable, intersecting
subcontinua are nested. A Whitney size on it (`WhitneySize`) gives, for each intermediate level
`t`, a continuous decomposition `x ↦ q x` into the subcontinua of size `t` (`Levels`). The
compatible metrics dominating a fixed one, with the uniform distance, form a complete metric
space (`MetricCone`). Adding to such a metric a small multiple of the Hausdorff distance between
the pieces `q x`, `q y` makes diameters increase strictly from every subcontinuum inside one piece
to every subcontinuum meeting several pieces (`Perturb`). For each pair of rational levels the
metrics with strictly increasing diameter on the corresponding compact family of nested pairs
form an open dense set, and the Baire category theorem gives one metric in all of them
(`exists_strict_parameter`). The pseudo-arc is not an arc.

The argument works for any nondegenerate hereditarily indecomposable metric continuum with the
nested-subcontinua property; only the pseudo-arc is used. The question as printed was read only
through a summary of the page. No published source recording this answer was found. It is not
claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0932

private theorem realized_diameter {X Y : Type} [MetricSpace X] [MetricSpace Y]
    (d : MetricKernel X) (e : X ≃ₜ Y) (he : ∀ x y, dist (e x) (e y) = d.val (x, y))
    (K : NonemptyCompacts Y) :
    Metric.diam (K : Set Y) = kernelDiam d (K.map e.symm e.symm.continuous) := by
  let L := K.map e.symm e.symm.continuous
  have hs (x y : Y) : dist x y = d.val (e.symm x, e.symm y) := by
    simpa using he (e.symm x) (e.symm y)
  apply le_antisymm
  · apply Metric.diam_le_of_forall_dist_le_of_nonempty K.nonempty
    intro x hx y hy
    rw [hs]
    exact le_kernelDiam d L (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  · obtain ⟨x, ⟨a, ha, rfl⟩, y, ⟨b, hb, rfl⟩, h⟩ := kernelDiam_attained d L
    exact h.symm.trans_le ((hs a b).symm.trans_le (Metric.dist_le_diam_of_mem
      K.isCompact.isBounded ha hb))

/-- A compatible metric on the nondegenerate pseudo-arc has strictly increasing diameter on
each pair of properly nested subcontinua. The pseudo-arc is not homeomorphic to an arc. -/
theorem disproved : ¬ IllanesDiameterWhitneyMapImpliesArc := by
  obtain ⟨d, hd⟩ := exists_strict_parameter PseudoArcConstruction.hasNestedSubcontinua
    kernelDiam continuous_kernelDiam improve_kernel
  obtain ⟨Y, mY, e, he⟩ := kernel_realization d
  exact disproved_of_model e (kernelDiam d)
    (continuous_kernelDiam.comp (continuous_const.prodMk continuous_id))
    (realized_diameter d e he) hd

end TopologyByExample.OpenProblems.Solutions.TbeOp0932
