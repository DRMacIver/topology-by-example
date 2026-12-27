/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableDeletion
public import TopologyByExample.Theorems.ClosedRetracts
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Open sets and hereditary Lindelöfness after countable deletions

Local presentations of a refined open set as a difference can be
combined into a single difference whenever the original space is
hereditarily Lindelöf. The refinement then remains hereditarily Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- The refined and original sets of points are in bijection. -/
theorem bijective_out : Bijective (out : CountableDeletion X → X) :=
  ⟨fun _ _ h ↦ h, fun x ↦ ⟨mk x, rfl⟩⟩

/-- The topology remains Hausdorff over a Hausdorff space. -/
theorem hausdorff [T2Space X] : T2Space (CountableDeletion X) :=
  .of_injective_continuous bijective_out.1 continuousOut

/-- All countable subsets of the refinement are closed. -/
theorem closed_countable : CountableSetsClosed (CountableDeletion X) :=
  ⟨fun _ h ↦ isClosedOfCountable h⟩

/-- A refined open set contains an old neighbourhood of each point up
to a countable set. -/
theorem near_open {U : Set (CountableDeletion X)} (hu : IsOpen U) {x} (hx : x ∈ U) :
    ∃ V : Set X, IsOpen V ∧ out x ∈ V ∧ (out ⁻¹' V \ U).Countable := by
  obtain ⟨V, hv, hxv, C, hc, hs⟩ := isOpenIff.mp hu x hx
  refine ⟨V, hv, hxv, (hc.preimage bijective_out.1).mono ?_⟩
  exact fun y hy ↦ by_contra fun e ↦ hy.2 (hs y hy.1 e)

variable [HereditarilyLindelofSpace X]

/-- A single countable deletion suffices to obtain each refined open set. -/
theorem open_difference {U : Set (CountableDeletion X)} (hu : IsOpen U) :
    ∃ V : Set X, IsOpen V ∧ U ⊆ out ⁻¹' V ∧ (out ⁻¹' V \ U).Countable := by
  choose V hv hx hc using fun x : U ↦ near_open hu x.property
  obtain ⟨F, hf, he⟩ := eq_open_union_countable V hv
  refine ⟨⋃ x, V x, isOpen_iUnion hv, fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx _⟩,
    (hf.biUnion fun x _ ↦ hc x).mono ?_⟩
  intro y hy
  obtain ⟨x, hxf, hvx⟩ := mem_iUnion₂.mp (he.ge hy.1)
  exact mem_iUnion₂.mpr ⟨x, hxf, hvx, hy.2⟩

/-- The refinement of a hereditarily Lindelöf space remains hereditarily Lindelöf. -/
theorem hereditarilyLindelof : HereditarilyLindelofSpace (CountableDeletion X) := by
  refine ⟨fun S _ ↦ isLindelof_of_countable_subcover fun U hu hs ↦ ?_⟩
  choose V hv ht hc using fun i ↦ open_difference (hu i)
  obtain ⟨F, hf, he⟩ := eq_open_union_countable V hv
  let R := S \ ⋃ i ∈ F, U i
  have hr : R.Countable := by
    apply (hf.biUnion fun i _ ↦ hc i).mono
    intro x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hs hx.1)
    obtain ⟨i, hif, hi⟩ := mem_iUnion₂.mp (he.ge (mem_iUnion.mpr ⟨j, ht j hj⟩))
    exact mem_iUnion₂.mpr ⟨i, hif, hi, fun h ↦ hx.2 (mem_iUnion₂.mpr ⟨i, hif, h⟩)⟩
  choose j hj using fun x : R ↦ mem_iUnion.mp (hs x.property.1)
  have := hr.to_subtype
  refine ⟨F ∪ range j, hf.union (countable_range _), fun x hx ↦ ?_⟩
  by_cases h : x ∈ ⋃ i ∈ F, U i
  · obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨i, .inl hi, hi'⟩
  let y : R := ⟨x, hx, h⟩
  exact mem_iUnion₂.mpr ⟨j y, .inr (mem_range_self y), hj y⟩

end TopologyByExample.CountableDeletion
