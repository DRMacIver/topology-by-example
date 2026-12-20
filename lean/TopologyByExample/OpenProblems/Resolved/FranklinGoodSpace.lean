/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.Spaces.FranklinRajagopalan

/-!
# Countable closures in the Franklin–Rajagopalan space

For tower number ℵ₁ each initial segment of the tower is countable.
The resulting space is locally countable and first countable, but the
closure of its countable dense set is neither countable nor compact.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FranklinGoodSpace

open Opit2Ch18To37 FranklinRajagopalan

private theorem good (h : TopologyByExample.towerNumber = ℵ₁) :
    IsGoodSpace FranklinRajagopalan := by
  refine ⟨inferInstance, inferInstance, inferInstance, ?_⟩
  intro x
  cases x with
  | nat n => exact ⟨_, isOpen_singleton_nat n, rfl, countable_singleton _⟩
  | index i =>
    refine ⟨_, isOpen_downSet i, index_mem_downSet_self i, ?_⟩
    have hc := (countable_Iio_of_towerNumber_eq h i).insert i
    apply ((countable_range nat).union (hc.image index)).mono
    intro y hy
    cases y with
    | nat n => exact Or.inl (mem_range_self n)
    | index j =>
      refine Or.inr ⟨j, ?_, rfl⟩
      exact (index_mem_downSet.mp hy).eq_or_lt.imp_right id

/-- TBE-OP-2127 fails since this good space is not splendid. -/
theorem notSplendid (h : TopologyByExample.towerNumber = ℵ₁) :
    ¬ NyikosNonOmegaBoundedFcCcWithAllGoodSplendid := by
  intro hp
  have hc := (hp.2 _ (good h)).2 _ (countable_range nat)
  rw [dense_range_nat.closure_eq, countable_univ_iff] at hc
  apply FranklinRajagopalan.not_sigmaCompactSpace
  refine SigmaCompactSpace.of_countable (range (fun x : FranklinRajagopalan => ({x} : Set _)))
    (countable_range _) (forall_mem_range.mpr fun _ => isCompact_singleton) ?_
  exact eq_univ_of_forall fun x => mem_sUnion.mpr ⟨_, mem_range_self x, rfl⟩

/-- TBE-OP-2582 fails since this locally compact space is not ω-bounded. -/
theorem notBounded (h : TopologyByExample.towerNumber = ℵ₁) :
    ¬ NyikosNonOmegaBoundedFcCcWithAllLcFcCcOmegaBounded := by
  intro hp
  have hc := hp.2 FranklinRajagopalan inferInstance inferInstance
    (firstCountableTopology_of_towerNumber_eq h) inferInstance _ (countable_range nat)
  rw [dense_range_nat.closure_eq] at hc
  exact FranklinRajagopalan.not_compactSpace ⟨hc⟩

end TopologyByExample.OpenProblems.Resolved.FranklinGoodSpace
