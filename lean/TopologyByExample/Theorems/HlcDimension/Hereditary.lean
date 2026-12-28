/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Hereditary local connectedness

We use the hereditary condition on all connected subspaces, including
an open component with one of its boundary points adjoined.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B U V : Set X} {x y : X}

/-- All connected subsets, without any closedness requirement, are locally connected. -/
def Hereditary (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ S : Set X, IsConnected S → LocallyConnectedSpace S

theorem Hereditary.subspace (h : Hereditary X) (S : Set X) : Hereditary S := by
  intro T ht
  have : ConnectedSpace T := isConnected_iff_connectedSpace.mp ht
  let f : T → X := (Subtype.val : S → X) ∘ Subtype.val
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have := h _ (isConnected_range hf.continuous)
  exact hf.toHomeomorph.isOpenEmbedding.locallyConnectedSpace

theorem Hereditary.locallyConnected (h : Hereditary X) [ConnectedSpace X] :
    LocallyConnectedSpace X := by
  have := h _ isConnected_univ
  exact (Homeomorph.Set.univ X).symm.isOpenEmbedding.locallyConnectedSpace

/-- Shrink relative neighborhoods in a connected subspace, keeping
the result in terms of open sets of the ambient space. -/
theorem Hereditary.shrink (h : Hereditary X) (ha : IsConnected A)
    (hx : x ∈ A) (hu : IsOpen U) (hxu : x ∈ U) :
    ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsConnected (A ∩ V) := by
  have := h A ha
  have hN : Subtype.val ⁻¹' U ∈ 𝓝 (⟨x, hx⟩ : A) :=
    (hu.preimage continuous_subtypeVal).mem_nhds hxu
  obtain ⟨W, hwu, hw, hxw, hc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp this _ _ hN
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hw
  refine ⟨V ∩ U, hv.inter hu, ⟨hxw, hxu⟩, inter_subset_right, ?_⟩
  have he : A ∩ (V ∩ U) = (Subtype.val : A → X) '' (Subtype.val ⁻¹' V) := by
    ext z
    exact ⟨fun hz ↦ ⟨⟨z, hz.1⟩, hz.2.1, rfl⟩, by
      rintro ⟨t, ht, rfl⟩
      exact ⟨t.property, ht, hwu ht⟩⟩
  rw [he]
  exact hc.image _ continuous_subtypeVal.continuousOn

theorem connected_insert (ha : IsConnected A) (hx : x ∈ closure A) :
    IsConnected (insert x A) :=
  ha.subset_closure (subset_insert _ _) (insert_subset hx subset_closure)

/-- Components are relatively closed. -/
theorem mem_component_of_closure (hx : x ∈ closure (connectedComponentIn U y))
    (hxu : x ∈ U) : x ∈ connectedComponentIn U y := by
  by_cases hy : y ∈ U
  · have h := connected_insert (isConnected_connectedComponentIn_iff.mpr hy) hx
    exact h.2.subset_connectedComponentIn
      (mem_insert_of_mem _ (mem_connectedComponentIn hy))
      (insert_subset hxu (connectedComponentIn_subset _ _)) (mem_insert _ _)
  · simp [connectedComponentIn_eq_empty hy] at hx

/-- The component of a point in the complement of a closed obstacle
reaches that obstacle in closure as long as the original domain is connected. -/
theorem component_touches [LocallyConnectedSpace X] (hu : IsOpen U)
    (hc : IsConnected U) (ha : IsClosed A) (hne : (U ∩ A).Nonempty)
    (hx : x ∈ U \ A) :
    ∃ z ∈ U ∩ A, z ∈ closure (connectedComponentIn (U \ A) x) := by
  by_contra hn
  let C := connectedComponentIn (U \ A) x
  have hs : closure C ∩ U ⊆ C := by
    intro z hz
    exact mem_component_of_closure hz.1 ⟨hz.2, fun e ↦ hn ⟨z, ⟨hz.2, e⟩, hz.1⟩⟩
  have h := hc.2.subset_of_closure_inter_subset (hu.sdiff ha).connectedComponentIn
    ⟨x, hx.1, mem_connectedComponentIn hx⟩ hs
  obtain ⟨z, hz, hza⟩ := hne
  exact (connectedComponentIn_subset _ _ (h hz)).2 hza

end TopologyByExample.HlcDimension
