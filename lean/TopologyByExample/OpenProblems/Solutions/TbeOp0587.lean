/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0587.Finite
public import TopologyByExample.OpenProblems.Solutions.TbeOp0587.Open
public import TopologyByExample.OpenProblems.Solutions.TbeOp0587.Normal

/-!
# Two negative answers about functors on compact Hausdorff spaces

TBE-OP-0587 and TBE-OP-3044 are Questions 5.1 and 5.2 in Banakh, Bokalo, Guran,
Radul and Zarichnyi, *Problems from the Lviv topological seminar*, in *Open Problems in
Topology II*, Chapter 60, §5.

Use the normal bicommutative functor of a finite family of nonempty compact sets sharing
a sequence of marked points. With two sets a quotient identifying two distinct points can
enlarge their intersection after taking images. This obstructs openness. With just one
set the functor is open, but restricting the compact set to the diagonal in a product of
two finite discrete spaces imposes infinitely many equalities on the projected marks.
Their joint image fails to be open.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0587

open TopologicalSpace Topology Set Function

open Opit2Ch57To70

/-- TBE-OP-0587. Normality and bicommutativity do not imply openness. -/
theorem disproved : ¬ LvivShchepinNormalBicommutativeFunctorIsOpen := by
  intro h
  exact not_isOpenFunctor
    (h (Obj Bool) (fun _ _ ↦ inferInstance) (@act Bool) (isNormal Bool) (isBicommutative Bool))

/-- TBE-OP-3044. A normal open functor can fail open-bicommutativity. -/
theorem disproved3044 : ¬ LvivNormalOpenFunctorIsOpenBicommutative := by
  intro h
  apply not_isOpenBicommutativeFunctor
  apply h (Obj Unit) (fun _ _ ↦ inferInstance) (@act Unit) (isNormal Unit)
  intro X Y _ _ _ _ _ _ f hf ho _
  exact isOpenMap_act_unit hf ho

end TopologyByExample.OpenProblems.Solutions.TbeOp0587
