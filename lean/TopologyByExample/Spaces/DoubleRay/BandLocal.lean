/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay.Bands
import all TopologyByExample.Spaces.DoubleRay.Bands
public import TopologyByExample.Spaces.DoubleRay.Local
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps

/-!
# Neighbourhoods in the bands and wings

An inclusion of a band is homotopic to the corresponding inclusion in
the base composed with the projection. Contractible caps supply both
neighbourhood properties on the other two parts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DoubleRay

open Space LocalHomotopy

variable {X W : Type} [TopologicalSpace X] [TopologicalSpace W]
  (q : Link W X)

private theorem band_nhds {x : X} {U : Set X} (hu : U ∈ 𝓝 x) :
    band q U ∈ 𝓝 (base x) := by
  have h := band_basis (q := q) (nhds_basis_opens x)
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  refine h.mem_iff.mpr ⟨V, ⟨hx, ho⟩, ?_⟩
  exact union_subset_union (image_mono hv) (iUnion_mono fun _ ↦ image_mono (preimage_mono hv))

/-- Simply connected neighbourhoods in the base give simply connected bands. -/
theorem weakLocalSimple (h : WeakLocalSimple X) : WeakLocalSimple (Space q) := by
  rintro (x | ⟨b, y⟩ | ⟨b, i⟩)
  · obtain ⟨U, hu, hs⟩ := h x
    exact ⟨_, band_nhds q hu, (bandEquiv q U).simplyConnectedSpace_iff.mpr hs⟩
  · have := cap_contractible q b
    exact ⟨cap b, (cap_open b).mem_nhds (by simp), inferInstance⟩
  · have := cap_contractible q b
    exact ⟨cap b, (cap_open b).mem_nhds (by simp), inferInstance⟩

/-- Contract a band inclusion by first moving onto the closed base. -/
theorem semiContractible (h : SemiContractible X) : SemiContractible (Space q) := by
  rintro (x | ⟨b, y⟩ | ⟨b, i⟩)
  · obtain ⟨U, hu, hs⟩ := h x
    let e := bandEquiv q U
    let i : C(band q U, Space q) := ⟨Subtype.val, continuous_subtypeVal⟩
    obtain ⟨a, ha⟩ := (hs.comp_left e.toFun).comp_right
      (⟨base, base_cont⟩ : C(X, Space q))
    exact ⟨_, band_nhds q hu, a, ((ContinuousMap.Homotopic.refl i).comp e.left_inv.symm).trans ha⟩
  · have := cap_contractible q b
    exact ⟨cap b, (cap_open b).mem_nhds (by simp),
      (id_nullhomotopic _).comp_right ⟨Subtype.val, continuous_subtypeVal⟩⟩
  · have := cap_contractible q b
    exact ⟨cap b, (cap_open b).mem_nhds (by simp),
      (id_nullhomotopic _).comp_right ⟨Subtype.val, continuous_subtypeVal⟩⟩

end TopologyByExample.DoubleRay
