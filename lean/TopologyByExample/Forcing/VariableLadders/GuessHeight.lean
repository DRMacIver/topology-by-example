/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Responses
public import TopologyByExample.Forcing.VariableLadders.Models

/-!
# Closing a countable approximation before writing the guess

At a height off the ladder system the union of the conditions
meeting the dense sets in the submodel is legal. It has decided all
the bits below the height and closed the height under one function.
The height itself is still untouched on every strip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit NoNewReals

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B A F R p a x : ZFSet.{u}}
  {G : Set ZFSet.{u}} {h : Run M D B}

private def decision (W F R p x t : ZFSet.{u}) : Prop :=
  ¬ IsFunction (p ∪ t) ∨
    (Accept F x t ∨ Reject F x t) ∧ ∃ i ∈ W, Accept R (ZFSet.pair x i) t

private theorem decision_dense (hf : Reading h G a (aleph1In M.carrier) A F)
    (hp : p ∈ h.order.P) (hr : Ready h.order.P p (aleph1In M.carrier) (aleph1In M.carrier) R)
    (hx : x ∈ aleph1In M.carrier) :
    h.order.IsDense (ZFSet.sep (decision (aleph1In M.carrier) F R p x) h.order.P) := by
  intro t ht
  by_cases ho : IsFunction (p ∪ t)
  · have hl := h.legal.mpr ((h.legal.mp hp).union (h.legal.mp ht) ho)
    obtain ⟨u, hu, htu, i, hi, ha⟩ := hr x hx _ hl (left_union _ _)
    obtain ⟨v, hv, huv, hd⟩ := hf.decide hx hu
    exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inr ⟨hd, i, hi, ha.mono huv⟩⟩,
      h.le.mpr ⟨hv, ht, fun _ hz ↦ huv (htu (right_union _ _ hz))⟩⟩
  exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, .inl ho⟩, h.le.mpr ⟨ht, ht, fun _ hz ↦ hz⟩⟩

theorem guess_height (hf : Reading h G a (aleph1In M.carrier) A F)
    (hp : p ∈ h.order.P) (hR : R ∈ M.carrier)
    (hr : Ready h.order.P p (aleph1In M.carrier) (aleph1In M.carrier) R) :
    ∃ e ∈ aleph1In M.carrier, ∅ ∈ e ∧ ∃ q ∈ h.order.P, p ⊆ q ∧ Below q e ∧
      Closed R e q ∧ ∀ x ∈ e, Accept F x q ∨ Reject F x q := by
  let W := aleph1In M.carrier
  have hw := aleph1In_mem (M := M.carrier)
  have hm := h.order.P_mem
  have hpm := trans hm hp
  have hfm := hf.mem
  obtain ⟨y, hy, hs⟩ := WithParameter.sections hw hm
    (A := decision W F R p) (by unfold decision W Accept Reject; zfdef [Edges.def_fn])
  obtain ⟨T, ht, he⟩ := h.outside
  obtain ⟨θ, K, hK, hd, hk⟩ := exists_model_height_list ht
    [h.order.P, h.order.le, p, fillTable M.carrier (aleph2In M.carrier) h.order.P,
      y, W, responses h.order.P W R] (by
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨hm, h.order.le_mem, hpm, fillTable_mem aleph2In_mem hm, hy, hw,
        responses_mem hm hw hR⟩)
  simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true] at hk
  obtain ⟨hP, hL, hpK, hfill, hyK, hwK, hv⟩ := hk
  obtain ⟨U, hU, hpU⟩ := exists_directed_meeting (P := h.order) hK hP hL hpK hp
  have hq := h.valid.meeting_union h.book.mem aleph2In_mem hK (he _ hd) hP hfill hU
  let e := Model.height M.carrier K
  have hu (v) (hv : v ∈ U) := ZFSet.mem_inter.mp (hU.sub hv)
  have both (x) (hx : x ∈ e) :
      (Accept F x (ZFSet.sUnion U) ∨ Reject F x (ZFSet.sUnion U)) ∧
      ∃ j ∈ e, Accept R (ZFSet.pair x j) (ZFSet.sUnion U) := by
    obtain ⟨hxK, hxW⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨v, hvU, hm, -⟩ := hU.meets _ (hs θ K hK hyK x hxW hxK) ZFSet.sep_subset
      (decision_dense hf hp hr hxW) p hpU
    have hcompat := sub_function hq.fn (union_inside (sub_join hpU) (sub_join hvU))
    obtain ⟨hdec, i, hi, hi'⟩ := (ZFSet.mem_sep.mp hm).2.resolve_left (not_not.mpr hcompat)
    obtain ⟨hvP, hvK⟩ := hu _ hvU
    obtain ⟨j, hj, hj'⟩ := hK.pick (hK.section_mem hwK hv (hK.pair hxK hvK))
      ⟨i, ZFSet.mem_sep.mpr ⟨hi, mem_responses.mpr ⟨hxW, hvP, hi, hi'⟩⟩⟩
    obtain ⟨hjW, hjv⟩ := ZFSet.mem_sep.mp hj'
    exact ⟨hdec.imp (fun a ↦ a.mono (sub_join hvU)) (fun a ↦ a.mono (sub_join hvU)),
      j, ZFSet.mem_inter.mpr ⟨hj, hjW⟩, (mem_responses.mp hjv).2.2.2.mono (sub_join hvU)⟩
  refine ⟨e, hK.height_mem, height_positive hK hpK, _, h.legal.mpr hq, sub_join hpU, ?_,
    fun x hx ↦ (both _ hx).2, fun x hx ↦ (both _ hx).1⟩
  intro c x v hx
  obtain ⟨r, hrU, hrx⟩ := ZFSet.mem_sUnion.mp hx
  exact below_model hK (hu _ hrU).2 (h.legal.mp (hu _ hrU).1) c x v hrx

end Run

end TopologyByExample.Forcing.VariableLadders
