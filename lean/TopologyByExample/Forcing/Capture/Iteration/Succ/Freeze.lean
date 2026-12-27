/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Matches
public import TopologyByExample.Forcing.Capture.Iteration.Succ.Settles

/-!
# Fixing the remaining pattern in a product event

After fixing a settling pattern, take the prefix conditions forcing
the event together with this pattern. This gives a name on the
prefix for the original event and detects supported conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSucc

open TransitiveModel CaptureTraces CaptureIteration CapturePatterns
open CaptureStart CaptureEvents

variable {M : CTM.{u}} {C : Plan M.carrier} {G H K : Set ZFSet.{u}}
  {X i j b w x y z v m n A B D S T E F Y L f g α β a p q r s t u U R : ZFSet.{u}}

variable {I : C.Iter f i}

/-- The event read with the tail fixed, using forcing on the product. -/
def freeze (I : C.Iter f i) (y T E : ZFSet.{u}) :=
  ZFSet.pairSep (fun p t ↦ CaptureEvents.Forces I.augmented E (ZFSet.pair p y) t) I.poset.P T

/-- Membership in a column of the frozen event. -/
theorem at_freeze : At (freeze I y T E) p t ↔ p ∈ I.poset.P ∧ t ∈ T ∧
    CaptureEvents.Forces I.augmented E (ZFSet.pair p y) t :=
  pair_mem_pairSep

/-- Freezing an event gives an open code. -/
theorem freeze_code (hy : y ∈ (C.sys.tail I.mem).P) (hT : T ∈ M.carrier) (he : E ∈ M.carrier) :
    Code I.poset T (freeze I y T E) := by
  have hv := trans (C.sys.tail I.mem).P_mem hy
  exact Code.of_pred hT (by zfdef [def_forces I.augmented])
    fun _ _ _ _ hl _ _ h ↦ h.mono (prodPoset_le_iff.mpr ⟨hl, .refl hy⟩)

/-- At a settling pattern, freezing agrees with evaluation at any joint generic through it. -/
theorem Settles.happens (h : Settles I T E y) (hT : T ∈ M.carrier)
    (he : Code I.augmented T E) (hG : IsGeneric I.poset G)
    (hH : IsGeneric ((C.sys.tail I.mem).lift (subset_genericExtension _ hG.one_mem) :
      ForcingPoset (M.extend _ hG).carrier) H)
    (hy : y ∈ H) : Happens (freeze I y T E) G t ↔ Happens E (joint G H) t := by
  constructor
  · rintro ⟨p, hp, ha⟩
    obtain ⟨-, ht, hf⟩ := at_freeze.mp ha
    exact hf.truth he.mem (trans hT ht) (joint_generic hG hH) (mem_joint.mpr ⟨hp, hy⟩)
  rintro ⟨_, ⟨p, hp, w, hw, rfl⟩, ha⟩
  obtain ⟨z, hz, hw', hy'⟩ := (IsGeneric.of_lift hH).directed hw hy
  have hp' := hG.subset hp
  have ht := (he.parts ha).2
  exact ⟨p, hp, at_freeze.mpr ⟨hp', ht, h _ ((IsGeneric.of_lift hH).subset hz) hy' _ hp' _ ht
    (he.down (prodPoset_le_iff.mpr ⟨.refl hp', hw'⟩) ha)⟩⟩

/-- Forcing the frozen event is equivalent to support in any pattern extending the
settling pattern. -/
theorem Settles.supported (h : Settles I T E y)
    (hy : y ∈ (C.sys.tail I.mem).P) (hs : IsFunction s) (hys : y ⊆ s) (ht : t ∈ T) :
    I.Supported s E p t ↔ CaptureEvents.Forces I.poset (freeze I y T E) p t := by
  constructor
  · rintro ⟨w, hw, hws, hf⟩ q hq hl
    obtain ⟨v, hv, hvw, hvy⟩ := (System.compat_iff hw hy).mpr
      fun i a b ha hb ↦ hs.2 i a b (hws ha) (hys hb)
    obtain ⟨r, hr, hr', ha⟩ := hf _ (ZFSet.pair_mem_prod.mpr ⟨hq, hv⟩)
      (prodPoset_le_iff.mpr ⟨hl, hvw⟩)
    obtain ⟨a, ha', b, hb, rfl⟩ := ZFSet.mem_prod.mp hr
    obtain ⟨haq, hbv⟩ := prodPoset_le_iff.mp hr'
    exact ⟨a, ha', haq, at_freeze.mpr ⟨ha', ht, h _ hb (hbv.trans hvy) a ha' _ ht ha⟩⟩
  intro hf
  refine ⟨y, hy, hys, fun r hr hl ↦ ?_⟩
  obtain ⟨q, hq, w, hw, rfl⟩ := ZFSet.mem_prod.mp hr
  obtain ⟨hqp, hwy⟩ := prodPoset_le_iff.mp hl
  obtain ⟨u, hu, huq, ha⟩ := hf _ hq hqp
  obtain ⟨r, hr, hr', hb⟩ := (at_freeze.mp ha).2.2 _ (ZFSet.pair_mem_prod.mpr ⟨hu, hw⟩)
    (prodPoset_le_iff.mpr ⟨.refl hu, hwy⟩)
  exact ⟨_, hr, hr'.trans (prodPoset_le_iff.mpr ⟨huq, .refl hw⟩), hb⟩

end TopologyByExample.Forcing.CaptureSucc
