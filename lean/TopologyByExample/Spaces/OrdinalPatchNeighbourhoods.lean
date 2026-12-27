/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchBasic

/-!
# Local filters of compact ordinal patches

The refined neighbourhood filter is exactly the ordinary filter restricted
to the patch. In particular the patch stays compact in the refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.System

open Set Filter Topology

variable (M : System)

instance : T2Space M.Space :=
  T2Space.of_injective_continuous M.point.symm.injective continuous_val

theorem nhds_eq (a : OmegaOne) : 𝓝 (M.point a) = map M.point (𝓝[M.patch a] a) := by
  refine le_antisymm ?_ ?_
  · intro U hu
    obtain ⟨V, hv, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp (mem_map.mp hu)
    refine mem_of_superset ((M.open_piece a isOpen_interior).mem_nhds
      (mem_image_of_mem _ ⟨M.mem a, mem_interior_iff_mem_nhds.mpr hv⟩)) ?_
    exact image_subset_iff.mpr fun _ h ↦ hs ⟨interior_subset h.2, h.1⟩
  intro U hu
  obtain ⟨V, hv, ho, ha⟩ := mem_nhds_iff.mp hu
  exact mem_of_superset (open_iff.mp ho a ha) (preimage_mono hv)

theorem patch_continuous (a : OmegaOne) : ContinuousOn M.point (M.patch a) := by
  intro x hx
  rw [ContinuousWithinAt, M.nhds_eq, M.coherent a x hx]
  exact tendsto_map

theorem patch_compact (a : OmegaOne) : IsCompact (M.point '' M.patch a) :=
  (M.compact a).image_of_continuousOn (M.patch_continuous a)

theorem clopen_patch (a : OmegaOne) : IsClopen (M.point '' M.patch a) :=
  ⟨(M.patch_compact a).isClosed, M.open_patch a⟩

instance : FirstCountableTopology M.Space := by
  constructor
  intro p
  obtain ⟨a, rfl⟩ := M.point.surjective p
  rw [M.nhds_eq]
  infer_instance

instance : WeaklyLocallyCompactSpace M.Space := by
  constructor
  intro p
  obtain ⟨a, rfl⟩ := M.point.surjective p
  exact ⟨_, M.patch_compact a, (M.open_patch a).mem_nhds (mem_image_of_mem _ (M.mem a))⟩

theorem patch_countable (a : OmegaOne) : (M.point '' M.patch a).Countable :=
  ((OmegaOne.countable_Iic a).mono (M.bounded a)).image _

end TopologyByExample.OrdinalPatches.System
