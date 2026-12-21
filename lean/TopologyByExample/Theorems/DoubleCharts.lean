/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DoubleCylinder
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Contractible neighbourhoods in the open double

Every point of a side can be joined to its folded image in the corresponding
copy of the target by a path in the side. The specialisation homotopy restricts
to the part of a side lying over any given set. Thus a basis of contractible
open sets in the target gives such a basis along each copy of the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.OpenDouble

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (f : C(Y, X))

/-- The path connected copy of the target meets every path component of its side. -/
theorem side_pathConnected [PathConnectedSpace X] (i : Bool) : IsPathConnected (side f i) := by
  have hs : range (copy f i) ⊆ side f i := by
    rintro _ ⟨x, rfl⟩
    exact rfl
  obtain ⟨x, hx, h⟩ := isPathConnected_range (continuous_copy f i)
  refine ⟨x, hs hx, fun z hz ↦ ?_⟩
  have ht := (specializes_copy f i z hz).joinedIn hz rfl
  exact ((h (mem_range_self (fold f z))).mono hs).trans ht.symm

/-- A single point of the bridge suffices to join the two sides. -/
theorem pathConnected [PathConnectedSpace X] [Nonempty Y] : PathConnectedSpace (Space f) := by
  rw [pathConnectedSpace_iff_univ, ← union f]
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact (side_pathConnected f false).union (side_pathConnected f true)
    ⟨bridge f y, trivial, trivial⟩

private noncomputable def chartEquiv (i : Bool) (U : Set X) :
    ContinuousMap.HomotopyEquiv ↥(side f i ∩ (fold f) ⁻¹' U) U where
  toFun := ⟨fun z ↦ ⟨fold f z.val, z.property.2⟩,
    ((fold f).continuous.comp continuous_subtypeVal).subtype_mk _⟩
  invFun := ⟨fun x ↦ ⟨copy f i x.val, rfl, x.property⟩,
    ((continuous_copy f i).comp continuous_subtypeVal).subtype_mk _⟩
  left_inv := .symm <| SpecializationContractions.homotopic_of_specializes fun z ↦
    (subtype_specializes_iff _ _).mpr (specializes_copy f i z.val z.property.1)
  right_inv := .refl _

/-- Contractible open sets in the domain and target yield a basis of contractible
open sets in the double. -/
theorem localContractible (hX : LocalHomotopy.LocalContractible X)
    (hY : LocalHomotopy.LocalContractible Y) : LocalHomotopy.LocalContractible (Space f) := by
  intro z W hW
  obtain ⟨V, hVW, hV, hz⟩ := mem_nhds_iff.mp hW
  rcases z with ⟨⟨⟨i, x⟩⟩ | y⟩
  · obtain ⟨U, hxU, hU, hUV, hc⟩ := hX x _ ((hV.1 i).mem_nhds hz)
    have ho := (open_side f i).inter (hU.preimage (fold f).continuous)
    refine ⟨_, ho.mem_nhds ⟨rfl, show x ∈ U from mem_of_mem_nhds hxU⟩, ho, ?_,
      (chartEquiv f i U).contractibleSpace_iff.mpr hc⟩
    exact fun w hw ↦ hVW ((specializes_copy f i w hw.1).mem_open hV (hUV hw.2))
  · obtain ⟨U, hyU, hU, hUV, hc⟩ := hY y _ (hV.2.1.mem_nhds hz)
    have he := bridge_embedding f
    exact ⟨_, he.isOpenMap.image_mem_nhds hyU, he.isOpenMap _ hU,
      (image_subset_iff.mpr hUV).trans hVW,
      (he.toIsEmbedding.homeomorphImage U).contractibleSpace_iff.mp hc⟩

end TopologyByExample.OpenDouble
