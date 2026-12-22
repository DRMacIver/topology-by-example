/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalProperties

/-!
# Separation in strongly locally homogeneous spaces

In an R₀ strongly locally homogeneous space, the relation of having no disjoint
neighbourhoods is transitive. A class containing distinguishable points is a clopen
hyperconnected component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.StrongLocalSeparation

variable {X : Type*} [TopologicalSpace X] {x y z : X}

/-- Points with no neighbourhood disjoint from a neighbourhood of a fixed point form
a closed set. -/
theorem isClosed_class (x : X) : IsClosed {z | ¬Disjoint (𝓝 x) (𝓝 z)} := by
  have hv : Continuous (fun z : X ↦ (x, z)) := continuous_const.prodMk continuous_id
  exact (isOpen_setOfPred_disjoint_nhds_nhds.preimage hv).isClosed_compl

variable [StronglyLocallyHomogeneousSpace X]

section R0

variable [R0Space X]

/-- Moving one point while fixing the other preserves the failure of separation. -/
theorem class_mem_nhds (hr : ¬Disjoint (𝓝 x) (𝓝 y)) (hd : ¬Inseparable x y) :
    {z | ¬Disjoint (𝓝 x) (𝓝 z)} ∈ 𝓝 y := by
  have h : ¬x ⤳ y := fun h ↦ hd h.inseparable
  rw [specializes_iff_forall_open] at h
  push Not at h
  obtain ⟨W, hW, hyW, hxW⟩ := h
  obtain ⟨U, hU, hyU, hUW, hmove⟩ :=
    StronglyLocallyHomogeneousSpace.out y W hW hyW
  refine mem_of_superset (hU.mem_nhds hyU) ?_
  intro z hz
  obtain ⟨e, he, hfix⟩ := hmove y hyU z hz
  have hx := hfix x (fun hx ↦ hxW (hUW hx))
  have hmap := mt (Filter.disjoint_map e.injective).mp hr
  rwa [e.map_nhds_eq, e.map_nhds_eq, hx, he] at hmap

/-- In an R₀ strongly locally homogeneous space having no disjoint neighbourhoods
is a transitive relation. -/
theorem trans (hxy : ¬Disjoint (𝓝 x) (𝓝 y)) (hyz : ¬Disjoint (𝓝 y) (𝓝 z)) :
    ¬Disjoint (𝓝 x) (𝓝 z) := by
  by_cases hd : Inseparable x y
  · rwa [hd.nhds_eq]
  intro h
  exact hyz (disjoint_of_disjoint_of_mem disjoint_compl_right (class_mem_nhds hxy hd)
    ((isClosed_class x).isOpen_compl.mem_nhds (show z ∉ {t | ¬Disjoint (𝓝 x) (𝓝 t)}
      from fun ht ↦ ht h)))

/-- A class with two distinguishable members is an open and closed hyperconnected
component. -/
theorem component (hr : ¬Disjoint (𝓝 x) (𝓝 y)) (hd : ¬Inseparable x y) :
    {z | ¬Disjoint (𝓝 x) (𝓝 z)} = connectedComponent x ∧
      IsClopen (connectedComponent x) ∧ IsPreirreducible (connectedComponent x) := by
  let C : Set X := {z | ¬Disjoint (𝓝 x) (𝓝 z)}
  have hx : x ∈ C := Filter.not_disjoint_self_iff.mpr inferInstance
  have ho : IsOpen C := by
    refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
    by_cases hxz : Inseparable x z
    · rw [← hxz.nhds_eq]
      have hyx : ¬Disjoint (𝓝 y) (𝓝 x) := fun h ↦ hr h.symm
      exact mem_of_superset (class_mem_nhds hyx (fun h ↦ hd h.symm))
        (fun _ ht ↦ trans hr ht)
    exact class_mem_nhds hz hxz
  have hc : IsClopen C := ⟨isClosed_class x, ho⟩
  have hi : IsPreirreducible C := by
    rintro U V hU hV ⟨u, hu, huU⟩ ⟨v, hv, hvV⟩
    have huv : ¬Disjoint (𝓝 u) (𝓝 v) := trans (fun h ↦ hu h.symm) hv
    rw [← inter_assoc]
    exact not_disjoint_iff_nonempty_inter.mp fun h ↦ huv (disjoint_of_disjoint_of_mem h
      ((ho.inter hU).mem_nhds ⟨hu, huU⟩) (hV.mem_nhds hvV))
  have he : C = connectedComponent x := Subset.antisymm
    (hi.isPreconnected.subset_connectedComponent hx)
    (isPreconnected_connectedComponent.subset_isClopen hc ⟨x, mem_connectedComponent, hx⟩)
  exact ⟨he, he ▸ hc, he ▸ hi⟩

