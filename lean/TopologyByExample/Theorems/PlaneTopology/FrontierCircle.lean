/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierIntervals
public import TauCetiPlane.Topology.JordanCurve.Basic
import TauCetiPlane.Topology.Circle.Arc

/-!
# Counting components of punctured Jordan curves

Cutting a Jordan curve at a point gives an open interval, parametrised
by an interval of angles of length 2π. Deleting further finitely many
points from this interval gives one component for each point removed from
the original curve, including the first cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TauCeti Topology
open scoped Real

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {C F : Set X} {p : X}

/-- A Jordan curve minus a specified point is the image of a topological
embedding of an open interval of length 2π. -/
theorem exists_isEmbedding_Ioo_of_isJordanCurve (hj : IsJordanCurve C) (hp : p ∈ C) :
    ∃ a : ℝ, ∃ f : Ioo a (a + 2 * π) → X, IsEmbedding f ∧ range f = C \ {p} := by
  obtain ⟨e⟩ := isJordanCurve_iff.mp hj
  obtain ⟨a, ha⟩ := Circle.exp_surjective (e ⟨p, hp⟩)
  let g : Ioo a (a + 2 * π) → Circle := Circle.exp ∘ Subtype.val
  have hg : IsOpenEmbedding g := by
    apply IsOpenEmbedding.of_continuous_injective_isOpenMap
      (Circle.exp.continuous.comp continuous_subtypeVal)
    · intro x y h
      exact Subtype.ext (Circle.exp_injOn_Ioc (a := a) (b := a + 2 * π)
        (by rw [add_sub_cancel_left]) (Ioo_subset_Ioc_self x.property)
        (Ioo_subset_Ioc_self y.property) h)
    · exact isLocalHomeomorph_circleExp.isOpenMap.comp isOpen_Ioo.isOpenMap_subtypeVal
  have hr : range g = {e ⟨p, hp⟩}ᶜ := by
    unfold g
    rw [range_comp, Subtype.range_val, ← compl_circleExp_image_Icc, Icc_self,
      image_singleton, ha]
  have hi : IsEmbedding (jordanParam e) :=
    ⟨isInducing_jordanParam e, jordanParam_injective e⟩
  refine ⟨a, jordanParam e ∘ g, hi.comp hg.toIsEmbedding, ?_⟩
  rw [range_comp, hr, image_compl_eq_range_sdiff_image hi.injective, range_jordanParam,
    image_singleton, jordanParam_apply_apply]

/-- Deleting a nonempty finite subset from a Jordan curve leaves exactly
as many components as points removed. -/
theorem encard_connectedComponentIn_sdiff_of_isJordanCurve_finite
    (hj : IsJordanCurve C) (hf : F.Finite) (hs : F ⊆ C) (hne : F.Nonempty) :
    (connectedComponentIn (C \ F) '' (C \ F)).encard = F.encard := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨a, f, he, hr⟩ := exists_isEmbedding_Ioo_of_isJordanCurve hj (hs hx)
  let T := f ⁻¹' F
  have ht : T.Finite := hf.preimage he.injective.injOn
  have heq : f '' T = F \ {x} := by
    rw [show T = f ⁻¹' F from rfl, image_preimage_eq_inter_range, hr]
    exact Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, hs h.1, h.2⟩⟩
  have him : f '' Tᶜ = C \ F := by
    rw [image_compl_eq_range_sdiff_image he.injective, hr, heq]
    refine Set.ext fun y ↦ ⟨fun h ↦ ⟨h.1.1, fun hy ↦ h.2 ⟨hy, h.1.2⟩⟩, fun h ↦ ?_⟩
    exact ⟨⟨h.1, fun h' ↦ h.2 ((show y = x from h').symm ▸ hx)⟩, fun hy ↦ h.2 hy.1⟩
  have hsub : Subtype.val '' T ⊆ Ioo a (a + 2 * π) := by
    rintro _ ⟨t, _, rfl⟩
    exact t.property
  rw [← him, encard_connectedComponentIn_image_of_isEmbedding he,
    ← encard_connectedComponentIn_image_of_isEmbedding IsEmbedding.subtypeVal,
    image_compl_eq_range_sdiff_image Subtype.val_injective, Subtype.range_val,
    encard_connectedComponentIn_Ioo_sdiff (lt_add_of_pos_right a Real.two_pi_pos)
      (ht.image _) hsub, Subtype.val_injective.encard_image, ← he.injective.encard_image,
    heq, ← encard_singleton x]
  exact encard_sdiff_add_encard_of_subset (singleton_subset_iff.mpr hx)

end TopologyByExample
