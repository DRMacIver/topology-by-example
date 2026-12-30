/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FullyClosedMaps.Patches
public import TopologyByExample.Theorems.PointGames

/-!
# Strong Choquet transversals of fully closed maps

A closed neighbourhood can be shrunk until the projected
neighbourhood is compact and all its lifts to the transversal
lie in the original neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FullyClosedMaps

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [CompactSpace X] [T2Space X] [T2Space Y]
  {f : X → Y} {K : Set X}

/-- Shrink around a chosen point until the only possible common
projected value with the exterior is its own value. -/
theorem shrink (hf : Continuous f) (h : FullyClosed f) (hi : InjOn f K)
    (hk : IsCompact (f '' K)) (p : K) (U : Set K) (hu : U ∈ 𝓝 p) :
    ∃ V ∈ 𝓝 p, V ⊆ U ∧ IsCompact ((f ∘ Subtype.val) '' V) := by
  rw [nhds_subtype] at hu
  obtain ⟨W, hw, hs⟩ := mem_comap.mp hu
  obtain ⟨O, ho, hO, hp⟩ := mem_nhds_iff.mp hw
  obtain ⟨A, ha, hA, ha'⟩ := exists_mem_nhds_isClosed_subset (hO.mem_nhds hp)
  let B := (f '' A ∩ f '' Oᶜ) \ {f p.val}
  have hb : B.Finite := (h A Oᶜ hA hO.isClosed_compl (disjoint_compl_right.mono_left ha')).sdiff
  have hb' : f ⁻¹' Bᶜ ∈ 𝓝 p.val :=
    hf.continuousAt.preimage_mem_nhds (hb.isClosed.isOpen_compl.mem_nhds fun h ↦ h.2 rfl)
  obtain ⟨C, hc, hC, hc'⟩ := exists_mem_nhds_isClosed_subset (inter_mem ha hb')
  let g (x : K) := f x.val
  refine ⟨g ⁻¹' (f '' C), ?_, ?_, ?_⟩
  · exact mem_of_superset
      ((continuous_subtypeVal (p := fun x ↦ x ∈ K)).continuousAt.preimage_mem_nhds hc)
      fun x hx ↦ ⟨x.val, hx, rfl⟩
  · rintro x ⟨q, hq, he⟩
    change f q = f x.val at he
    apply hs
    apply ho
    by_contra hn
    have he' : f q = f p.val := by_contra fun hn' ↦
      (hc' hq).2 ⟨⟨⟨q, (hc' hq).1, rfl⟩, x.val, hn, he.symm⟩, hn'⟩
    exact hn ((hi p.property x.property (he'.symm.trans he)) ▸ hp)
  change IsCompact (g '' (g ⁻¹' (f '' C)))
  rw [image_preimage_eq_inter_range, show range g = f '' K from by
    change range (f ∘ (Subtype.val : K → X)) = _
    rw [range_comp, Subtype.range_val]]
  exact (hC.isCompact.image hf).inter_right hk.isClosed

/-- Compactness of the projected image suffices for strong Choquet
on any single-valued transversal of a fully closed map. -/
theorem transversal (hf : Continuous f) (h : FullyClosed f) (hi : InjOn f K)
    (hk : IsCompact (f '' K)) : StronglyChoquetSpace K :=
  StronglyChoquetSpace.compact_image (f ∘ Subtype.val)
    (fun x y he ↦ Subtype.ext (hi x.property y.property he)) (shrink hf h hi hk)

end TopologyByExample.FullyClosedMaps
