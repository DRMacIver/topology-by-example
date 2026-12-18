/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSupportExtension
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Neighbourhoods of vertices in finite support extensions

The points forced by a vertex form a finite path connected set. Enlarge it
by a neighbourhood of each point of the support. This preserves compactness,
connectedness or path connectedness when the neighbourhoods have that property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.FiniteSupportExtension

variable {X : Type*} [TopologicalSpace X]

private def forced (A : Finset X) : Set (FiniteSupportExtension X) := {z | support z ⊆ A}

omit [TopologicalSpace X] in
private theorem finite_forced (A : Finset X) : (forced A).Finite := by
  refine ((A.finite_toSet.image base).union (A.powerset.finite_toSet.image vertex)).subset ?_
  rintro (x | B) hx
  · exact Or.inl ⟨x, Finset.singleton_subset_iff.mp hx, rfl⟩
  exact Or.inr ⟨B, Finset.mem_powerset.mpr hx, rfl⟩

private theorem path_forced (A : Finset X) : IsPathConnected (forced A) := by
  have hm : vertex A ∈ forced A := Finset.Subset.refl A
  exact ⟨_, hm, fun _ hz ↦ ((specializes_vertex hz).joinedIn hz hm).symm⟩

private theorem vertex_nhds {A : Finset X} {V : Set (FiniteSupportExtension X)}
    (hs : forced A ⊆ V) (hm : ∀ x ∈ A, V ∈ 𝓝 (base x)) : V ∈ 𝓝 (vertex A) := by
  let W := interior (base ⁻¹' V)
  have h : (A : Set X) ⊆ W := fun x hx ↦ mem_interior_iff_mem_nhds.mpr
    (continuous_base.continuousAt.preimage_mem_nhds (hm x hx))
  have ho := (isOpen_chart A).inter (isOpen_support_subset (show IsOpen W from isOpen_interior))
  refine mem_of_superset (ho.mem_nhds ⟨vertex_mem_chart.mpr (Finset.Subset.refl _), h⟩) ?_
  rintro (x | B) ⟨hc, hw⟩
  · exact interior_subset (s := base ⁻¹' V) (hw (by simp : x ∈ (support (base x) : Set X)))
  exact hs (vertex_mem_chart.mp hc)

private theorem assemble (P : Set (FiniteSupportExtension X) → Prop)
    (start : ∀ A, P (forced A))
    (join : ∀ {S T}, P S → P T → (S ∩ T).Nonempty → P (S ∪ T))
    {z : FiniteSupportExtension X} {U : Set (FiniteSupportExtension X)} (hu : U ∈ 𝓝 z)
    (localBase : ∀ x, U ∈ 𝓝 (base x) → ∃ V ∈ 𝓝 (base x), P V ∧ V ⊆ U) :
    ∃ V ∈ 𝓝 z, P V ∧ V ⊆ U := by
  classical
  cases z with
  | base x => exact localBase x hu
  | vertex A =>
    have sub : forced A ⊆ U := fun _ hz ↦ mem_of_mem_nhds (specializes_vertex hz hu)
    have aux (B : Finset X) (hb : B ⊆ A) :
        ∃ V, forced A ⊆ V ∧ P V ∧ V ⊆ U ∧ ∀ x ∈ B, V ∈ 𝓝 (base x) := by
      induction B using Finset.induction_on with
      | empty => exact ⟨forced A, Subset.rfl, start A, sub, by simp⟩
      | @insert x B _ ih =>
        obtain ⟨V, hv, hp, hs, hm⟩ := ih (Finset.subset_insert _ _ |>.trans hb)
        have hx : base x ∈ forced A :=
          Finset.singleton_subset_iff.mpr (hb (Finset.mem_insert_self _ _))
        obtain ⟨W, hw, hq, ht⟩ := localBase x (specializes_vertex hx hu)
        refine ⟨V ∪ W, hv.trans subset_union_left,
          join hp hq ⟨_, hv hx, mem_of_mem_nhds hw⟩, union_subset hs ht, ?_⟩
        intro y hy
        rcases Finset.mem_insert.mp hy with rfl | hy
        · exact mem_of_superset hw subset_union_right
        exact mem_of_superset (hm _ hy) subset_union_left
    obtain ⟨V, hv, hp, hs, hm⟩ := aux A (Finset.Subset.refl _)
    exact ⟨_, vertex_nhds hv hm, hp, hs⟩

/-- Connected neighbourhood bases extend over vertices. -/
theorem locallyConnected [LocallyConnectedSpace X] :
    LocallyConnectedSpace (FiniteSupportExtension X) := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro z U hu
  refine assemble IsPreconnected (fun A ↦ (path_forced A).isConnected.2)
    (fun h k hne ↦ IsPreconnected.union' hne h k) hu fun x hx ↦ ?_
  obtain ⟨V, hv, hp, hs⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (inferInstance : LocallyConnectedSpace X) x _
      (continuous_base.continuousAt.preimage_mem_nhds hx)
  exact ⟨_, isOpenEmbedding_base.isOpenMap.image_mem_nhds hv,
    hp.image _ continuous_base.continuousOn, image_subset_iff.mpr hs⟩

/-- Path connected neighbourhood bases extend over vertices. -/
theorem locallyPathConnected [LocallyPathConnectedSpace X] :
    LocallyPathConnectedSpace (FiniteSupportExtension X) := by
  refine ⟨fun z ↦ ⟨fun U ↦ ⟨fun hu ↦ ?_, fun ⟨_, hv, hs⟩ ↦ mem_of_superset hv.1 hs⟩⟩⟩
  have aux (x : X) (hx : U ∈ 𝓝 (base x)) :
      ∃ V ∈ 𝓝 (base x), IsPathConnected V ∧ V ⊆ U := by
    obtain ⟨V, ⟨hv, hp⟩, hs⟩ := (path_connected_basis x).mem_iff.mp
      (continuous_base.continuousAt.preimage_mem_nhds hx)
    exact ⟨_, isOpenEmbedding_base.isOpenMap.image_mem_nhds hv, hp.image continuous_base,
      image_subset_iff.mpr hs⟩
  obtain ⟨V, hv, hp, hs⟩ := assemble IsPathConnected path_forced
    (fun h k hne ↦ h.union k hne) hu aux
  exact ⟨V, ⟨hv, hp⟩, hs⟩

/-- Local compactness extends over vertices. -/
theorem locallyCompact [LocallyCompactSpace X] :
    LocallyCompactSpace (FiniteSupportExtension X) := by
  refine ⟨fun z U hu ↦ ?_⟩
  have aux (x : X) (hx : U ∈ 𝓝 (base x)) : ∃ V ∈ 𝓝 (base x), IsCompact V ∧ V ⊆ U := by
    obtain ⟨V, hv, hs, hc⟩ := local_compact_nhds (continuous_base.continuousAt.preimage_mem_nhds hx)
    exact ⟨_, isOpenEmbedding_base.isOpenMap.image_mem_nhds hv, hc.image continuous_base,
      image_subset_iff.mpr hs⟩
  obtain ⟨V, hv, hc, hs⟩ := assemble IsCompact (fun A ↦ (finite_forced A).isCompact)
    (fun h k _ ↦ h.union k) hu aux
  exact ⟨_, hv, hs, hc⟩

/-- Weak local compactness extends over vertices. -/
theorem weaklyLocallyCompact [WeaklyLocallyCompactSpace X] :
    WeaklyLocallyCompactSpace (FiniteSupportExtension X) := by
  constructor
  intro z
  have aux (x : X) (_ : univ ∈ 𝓝 (base x)) : ∃ V ∈ 𝓝 (base x), IsCompact V ∧ V ⊆ univ := by
    obtain ⟨V, hc, hv⟩ := exists_compact_mem_nhds x
    exact ⟨_, isOpenEmbedding_base.isOpenMap.image_mem_nhds hv, hc.image continuous_base,
      subset_univ _⟩
  obtain ⟨V, hv, hc, _⟩ := assemble IsCompact (fun A ↦ (finite_forced A).isCompact)
    (fun h k _ ↦ h.union k) (show univ ∈ 𝓝 z from univ_mem) aux
  exact ⟨_, hc, hv⟩

/-- Local compactness restricts to the open copy of the original space. -/
theorem locallyCompact_of_extension [LocallyCompactSpace (FiniteSupportExtension X)] :
    LocallyCompactSpace X := isOpenEmbedding_base.locallyCompactSpace

end TopologyByExample.FiniteSupportExtension
