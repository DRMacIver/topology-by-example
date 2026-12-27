/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Hyperplane.Support
public import TopologyByExample.Theorems.Banach.Hyperplane.Moving
public import TopologyByExample.Theorems.Banach.Hyperplane.BlockExistence
public import TopologyByExample.Theorems.Banach.Hyperplane.BlockCardinality
public import TopologyByExample.Theorems.Banach.Hyperplane.BlockParacompact

/-!
# A hyperplane field with no nowhere-zero section

A compact family of equations allowing zero can be transferred to a
family of proper hyperplanes on a paracompact Hausdorff space. In the
application to c₀ indexed by the reals, CH supplies the combinatorial
assignment used to prove paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Hyperplane

open BanachCK
open scoped ZeroAtInfty

universe u v w z

open Cardinal

variable {I K : Type*} [TopologicalSpace I] [DiscreteTopology I]
  [TopologicalSpace K] {A : Assignment I} (d : Obstruction K)

/-- An obstruction in countably many coordinates can be transferred to
proper hyperplanes on the enlarged domain. -/
theorem obstruction_to_hyperplanes [SeparableSpace K] [T2Space K] [Infinite I]
    (e : Domain A d.bounds ↪ I) :
    ∃ L : Domain A d.bounds → StrongDual ℝ C₀(I, ℝ),
      (∀ x, ‖L x‖ = 1) ∧ LowerHemicontinuous (fun x ↦ {v | L x v = 0}) ∧
      ∀ f : Domain A d.bounds → C₀(I, ℝ),
        Continuous f → (∀ x, L x (f x) = 0) → ∃ x, f x = 0 := by
  refine ⟨moving d e, norm_moving d e, lowerHemicontinuous_moving d e, fun f hf h ↦ ?_⟩
  exact exists_zero_of_base d hf fun x ↦ eq_zero_of_moving_eq_zero d e _ _ (h x)

/-- A paracompact Hausdorff counterexample with real c₀ target, assuming
an assignment of disjoint sequences to labels. -/
theorem counterexample_of_assignment (a : Assignment Label) :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (_ : ParacompactSpace X)
      (L : X → StrongDual ℝ C₀(Label, ℝ)),
      (∀ x, ‖L x‖ = 1) ∧ LowerHemicontinuous (fun x ↦ {v | L x v = 0}) ∧
      ∀ f : X → C₀(Label, ℝ), Continuous f → (∀ x, L x (f x) = 0) → ∃ x, f x = 0 := by
  obtain ⟨d⟩ := exists_obstruction
  have := secondCountable_tests
  obtain ⟨e⟩ := exists_point_labelling (A := a) (w := d.bounds)
  exact ⟨Domain a d.bounds, inferInstance, inferInstance, Domain.paracompactSpace,
    obstruction_to_hyperplanes d e⟩

/-- Under CH a lower hemicontinuous field of closed codimension-one
subspaces of a real Banach space need not have a nowhere-zero selection. -/
theorem counterexample_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (_ : ParacompactSpace X)
      (L : X → StrongDual ℝ C₀(Label, ℝ)),
      (∀ x, ‖L x‖ = 1) ∧ LowerHemicontinuous (fun x ↦ {v | L x v = 0}) ∧
      ∀ f : X → C₀(Label, ℝ), Continuous f → (∀ x, L x (f x) = 0) → ∃ x, f x = 0 := by
  obtain ⟨a⟩ := assignment_of_ch h
  exact counterexample_of_assignment a

end TopologyByExample.Banach.Hyperplane