/-- Failure of R₁ yields a clopen hyperconnected component. -/
theorem exists_component (h : ¬R1Space X) :
    ∃ x : X, IsClopen (connectedComponent x) ∧ IsPreirreducible (connectedComponent x) := by
  rw [r1Space_iff_inseparable_or_disjoint_nhds] at h
  push Not at h
  obtain ⟨x, y, hd, hr⟩ := h
  exact ⟨x, (component hr hd).2⟩

/-- A connected R₀ strongly locally homogeneous space failing R₁ is hyperconnected. -/
theorem hyperconnected [PreconnectedSpace X] (h : ¬R1Space X) : PreirreducibleSpace X := by
  obtain ⟨x, hc, hi⟩ := exists_component h
  exact ⟨hc.eq_univ ⟨x, mem_connectedComponent⟩ ▸ hi⟩

/-- In a semiregular R₀ strongly locally homogeneous space, distinguishable points
have disjoint neighbourhoods. -/
theorem r1_of_semiregular [SemiregularSpace X] : R1Space X := by
  refine ⟨fun x y ↦ or_iff_not_imp_right.mpr fun hr ↦ ?_⟩
  by_contra h
  have hd : ¬Inseparable x y := fun hi ↦ h hi.specializes
  apply h
  refine specializes_iff_forall_open.mpr fun U hU hyU ↦ ?_
  obtain ⟨V, hV, hyV, hVU⟩ :=
    (semiregularSpace_iff_isRegularOpen.mp ‹_›).exists_subset_of_mem_open hyU hU
  have hreg : IsRegularOpen V := hV
  have hyx : ¬Disjoint (𝓝 y) (𝓝 x) := fun h ↦ hr h.symm
  refine hVU (hreg ▸ (show x ∈ interior (closure V) from ?_))
  refine mem_interior_iff_mem_nhds.mpr <|
    mem_of_superset (class_mem_nhds hyx (fun hi ↦ hd hi.symm)) ?_
  intro z hz
  by_contra hn
  exact hz (disjoint_of_disjoint_of_mem (disjoint_compl_right.mono_left subset_closure)
    (hreg.isOpen.mem_nhds hyV) (isClosed_closure.isOpen_compl.mem_nhds hn))

end R0

/-- Local Hausdorffness and strong local homogeneity imply Hausdorffness. -/
theorem t2_of_locallyHausdorff [LocallyHausdorffSpace X] : T2Space X := by
  have : T1Space X := LocallyHausdorffSpace.t1
  refine t2Space_iff_disjoint_nhds.mpr ?_
  intro x y hxy
  by_contra hr
  obtain ⟨_, hc, hi⟩ := component hr (fun h ↦ hxy (inseparable_iff_eq.mp h))
  obtain ⟨U, hu, ht⟩ := LocallyHausdorffSpace.out x
  let V := connectedComponent x ∩ interior U
  have hv : IsOpen V := hc.isOpen.inter isOpen_interior
  have hx : x ∈ V := ⟨mem_connectedComponent, mem_interior_iff_mem_nhds.mpr hu⟩
  have : T2Space V :=
    (IsEmbedding.inclusion (show V ⊆ U from inter_subset_right.trans interior_subset)).t2Space
  have : PreirreducibleSpace V :=
    isPreirreducible_iff_preirreducibleSpace.mp (hi.open_subset hv inter_subset_left)
  have hs : V ⊆ {x} := by
    intro z hz
    exact congrArg Subtype.val ((PreirreducibleSpace.isPreirreducible_univ (X := V)).subsingleton
      (mem_univ ⟨z, hz⟩) (mem_univ ⟨x, hx⟩))
  exact hr (disjoint_of_disjoint_of_mem (disjoint_compl_right.mono_left hs)
    (hv.mem_nhds hx) (isClosed_singleton.isOpen_compl.mem_nhds hxy.symm))

end TopologyByExample.StrongLocalSeparation
