/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Wrong

/-!
# Producing a certificate above any member of the filter

The relation and the stationary set are read before the chosen
strip. Consolidate this information on a countable part and splice
it into the fusion. The final mark can now be chosen in either way.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B a E Q R H s e X Y p : ZFSet.{u}}
variable {G : Set ZFSet.{u}} {h : Run M D B}

theorem defeat (h : Run M D B) (ha : a ∈ aleph2In M.carrier)
    (he : e ∈ aleph1In M.carrier) (hs : s ∈ h.order.P) (hn : ZFSet.pair a e ∉ dom s)
    (hp : Prepared E Q R H e s) :
    ∃ t ∈ h.order.P, s ⊆ t ∧ Fault h.order.P (aleph1In M.carrier) a E Q R H t := by
  have aux (n : ℕ) := h.legal.mpr ((h.legal.mp hs).add h.valid aleph2In_mem ha he
    (zfNat_mem_omega n) hn)
  by_cases ho : Often Q R s e
  · exact ⟨_, aux 0, left_union _ _, s, hs, left_union _ _, e, he, hp,
      .inl ⟨right_union _ _ (ZFSet.mem_singleton.mpr rfl), ho⟩⟩
  exact ⟨_, aux 1, left_union _ _, s, hs, left_union _ _, e, he, hp,
    .inr ⟨right_union _ _ (ZFSet.mem_singleton.mpr rfl), ho⟩⟩

theorem fault (hG : IsGeneric h.order G) (hs : IsStationaryIn (M.extend _ hG).carrier X)
    (hx : Reading h G a (aleph1In M.carrier) X E)
    (hq : Reading h G a (indices (aleph1In M.carrier)) Y Q)
    (hr : R ∈ M.carrier) (hh : H ∈ M.carrier) (hp : p ∈ G)
    (hrp : Ready h.order.P p (aleph1In M.carrier) (aleph1In M.carrier) R)
    (hhp : Ready h.order.P p (aleph1In M.carrier) (aleph1In M.carrier) H) :
    ∃ t ∈ h.order.P, p ⊆ t ∧ Fault h.order.P (aleph1In M.carrier) a E Q R H t := by
  let W := aleph1In M.carrier
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hw := aleph1In_mem (M := M.carrier)
  have hP := h.order.P_mem
  obtain ⟨θ, K, U, b, he, hk⟩ := h.bundle hG hx.index hp hs
    [W, requests h.order.P W R, responses h.order.P W R, requests h.order.P W H,
      responses h.order.P W H] (by
        simp only [List.forall_mem_cons]
        exact ⟨hsub hw, hsub (requests_mem hP hw hr), hsub (responses_mem hP hw hr),
          hsub (requests_mem hP hw hh), hsub (responses_mem hP hw hh), fun _ hx ↦ nomatch hx⟩)
  simp only [List.forall_mem_cons] at hk
  obtain ⟨hwk, hrk, hrk', hhk, hhk', -⟩ := hk
  let e := Model.height (M.extend _ hG).carrier K
  have he1 := b.height
  obtain ⟨r, hrg, hd⟩ := hq.decisions hG (local_mem (trans hw he1)) (local_count he1)
    (local_sub he1)
  obtain ⟨v, hv, hvG⟩ := (hx.reads _ he1).mp he
  obtain ⟨q, hqg, hrq, hvq⟩ := h.combine hG hrg hvG
  obtain ⟨s, hs, hqs, hu, hn⟩ := b.finish hqg
  have hf : Prepared E Q R H e s := by
    refine ⟨height_positive b.model hwk, ⟨v, hv, fun _ hm ↦ hqs
        (section_sub (hx.legal _ he1 _ hv).sub hvq hm)⟩,
      b.closed hwk hr hrp hrk hrk' hu, b.closed hwk hh hhp hhk hhk' hu, fun x hxl ↦ ?_⟩
    have hqf := (h.legal.mp (hG.subset hqg)).fn
    have ht := (hd _ hxl).imp (fun hy ↦ hy.mono hrq) (fun hy ↦ hy.mono hrq)
    exact (hq.prefix (local_sub he1 hxl) hqf ht).imp (fun hy ↦ hy.mono hqs)
      (fun hy ↦ hy.mono hqs)
  obtain ⟨t, ht, hst, hf⟩ := h.defeat hx.index he1 hs hn hf
  exact ⟨t, ht, fun _ hm ↦ hst (hu _ b.run.start hm), hf⟩

end Run

end TopologyByExample.Forcing.VariableLadders
