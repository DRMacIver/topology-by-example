/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Spaces.LeafBundle010
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.OpenProblemSpacesMainClosures
import TopologyByExample.Theorems.DeletionDimension
import TopologyByExample.Theorems.DeletionSelection
import TopologyByExample.Spaces.MooreRothberger

/-!
# A Hausdorff Rothberger space that is not countable-dimensional

Allow countable deletions from open sets of Moore's L-space. This preserves
Rothberger's property, but all regular subspaces become countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

open OpenProblemFrontierSpaces

/-- The countable-deletion refinement of Moore's L-space witnesses TBE-OP-11414. -/
theorem op11414 : FrontierMined.RankedTriple0662 := by
  have : T2Space MooreZfcLSpace := BasicSeparation.mooreZfcLSpace_t2
  have : T2Space (CountableDeletion MooreZfcLSpace) :=
    .of_injective_continuous (f := CountableDeletion.out) (fun _ _ h ↦ h)
      CountableDeletion.continuousOut
  refine ⟨CountableDeletion MooreZfcLSpace, inferInstance, ?_, LocallyHausdorffSpace.of_t2,
    CountableDeletion.rothberger_of_rothberger mooreZfcLSpace_rothberger⟩
  intro h
  have := mooreZfcLSpace_hereditarilyLindelof
  have := OpenProblemSpacesMainClosures.mooreZfcLSpace_frechetUrysohn
  have : CountablyTightSpace MooreZfcLSpace := CompactHausdorff.sequential_countablyTight
  have := CountableDeletion.countable_of_countableDimensional (X := MooreZfcLSpace)
  exact mooreZfcLSpace_not_separable inferInstance

end TopologyByExample.OpenProblems.Resolved
