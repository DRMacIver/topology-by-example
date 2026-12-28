/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.OpenProblems.DefinitionBridges
import TopologyByExample.Theorems.CpCaliber

/-!
# TBE-OP-0816 and TBE-OP-0041

Tkachuk's criterion identifies the caliber assumption for the pointwise
function space of a compact Hausdorff space with Hušek's small diagonal
condition on the domain. The two metrizability questions are equivalent.
Evgenii Pavlov proved this equivalence earlier, in `Resolved/CpDiagonal`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.CpCaliber

open CpTheoryAndFunctionSpaces SetTheoreticFlagship

/-- TBE-OP-0816 is equivalent to Hušek's small diagonal problem. -/
theorem equivalent : CompactCpCaliberAlephOneImpliesMetrizable ↔ HusekSmallDiagonalMetrizable := by
  constructor
  · intro h X _ hc ht hd
    have hk := PointwiseFunctionSpace.caliber_of_smallDiagonal (X := X) hd
    let e := (cpSpaceHomeomorph (X := X)).symm
    exact h X inferInstance hc ht (hk.image e.continuous e.surjective)
  intro h X _ _ hc ht hk
  let e := cpSpaceHomeomorph (X := X)
  have hr : HasAlephOneCaliber (CpSpace X) := hk
  exact h X hc ht (PointwiseFunctionSpace.smallDiagonal_of_caliber
    (hr.image e.continuous e.surjective))

end TopologyByExample.OpenProblems.Resolved.CpCaliber
