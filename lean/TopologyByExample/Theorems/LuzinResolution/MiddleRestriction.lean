/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.MiddleSingletons

/-!
# The same distinguished subspace in prism and section

The section contains the intrinsic subspace detected by singleton
components, and its own intrinsic subspace is precisely that copy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

open Components

variable {E U : Set ℝ}

/-- The full distinguished subspace belongs to the midpoint section. -/
theorem in_core (h : Thin E) (hu : Placed E U)
    {p : Space E} (hp : p ∈ singletons (Space E)) : p ∈ core E := by
  have hx := hp.1
  rw [locus_eq h hu] at hx
  obtain ⟨ht, hv⟩ := mem_axis.mp hx
  have hs : LuzinResolution.axis E {t p} ⊆ Components.locus (Space E) := by
    rw [locus_eq h hu]
    exact preimage_mono (image_mono (singleton_subset_iff.mpr ht))
  have hc := connected_axis E isPreconnected_singleton
    (singleton_subset_iff.mpr (hu.bound ht))
  have he : p = onAxis E (t p) (abs_t p) :=
    hp.2 _ hs hc (mem_axis.mpr ⟨rfl, hv⟩) (mem_axis.mpr ⟨rfl, hv⟩)
      (mem_axis.mpr ⟨rfl, rfl⟩)
  exact he.symm ▸ (show onAxis E (t p) (abs_t p) ∈ core E from canon _ _ _)

/-- Singleton components are preserved in both directions. -/
theorem singleton_iff (h : Thin E) (hu : Placed E U) (p : Section E) :
    p ∈ singletons (Section E) ↔ p.val ∈ singletons (Space E) := by
  refine ⟨into_full h hu, fun hp ↦ ⟨(Midpoint.locus h (meets hu.bounded) p).mpr hp.1, ?_⟩⟩
  intro Q hs hc hq
  have hi : Subtype.val '' Q ⊆ Components.locus (Space E) := by
    rintro _ ⟨q, hm, rfl⟩
    exact (Midpoint.locus h (meets hu.bounded) q).mp (hs hm)
  have hm := hp.2 _ hi (hc.image _ continuous_subtypeVal.continuousOn)
    (mem_image_of_mem _ hq)
  exact fun _ ha _ hb ↦ Subtype.ext (hm (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

/-- The inclusion gives a homeomorphism of the distinguished subspaces. -/
def restriction (h : Thin E) (hu : Placed E U) :
    singletons (Section E) ≃ₜ singletons (Space E) where
  toFun p := ⟨p.val.val, (singleton_iff h hu p.val).mp p.property⟩
  invFun q := ⟨⟨q.val, in_core h hu q.property⟩, (singleton_iff h hu _).mpr q.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

/-- The inclusion itself restricts to a homeomorphism of the
distinguished subspaces. -/
theorem restriction_val (h : Thin E) (hu : Placed E U) :
    ∃ e : singletons (Section E) ≃ₜ singletons (Space E),
      ∀ p, (e p).val = p.val.val :=
  ⟨restriction h hu, fun _ ↦ rfl⟩

end Midpoint

end TopologyByExample.LuzinResolution
