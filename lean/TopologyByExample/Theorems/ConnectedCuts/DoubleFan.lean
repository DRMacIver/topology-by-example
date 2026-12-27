/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Hausdorff
public import TopologyByExample.Theorems.ConnectedCuts.Columns
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# A connected Hausdorff quotient with closed discrete matching

Countably many two-point identifications in a zero-dimensional Polish
space give a nontrivial connected Hausdorff quotient. Every continuous
real function on the quotient is constant. The matching splits into two
subfamilies, either one sufficient to force continuous binary labels
to be constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace

namespace Fan

theorem exceptional_infinite : {y | (project ⁻¹' {y}).Nontrivial}.Infinite := by
  let p : ℕ → Space := fun n ↦ project (old n (false, 0))
  have hi : Injective p := by
    intro n m he
    have h : old m (false, 0) ∈ project ⁻¹' {project (old n (false, 0))} := he.symm
    rw [preimage_pair (old_mem_pair n (false, 0))] at h
    exact (pair_unique h (old_mem_pair _ _)).1
  refine (Set.infinite_range_of_injective hi).mono ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨old n (false, 0), rfl, young n (false, 0), (project_pair _ _).symm,
    old_ne_young _ _ _ _⟩

theorem matching_closed : IsClosed {p : Source × Source | project p.1 = project p.2} :=
  isClosed_eq (quotient_map.continuous.comp continuous_fst)
    (quotient_map.continuous.comp continuous_snd)

end Fan

open Fan

/-- Countable matching with a connected Hausdorff quotient, even though
the source is zero-dimensional Polish and the matching is closed discrete. -/
theorem exists_connected_quotient :
    ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (q : X → Y),
      PolishSpace X ∧ ZeroDimensionalSpace X ∧ IsQuotientMap q ∧
      Nontrivial Y ∧ ConnectedSpace Y ∧ T2Space Y ∧ ¬ MetrizableSpace Y ∧
      (∀ f : Y → ℝ, Continuous f → ∀ x y, f x = f y) ∧
      (∀ y, (q ⁻¹' {y}).encard ≤ 2) ∧ {y | (q ⁻¹' {y}).Nontrivial}.Countable ∧
      {y | (q ⁻¹' {y}).Nontrivial}.Infinite ∧
      IsClosed {p : X × X | p.1 ≠ p.2 ∧ q p.1 = q p.2} ∧
      IsDiscrete {p : X × X | p.1 ≠ p.2 ∧ q p.1 = q p.2} :=
  ⟨Source, Space, inferInstance, inferInstance, project, polish_source, zero_dimensional_source,
    quotient_map, inferInstance, inferInstance, inferInstance, not_metrizable,
    fun _ h ↦ continuous_constant h, preimage_encard, exceptional_countable, exceptional_infinite,
    diagram_closed_discrete⟩

end TopologyByExample.ConnectedCuts
