/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureEvents.Connectives
public import TopologyByExample.Forcing.Boolean.Quotient.Evaluation

/-!
# Boolean values of open event codes

Each column of an open event code presents an element of the ground
completion. The forcing relation tests inclusion of a principal value.
Evaluation at a generic filter recovers the original event.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureEvents

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {p t T E : ZFSet.{u}} {G : Set ZFSet.{u}}

namespace CaptureEvents.Code

/-- The join of the principal values in a column of an open event code. -/
def value (hE : Code P T E) (ht : t ∈ V) : P.completion :=
  ⟨P.generatedValue (column P E t), P.generatedValue_mem (region_column hE ht).mem⟩

/-- Regularizing a column gives the set of conditions forcing the event. -/
theorem mem_openCode_value (hE : Code P T E) (ht : t ∈ V) :
    p ∈ P.openCode (hE.value ht).val ↔ p ∈ P.P ∧ Forces P E p t := by
  rw [value, ForcingPoset.openCode_generatedValue, ForcingPoset.mem_hull]
  refine and_congr_right fun _ ↦ ⟨fun h q hq hl ↦ ?_, fun h q hq hl ↦ ?_⟩
  · obtain ⟨d, hd, r, hr, hrq, hrd⟩ := h _ hq hl
    exact ⟨r, hr, hrq, hE.down hrd (ZFSet.mem_sep.mp hd).2⟩
  obtain ⟨r, hr, hrq, he⟩ := h _ hq hl
  exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, he⟩, (ForcingPoset.Compat.of_le hrq).symm⟩

/-- Forcing an event is equivalent to bounding the principal value by its column. -/
theorem forces_iff_le (hE : Code P T E) (ht : t ∈ V) (hp : p ∈ P.P) :
    Forces P E p t ↔ P.atCondition hp ≤ hE.value ht := by
  change _ ↔ RO.principal (P.cond p hp) ≤ (hE.value ht).val
  rw [RO.principal_le_iff, ← ForcingPoset.mem_openCode hp, hE.mem_openCode_value ht,
    and_iff_right hp]

end CaptureEvents.Code

/-- Evaluation of a column at a generic filter recovers the event. -/
theorem IsGeneric.point_value (hG : IsGeneric P G) (hE : Code P T E) (ht : t ∈ V) :
    hG.point (hE.value ht) ↔ Happens E G t := by
  rw [hG.point_apply, Code.value, hG.hits_generated (region_column hE ht).mem]
  exact exists_congr fun _ ↦ and_congr_right fun hp ↦
    ZFSet.mem_sep.trans (and_iff_right (hG.subset hp))

/-- The regular open of a ground Boolean value is an internal region. -/
theorem ForcingPoset.openRegion (P : ForcingPoset V) (a : P.completion) :
    Region P (P.openCode a.val) :=
  ⟨mem_completion.mp a.property, openCode_subset _, fun _ _ h hp ↦ openCode_down hp h⟩

/-- The event with constant column given by a regular open realizes the corresponding value. -/
theorem IsGeneric.happens_openCode (hG : IsGeneric P G) (a : P.completion) (ht : t ∈ T) :
    Happens (ZFSet.prod (P.openCode a.val) T) G t ↔ hG.point a := by
  rw [hG.point_apply]
  exact exists_congr fun _ ↦ and_congr_right fun _ ↦
    ZFSet.pair_mem_prod.trans (and_iff_left ht)

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier}

/-- Complementing the code complements each value. -/
theorem CaptureEvents.Code.value_opposite (hE : Code Q T E) (hT : T ∈ M.carrier) (ht : t ∈ T) :
    (opposite_code Q hT hE.mem).value (trans hT ht) = (hE.value (trans hT ht))ᶜ := by
  refine ForcingPoset.eq_of_point fun G hG ↦ ?_
  rw [hG.point_value, map_compl', hG.point_value]
  exact happens_opposite hT hE hG ht

end TopologyByExample.Forcing
