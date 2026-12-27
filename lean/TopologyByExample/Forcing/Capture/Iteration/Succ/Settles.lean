/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Product.Generic
public import TopologyByExample.Forcing.Capture.Frame.Events.Borel
public import TopologyByExample.Forcing.Capture.Frame.Rank.Successor
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Augment
public import TopologyByExample.Forcing.Capture.Iteration.Pure.TreeValue
public import TopologyByExample.Forcing.Capture.Localize.Transport.Prefix

/-!
# Dependence of events on a remaining pattern

Once a pattern settles a product event, every positive witness using a
stronger pattern already forces the event with that pattern. This is
equivalent to invariance under changing the remaining generic through
the pattern, keeping the prefix generic fixed.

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

/-- A tail pattern settles the dependence of a product event on that tail. -/
def Settles (I : C.Iter f i) (T E y : ZFSet.{u}) : Prop :=
  ∀ w ∈ (C.sys.tail I.mem).P, (C.sys.tail I.mem).Le w y →
    ∀ p ∈ I.poset.P, ∀ t ∈ T, At E (ZFSet.pair p w) t →
      CaptureEvents.Forces I.augmented E (ZFSet.pair p y) t

/-- The event depends only on the coordinates of the specified set in the tail. -/
def Depends (I : C.Iter f i) (T E S : ZFSet.{u}) : Prop :=
  ∀ y ∈ (C.sys.tail I.mem).P, S ⊆ dom y → Settles I T E y

/-- Dependence is first-order. -/
theorem def_depends (I : C.Iter f i) (ht : T ∈ M.carrier) :
    Definable2 M.carrier (Depends I T) := by
  have hp := I.poset.P_mem
  have hq := (C.sys.tail I.mem).P_mem
  unfold Depends Settles
  zfdef [definable_le (C.sys.tail I.mem), def_at, def_forces I.augmented]

/-- At a settling pattern the answer is unchanged on replacing the tail generic. -/
theorem Settles.imp (h : Settles I T E y) (he : Code I.augmented T E) (hT : T ∈ M.carrier)
    (ht : t ∈ T) (hG : IsGeneric I.poset G)
    (hH : IsGeneric ((C.sys.tail I.mem).lift (subset_genericExtension _ hG.one_mem) :
      ForcingPoset (M.extend _ hG).carrier) H)
    (hK : IsGeneric ((C.sys.tail I.mem).lift (subset_genericExtension _ hG.one_mem) :
      ForcingPoset (M.extend _ hG).carrier) K)
    (h₁ : y ∈ H) (h₂ : y ∈ K) (ha : Happens E (joint G H) t) : Happens E (joint G K) t := by
  obtain ⟨_, ⟨p, hp, w, hw, rfl⟩, ha⟩ := ha
  obtain ⟨z, hz, hw', hy'⟩ := (IsGeneric.of_lift hH).directed hw h₁
  have hv := hG.subset hp
  have hh := h _ (IsGeneric.of_lift hH |>.subset hz) hy' _ hv _ ht
    (he.down (prodPoset_le_iff.mpr ⟨.refl hv, hw'⟩) ha)
  exact hh.truth he.mem (trans hT ht) (joint_generic hG hK) (mem_joint.mpr ⟨hp, h₂⟩)

/-- Conversely, invariance under changing the tail implies that the pattern settles. -/
theorem settles_of_imp (he : Code I.augmented T E) (hy : y ∈ (C.sys.tail I.mem).P)
    (h : ∀ t ∈ T, ∀ G, ∀ hG : IsGeneric I.poset G, ∀ H K,
      IsGeneric ((C.sys.tail I.mem).lift (subset_genericExtension _ hG.one_mem) :
        ForcingPoset (M.extend _ hG).carrier) H →
      IsGeneric ((C.sys.tail I.mem).lift (subset_genericExtension _ hG.one_mem) :
        ForcingPoset (M.extend _ hG).carrier) K →
      y ∈ H → y ∈ K → Happens E (joint G H) t → Happens E (joint G K) t) :
    Settles I T E y := by
  intro w hw hwy p _ t ht ha r hr hl
  obtain ⟨q, hq, v, hv, rfl⟩ := ZFSet.mem_prod.mp hr
  obtain ⟨hqp, hvy⟩ := prodPoset_le_iff.mp hl
  obtain ⟨G, hG, hq'⟩ := exists_generic M I.poset hq
  let N := M.extend _ hG
  let Q : ForcingPoset N.carrier := (C.sys.tail I.mem).lift (subset_genericExtension _ hG.one_mem)
  obtain ⟨H, hH, hw'⟩ := exists_generic N Q hw
  obtain ⟨K, hK, hv'⟩ := exists_generic N Q hv
  have hb := h _ ht _ hG _ _ hH hK ((IsGeneric.of_lift hH).upward hw' hy hwy)
    ((IsGeneric.of_lift hK).upward hv' hy hvy) ⟨_, mem_joint.mpr
      ⟨hG.upward hq' hqp.mem_right hqp, hw'⟩, ha⟩
  have hk := joint_generic hG hK
  obtain ⟨u, hu, hul, hau⟩ := he.meet hk.toIsFilter (mem_joint.mpr ⟨hq', hv'⟩) hb
  exact ⟨_, hk.subset hu, hul, hau⟩

end TopologyByExample.Forcing.CaptureSucc
