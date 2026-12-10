/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0149.LambdaSet
public import TopologyByExample.OpenProblems.RecentProgress3Part1

/-!
# A compact Hausdorff countable dense homogeneous space that is not metrizable

The double arrow space over an uncountable tail-saturated `λ′`-set of binary sequences without
eventually constant members is compact, Hausdorff, separable and countable dense homogeneous,
and not metrizable. The construction follows Hernández-Gutiérrez, Hrušák and van Mill; the
`λ′`-set comes from a Hausdorff gap.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0149

open TopologyByExample.OpenProblems

/-- In ZFC there is a compact Hausdorff countable dense homogeneous space that is not
metrizable. -/
theorem proved : RecentProgress3Part1.ZfcCompactCdhNonMetrizable := by
  obtain ⟨Y, hs, hY, hL, hc⟩ := exists_good_set
  refine ⟨Space Y, inferInstance, inferInstance, inferInstance,
    ⟨separableSpace hY, fun D₁ D₂ h₁ hd₁ h₂ hd₂ ↦ ?_⟩, not_metrizableSpace hc⟩
  exact match_dense hs hY hL hd₁ h₁ hd₂ h₂

end TopologyByExample.OpenProblems.Solutions.TbeOp0149
