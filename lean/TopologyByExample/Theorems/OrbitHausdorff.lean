/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitRefinements
import all TopologyByExample.Theorems.OrbitRefinements
public import TopologyByExample.Theorems.LocalProperties

/-!
# Hausdorffness from charts in spaces with open orbits

A point of locally constant cover membership can be separated from every
other point. Either they share a Hausdorff chart or one has a chart missing
a whole neighbourhood of the other.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.OrbitRefinements

variable {X : Type*} [TopologicalSpace X] [LocallyHausdorffSpace X]

private theorem t2_of_avoid
    (hg : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ → ∀ x : X,
      ∃ (e : X ≃ₜ X) (V : Set (Set X)), OpenRefinement U V ∧
        ∀ v ∈ V, e x ∈ closure v → e x ∈ v) : T2Space X := by
  let U := {u : Set X | IsOpen u ∧ T2Space u}
  have hc : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨s, hs, ht⟩ := LocallyHausdorffSpace.out x
    exact mem_sUnion.mpr ⟨interior s, ⟨isOpen_interior,
      (IsEmbedding.inclusion (interior_subset : interior s ⊆ s)).t2Space⟩,
      mem_interior_iff_mem_nhds.mpr hs⟩
  refine (t2Space_iff X).mpr fun x y hxy ↦ ?_
  obtain ⟨e, V, hv, hm⟩ := hg U (fun _ hu ↦ hu.1) hc x
  suffices ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ e x ∈ A ∧ e y ∈ B ∧ Disjoint A B by
    obtain ⟨A, B, ha, hb, hxa, hyb, hd⟩ := this
    exact ⟨_, _, ha.preimage e.continuous, hb.preimage e.continuous, hxa, hyb, hd.preimage e⟩
  obtain ⟨v, hv', hy⟩ := mem_sUnion.mp (show e y ∈ ⋃₀ V by rw [hv.cover]; trivial)
  by_cases h : e x ∈ closure v
  · obtain ⟨u, ⟨hu, ht⟩, hsub⟩ := hv.refines v hv'
    let a : u := ⟨e x, hsub (hm v hv' h)⟩
    let b : u := ⟨e y, hsub hy⟩
    have hne : a ≠ b := fun he ↦ hxy (e.injective (congrArg Subtype.val he))
    obtain ⟨A, B, ha, hb, hxa, hyb, hd⟩ := t2_separation hne
    exact ⟨_, _, hu.isOpenMap_subtypeVal A ha, hu.isOpenMap_subtypeVal B hb,
      ⟨a, hxa, rfl⟩, ⟨b, hyb, rfl⟩, disjoint_image_of_injective Subtype.val_injective hd⟩
  · exact ⟨_, _, isClosed_closure.isOpen_compl, hv.isOpen v hv', h, hy,
      disjoint_compl_left.mono_right subset_closure⟩

/-- Hausdorff charts suffice under the orbit refinement condition. -/
theorem t2_of_good (hg : Good X) : T2Space X := by
  apply t2_of_avoid
  intro U hu hc x
  obtain ⟨e, V, W, hv, hw, hx, _, hm⟩ := hg U hu hc x
  refine ⟨e, V, hv, fun v hv' h ↦ hm v hv' ?_⟩
  exact (mem_closure_iff.mp h W hw hx).mono (inter_comm W v).subset

variable [OpenOrbitsSpace X]

/-- Baire submetacompact locally Hausdorff spaces with open orbits are Hausdorff. -/
theorem t2_of_baire [BaireSpace X] [SubmetacompactSpace X] : T2Space X :=
  t2_of_good good_of_baire

/-- Paracompact locally Hausdorff spaces with open orbits are Hausdorff. -/
theorem t2_of_paracompact [ParacompactSpace X] : T2Space X :=
  t2_of_good good_of_paracompact

/-- For a locally countable open refinement it suffices to avoid countably
many boundaries in a neighbourhood of the given point. -/
theorem t2_of_paraLindelof [BaireSpace X] [ParaLindelofSpace X] : T2Space X := by
  apply t2_of_avoid
  intro U hu hc x
  obtain ⟨V, hv, hl⟩ := (inferInstance : ParaLindelofSpace X).refineCover U hu hc
  obtain ⟨W, hw, hct⟩ := hl x
  let J := {v ∈ V 0 | (v ∩ W).Nonempty}
  have : Countable J := hct.to_subtype
  let D (v : J) := v.val ∪ (closure v.val)ᶜ
  have ho : ∀ v, IsOpen (D v) := fun v ↦
    ((hv 0).isOpen _ v.property.1).union isClosed_closure.isOpen_compl
  have hd : ∀ v, Dense (D v) := by
    intro v z
    by_cases h : z ∈ closure v.val
    · exact closure_mono subset_union_left h
    · exact subset_closure (Or.inr h)
  obtain ⟨z, ⟨⟨e, he⟩, hz⟩, hzd⟩ := (dense_iInter_of_isOpen ho hd).inter_open_nonempty _
    ((OpenOrbitsSpace.out x).inter (isOpen_interior (s := W)))
    ⟨x, ⟨Homeomorph.refl X, rfl⟩, mem_interior_iff_mem_nhds.mpr hw⟩
  refine ⟨e, V 0, hv 0, ?_⟩
  rw [he]
  intro v hv' h
  obtain ⟨a, haw, hav⟩ := mem_closure_iff.mp h _ isOpen_interior hz
  exact (mem_iInter.mp hzd ⟨v, hv', a, hav, interior_subset haw⟩).resolve_right
    (notMem_compl_iff.mpr h)

end TopologyByExample.OrbitRefinements
