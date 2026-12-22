/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnchorOrbits
public import TopologyByExample.Theorems.PatchAlpha
public import TopologyByExample.Theorems.PatchCount
public import TopologyByExample.Theorems.PatchDense
public import TopologyByExample.Theorems.PatchSimple
public import TopologyByExample.Theorems.PatchStrong
import all TopologyByExample.Spaces.ThreePointPairs
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Additional properties of extensions of the configuration space

The diagonal selection and cardinal bounds hold for all three extensions.
Both extensions using countable subsets have infinitely many orbits and
only constant continuous real functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Topology TopologicalSpace

namespace TopologyByExample

namespace HilbertPairs

private def examplePair (n : ℕ) : Total :=
  ⟨(0, fun m ↦ if n = m then 1 else 0), by
    intro he
    simpa using congrFun he n⟩

private theorem example_injective : Function.Injective examplePair := by
  intro m n he
  by_contra h
  have ht := congrFun (congrArg (fun p : Total ↦ p.val.2) he) n
  simp [examplePair, h] at ht

theorem infiniteTotal : Infinite Total := Infinite.of_injective _ example_injective

theorem infinite : Infinite Space := by
  apply Infinite.of_injective (project ∘ examplePair)
  intro m n he
  rcases project_eq_iff.mp he with h | h
  · exact example_injective h
  · have ht := congrFun (congrArg (fun p : Total ↦ p.val.2) h) m
    simp [examplePair, opposite] at ht

end HilbertPairs

attribute [local instance] HilbertPairs.hausdorff HilbertPairs.locallyCompact
  HilbertPairs.secondCountable HilbertPairs.infinite HilbertPairs.infiniteTotal
  HilbertPairs.pathConnected

namespace AnchoredPairs

theorem cardinality : #Space ≤ 𝔠 := Anchor.cardinality anchor HilbertPairs.cardinality

theorem alphaOne : Alpha.Space .one Space := Anchor.alphaOne anchor

theorem stronglyConnected : StronglyConnectedSpace Space := Anchor.stronglyConnected anchor

theorem not_finitelyManyOrbits : ¬FinitelyManyOrbitsSpace Space :=
  Anchor.infinite_orbits anchor (i := id) IsOpenEmbedding.id

end AnchoredPairs

namespace PairCone

theorem cardinality : #Space ≤ 𝔠 :=
  PatchCone.cardinality forget (Anchor.cardinality _ HilbertPairs.cardinality)
    (Anchor.cardinality _ HilbertPairs.total_cardinality)

theorem alphaOne : Alpha.Space .one Space := by
  have : SecondCountableTopology HilbertPairs.Total :=
    secondCountableTopology_induced HilbertPairs.Total
      (HilbertPairs.Cube × HilbertPairs.Cube) Subtype.val
  exact PatchCone.alphaOne forget

theorem stronglyConnected : StronglyConnectedSpace Space :=
  PatchCone.stronglyConnected_of_surjective forget forget_surjective

theorem not_finitelyManyOrbits : ¬FinitelyManyOrbitsSpace Space :=
  Anchor.infinite_orbits point (PatchCone.bridge_embedding forget)

theorem weakLocalSimple : LocalHomotopy.WeakLocalSimple Space := by
  apply PatchCone.weakLocalSimple
  apply Anchor.weakLocalSimple
  intro D hc hn
  obtain ⟨f, ha, hs⟩ := HilbertPairs.exists_affine D hc
  exact HilbertPairs.chart_of_affine D hn f ha hs

end PairCone

namespace ThreePointPairs

theorem cardinality : #Space ≤ 𝔠 := ThreeTips.cardinality height HilbertPairs.cardinality

theorem alphaOne : Alpha.Space .one Space :=
  ThreeTips.alphaOne height HilbertPairs.exists_height.choose_spec.1

end ThreePointPairs

end TopologyByExample
