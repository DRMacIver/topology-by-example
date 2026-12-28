/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointBands
public import TopologyByExample.Theorems.NodecOrder
public import TopologyByExample.Theorems.BandSelections

/-!
# Nodec cut-point spaces are not star-compact

Mark a closed nonisolated point in each band. After removing the marks
from the complements of the closed sides, the only member of the cover
containing a given mark is its band.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologyByExample.StarCover

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- A star-compact nodec space cannot be a cut-point space. -/
theorem not_cutPointSpace_of_starCompact (h : NodecSpace X) (hs : StarCompact X) :
    ¬ CutPointSpace X := by
  classical
  intro hcut
  obtain ⟨s⟩ := CutPointSpace.nestedSides (X := X)
  obtain ⟨M, hd, hm, hfar⟩ := CutPointSpace.marked_bands_of_chain s
  choose p hp hcl hi using fun U : M ↦ (hm _ U.property).2.2
  have unique {U V : M} {x : X} (hx : x ∈ U.val) (hy : x ∈ V.val) : U = V :=
    Subtype.ext (by_contra fun hn ↦ disjoint_left.mp (hd U.property V.property hn) hx hy)
  have disc : IsDiscrete (range p) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨U, rfl⟩
    refine ⟨U.val, (hm _ U.property).1, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨hp U, mem_range_self U⟩)⟩
    rintro _ ⟨hx, V, rfl⟩
    exact congrArg p (unique (hp V) hx)
  have closed := h.closed_discrete disc (forall_mem_range.mpr hcl) (forall_mem_range.mpr hi)
  refine s.not_starCompact hd (fun _ hu ↦ ⟨(hm _ hu).1, (hm _ hu).2.1⟩) closed ?_ ?_ hs
  · rintro _ ⟨U, rfl⟩
    exact mem_sUnion.mpr ⟨U.val, U.property, hp U⟩
  intro F hF
  obtain ⟨V, hv, hVF⟩ := hfar F hF
  exact ⟨V, hv, hVF, _, mem_range_self ⟨V, hv⟩, hp ⟨V, hv⟩⟩

end TopologyByExample.NodecSpace
