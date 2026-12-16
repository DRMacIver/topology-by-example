/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Adjoining a discrete subspace and countable dimension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable dimension survives adjoining a discrete subspace. -/
theorem countableDimensional_iff_of_discrete_remainder {f : X → Y} (hf : IsEmbedding f)
    {S : Set Y} (hd : IsDiscrete S) (h : ∀ y, y ∈ S ∨ y ∈ range f) :
    CountableDimensionalSpace Y ↔ CountableDimensionalSpace X := by
  refine ⟨fun _ ↦ PolishSpaces.countableDimensionalSpace_of_isEmbedding hf, fun hc ↦ ?_⟩
  obtain ⟨Z, hz, ho⟩ := hc.out
  let A : ℕ → Set Y
    | 0 => S
    | i + 1 => f '' Z i
  refine ⟨A, eq_univ_of_forall fun y ↦ mem_iUnion.mpr ?_, fun i ↦ ?_⟩
  · rcases h y with hy | ⟨x, rfl⟩
    · exact ⟨0, hy⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hz.symm ▸ mem_univ x : x ∈ ⋃ i, Z i)
    exact ⟨i + 1, x, hi, rfl⟩
  · cases i with
    | zero =>
      have : DiscreteTopology S := isDiscrete_iff_discreteTopology.mp hd
      exact inferInstanceAs (ZeroDimensionalSpace S)
    | succ i => exact (Homeomorph.zeroDimensionalSpace_iff (hf.homeomorphImage (Z i))).mp (ho i)

/-- Countable dimension survives adjoining any one point. -/
theorem countableDimensional_iff_of_extra_point {f : X → Y} (hf : IsEmbedding f)
    (p : Y) (h : ∀ y, y = p ∨ y ∈ range f) :
    CountableDimensionalSpace Y ↔ CountableDimensionalSpace X :=
  countableDimensional_iff_of_discrete_remainder hf (S := {p})
    (isDiscrete_iff_discreteTopology.mpr inferInstance) h

/-- Countable dimension passes both ways for the open extension. -/
theorem OpenExtension.countableDimensional_iff :
    CountableDimensionalSpace (OpenExtension X) ↔ CountableDimensionalSpace X := by
  apply countableDimensional_iff_of_extra_point isEmbedding_some point
  intro y
  rw [range_some]
  exact em _

/-- Countable dimension passes both ways for the closed extension. -/
theorem ClosedExtension.countableDimensional_iff :
    CountableDimensionalSpace (ClosedExtension X) ↔ CountableDimensionalSpace X := by
  apply countableDimensional_iff_of_extra_point isEmbedding_some point
  intro y
  rw [range_some]
  exact em _

namespace AlexandroffDuplicate

/-- The discrete outer layer does not affect countable dimension. -/
theorem countableDimensional_iff :
    CountableDimensionalSpace (AlexandroffDuplicate X) ↔ CountableDimensionalSpace X := by
  refine countableDimensional_iff_of_discrete_remainder innerEmbedding
    (S := range outer) (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_) ?_
  · rintro _ ⟨x, rfl⟩
    exact ⟨_, isOpen_singleton_outer x,
      inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self x))⟩
  · exact induction (fun _ ↦ Or.inr (mem_range_self _)) (fun _ ↦ Or.inl (mem_range_self _))

end AlexandroffDuplicate

end TopologyByExample
