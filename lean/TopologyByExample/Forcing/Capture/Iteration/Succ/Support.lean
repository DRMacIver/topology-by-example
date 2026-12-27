/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Induction
public import TopologyByExample.Forcing.Capture.Frame.Traces.Represent
public import TopologyByExample.Forcing.Capture.Iteration.Pure.ProjectedDecision
public import TopologyByExample.Forcing.Capture.Iteration.Succ.Settles

/-!
# A countable set of tail coordinates for every Borel event

A deciding antichain for a single region uses only countably
many tail coordinates. This remains true for all parameters
simultaneously in a Borel event, by induction on event names.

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

/-- The tail coordinates used by a product region are countable. -/
theorem region_coords (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hd : Region I.augmented D) :
    ∃ S ∈ M.carrier, S ⊆ C.κ \ i ∧ IsCountableIn M.carrier S ∧
      ∀ y ∈ (C.sys.tail I.mem).P, S ⊆ dom y →
      ∀ G, IsGeneric I.poset G → ∀ H K, IsGeneric (C.sys.tail I.mem) H →
        IsGeneric (C.sys.tail I.mem) K → y ∈ H → y ∈ K →
        (∃ p ∈ joint G H, p ∈ D) → ∃ p ∈ joint G K, p ∈ D := by
  have h₀ := empty_mem M.carrier
  obtain ⟨A, ha⟩ := I.decision (prod_mem hd.mem (singleton_mem h₀)) h₀
  refine ⟨_, support_mem (ran_mem ha.mem), ha.tail_sub, ha.tail_countable hc, ?_⟩
  intro y hy hys G hG H K hH hK h₁ h₂ hh
  obtain ⟨p, hp, w, hw, hw'⟩ := ha.hit hy hys hG
  have hwv := (ZFSet.pair_mem_prod.mp (ha.max.1.1 hw)).2
  have hyw := System.le_iff.mpr ⟨hy, hwv, hw'⟩
  refine ⟨_, mem_joint.mpr ⟨hp, hK.upward h₂ hwv hyw⟩, ?_⟩
  rcases ha.verdict _ hw with he | he
  · exact (ZFSet.pair_mem_prod.mp he).1
  obtain ⟨q, hq, hq'⟩ := hh
  have hj := joint_filter hG.toIsFilter hH.toIsFilter
  obtain ⟨r, hr, h₃, h₄⟩ := hj.directed hq (mem_joint.mpr ⟨hp, hH.upward h₁ hwv hyw⟩)
  exact (he _ (hj.subset hr) h₄
    (ZFSet.pair_mem_prod.mpr ⟨hd.down h₃ hq', ZFSet.mem_singleton.mpr rfl⟩)).elim

/-- The dependence on the tail can be settled by specifying countably many coordinates. -/
def CountableTail (I : C.Iter f i) (T E : ZFSet.{u}) : Prop :=
  ∃ S ∈ M.carrier, S ⊆ C.κ \ i ∧ IsCountableIn M.carrier S ∧ Depends I T E S

/-- Multiplication by an open region preserves countable tail dependence. -/
theorem CountableTail.mask (h : CountableTail I T E)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) (hT : T ∈ M.carrier)
    (hd : Region I.augmented D) (he : Code I.augmented T E) : CountableTail I T (mask D T E) := by
  obtain ⟨S, hs, hs', hsc, hh⟩ := h
  obtain ⟨A, ha, ha', hac, hh'⟩ := region_coords hc hd
  refine ⟨_, union_mem hs ha, fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hs' h)
    (fun h ↦ ha' h), isCountableIn_union hs ha hsc hac, fun y hy hys ↦ ?_⟩
  apply settles_of_imp (mask_code hT hd he) hy
  intro t ht G hG H K hH hK h₁ h₂ h
  obtain ⟨hd', he'⟩ := (happens_mask (joint_generic hG hH).toIsFilter hd he).mp h
  exact (happens_mask (joint_generic hG hK).toIsFilter hd he).mpr
    ⟨hh' _ hy (fun _ h ↦ hys (ZFSet.mem_union.mpr (.inr h))) _ hG _ _
      (IsGeneric.of_lift hH) (IsGeneric.of_lift hK) h₁ h₂ hd',
      (hh _ hy (fun _ h ↦ hys (ZFSet.mem_union.mpr (.inl h)))).imp he hT ht hG hH hK h₁ h₂ he'⟩

/-- A single countable set of tail coordinates suffices for all parameters of a name. -/
theorem countable_tail (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (ht : Basis M.carrier T X) (he : Named I.augmented T X E) : CountableTail I T E := by
  refine he.induction (I.prod_tail_ccc hc) ht ?_ (fun _ hd _ hf h ↦
    h.mask hc ht.domain hd hf.toCode) ?_ ?_ ?_
  · intro A _
    refine ⟨_, empty_mem M.carrier, ZFSet.empty_subset _, isCountableIn_empty, ?_⟩
    intro y _ _ w _ _ p _ t _ ha q hq _
    exact ⟨_, hq, .refl hq, ZFSet.pair_mem_prod.mpr ⟨hq, (ZFSet.pair_mem_prod.mp ha).2⟩⟩
  · rintro F hf ⟨S, hs, hs', hsc, hh⟩
    refine ⟨S, hs, hs', hsc, fun y hy hys ↦ ?_⟩
    apply settles_of_imp (opposite_code _ ht.domain hf.mem) hy
    intro t ht' G hG H K hH hK h₁ h₂
    rw [happens_opposite ht.domain hf.toCode (joint_generic hG hH) ht',
      happens_opposite ht.domain hf.toCode (joint_generic hG hK) ht']
    exact mt ((hh _ hy hys).imp hf.toCode ht.domain ht' hG hK hH h₂ h₁)
  · intro D hd hcnt hf h
    obtain ⟨S, hs, hs', hsc, hh⟩ := witness_union hd hcnt (sdiff_mem C.sys.coords I.mem)
      (def_depends I ht.domain) h
    refine ⟨S, hs, hs', hsc, fun y hy hys ↦ ?_⟩
    intro w hw hl p hp t ht' ha q hq hqp
    obtain ⟨F, hF, ha⟩ := ZFSet.mem_sUnion.mp ha
    obtain ⟨A, -, hA, hh⟩ := hh _ hF
    obtain ⟨r, hr, hrq, hr'⟩ := hh _ hy (fun _ h ↦ hys (hA h)) _ hw hl _ hp _ ht' ha _ hq hqp
    exact ⟨r, hr, hrq, ZFSet.mem_sUnion.mpr ⟨F, hF, hr'⟩⟩
  · rintro F hf hEq ⟨S, hs, hs', hsc, hh⟩
    refine ⟨S, hs, hs', hsc, fun y hy hys ↦ ?_⟩
    apply settles_of_imp he.toCode hy
    intro t ht' G hG H K hH hK h₁ h₂
    have heq := (same_iff ht.domain he.toCode hf.toCode).mp hEq
    rw [← he.eval_iff, ← he.eval_iff, heq _ (joint_generic hG hH), heq _ (joint_generic hG hK),
      hf.eval_iff, hf.eval_iff]
    exact (hh _ hy hys).imp hf.toCode ht.domain ht' hG hH hK h₁ h₂

end TopologyByExample.Forcing.CaptureSucc
