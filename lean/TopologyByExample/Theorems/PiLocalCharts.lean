/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiPaths
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RadialMore

/-!
# Separation and closed partitions from local hypotheses

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.LocalCharts

variable {X : Type*} [TopologicalSpace X]

/-- A point outside every chart boundary separates from all other points. -/
theorem hausdorff [HomogeneousSpace X] [LindelofSpace X] [LocallyHausdorffSpace X]
    [BaireSpace X] : T2Space X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  let : Nonempty X := ⟨x⟩
  have charts (z : X) : ∃ U : Set X, IsOpen U ∧ z ∈ U ∧ T2Space U := by
    obtain ⟨s, hs, ht⟩ := LocallyHausdorffSpace.out z
    obtain ⟨U, hu, ho, hz⟩ := mem_nhds_iff.mp hs
    exact ⟨U, ho, hz, (IsEmbedding.inclusion hu).t2Space⟩
  choose U ho hm ht using charts
  obtain ⟨r, hr, hc⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun z _ ↦ mem_iUnion.mpr ⟨z, hm z⟩)
  let := hr.to_subtype
  have hd (i : r) : Dense (U i ∪ (closure (U i))ᶜ) := by
    intro z
    by_cases hz : z ∈ closure (U i)
    · exact closure_mono subset_union_left hz
    · exact subset_closure (Or.inr hz)
  obtain ⟨p, hp⟩ := (dense_iInter_of_isOpen
    (fun i : r ↦ (ho i).union isClosed_closure.isOpen_compl) hd).nonempty
  obtain ⟨e, he⟩ := HomogeneousSpace.out x p
  obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp (hc (mem_univ (e y)))
  have hx : e x ∈ U i ∪ (closure (U i))ᶜ := he.symm ▸ mem_iInter.mp hp ⟨i, hi⟩
  rcases hx with hx | hx
  · obtain ⟨a, b, ha, hb, hxa, hyb, hab⟩ := t2_separation
      (show (⟨e x, hx⟩ : U i) ≠ ⟨e y, hy⟩ from
        fun h ↦ hxy (e.injective (congrArg Subtype.val h)))
    exact ⟨_, _, ((ho i).isOpenMap_subtypeVal _ ha).preimage e.continuous,
      ((ho i).isOpenMap_subtypeVal _ hb).preimage e.continuous,
      ⟨_, hxa, rfl⟩, ⟨_, hyb, rfl⟩,
      (disjoint_image_of_injective Subtype.val_injective hab).preimage e⟩
  · exact ⟨_, _, isClosed_closure.isOpen_compl.preimage e.continuous,
      (ho i).preimage e.continuous, hx, hy,
      Set.disjoint_left.mpr fun _ h k ↦ h (subset_closure k)⟩

/-- Closed countable partitions are locally constant on compact connected neighbourhoods. -/
theorem sigma [WeaklyLocallyCompactSpace X] [PreconnectedSpace X] [LocallyConnectedSpace X]
    [T2Space X] : RadialMore.SigmaConnected X := by
  refine ⟨fun f hf x y ↦ ?_⟩
  have ho : IsOpen {z | f z = f x} := by
    refine isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
    obtain ⟨K, hk, hzk⟩ := exists_compact_mem_nhds z
    let U := connectedComponentIn (interior K) z
    have hzu : z ∈ U := mem_connectedComponentIn (mem_interior_iff_mem_nhds.mpr hzk)
    refine ⟨U, ?_, isOpen_interior.connectedComponentIn, hzu⟩
    have hc : IsCompact (closure U) :=
      hk.closure_of_subset ((connectedComponentIn_subset _ _).trans interior_subset)
    have hd : Pairwise (Function.onFun Disjoint (fun n ↦ {w | f w = n})) :=
      fun _ _ h ↦ Set.disjoint_left.mpr fun _ ha hb ↦ h (ha.symm.trans hb)
    have hs := IsPreconnected.subsingleton_setOf_inter_nonempty hf hd
      isPreconnected_connectedComponentIn.closure hc (fun w _ ↦ mem_iUnion.mpr ⟨f w, rfl⟩)
    exact fun w hw ↦ hs ⟨w, subset_closure hw, rfl⟩ ⟨z, subset_closure hzu, hz⟩
  have h : IsClopen {z | f z = f x} := ⟨hf _, ho⟩
  exact Eq.symm (show y ∈ {z | f z = f x} by rw [h.eq_univ ⟨x, rfl⟩]; trivial)

end TopologyByExample.LocalCharts
