/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.ProjectiveProperties

/-!
# Hausdorff images of weakly locally compact almost Lindelöf spaces

Choose countably many compact neighbourhoods whose interior closures cover
the domain. Each of these closures maps into the image of the neighbourhood,
since the compact image is closed in a Hausdorff space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.AlmostLindelofSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [WeaklyLocallyCompactSpace X]

/-- Hausdorff continuous images of a weakly locally compact almost Lindelöf space
are σ-compact. -/
theorem sigmaCompact_of_surjective [T2Space Y] (h : AlmostLindelofSpace X)
    {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f) : SigmaCompactSpace Y := by
  choose K hk hx using fun x : X ↦ exists_compact_mem_nhds x
  obtain ⟨s, hc, hs'⟩ := ClosureCover.elim (b := .countable) h (fun x ↦ interior (K x))
    (fun _ ↦ isOpen_interior) (fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr (hx x)⟩)
  have he : (⋃ x ∈ s, f '' K x) = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨z, rfl⟩ := hs y
    obtain ⟨x, hxs, hzx⟩ := hs' z
    exact mem_iUnion₂.mpr ⟨x, hxs, ((hk x).image hf).isClosed.closure_subset
      (map_mem_closure hf hzx fun _ h ↦ mem_image_of_mem f (interior_subset h))⟩
  exact ⟨he ▸ isSigmaCompact_biUnion hc fun x _ ↦ ((hk x).image hf).isSigmaCompact⟩

/-- In particular all separable metrizable images are σ-compact. -/
theorem projectivelySigmaCompact_of_weaklyLocallyCompact (h : AlmostLindelofSpace X) :
    ProjectivelySigmaCompact X :=
  fun _ _ _ _ _ hf hs ↦ h.sigmaCompact_of_surjective hf hs

end TopologyByExample.AlmostLindelofSpace
