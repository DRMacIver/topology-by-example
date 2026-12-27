/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.StoneCuts
public import TopologyByExample.Theorems.ConnectedCuts.LiftCH
public import TopologyByExample.Theorems.ConnectedCuts.Matching
public import Mathlib.Topology.Metrizable.Basic

/-!
# A compact realization of the Boolean lift under CH

The endpoint compactification carries exactly the old cuts and still
has constant kernel. Its square cannot be Fréchet–Urysohn because the
pairs would then give an infinite closed discrete set in a compact
space. This construction does not give a Polish realization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Lift

open TopologicalSpace Cardinal

variable {B : Set Potential}

theorem Solution.matching (h : Solution B) : Matching (first B) (second B) := by
  have hi := injective_point (fun _ _ ↦ h.separates)
  refine ⟨fun _ _ he ↦ congrArg Prod.fst (hi he), fun _ _ he ↦ congrArg Prod.fst (hi he), ?_⟩
  rw [disjoint_left]
  rintro _ ⟨i, rfl⟩ ⟨j, hji⟩
  have he : true = false := congrArg Prod.snd (hi hji)
  contradiction

theorem Solution.realizes (h : Solution B) :
    (subgroup : Set Bits) ⊆ cutSet (first B) (second B) := by
  rw [stone_cuts h.toBinaryAlgebra]
  exact h.covers

theorem Solution.not_frechet_square (h : Solution B) :
    ¬ FrechetUrysohnSpace (Stone B × Stone B) := by
  intro hf
  have := stone_compact B
  obtain ⟨hc, hd⟩ := closed_discrete_pairs h.realizes
  have hi := h.matching.pair_injective.comp basisPoint_injective
  apply (Set.infinite_range_of_injective hi)
  exact (hc.isCompact.finite hd).subset (range_comp_subset_range _ _)

theorem Solution.not_metrizable (h : Solution B) : ¬ MetrizableSpace (Stone B) := by
  intro hm
  exact h.not_frechet_square inferInstance

/-- Under CH there is a compact zero-dimensional Hausdorff realization
with a countable dense matching. Its cuts contain all infinite-subspace
indicators but no nonzero finitely supported functions. -/
theorem exists_compact_lift (h : continuum.{0} = aleph 1) :
    ∃ (X : Type) (_ : TopologicalSpace X) (p q : Coordinate → X),
      CompactSpace X ∧ T2Space X ∧ ZeroDimensionalSpace X ∧
      Matching p q ∧ (range p ∪ range q).Countable ∧ Dense (range p ∪ range q) ∧
      ConstantKernel p q ∧ (subgroup : Set Bits) ⊆ cutSet p q ∧
      (∀ f ∈ cutSet p q, (support f).Finite → f = 0) ∧
      (∀ χ : Coordinate → Bool,
        ∃ f ∈ cutSet p q, f ≠ 0 ∧ ∃ b : Bool, ∀ i, f i ≠ 0 → χ i = b) ∧
      ¬ FrechetUrysohnSpace (X × X) ∧ ¬ MetrizableSpace X := by
  obtain ⟨B, hB⟩ := exists_solution h
  refine ⟨Stone B, inferInstance, first B, second B, stone_compact B, inferInstance,
    stone_zero_dimensional B, hB.matching, (countable_range _).union (countable_range _),
    ?_, stone_kernel hB.toGood, hB.realizes, ?_, ?_, hB.not_frechet_square, hB.not_metrizable⟩
  · rw [endpoint_range]
    exact dense_points B
  · rw [stone_cuts hB.toBinaryAlgebra]
    exact fun _ hf ↦ hB.no_finite_cut hf
  · rw [stone_cuts hB.toBinaryAlgebra]
    exact hB.unsplittable

end Lift

end TopologyByExample.ConnectedCuts.Boolean
