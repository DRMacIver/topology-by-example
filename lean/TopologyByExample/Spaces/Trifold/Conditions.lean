/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Complex
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.TriangleGroups.Dual.Homology
public import TopologyByExample.Theorems.TriangleGroups.Infinite
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.LeafBundle024
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Manifold charts and the first homology of the triple quotient

The universal covering gives six-dimensional charts. Its infinite
perfect group of covering transformations gives vanishing first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Trifold

open LocalModels Topology Signature Set

theorem charts : Charts Space (Fin 6 → ℝ) := by
  constructor
  intro x
  obtain ⟨y, rfl⟩ := covering.surjective x
  obtain ⟨d, hd, he⟩ := covering.isCoveringMap.isLocalHomeomorph y
  apply At.change (M := Cover) _ coordinates
  rw [he]
  exact ⟨d.symm, d.map_source hd⟩

theorem manifold : Manifold false Space := by
  have := t2
  have : SecondCountableTopology Space := covering.isOpenQuotientMap.secondCountableTopology
  exact LocalModels.manifold ⟨6, charts.out⟩

theorem homogeneous : HomogeneousSpace Space := by
  have := t2
  have := connected
  exact LocalModels.homogeneous (dimension manifold)

theorem group_infinite : Infinite Total := by
  have := second.infinite
  obtain ⟨S, hS, ht⟩ := blocks
  constructor
  intro h
  have hr : (univ : Set second.W).Finite := by
    refine ((finite_range lastWord).image2 (· * ·) (hS.image Prod.snd)).subset ?_
    intro w _
    obtain ⟨x, hx, g, he⟩ := ht (1, w)
    exact ⟨_, mem_range_self g, x.2, ⟨_, hx, rfl⟩, congrArg Prod.snd he⟩
  exact infinite_univ hr

theorem deckGroup : Infinite Total ∧ Group.IsPerfect Total ∧
    ∀ x : Space, Nonempty (Total ≃* FundamentalGroup Space x) :=
  ⟨group_infinite, perfect, fun x ↦ ⟨fundamentalGroup x⟩⟩

theorem infinite : ¬FiniteFundamentalGroupSpace Space := by
  intro h
  obtain ⟨x⟩ := nonempty
  have := h.out x
  have := group_infinite
  have : Finite Total := Finite.of_injective _ (fundamentalGroup x).injective
  exact not_finite Total

theorem trivial_first : TrivialFirstHomologySpace Space := by
  obtain ⟨x⟩ := nonempty
  have := pathConnected
  exact Dual.first_homology x (fundamentalGroup x)

assert_standard_axioms manifold
assert_standard_axioms homogeneous
assert_standard_axioms deckGroup
assert_standard_axioms infinite
assert_standard_axioms trivial_first

end TopologyByExample.TriangleGroups.Trifold
