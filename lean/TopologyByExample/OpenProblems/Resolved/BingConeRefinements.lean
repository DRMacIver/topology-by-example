/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Spaces.BingExampleHCone
public import TopologyByExample.Theorems.DiagonalRoots
public import TopologyByExample.Theorems.TinyBundle057

/-!
# Two failures of collectionwise separation on a contractible space

The uniform cone over Bing's Example H is perfectly normal and contractible.
Its base is closed, so failure of collectionwise normality persists.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.BingConeRefinements

open FrontierMined BingExampleHCone

private theorem obstruction : ¬ CollectionwiseNormalSpace Space :=
  fun _ ↦ BingExampleH.not_collectionwiseNormalSpace DiagonalRoots.collectionwise_cone

/-- TBE-OP-11365. Complete normality and path connectedness do not suffice. -/
theorem triple511 : RankedTriple0511 := by
  have := perfectlyNormalSpace
  have := contractibleSpace
  exact ⟨Space, inferInstance, inferInstance, fun _ ↦ obstruction collectionwise_of_hereditary,
    inferInstance⟩

/-- TBE-OP-11482. The shrinking property and semilocal contractibility do not suffice. -/
theorem triple915 : RankedTriple0915 := by
  have := perfectlyNormalSpace
  have := contractibleSpace
  exact ⟨Space, inferInstance, LocalHomotopy.semi_of_weak LocalHomotopy.weak_of_contractible,
    shrinking_of_perfectlyNormal, fun _ ↦ obstruction collectionwise_of_strongCollectionwise⟩

end TopologyByExample.OpenProblems.Resolved.BingConeRefinements
