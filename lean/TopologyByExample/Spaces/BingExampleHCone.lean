/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Theorems.BingSupport
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactParacompactTransfers
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# The cone over Bing's Example H

Bing's Example H is perfectly normal, but neither metacompact nor countably tight. The uniform
cone over a space is contractible, and it is perfectly normal exactly when its base is. The base
sits in the cone as a closed subspace. Metacompactness passes to closed subspaces and countable
tightness to all subspaces, so the cone over Example H is contractible, hence simply connected,
and perfectly normal, but neither metacompact nor countably tight. No set-theoretic hypothesis is
used.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.BingExampleHCone

/-- The uniform cone over Bing's Example H. -/
abbrev Space : Type := UniformCone BingExampleH.Space

/-- The cone over Bing's Example H is contractible. -/
theorem contractibleSpace : ContractibleSpace Space :=
  PolishSpaces.uniformCone_contractible

/-- The cone over Bing's Example H is perfectly normal, since Example H is. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace Space :=
  UniformCone.perfectlyNormalSpace_iff.2 inferInstance

/-- The cone over Bing's Example H is simply connected, being contractible. -/
theorem simplyConnectedSpace : SimplyConnectedSpace Space :=
  have := contractibleSpace
  inferInstance

/-- The cone over Bing's Example H is not metacompact: Example H is a closed subspace. -/
theorem not_metacompactSpace : ¬MetacompactSpace Space := fun _ ↦
  BingExampleH.not_metacompactSpace UniformCone.isClosedEmbedding_base.metacompactSpace

/-- The cone over Bing's Example H is not countably tight: Example H is a subspace. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space := fun h ↦
  BingSupport.h_not_tight (CompactHausdorff.countablyTight_of_isEmbedding (hct := h)
    UniformCone.isClosedEmbedding_base.isEmbedding)

end TopologyByExample.BingExampleHCone
