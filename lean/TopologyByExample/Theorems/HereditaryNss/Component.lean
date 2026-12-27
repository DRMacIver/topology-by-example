/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.GroupTheory.Subgroup.Centralizer

/-!
# Identity components as subgroups of the ambient group

Keeping the component in the same ambient group makes inclusions between
components and generation by a connected family explicit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The identity component of a subgroup, considered inside the ambient group. -/
def component (K : Subgroup G) : Subgroup G :=
  (Subgroup.connectedComponentOfOne K).map K.subtype

/-- The component lies in the subgroup. -/
theorem component_le (K : Subgroup G) : component K ≤ K := by
  rintro _ ⟨x, _, rfl⟩
  exact x.property

/-- The identity component is connected. -/
theorem component_connected (K : Subgroup G) : IsConnected (component K : Set G) := by
  exact isConnected_connectedComponent.image _ continuous_subtypeVal.continuousOn

/-- The component of a closed subgroup is closed. -/
theorem component_closed {K : Subgroup G} (h : IsClosed (K : Set G)) :
    IsClosed (component K : Set G) :=
  h.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_connectedComponent

/-- Any connected set in a subgroup through the identity lies in its component. -/
theorem subset_component {K : Subgroup G} {S : Set G} (h : S ⊆ K) (h₁ : 1 ∈ S)
    (hc : IsPreconnected S) : S ⊆ component K := by
  have he : K.subtype '' (K.subtype ⁻¹' S) = S :=
    image_preimage_eq_of_subset (fun x hx ↦ ⟨⟨x, h hx⟩, rfl⟩)
  have hp : IsPreconnected (K.subtype ⁻¹' S) :=
    IsInducing.subtypeVal.isPreconnected_image.mp (he.symm ▸ hc)
  have hm := hp.subset_connectedComponent (show (1 : K) ∈ K.subtype ⁻¹' S from h₁)
  exact fun x hx ↦ ⟨⟨x, h hx⟩, hm (show (⟨x, h hx⟩ : K) ∈ K.subtype ⁻¹' S from hx), rfl⟩

/-- Inclusion of subgroups preserves inclusion of identity components. -/
theorem component_mono : Monotone (component (G := G)) := by
  intro H K h
  exact subset_component (show (component H : Set G) ⊆ K from (component_le H).trans h)
    (component H).one_mem (component_connected H).isPreconnected

/-- A commuting connected set through the identity lies in a closed connected
abelian subgroup. -/
theorem closed_abelian_hull [T2Space G] {S : Set G} (h₁ : 1 ∈ S) (hc : IsPreconnected S)
    (hm : S.Pairwise Commute) :
    ∃ A : Subgroup G, IsClosed (A : Set G) ∧ ConnectedSpace A ∧ IsMulCommutative A ∧ S ⊆ A := by
  let A := (Subgroup.closure S).topologicalClosure
  have : IsMulCommutative (Subgroup.closure S) := Subgroup.isMulCommutative_closure hm
  have ha : IsClosed (A : Set G) := Subgroup.isClosed_topologicalClosure _
  have hs : S ⊆ A := Subset.trans Subgroup.subset_closure (Subgroup.le_topologicalClosure _)
  refine ⟨A, ha, ?_, inferInstance, hs⟩
  have he : A = component A := le_antisymm
    (Subgroup.topologicalClosure_minimal _
      ((Subgroup.closure_le _).mpr (subset_component hs h₁ hc)) (component_closed ha))
    (component_le A)
  exact he.symm ▸ isConnected_iff_connectedSpace.mp (component_connected A)

end TopologyByExample.HereditaryNss
