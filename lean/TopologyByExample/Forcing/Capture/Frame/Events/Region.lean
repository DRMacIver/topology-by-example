/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Boolean
public import TopologyByExample.Forcing.Capture.Frame.Events.Connectives

/-!
# Constant regions and complements of open events

A regular open gives an event with constant columns. The Boolean value
of the opposite event is the complement of the value of the original.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureEvents

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {t T E : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A region gives a code independent of its argument. -/
theorem CaptureEvents.Region.code {D : ZFSet.{u}} (hD : Region P D) (hT : T ∈ V) :
    Code P T (ZFSet.prod D T) := by
  refine ⟨prod_mem hD.mem hT, ?_, fun p q t hl h ↦ ?_⟩
  · intro z hz
    obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hD.sub hp, ht⟩
  exact ZFSet.pair_mem_prod.mpr ((ZFSet.pair_mem_prod.mp h).imp_left (hD.down hl))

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
  rw [Code.point_value, map_compl', Code.point_value]
  exact happens_opposite hT hE hG ht

end TopologyByExample.Forcing
