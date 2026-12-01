/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DuncanSparse
public import TopologyByExample.Spaces.DuncanCategory
public import TopologyByExample.Theorems.GridProperties

/-!
# Properties of Duncan's space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
namespace TopologyByExample.DuncanSpace

instance : Nontrivial DuncanSpace := binaryPoint_injective.nontrivial

/-- Duncan's space has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint DuncanSpace := by
  intro h
  exact hasIsolatedPoint_iff_not_perfectSpace.mp h inferInstance

/-- Duncan's space is not of second category. -/
theorem not_not_isMeagre_univ : ¬¬IsMeagre (Set.univ : Set DuncanSpace) :=
  not_not.mpr isMeagre_univ

end TopologyByExample.DuncanSpace
