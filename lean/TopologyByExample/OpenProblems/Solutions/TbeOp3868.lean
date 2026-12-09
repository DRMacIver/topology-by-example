/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CoSober.SmythPower
public import TopologyByExample.OpenProblems.Solutions.CoSober.VanDouwen

/-!
# TBE-OP-3868: the Smyth power space of a co-sober space need not be co-sober

We disprove `SpmAndArxivSurveys.XuZhaoSmythPowerCoSober`, Question 9.4 of Xu and Zhao, which
asks whether the Smyth power space `P_S(X)` (nonempty compact saturated sets with the upper
Vietoris topology) of every co-sober space `X` is co-sober. The negative answer is due to
Xu, Xu, Ji and Qiu, *Smyth power space of a co-sober space is not always co-sober*
(arXiv:2608.02047, preprint), Theorem 5.3; Sections 4 and 5 of the preprint were read directly.

Their construction, formalized in `SmythBlocks` and `SmythPower`, takes a compact `T₁` space `M`
with at least two points which is `k`-irreducible in itself, builds from it a co-sober `T₁` space
`X`, and shows that the upper set in `P_S(X)` of the image of `M` is a `k`-irreducible compact
saturated set that is not the upper set of a point. The preprint takes for `M` van Douwen's
compact anti-Hausdorff Fréchet space with unique sequential limits (Theorem 5.2 there, from
E. K. van Douwen, Topology Appl. 51 (1993)), which is KC and therefore `k`-irreducible in itself
(Lemmas 4.6 and 4.7 there). We use the library's formalization of van Douwen's space together
with the KC property and `k`-irreducibility proved in `CoSober.VanDouwen`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3868

open TopologyByExample.OpenProblems Solutions.CoSober

/-- **TBE-OP-3868** fails: the block space built from van Douwen's space is co-sober, but its
Smyth power space is not (Xu, Xu, Ji and Qiu, Theorem 5.3, preprint). -/
theorem disproved : ¬ SpmAndArxivSurveys.XuZhaoSmythPowerCoSober :=
  Smyth.not_xuZhaoSmythPowerCoSober_of
    (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)
    (CoSober.VanDouwen.isKIrr_univ _)

end TopologyByExample.OpenProblems.Solutions.TbeOp3868
