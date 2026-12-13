/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E1Witnesses
public import TopologyByExample.Operators.ProductTransfers

/-!
# TBE-OP-5229: a first countable, Lindelöf, zero-dimensional space, not perfectly normal or $T_0$

We prove that some space is first countable, Lindelöf and zero-dimensional but neither perfectly
normal nor $T_0$. The witness is the product of the Alexandroff duplicate of the Cantor set (compact
Hausdorff, first countable, zero-dimensional, and not separable since it fails the countable chain
condition) with the two-point indiscrete space. The product is compact, first countable and
zero-dimensional; the duplicate is not perfectly normal (a Lindelöf perfectly normal space is
hereditarily Lindelöf and so has the countable chain condition), and perfect normality of the
product would pass to it; the two points over a point of the duplicate are topologically
indistinguishable. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5229

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5229 holds: the product of the Alexandroff duplicate of the Cantor set with the two-point
indiscrete space is first countable, Lindelöf and zero-dimensional but neither perfectly normal
nor $T_0$. -/
theorem proved :
    OtherPropertiesRowMUA5x101NotT0AndNotPerfectlyNormalAndZeroDimensionalAndH03935B := by
  have : Nonempty AlexandroffDuplicateCantor.Space := AlexandroffDuplicateCantor.nonempty
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  exact ⟨AlexandroffDuplicateCantor.Space × IndiscreteBool, inferInstance, inferInstance,
    inferInstance, fun h ↦ alexandroffDuplicateCantor_not_perfectlyNormalSpace
      (perfectlyNormalSpace_of_perfectlyNormalSpace_prod_left (Y := IndiscreteBool)),
    not_t0Space_prod_indiscreteBool, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5229
