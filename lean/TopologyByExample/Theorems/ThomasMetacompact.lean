/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeletedAlmostDiscreteMetacompact
public import TopologyByExample.Spaces.ThomasPlank

/-!
# Metacompactness of the Thomas plank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
namespace TopologyByExample.ThomasPlank

/-- The Thomas plank is metacompact by the deleted-product criterion. -/
theorem metacompactSpace : MetacompactSpace ThomasPlank := by
  apply metacompactSpace_deleted_prod_of_isolated
  · intro x hx
    cases x with
    | infty => exact (hx rfl).elim
    | coe x => exact FortSpaces.isOpen_singleton_coe x
  · intro y hy
    cases y with
    | infty => exact (hy rfl).elim
    | coe n => exact FortSpaces.isOpen_singleton_coe n

end TopologyByExample.ThomasPlank
