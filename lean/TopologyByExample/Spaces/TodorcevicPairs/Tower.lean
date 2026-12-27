/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.TowerSize
public import TopologyByExample.Spaces.TodorcevicPairs.TowerChain
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.SmallPropertySets

/-!
# A nonseparable compact Hausdorff ccc space of size continuum

The closed subspace of the Cantor cube on a tower is nonseparable and satisfies the
countable chain condition. Hence it is not scattered, giving the matching cardinality
lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.TodorcevicPairs.Tower

/-- The compactum is not scattered, since its isolated points cannot form a countable
dense subset. -/
theorem not_scattered : ¬ ScatteredSpace Space :=
  fun _ ↦ not_separable (CompactHausdorff.scattered_ccc_separable ccc)

/-- The tower compactum has exactly continuum many points. -/
theorem cardinality : #Space = 𝔠 :=
  cardinality_le.antisymm (le_of_not_gt
    (SmallPropertySets.not_card_lt_continuum_of_compact_t2_not_scattered not_scattered))

/-- Todorčević's compact example in ZFC. -/
theorem exists_space :
    ∃ (X : Type) (_ : TopologicalSpace X), #X = 𝔠 ∧ CompactSpace X ∧ T2Space X ∧
      ZeroDimensionalSpace X ∧ ¬ SeparableSpace X ∧
      ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id →
        S.Countable :=
  ⟨Space, inferInstance, cardinality, inferInstance, inferInstance, inferInstance,
    not_separable, ccc⟩

end TopologyByExample.TodorcevicPairs.Tower
