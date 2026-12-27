/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPartitionNumber
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Connected.PathConnected
import TopologyByExample.Theorems.ForcingBaseTwin092

/-!
# The compact partition number bounds the size of nonconstant paths

Every uncountable image of a Polish space under a function with compact
fibres has size at least the compact partition number. In particular, this is
a lower bound on the cardinality of any nonconstant path in a T₁ space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample

open CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X] [T1Space X]

/-- A nonconstant path in a T₁ space takes at least as many distinct values
as the compact partition number. -/
theorem SmallSpaces.compactPartitionNumber_le_path {p : unitInterval → X} (hp : Continuous p)
    (hne : ∃ s t, p s ≠ p t) : lift.{u} compactPartitionNumber ≤ #(range p) := by
  apply CompactPartitions.lower_bound
    (fun _ ↦ (isClosed_singleton.preimage hp).isCompact)
  intro h
  have := h.to_subtype
  obtain ⟨s, t, hst⟩ := hne
  exact hst (congrArg Subtype.val (PreconnectedSpace.constant_of_countable
    (x := s) (y := t) inferInstance hp.rangeFactorization))

/-- A T₁ space of cardinality below the compact partition number has only constant paths. -/
theorem SmallSpaces.totallyPathDisconnected_of_lt_compactPartitionNumber
    (h : #X < lift.{u} compactPartitionNumber) : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨p⟩ ↦ by_contra fun hne ↦ ?_⟩
  apply h.not_ge
  apply le_trans _ (mk_set_le (range p))
  exact compactPartitionNumber_le_path p.continuous ⟨0, 1, by simpa using hne⟩

end TopologyByExample
