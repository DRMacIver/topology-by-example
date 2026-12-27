/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierLift
import TopologyByExample.Theorems.PlaneTopology.FrontierUniformization
import Mathlib.Analysis.Normed.Field.Lemmas
import Mathlib.Topology.Bornology.BoundedOperation

/-!
# Arguments in the complement of a continuum

A circle map on the exterior of a full continuum which tends to one at
infinity has a continuous argument. Inversion sends infinity to an
interior point of a simply connected domain, on which a lift through
the exponential exists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Bornology Filter Set TauCeti Topology

namespace TopologyByExample

/-- The circle lifting property at infinity for a nonempty compact
connected plane set with connected complement. -/
theorem hasCircleLiftsAtInfinity_of_isConnected {H : Set ℂ} (hk : IsCompact H)
    (hc : IsConnected H) (hu : IsPreconnected Hᶜ) : HasCircleLiftsAtInfinity H := by
  classical
  intro f hf ht
  obtain ⟨p, hp⟩ := hc.nonempty
  let V := insert 0 ((fun z : ℂ ↦ (z - p)⁻¹) '' Hᶜ)
  have ho : IsOpen V := isOpen_insert_zero_image_inv_sub hk.isClosed.isOpen_compl
    (by rw [compl_compl]; exact hk.isBounded)
  let : LocallyPathConnectedSpace V := ho.locallyPathConnectedSpace
  let : SimplyConnectedSpace V :=
    (isSimplyConnected_insert_zero_image_inv_sub_compl hk hc.isPreconnected hu
      hp).simplyConnectedSpace
  let g := Function.update (fun z : ℂ ↦ f (p + z⁻¹)) 0 1
  have hgc : ContinuousOn g V := by
    intro z hz
    apply ContinuousAt.continuousWithinAt
    rcases hz with rfl | ⟨w, hw, rfl⟩
    · exact continuousAt_update_same.mpr <|
        ht.comp ((tendsto_const_add_cobounded p).comp tendsto_inv₀_nhdsNE_zero)
    · have hw' : w ≠ p := fun h ↦ hw (h.symm ▸ hp)
      have h := inv_ne_zero (sub_ne_zero.mpr hw')
      apply (continuousAt_update_of_ne h).mpr
      have hc' : ContinuousAt (fun x : ℂ ↦ p + x⁻¹) (w - p)⁻¹ :=
        continuousAt_const.add (continuousAt_id.inv₀ h)
      apply ContinuousAt.comp (f := fun x : ℂ ↦ p + x⁻¹) _ hc'
      exact hf.continuousAt (hk.isClosed.isOpen_compl.mem_nhds (by simpa using hw))
  let o : V := ⟨0, mem_insert _ _⟩
  obtain ⟨L, ⟨-, he⟩, -⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts
    ⟨V.domRestrict g, hgc.domRestrict⟩ o 0
    (show Circle.exp 0 = g 0 by simp [g])
  let u := Function.extend (Subtype.val : V → ℂ) L (fun _ ↦ (0 : ℝ))
  have hu' (w : V) : u w = L w := Subtype.val_injective.extend_apply _ _ w
  have huc : ContinuousOn u V :=
    continuousOn_iff_continuous_domRestrict.mpr (L.continuous.congr fun w ↦ (hu' w).symm)
  have hmem : MapsTo (fun z : ℂ ↦ (z - p)⁻¹) Hᶜ V :=
    fun z hz ↦ Or.inr (mem_image_of_mem _ hz)
  have hne (w : ℂ) (hw : w ∈ Hᶜ) : w - p ≠ 0 :=
    sub_ne_zero.mpr fun he ↦ hw (he.symm ▸ hp)
  refine ⟨fun z ↦ u (z - p)⁻¹, huc.comp
    ((continuousOn_id.sub continuousOn_const).inv₀ hne) hmem, ?_⟩
  intro z hz
  let t : V := ⟨(z - p)⁻¹, hmem hz⟩
  have h : Circle.exp (L t) = g t := congrFun he t
  change Circle.exp (u t) = f z
  rw [hu', h]
  simp [g, t, hne z hz]

end TopologyByExample
