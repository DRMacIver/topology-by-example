/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Cover
public import TopologyByExample.Spaces.ReflectedPower.Complex
public import TopologyByExample.Spaces.ReflectedPower.Characteristic
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.LeafBundle024

/-!
# Local charts and the fundamental group of the reflected-base bundle

The universal covering gives seventy-two-dimensional charts.
The infinite perfect group of covering transformations gives
vanishing first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Reflected

open LocalModels Topology

theorem charts : Charts Space (Fin 72 → ℝ) := by
  constructor
  intro x
  obtain ⟨y, rfl⟩ := covering.surjective x
  obtain ⟨d, hd, he⟩ := covering.isCoveringMap.isLocalHomeomorph y
  apply At.change (M := PermutedPower.Universal) _ PermutedPower.coordinates
  rw [he]
  exact ⟨d.symm, d.map_source hd⟩

theorem manifold : Manifold false Space := by
  have := t2
  have : SecondCountableTopology Space := covering.isOpenQuotientMap.secondCountableTopology
  exact LocalModels.manifold ⟨72, charts.out⟩

theorem homogeneous : HomogeneousSpace Space := by
  have := t2
  have := connected
  exact LocalModels.homogeneous (dimension manifold)

theorem group_infinite : Infinite TotalGroup := by
  have := Letters.gamma_infinite
  exact Infinite.of_surjective (fun g : TotalGroup ↦ g.left 2)
    (fun z ↦ ⟨SemidirectProduct.inl (fun _ ↦ z), rfl⟩)

theorem deckGroup : Infinite TotalGroup ∧ Group.IsPerfect TotalGroup ∧
    ∀ x : Space, Nonempty (TotalGroup ≃* FundamentalGroup Space x) :=
  ⟨group_infinite, perfect_total, fun x ↦ ⟨fundamentalGroup x⟩⟩

theorem infinite : ¬FiniteFundamentalGroupSpace Space := by
  intro h
  obtain ⟨x⟩ := nonempty
  have := h.out x
  have := group_infinite
  have : Finite TotalGroup := Finite.of_injective _ (fundamentalGroup x).injective
  exact not_finite TotalGroup

theorem trivial_first : TrivialFirstHomologySpace Space := by
  obtain ⟨x⟩ := nonempty
  have := pathConnected
  exact Dual.first_homology x (fundamentalGroup x)

assert_standard_axioms manifold
assert_standard_axioms homogeneous
assert_standard_axioms deckGroup
assert_standard_axioms infinite
assert_standard_axioms trivial_first

end TopologyByExample.TriangleGroups.Reflected
