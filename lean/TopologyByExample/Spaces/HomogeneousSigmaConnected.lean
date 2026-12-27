/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaSupports
public import TopologyByExample.Spaces.HomogeneousSigmaLines
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.GridProperties

/-!
# Connectedness in homogeneous Σ-products

Two tuples always lie together in a countable sector. Paths and
connected subsets in the factor are therefore enough to connect
points of the Σ-product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {X A : Type*} [TopologicalSpace X] {b : A → X} [Nonempty A]

theorem connected_iff : PreconnectedSpace (sigmaSet b) ↔ PreconnectedSpace X := by
  obtain ⟨i⟩ := ‹Nonempty A›
  refine ⟨fun _ ↦ preconnectedSpace_of_surjective
    (surjective_project (b := b) i) (continuous_project i), fun h ↦ ?_⟩
  constructor
  apply isPreconnected_of_forall (base b)
  intro y _
  have hc : (support b y.val).Countable := y.property
  exact ⟨range (fill b hc), subset_univ _, ⟨_, fill_read hc (fun _ _ ↦ rfl)⟩,
    ⟨_, fill_read hc (fun _ hi ↦ not_not.mp hi)⟩, isPreconnected_range (continuous_fill b hc)⟩

theorem path_iff : PathPreconnectedSpace (sigmaSet b) ↔ PathPreconnectedSpace X := by
  obtain ⟨i⟩ := ‹Nonempty A›
  refine ⟨fun _ ↦ pathPreconnectedSpace_of_surjective
    (surjective_project (b := b) i) (continuous_project i), fun h ↦ ⟨fun x y ↦ ?_⟩⟩
  have : Nonempty X := ⟨b i⟩
  have := pathPreconnectedSpace_iff_pathConnectedSpace.mp h
  obtain ⟨C, hc, hs⟩ := countable_support ((countable_singleton y).insert x)
  have hx : x ∈ sector b C := hs (mem_insert x _)
  have hy : y ∈ sector b C := hs (mem_insert_of_mem _ (mem_singleton y))
  have ht := (PathConnectedSpace.joined (read C x) (read C y)).map (continuous_fill b hc)
  rwa [fill_read hc hx, fill_read hc hy] at ht

theorem pathless_iff : TotallyPathDisconnectedSpace (sigmaSet b) ↔
    TotallyPathDisconnectedSpace X := by
  obtain ⟨i⟩ := ‹Nonempty A›
  constructor
  · exact fun h ↦ ⟨fun _ _ he ↦ (embedding_line (base b) i).injective
      (h.eq_of_joined _ _ (he.map (continuous_line _ _)))⟩
  exact fun h ↦ ⟨fun _ _ he ↦ Subtype.ext <| funext fun j ↦
    h.eq_of_joined _ _ (he.map (continuous_project j))⟩

theorem locallyConnected_of (h : LocallyConnectedSpace (sigmaSet b)) :
    LocallyConnectedSpace X := by
  obtain ⟨i⟩ := ‹Nonempty A›
  exact (quotient_project (b := b) i).isCoinducing.locallyConnectedSpace

end TopologyByExample.HomogeneousSigma
