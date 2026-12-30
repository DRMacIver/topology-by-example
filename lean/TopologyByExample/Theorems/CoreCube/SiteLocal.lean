/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.SiteExtension
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.SpecializationContractions

/-!
# Local contractibility under attachments at marked sites

The projection to the bare row space is a homotopy equivalence on
each open set and on each full preimage. Intersecting an open set with
a full preimage lets us shrink its trace on the bare row space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology ContinuousMap

namespace TopologyByExample.CoreCube.SiteExtension

open LocalHomotopy SpecializationContractions

variable {A : Design} {Y : Type} [TopologicalSpace Y] (L : SiteExtension A Y)

/-- The projection restricts to a homotopy equivalence on every set
containing the sites of all its points. -/
def traceEquiv {U : Set Y} (hU : ∀ y ∈ U, L.i (L.r y) ∈ U) : U ≃ₕ ↥(L.i ⁻¹' U) where
  toFun := ⟨fun y ↦ ⟨L.r y.val, hU y.val y.property⟩,
    (L.cont.comp continuous_subtypeVal).subtype_mk _⟩
  invFun := ⟨fun x ↦ ⟨L.i x.val, x.property⟩,
    (L.emb.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  left_inv := homotopic_of_specializes fun y ↦
    (subtype_specializes_iff _ _).mpr (L.gen y.val)
  right_inv := homotopic_of_specializes fun x ↦
    (subtype_specializes_iff _ _).mpr
      (show L.r (L.i x.val) ⤳ x.val by rw [L.left x.val])

include L

/-- A contractible open basis on the bare row space gives one on its site extension. -/
theorem localContractible (h : LocalContractible (Bare A)) : LocalContractible Y := by
  intro y U hu
  obtain ⟨O, hs, ho, hy⟩ := mem_nhds_iff.mp hu
  obtain ⟨W, hw, how, hwo, hc⟩ := h (L.r y) _
    ((ho.preimage L.emb.continuous).mem_nhds ((L.gen y).mem_open ho hy))
  have hv := ho.inter (how.preimage L.cont)
  have he : L.i ⁻¹' (O ∩ L.r ⁻¹' W) = W := by
    ext x
    simp only [mem_preimage, mem_inter_iff, L.left x]
    exact ⟨And.right, fun hx ↦ ⟨hwo hx, hx⟩⟩
  refine ⟨_, hv.mem_nhds ⟨hy, show L.r y ∈ W from mem_of_mem_nhds hw⟩, hv,
    inter_subset_left.trans hs, ?_⟩
  apply (L.traceEquiv (fun z hz ↦ (L.gen z).mem_open hv hz)).contractibleSpace_iff.mpr
  rwa [he]

/-- A single contractible neighbourhood at each point of the bare row space
also lifts to such a neighbourhood at each point of the extension. -/
theorem weakLocalContractible (h : WeakLocalContractible (Bare A)) : WeakLocalContractible Y := by
  intro y
  obtain ⟨W, hw, hc⟩ := h (L.r y)
  have he : L.i ⁻¹' (L.r ⁻¹' W) = W := by
    ext x
    simp only [mem_preimage, L.left x]
  refine ⟨_, L.cont.continuousAt.preimage_mem_nhds hw, ?_⟩
  apply (L.traceEquiv (U := L.r ⁻¹' W) ?_).contractibleSpace_iff.mpr
  · rwa [he]
  · intro z hz
    rwa [mem_preimage, L.left (L.r z)]

end TopologyByExample.CoreCube.SiteExtension
