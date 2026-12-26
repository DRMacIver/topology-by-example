/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CrossedExtensionCovers
public import TopologyByExample.Spaces.CrossedExtensionCoherent
public import TopologyByExample.Spaces.CrossedExtensionOrder
public import TopologyByExample.Theorems.ClosedRefinements

/-!
# Covering properties of the crossed extension

Closed heredity gives converses to the lifting results for the crossed extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CrossedExtension

variable {X : Type*} [TopologicalSpace X]

/-- Metacompactness of a crossed extension. -/
theorem metacompact_iff : MetacompactSpace (CrossedExtension X) ↔ MetacompactSpace X :=
  ⟨fun _ ↦ original.metacompactSpace, fun _ ↦ metacompact⟩

/-- Countable metacompactness of a crossed extension. -/
theorem countablyMetacompact_iff :
    CountablyMetacompactSpace (CrossedExtension X) ↔ CountablyMetacompactSpace X :=
  ⟨fun _ ↦ original.countablyMetacompactSpace, fun _ ↦ countablyMetacompact⟩

/-- A crossed extension is meta-Lindelöf precisely when the original space is. -/
theorem metaLindelof_iff : MetaLindelofSpace (CrossedExtension X) ↔ MetaLindelofSpace X :=
  ⟨fun _ ↦ original.metaLindelofSpace, fun _ ↦ metaLindelof⟩

/-- Submetacompactness descends to the original space. -/
theorem submetacompact_of_extension :
    SubmetacompactSpace (CrossedExtension X) → SubmetacompactSpace X :=
  fun _ ↦ original.submetacompactSpace

end TopologyByExample.CrossedExtension
