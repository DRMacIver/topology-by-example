/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishTreesClosed
public import TopologyByExample.Theorems.PolishTreesPatches
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Closed path connected networks

In a second countable regular Hausdorff contractible space with countable
dispersion, the path components of closures of basic open sets that meet
those open sets form a countable network of closed path connected sets.
For a Baire domain one can discard the boundaries of their inverse images.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X] [ContractibleSpace X] [HasCountableDispersionSet X]

section Network

variable [T3Space X] [SecondCountableTopology X]

/-- The path components of closures of basic open sets which meet the basic open
sets give a countable network of closed path connected sets. -/
public theorem exists_closed_path_network (X : Type*) [TopologicalSpace X]
    [T3Space X] [SecondCountableTopology X] [ContractibleSpace X] [HasCountableDispersionSet X] :
    ∃ N : Set (Set X), N.Countable ∧ (∀ C ∈ N, IsClosed C ∧ IsPathConnected C) ∧
      ∀ (x : X) (U : Set X), U ∈ 𝓝 x → ∃ C ∈ N, x ∈ C ∧ C ⊆ U := by
  let N := ⋃ V ∈ countableBasis X, pathComponentIn (closure V) '' V
  refine ⟨N, (countable_countableBasis X).biUnion fun V hV ↦ ?_, ?_, ?_⟩
  · cases subsingleton_or_nontrivial X
    · exact (Set.Countable.of_subsingleton V).image _
    · exact (countable_pathComponentIn_interior (closure V)).mono
        (image_mono (interior_maximal subset_closure (isOpen_of_mem_countableBasis hV)))
  · intro C hC
    obtain ⟨V, hV⟩ := mem_iUnion.mp hC
    obtain ⟨_, x, hx, rfl⟩ := mem_iUnion.mp hV
    exact ⟨NoSimpleClosedCurve.isClosed_pathComponentIn noSimpleClosedCurve_of_contractible_cds
      isClosed_closure x, isPathConnected_pathComponentIn (subset_closure hx)⟩
  · intro x U hx
    obtain ⟨V, hV, hxV, hs⟩ := (isBasis_countableBasis X).exists_closure_subset hx
    exact ⟨_, mem_biUnion hV (mem_image_of_mem _ hxV), mem_pathComponentIn_self
      (subset_closure hxV), pathComponentIn_subset.trans hs⟩

/-- On a dense Gδ in a Baire domain every neighbourhood of the image point contains
a closed path connected set whose inverse image is a neighbourhood. -/
public theorem exists_dense_isGδ_path_preimages {Y : Type*} [TopologicalSpace Y] [BaireSpace Y]
    {f : Y → X} (hf : Continuous f) :
    ∃ G : Set Y, Dense G ∧ IsGδ G ∧ ∀ y ∈ G, ∀ U ∈ 𝓝 (f y),
      ∃ C : Set X, IsClosed C ∧ IsPathConnected C ∧ f ⁻¹' C ∈ 𝓝 y ∧ C ⊆ U := by
  obtain ⟨N, hN, hc, hn⟩ := exists_closed_path_network X
  have : Countable N := hN.to_subtype
  let V (C : N) := (frontier (f ⁻¹' C.val))ᶜ
  have ho (C : N) : IsOpen (V C) := isClosed_frontier.isOpen_compl
  have hd (C : N) : Dense (V C) :=
    interior_eq_empty_iff_dense_compl.mp (interior_frontier ((hc _ C.property).1.preimage hf))
  refine ⟨_, dense_iInter_of_isOpen ho hd, IsGδ.iInter_of_isOpen ho, ?_⟩
  intro y hy U hu
  obtain ⟨C, hC, hyC, hs⟩ := hn (f y) U hu
  have hy' : y ∈ f ⁻¹' C \ frontier (f ⁻¹' C) := ⟨hyC, mem_iInter.mp hy ⟨C, hC⟩⟩
  rw [self_sdiff_frontier, mem_interior_iff_mem_nhds] at hy'
  exact ⟨C, (hc C hC).1, (hc C hC).2, hy', hs⟩

end Network

/-- At a dense Gδ of points in a contractible Polish space with a countable
dispersion set there are arbitrarily small closed path connected neighbourhoods. -/
public theorem exists_dense_isGδ_path_nhds (X : Type*) [TopologicalSpace X]
    [IsCompletelyMetrizableSpace X] [SeparableSpace X] [ContractibleSpace X]
    [HasCountableDispersionSet X] :
    ∃ G : Set X, Dense G ∧ IsGδ G ∧ ∀ x ∈ G, ∀ U ∈ 𝓝 x,
      ∃ C ∈ 𝓝 x, IsClosed C ∧ IsPathConnected C ∧ C ⊆ U := by
  let := upgradeIsCompletelyMetrizable X
  obtain ⟨G, hd, hg, hp⟩ := exists_dense_isGδ_path_preimages (continuous_id (X := X))
  refine ⟨G, hd, hg, fun x hx U hu ↦ ?_⟩
  obtain ⟨C, hc, hpc, hm, hs⟩ := hp x hx U hu
  exact ⟨C, hm, hc, hpc, hs⟩

end TopologyByExample.DendriteTheory
