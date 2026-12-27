/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle013
public import Mathlib.Topology.Compactness.Lindelof

/-!
# A strict unit from total separation and hereditary Lindelöfness

The complements of the clopen neighbourhoods of a point cover its
complement. A countable subcover supplies a strict unit for a
continuous binary operation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

/-- Countably many clopen neighbourhoods isolate a chosen point in a
hereditarily Lindelöf totally separated space. -/
theorem h_space_of_hereditarilyLindelof {X : Type*} [TopologicalSpace X] [Nonempty X]
    [HereditarilyLindelofSpace X] [TotallySeparatedSpace X] : AdmitsHSpaceStructure X := by
  obtain ⟨e⟩ := ‹Nonempty X›
  let I := {U : Set X | IsClopen U ∧ e ∈ U}
  have : Nonempty I := ⟨univ, isClopen_univ, mem_univ e⟩
  obtain ⟨k, hk⟩ := eq_open_union_nat (fun i : I ↦ i.valᶜ)
    (fun i ↦ i.property.1.isClosed.isOpen_compl)
  refine admitsHSpace_of_clopen_sequence e (fun n ↦ (k n).val)
    (fun n ↦ (k n).property.1) (fun n ↦ (k n).property.2) fun x hx ↦ ?_
  obtain ⟨U, hu, he, hx⟩ := totallySeparatedSpace_iff_exists_isClopen.mp
    (inferInstance : TotallySeparatedSpace X) (Ne.symm hx)
  exact mem_iUnion.mp (hk.ge (mem_iUnion.mpr ⟨⟨U, hu, he⟩, hx⟩))

end TopologyByExample.CountableDeletion
