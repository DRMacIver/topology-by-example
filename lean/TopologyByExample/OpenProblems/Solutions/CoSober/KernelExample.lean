/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CoSober.ChainExt
public import TopologyByExample.OpenProblems.Solutions.CoSober.VanDouwen

/-!
# The kernel-retract counterexample over van Douwen's space

Instantiating the chain extension of `CoSober.ChainExt` at van Douwen's space
`Z = TopologyByExample.VanDouwen.Space MADSlicing.labelledFamily` with `z₀ = 0` gives the space `Y`
of Theorem 1.1 of Xu, Xu, Ji and Qiu, *Kernel retracts of co-sober spaces* (arXiv:2611.01531,
preprint, read directly): `Y` is co-sober, while its retract `Z` (the range of the kernel operator)
is not.

Van Douwen's space and the labelled almost disjoint family `MADSlicing.labelledFamily` are
the library's (`Spaces/VanDouwen*.lean`, `Theorems/MADLabelled.lean`), used unchanged.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CoSober.KernelExample

open TopologyByExample.VanDouwen MADSlicing SpmAndArxivSurveys

/-- The seed space: van Douwen's space for the library's labelled family. -/
abbrev Z : Type := Space labelledFamily

/-- The distinguished seed point. -/
abbrev z₀ : Z := (0 : ℕ)

instance : KCSpace Z := VanDouwen.kcSpace labelledFamily

/-- The chain extension of van Douwen's space. -/
abbrev Y : Type := ChainExt Z z₀

/-- The chain extension of van Douwen's space is co-sober. -/
theorem isCoSoberSpace_Y : IsCoSoberSpace Y :=
  ChainExt.isCoSoberSpace z₀ fun _ hne hc hne' hirr ↦
    VanDouwen.eq_singleton_of_isKIrr labelledFamily hne hc hne' hirr

/-- Van Douwen's space is not co-sober. -/
theorem not_isCoSoberSpace_Z : ¬IsCoSoberSpace Z :=
  VanDouwen.not_isCoSoberSpace labelledFamily

end TopologyByExample.OpenProblems.Solutions.CoSober.KernelExample
