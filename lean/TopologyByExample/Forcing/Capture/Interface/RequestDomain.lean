/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Decode
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Size
public import TopologyByExample.Forcing.Capture.Interface.GroundCalendar
public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# A common calendar for functions, sets of indices and trees

Use the union of the tree slots and the ordinary request domain as
the marker. By foundation it belongs to neither component. After
adjoining this marker the set of labels still has size at most the
first uncountable cardinal. Both the marker and the label set remain
fixed in extensions preserving that cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration.Plan CaptureBranch

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]

/-- The common marker for tree requests. -/
def marker (V : Set ZFSet.{u}) [TransitiveModel V] := slots (aleph1In V) ∪ requests V

/-- Labels for all three kinds of request, including the marker. -/
def domain (V : Set ZFSet.{u}) [TransitiveModel V] := insert (marker V) (marker V)

theorem marker.mem : marker V ∈ V :=
  union_mem (slots_mem aleph1In_mem) (union_mem natPairs_mem aleph1In_mem)

theorem domain.mem : domain V ∈ V := insert_mem marker.mem marker.mem

theorem marker.mem_domain : marker V ∈ domain V := ZFSet.mem_insert _ _

theorem marker.not_slots : marker V ∉ slots (aleph1In V) :=
  fun h ↦ ZFSet.mem_irrefl (marker V) (ZFSet.mem_union.mpr (.inl h))

theorem marker.not_requests : marker V ∉ requests V :=
  fun h ↦ ZFSet.mem_irrefl (marker V) (ZFSet.mem_union.mpr (.inr h))

theorem domain.slots : CaptureBranch.slots (aleph1In V) ⊆ domain V :=
  fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_union.mpr (.inl h)))

theorem domain.requests : CaptureIteration.Plan.requests V ⊆ domain V :=
  fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_union.mpr (.inr h)))

/-- The ordinary requests only depend on the first uncountable ordinal. -/
theorem requests_eq (h : aleph1In W = aleph1In V) : requests W = requests V := by
  unfold requests
  rw [h]

theorem marker.eq (h : aleph1In W = aleph1In V) : marker W = marker V := by
  unfold marker
  rw [h, requests_eq h]

theorem domain.eq (h : aleph1In W = aleph1In V) : domain W = domain V := by
  unfold domain
  rw [marker.eq h]

theorem slots_small : SmallIn V (slots (aleph1In V)) := by
  have ho := aleph1In_mem (M := V)
  have hi := hasInjectionIn_refl ho
  exact size_product 1 (prod_mem ho ho) natPairs_mem (size_product 1 ho ho hi hi)
    (smallIn_of_isCountableIn natPairs_mem isCountableIn_natPairs)

theorem marker.small : SmallIn V (marker V) :=
  hasInjectionIn_union_aleph1 (slots_mem aleph1In_mem) (union_mem natPairs_mem aleph1In_mem)
    slots_small requests_small

theorem domain.small : SmallIn V (domain V) :=
  smallIn_insert marker.mem marker.mem marker.small

/-- One timetable in the original ground suffices for all the requests. -/
theorem domain.calendar (hc : CHIn V)
    (hp : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V)) :
    ∃ d, GroundCalendar V (domain V) true d :=
  ground_calendar hc hp domain.mem domain.small true

end TopologyByExample.Forcing.CaptureWide
