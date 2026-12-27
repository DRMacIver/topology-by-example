/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreHomotopy.Acyclic
import TopologyByExample.Spaces.BeadAspherical
import TopologyByExample.Spaces.BeadHigman
import TopologyByExample.Spaces.SmallInduced
import TopologyByExample.Theorems.LocalProperties

/-!
# Two independent obstructions in the fundamental group

The two-sided chain of finite Higman spaces has torsion-free fundamental
group, but no finite family of loops sees all the beads. The countable
induced model gives a finitely generated group with torsion. Both spaces
are acyclic and aspherical.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreHomotopy

open TopologicalSpace
open scoped Function

/-- The chain of copies of the Higman model fails just finite generation
of the fundamental group. -/
theorem chain : Realized true false true true true true 1 := by
  let p := FinitePoset.HigmanAspherical.hopPoint
  have := BeadChain.countable p
  have := BeadChain.t0 p
  have := BeadChain.locallyFinite p
  have := LocallyFiniteSpace.alexandrov (X := BeadChain p)
  exact acyclic_model (BeadChain.acyclic p FinitePoset.HigmanAspherical.hop_acyclic)
    (BeadChain.aspherical p)
    (iff_of_false (BeadChain.not_fg_group p FinitePoset.HigmanAspherical.hop_nonabelian)
      Bool.false_ne_true)
    (iff_of_true (BeadChain.torsionFree p) rfl)

/-- The countable induced model fails just torsion-freeness of the fundamental group. -/
theorem induced : Realized true true false true true true 1 := by
  have := SmallInduced.countable
  exact acyclic_model SmallInduced.acyclic SmallInduced.aspherical
    (iff_of_true SmallInduced.finitelyGeneratedFundamentalGroup rfl)
    (iff_of_false SmallInduced.not_torsionFreeFundamentalGroup Bool.false_ne_true)

end TopologyByExample.CoreHomotopy
