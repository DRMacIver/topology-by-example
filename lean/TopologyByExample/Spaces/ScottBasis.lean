/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntegerScott
import TopologyByExample.Theorems.RightOrderTopologies
import Mathlib.Order.SuccPred.Int

/-!
# Open principal upper sets in the Scott chain of integers

Every nonempty open ray starts at the successor of its integer threshold.
These principal upper sets are compact and form a countable basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.IntegerScott

/-- The underlying set consists of the integers and one additional point. -/
theorem countable : Countable IntegerScott := inferInstanceAs (Countable (WithTop ℤ))

private theorem principal_eq (a : IntegerScott) : nhdsKer {a} = Ici a :=
  Set.ext fun _ ↦ mem_nhdsKer_singleton.trans IsUpper.specializes_iff

/-- Every open neighbourhood contains an open principal upper set through the point. -/
theorem principal_basis (x : IntegerScott) (U : Set IntegerScott) (ho : IsOpen U) (hx : x ∈ U) :
    ∃ a : IntegerScott, IsOpen (nhdsKer {a}) ∧ x ∈ nhdsKer {a} ∧ nhdsKer {a} ⊆ U := by
  have : NoMinOrder IntegerScott := inferInstanceAs (NoMinOrder (WithTop ℤ))
  let : SuccOrder IntegerScott := inferInstanceAs (SuccOrder (WithTop ℤ))
  have ht : ∃ b < x, Ioi b ⊆ U := by
    rcases IsUpper.exists_Ioi_subset_of_mem_nhds (ho.mem_nhds hx) with h | rfl
    · exact h
    obtain ⟨b, hb⟩ := exists_lt x
    exact ⟨b, hb, subset_univ _⟩
  obtain ⟨b, hb, hs⟩ := ht
  refine ⟨Order.succ b, ?_⟩
  rw [principal_eq, Order.Ici_succ_of_not_isMax (not_isMax_of_lt hb)]
  exact ⟨isOpen_Ioi, hb, hs⟩

/-- The principal upper sets in the basis are compact. -/
theorem locallyCompact : LocallyCompactSpace IntegerScott := by
  constructor
  intro x W hw
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hw
  obtain ⟨a, ha, hx', hs⟩ := principal_basis x U ho hx
  refine ⟨_, ha.mem_nhds hx', hs.trans hu, ?_⟩
  rw [principal_eq]
  exact IsUpper.isCompact_Ici a

/-- Below any point the countable set of all smaller points is cofinal. -/
theorem firstCountable : FirstCountableTopology IntegerScott :=
  RightOrderTopologies.firstCountableTopology
    RightOrderTopologies.countableCofinalBelow_of_countable

/-- The topology on every subspace has linearly ordered open sets. -/
theorem locallyConnected : LocallyConnectedSpace IntegerScott :=
  locallyConnectedSpace_iff_connected_subsets.mpr fun _ U hu ↦
    ⟨U, hu, IsUpper.hereditarilyConnectedSpace.isPreconnected U, subset_rfl⟩

end TopologyByExample.IntegerScott
