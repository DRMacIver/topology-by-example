/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Spaces.FranklinRajagopalan

/-!
# A good space with an uncountable closure of a countable set

Following Deklan Webster's argument for TBE-OP-2127 in `Resolved/FranklinGoodSpace.lean`, take
the Franklin–Rajagopalan space with tower number ℵ₁. Its tower has countable initial segments.
The natural numbers are dense, and countable compactness together with noncompactness rules out a
countable closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TowerClosures

open FranklinRajagopalan SetTheoreticFlagship

/-- The positive consistency direction of TBE-OP-0977. -/
public theorem good_not_splendid (h : TopologyByExample.towerNumber = ℵ₁) :
    GoodNotSplendidSpaceZfc := by
  refine ⟨FranklinRajagopalan, inferInstance, inferInstance, inferInstance, inferInstance,
    ?_, range nat, countable_range nat, ?_⟩
  · have hsmall (i : Index) : (downSet i).Countable := by
      have hi : (Iic i).Countable := by
        rw [← Iio_union_right]
        exact (countable_Iio_of_towerNumber_eq h i).union (countable_singleton i)
      refine ((countable_range nat).union (hi.image index)).mono ?_
      rintro (n | j) hj
      · exact Or.inl (mem_range_self n)
      exact Or.inr ⟨j, index_mem_downSet.mp hj, rfl⟩
    rintro (n | j)
    · exact ⟨{nat n}, isOpen_singleton_nat n, rfl, countable_singleton _⟩
    exact ⟨downSet j, isOpen_downSet j, index_mem_downSet_self j, hsmall j⟩
  rw [dense_range_nat.closure_eq]
  intro hc
  exact not_compactSpace ⟨hc.isLindelof.isCompact CountablyCompactSpace.isCountablyCompact_univ⟩

end TopologyByExample.OpenProblems.Resolved.TowerClosures
