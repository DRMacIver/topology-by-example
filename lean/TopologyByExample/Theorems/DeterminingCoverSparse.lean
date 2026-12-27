/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeterminingCoverBasic
public import Mathlib.Topology.Metrizable.Urysohn
import TopologyByExample.Theorems.SmallClasses

/-!
# Countable determining covers by metric subspaces

If S is a countable set containing all nonisolated points, take S and
its complement, and add each member of S individually to the complement.
In a regular first-countable T₁ space all the pieces are metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeterminingCover

universe u

variable {X : Type u}

/-- Add one point at a time to the chosen isolated points. -/
def pieces (S : Set X) : Set (Set X) :=
  insert S (insert Sᶜ ((fun x ↦ insert x Sᶜ) '' S))

theorem pieces_countable {S : Set X} (hs : S.Countable) : (pieces S).Countable :=
  ((hs.image _).insert _).insert _

theorem pieces_cover (S : Set X) : ⋃₀ pieces S = univ := by
  apply eq_univ_of_forall
  intro x
  by_cases h : x ∈ S
  · exact mem_sUnion.mpr ⟨S, Or.inl rfl, h⟩
  exact mem_sUnion.mpr ⟨Sᶜ, Or.inr (Or.inl rfl), h⟩

variable [TopologicalSpace X]

theorem pieces_determine {S : Set X} (hi : ∀ x ∉ S, IsOpen ({x} : Set X)) (U : Set X) :
    IsOpen U ↔ ∀ P ∈ pieces S, IsOpen ((Subtype.val : P → X) ⁻¹' U) := by
  refine ⟨fun h _ _ ↦ h.preimage continuous_subtypeVal, ?_⟩
  intro h
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  by_cases hs : x ∈ S
  · have hm (P : Set X) (hp : P ∈ pieces S) (hy : x ∈ P) : U ∈ 𝓝[P] x := by
      rw [← map_nhds_subtypeVal (⟨x, hy⟩ : P), mem_map]
      exact (h P hp).mem_nhds (show (⟨x, hy⟩ : P) ∈ Subtype.val ⁻¹' U from hx)
    have he : S ∪ insert x Sᶜ = univ :=
      eq_univ_of_forall fun y ↦ or_iff_not_imp_left.mpr fun hy ↦ Or.inr hy
    rw [← nhdsWithin_univ x, ← he, nhdsWithin_union]
    exact mem_sup.mpr ⟨hm S (Or.inl rfl) hs,
      hm _ (Or.inr (Or.inr ⟨x, hs, rfl⟩)) (mem_insert _ _)⟩
  exact mem_of_superset ((hi x hs).mem_nhds (mem_singleton _)) (singleton_subset_iff.mpr hx)

theorem punctured_metric [T1Space X] [FirstCountableTopology X]
    (p : X) (h : ∀ x, x ≠ p → IsOpen ({x} : Set X)) : MetrizableSpace X := by
  classical
  by_cases hp : IsOpen ({p} : Set X)
  · have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun x ↦
      if he : x = p then he.symm ▸ hp else h x he
    infer_instance
  have : AlmostDiscreteSpace X := ⟨p, hp, h⟩
  have := isCompletelyMetrizableSpace_of_almostDiscreteSpace (X := X)
  infer_instance

end TopologyByExample.DeterminingCover
