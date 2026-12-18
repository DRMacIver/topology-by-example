/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.DispersionPoint
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Connected sets in the private extension

Every point specialises to the original point over which it lies.
Projection recovers connected neighbourhoods of original points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

private theorem pre_expand {S : Set X} (hs : IsPreconnected S) : IsPreconnected (expand S) := by
  intro U V hu hv hcov hU hV
  by_contra h
  have lift {P Q : Set (PrivateExtension X)} (hq : IsOpen Q) (hpq : expand S ⊆ P ∪ Q)
      (hd : ¬ (expand S ∩ (P ∩ Q)).Nonempty) (hp : (expand S ∩ P).Nonempty) :
      (S ∩ base ⁻¹' P).Nonempty := by
    obtain ⟨z, hz, hzp⟩ := hp
    exact ⟨proj z, hz, (hpq (show base (proj z) ∈ expand S from hz)).resolve_right
      fun he ↦ hd ⟨z, hz, hzp, expand_subset hq he⟩⟩
  have ha := lift hv hcov h hU
  have hb := lift (P := V) hu (by rwa [union_comm])
    (by rwa [inter_comm V U]) hV
  obtain ⟨x, hx, hxU, hxV⟩ := hs _ _ hu.1 hv.1
    (fun x hx ↦ hcov (show base x ∈ expand S from hx)) ha hb
  exact h ⟨base x, hx, hxU, hxV⟩

private theorem attach {S : Set X} {z : PrivateExtension X} (hz : z ∈ expand S) :
    JoinedIn (expand S) z (base (proj z)) :=
  (specializes_iff_forall_open.mpr fun _ ho h ↦ expand_subset ho h).joinedIn hz hz

private theorem path_expand {S : Set X} (hs : IsPathConnected S) : IsPathConnected (expand S) := by
  obtain ⟨x, hx, hj⟩ := hs
  refine ⟨base x, hx, fun z hz ↦ ?_⟩
  have h := (@hj (proj z) hz).map embedding.continuous.continuousOn
  exact (h.mono (by rintro _ ⟨_, hy, rfl⟩; exact hy)).trans (attach hz).symm

/-- Connectedness is preserved and reflected by the private extension. -/
theorem connected_iff : PreconnectedSpace (PrivateExtension X) ↔ PreconnectedSpace X := by
  constructor
  · intro _
    have he : proj '' (univ : Set (PrivateExtension X)) = univ :=
      eq_univ_of_forall fun x ↦ ⟨base x, trivial, rfl⟩
    exact ⟨he ▸ (isPreconnected_univ.image proj continuous_proj.continuousOn)⟩
  intro _
  exact ⟨pre_expand (isPreconnected_univ (α := X))⟩

/-- Path connectedness is preserved and reflected by the private extension. -/
theorem pathConnected_iff : PathPreconnectedSpace (PrivateExtension X) ↔
    PathPreconnectedSpace X := by
  refine ⟨fun _ ↦ pathPreconnectedSpace_of_surjective (fun x ↦ ⟨base x, rfl⟩) continuous_proj,
    fun h ↦ ⟨fun x y ↦ ?_⟩⟩
  exact (attach (S := univ) (z := x) trivial).joined.trans
    (((h.joined (proj x) (proj y)).map embedding.continuous).trans
      (attach (S := univ) (z := y) trivial).joined.symm)

/-- A connected partition of the original space lifts by expanding both pieces. -/
theorem biconnected_of_extension [BiconnectedSpace (PrivateExtension X)] :
    BiconnectedSpace X := by
  have : PreconnectedSpace X := connected_iff.mp inferInstance
  refine ⟨fun S T hs ht hd hu ↦ ?_⟩
  have aux {U : Set X} (h : (expand U).Subsingleton) : U.Subsingleton :=
    fun a ha b hb ↦ base.inj (h (show base a ∈ expand U from ha)
      (show base b ∈ expand U from hb))
  apply Or.imp aux aux
  refine BiconnectedSpace.partition_subsingleton _ _ (pre_expand hs) (pre_expand ht)
    (Disjoint.preimage proj hd) ?_
  exact eq_univ_of_forall fun z ↦ (show proj z ∈ S ∪ T from hu.symm ▸ mem_univ _)

private theorem local_transfer (P : Set X → Prop) (Q : Set (PrivateExtension X) → Prop)
    (push : ∀ S, P S → Q (expand S)) (pull : ∀ V, Q V → P (proj '' V))
    (single : ∀ z, Q {z}) :
    (∀ z : PrivateExtension X, ∀ U ∈ 𝓝 z, ∃ V ∈ 𝓝 z, Q V ∧ V ⊆ U) ↔
    (∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, P V ∧ V ⊆ U) := by
  constructor
  · intro h x U hu
    obtain ⟨V, hv, hq, hs⟩ := h (base x) _ (continuous_proj.continuousAt
      (show U ∈ 𝓝 (proj (base x)) from hu))
    have hm : base ⁻¹' V ∈ 𝓝 x := embedding.continuous.continuousAt hv
    exact ⟨proj '' V, mem_of_superset hm (fun y hy ↦ ⟨base y, hy, rfl⟩), pull V hq,
      image_subset_iff.mpr hs⟩
  rintro h (x | ⟨x, i⟩) U hu
  · obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨V, hv, hp, hs⟩ := h x _ (ho.1.mem_nhds (show x ∈ base ⁻¹' W from hx))
    exact ⟨_, continuous_proj.continuousAt (show V ∈ 𝓝 (proj (base x)) from hv), push V hp,
      (preimage_mono hs).trans ((expand_subset ho).trans hw)⟩
  exact ⟨_, (open_leaf x i).mem_nhds rfl, single _, singleton_subset_iff.mpr (mem_of_mem_nhds hu)⟩

/-- Local connectedness is preserved and reflected by the private extension. -/
theorem locallyConnected_iff : LocallyConnectedSpace (PrivateExtension X) ↔
    LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_connected_subsets, locallyConnectedSpace_iff_connected_subsets]
  exact local_transfer IsPreconnected IsPreconnected (fun _ ↦ pre_expand)
    (fun _ h ↦ h.image _ continuous_proj.continuousOn) (fun _ ↦ isPreconnected_singleton)

private theorem path_basis {Y : Type*} [TopologicalSpace Y] :
    LocallyPathConnectedSpace Y ↔
    (∀ y : Y, ∀ U ∈ 𝓝 y, ∃ V ∈ 𝓝 y, IsPathConnected V ∧ V ⊆ U) := by
  constructor
  · intro h y U hu
    obtain ⟨V, ⟨hv, hp⟩, hs⟩ := (h.path_connected_basis y).mem_iff.mp hu
    exact ⟨V, hv, hp, hs⟩
  intro h
  refine ⟨fun y ↦ ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩⟩
  · obtain ⟨V, hv, hp, hs⟩ := h y U hu
    exact ⟨V, ⟨hv, hp⟩, hs⟩
  rintro ⟨V, ⟨hv, _⟩, hs⟩
  exact mem_of_superset hv hs

/-- Local path connectedness is preserved and reflected by the private extension. -/
theorem locallyPathConnected_iff : LocallyPathConnectedSpace (PrivateExtension X) ↔
    LocallyPathConnectedSpace X := by
  rw [path_basis, path_basis]
  exact local_transfer IsPathConnected IsPathConnected (fun _ ↦ path_expand)
    (fun _ h ↦ h.image continuous_proj) (fun _ ↦ isPathConnected_singleton _)

end TopologyByExample.PrivateExtension
