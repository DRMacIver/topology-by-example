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
# TBE-OP-5251: a first countable, Lindelöf, zero-dimensional space, not separable or $T_1$

We prove that some space is first countable, Lindelöf and zero-dimensional but neither separable nor
$T_1$. The witness is the product of the Alexandroff duplicate of the Cantor set (compact Hausdorff,
first countable, zero-dimensional, and not separable since it fails the countable chain condition)
with the two-point indiscrete space. The product is compact, first countable and zero-dimensional, a
dense countable set would project to one in the duplicate, and the two points over a point of the
duplicate are topologically indistinguishable, so the product is not even $T_0$. A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5251

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5251 holds: the product of the Alexandroff duplicate of the Cantor set with the two-point
indiscrete space is first countable, Lindelöf and zero-dimensional but neither separable nor
$T_1$. -/
theorem proved :
    OtherPropertiesRowMUA5x123NotT1AndZeroDimensionalAndFirstCountableAndNotSH6A99F3 := by
  have : Nonempty AlexandroffDuplicateCantor.Space := AlexandroffDuplicateCantor.nonempty
  have := AlexandroffDuplicateCantor.zeroDimensionalSpace
  exact ⟨AlexandroffDuplicateCantor.Space × IndiscreteBool, inferInstance, inferInstance,
    inferInstance, fun h ↦ alexandroffDuplicateCantor_not_separableSpace
      (separableSpace_of_prod_left (Y := IndiscreteBool)),
    fun h ↦ not_t0Space_prod_indiscreteBool (X := AlexandroffDuplicateCantor.Space)
      inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5251
