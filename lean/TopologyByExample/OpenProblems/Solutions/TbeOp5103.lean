/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.TbeOp5590
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.Sierpinski

/-!
# TBE-OP-5103: a non-Hausdorff space without open orbits, fixed points or abelian homeomorphisms

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x090NotAbelianHomeomorphismGroupAndNotOpenOrbitH537D2E`.
The witness is `ℕ × Prop`, a countable sum of Sierpiński spaces. It is $T_0$ and not Hausdorff
(the Sierpiński factor is not $T_1$), it does not have open orbits (`TbeOp5590.disproved`), and
by library theorems an abelian homeomorphism group, or the homeomorphism fixed-point property, of
the product would pass to the discrete factor `ℕ`, where both fail (a discrete space with abelian
homeomorphism group is finite; one with the fixed-point property has at most one point).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5103

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5103 holds, witnessed by `ℕ × Prop`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x090NotAbelianHomeomorphismGroupAndNotOpenOrbitH537D2E := by
  refine ⟨ℕ × Prop, inferInstance, fun _ ↦ ?_, fun _ ↦ ?_, TbeOp5590.disproved, inferInstance,
    fun h ↦ ?_⟩
  · have : AbelianHomeomorphismGroup ℕ := (HomeoGroups.prod_abelian_reflects (X := ℕ) (Y := Prop)).1
    have : Finite ℕ := HomeoGroups.discrete_abelianHomeo_finite
    exact not_finite ℕ
  · have : HomeomorphismFixedPointProperty ℕ :=
      (HomeoGroups.prod_hfpp_reflects (X := ℕ) (Y := Prop)).1
    have : Subsingleton ℕ := HomeoGroups.discrete_hfpp_subsingleton
    exact zero_ne_one (Subsingleton.elim (0 : ℕ) 1)
  · exact Sierpinski.not_t1Space (t2Space_prod_iff.1 h).2.t1Space

end TopologyByExample.OpenProblems.Solutions.TbeOp5103
