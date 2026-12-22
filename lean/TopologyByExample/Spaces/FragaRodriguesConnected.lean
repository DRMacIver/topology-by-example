/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FragaRodriguesWallace
public import TopologyByExample.Theorems.CirclePowerSubspaces
import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Topology.Instances.AddCircle.Real

/-!
# Connectedness and separability of the Fraga–Rodrigues spaces

The characters inducing the topology of the Fraga–Rodrigues group take linearly independent values
at the least basis vector. So the multiples of this vector are dense in the whole power of the
circle. The group and its nonnegative cone contain the natural multiples, and both are countably
compact. Hence they are separable, connected and locally connected.

## Main results

* `TopologyByExample.Spaces.FragaRodriguesWallace.group_separableSpace`,
  `TopologyByExample.Spaces.FragaRodriguesWallace.group_preconnectedSpace`,
  `TopologyByExample.Spaces.FragaRodriguesWallace.group_locallyConnectedSpace`
* `TopologyByExample.Spaces.FragaRodriguesWallace.wallace_separableSpace`,
  `TopologyByExample.Spaces.FragaRodriguesWallace.wallace_preconnectedSpace`,
  `TopologyByExample.Spaces.FragaRodriguesWallace.wallace_locallyConnectedSpace`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.FragaRodriguesWallace

open TopologyByExample.Wallace TopologyByExample.Wallace.TriangularPreprocess

private theorem locallyConnectedSpace_circle : LocallyConnectedSpace UnitAddCircle :=
  have : LocallyPathConnectedSpace UnitAddCircle :=
    inferInstanceAs (LocallyPathConnectedSpace (Quotient _))
  inferInstance

/-- Evaluation of the elements of the group at the characters. -/
private noncomputable def groupEval :
    FragaRodriguesGroup → {x : ContinuumFreeGroup // x ≠ 0} → UnitAddCircle :=
  continuumCyclicPackage.evaluation

private theorem isInducing_groupEval : IsInducing groupEval := ⟨rfl⟩

private theorem isInducing_wallaceEval : IsInducing (groupEval ∘ wallaceToGroup) :=
  isInducing_groupEval.comp ⟨rfl⟩

/-- The least basis vector as an element of the nonnegative cone. -/
private noncomputable def base : positiveCone ContinuumIndex :=
  ⟨_, single_one_mem_positiveCone ContinuumIndex baseIndex⟩

/-- The natural multiples of the least basis vector. -/
private noncomputable def multiple (n : ℕ) : FragaRodriguesWallaceSemigroup :=
  (n • base : positiveCone ContinuumIndex)

private theorem eval_multiple (n : ℕ) : groupEval (wallaceToGroup (multiple n)) =
    n • fun x ↦ continuumCyclicPackage.character x (Finsupp.single baseIndex 1) := by
  funext x
  exact map_nsmul (continuumCyclicPackage.character x) n (Finsupp.single baseIndex 1)

private theorem dense_wallace : Dense ((groupEval ∘ wallaceToGroup) '' range multiple) := by
  rw [← range_comp]
  convert PowerSubspace.dense_nsmul continuumCyclicPackage_independent using 2
  exact funext eval_multiple

private theorem dense_group : Dense (groupEval '' range (wallaceToGroup ∘ multiple)) := by
  rw [range_comp, ← image_comp]
  exact dense_wallace

/-- The Fraga–Rodrigues group is separable. -/
theorem group_separableSpace : SeparableSpace FragaRodriguesGroup :=
  PowerSubspace.separableSpace isInducing_groupEval (countable_range _) dense_group

/-- The Fraga–Rodrigues group is connected. -/
theorem group_preconnectedSpace : PreconnectedSpace FragaRodriguesGroup :=
  have := group_countablyCompactSpace
  PowerSubspace.preconnectedSpace isInducing_groupEval (countable_range _) dense_group

/-- The Fraga–Rodrigues group is locally connected. -/
theorem group_locallyConnectedSpace : LocallyConnectedSpace FragaRodriguesGroup :=
  have := group_countablyCompactSpace
  have := locallyConnectedSpace_circle
  PowerSubspace.locallyConnectedSpace isInducing_groupEval (countable_range _) dense_group

/-- The Fraga–Rodrigues Wallace semigroup is separable. -/
theorem wallace_separableSpace : SeparableSpace FragaRodriguesWallaceSemigroup :=
  PowerSubspace.separableSpace isInducing_wallaceEval (countable_range _) dense_wallace

/-- The Fraga–Rodrigues Wallace semigroup is connected. -/
theorem wallace_preconnectedSpace : PreconnectedSpace FragaRodriguesWallaceSemigroup :=
  have := wallace_countablyCompactSpace
  PowerSubspace.preconnectedSpace isInducing_wallaceEval (countable_range _) dense_wallace

/-- The Fraga–Rodrigues Wallace semigroup is locally connected. -/
theorem wallace_locallyConnectedSpace : LocallyConnectedSpace FragaRodriguesWallaceSemigroup :=
  have := wallace_countablyCompactSpace
  have := locallyConnectedSpace_circle
  PowerSubspace.locallyConnectedSpace isInducing_wallaceEval (countable_range _) dense_wallace

end TopologyByExample.Spaces.FragaRodriguesWallace
