/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.LastCircle
public import TopologyByExample.Theorems.HalfLineBridges.CentreOrder
public import TopologyByExample.Theorems.HalfLineBridges.Ordered
public import TopologyByExample.Theorems.HalfLineBridges.Density
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# A well-ordered cover with two sides at every addition

After the two circles have been covered, append the centre charts in their
order of dependency. For an infinite Hausdorff input the set indexing the
new charts has the cardinality of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Cardinal

variable {X : Type} (T : Layout X)

/-- A countable initial stage followed by all centre charts. -/
abbrev Index := CircleStages ⊕ₗ Stage T

instance infinite_stage [Infinite X] : Infinite (Stage T) :=
  Infinite.of_injective (stage T) (stage T).injective

theorem size [Infinite X] : #(Index T) = #X := by
  have : Countable (Unit ⊕ₗ ℕ) := ofLex.injective.countable
  have : Countable CircleStages := ofLex.injective.countable
  rw [mk_congr (ofLex : Index T ≃ CircleStages ⊕ Stage T), mk_sum, lift_id, lift_id,
    mk_congr (stage T).symm]
  exact Cardinal.add_eq_right (aleph0_le_mk X) (mk_le_aleph0.trans (aleph0_le_mk X))

instance infinite_index [Infinite X] : Infinite (Index T) :=
  Infinite.of_injective (fun x ↦ toLex (.inr (stage T x)))
    (toLex.injective.comp (Sum.inr_injective.comp (stage T).injective))

variable [Countable T.leaf]

/-- The order of all the charts after the initial one. -/
def ordered [Infinite T.leaf] : ChartLoops.Cover (Space T) (Index T) :=
  Growth.cover (root T) ((circles T).append (centres T))

omit [Countable T.leaf] in
theorem leaves_infinite [TopologicalSpace X] [T1Space X] [Infinite X] (h : Realizes T) :
    Infinite T.leaf := by
  have hd : Dense T.leaf := by
    intro x
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨k, -, hk⟩ := (h x).mem_iff.mp hu
    obtain ⟨i, hi, hd⟩ := exists_leaf T x k
    exact ⟨i, hk hi, hd⟩
  by_contra! hf
  have he : T.leaf = Set.univ := by
    rw [← (Set.toFinite T.leaf).isClosed.closure_eq, hd.closure_eq]
  exact infinite_univ (α := X) (he ▸ Set.toFinite T.leaf)

end Bands

end TopologyByExample.HalfLineBridges
