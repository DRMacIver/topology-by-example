/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Systems

/-!
# Passing the collapse alternatives to the shorter domains

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch

variable {T L : Type} [LinearOrder T] [LinearOrder L] {R : Ground T}
    {s : Scale T L} {F : Set (Frame T)} {M N : Frame T} {D : ℕ → Query}
    {b d e : T} {p : List T}

theorem Covers.returns [WellFoundedLT T] (hc : Covers M D p b) (hd : Tests D)
    (hm : System R M) (hb : R.bound < b) (he : b ≤ e)
    {w} (hw : Inside M.carrier w) (hr : Returns R s F M w) :
    ∃ v, Inside (Iio b) v ∧
      Returns R s (lowerFamily R F D e) (chart M D p b) v := by
  obtain ⟨a, v, hv, h⟩ := hc.word hw
  refine ⟨v, hv, fun K hk hl hi hu ↦ ?_⟩
  let H := span M D p K
  have hs : K ⊆ H := subset_span
  have ht : K ⊆ M.carrier := hk.trans hc.sub
  have hsub : H ⊆ M.carrier := span_sub hc.params ht
  have hc' : ClosedFor M D H := span_closed hc.params ht
  have hp : Inside H p := param_span
  have hw' : Inside H w :=
    ((closed_iff hc' hd hsub hp (hi.mono hs)).mp h).inside hp (hi.mono hs)
  have hB : Iic R.bound ⊆ H := hl.trans hs
  rcases hr H hsub hB hw' (hc'.witnesses hd.contains) with h' | ⟨ha, N, hN, π, hg⟩
  · exact Or.inl (hc.earlier hd hk hu h')
  obtain ⟨hc'', hg'⟩ := hc.copy hd hk hu (fun c ↦ hl (hm.names c)) hg
  have hf := hg.order.fixed (hB le_rfl) (Iio_subset_Iic_self.trans hB)
  have hb' : b ∈ H := hp _ hc.bound
  have hlt : R.bound < π b := hf.symm.trans_lt (hg.order.strict (hB le_rfl) hb' hb)
  have hle : π b ≤ e := (hg.order.le hb').trans he
  exact Or.inr ⟨hc.reaches ha, _, ⟨N, hN, _, _, hlt, hle, hc'', rfl⟩, π, hg'⟩

theorem Family.shorten [WellFoundedLT T] (h : Family R s d F) (hd : Tests D)
    (hn : (lowerFamily R F D e).Nonempty)
    (hp : ∀ M ∈ F, ∀ c ∈ M.carrier, c < e → Pulls R M D c) :
    Family R s e (lowerFamily R F D e) := by
  refine ⟨hn, ?_, ?_, ?_⟩
  · rintro _ ⟨M, _, b, _, _, he, _, rfl⟩
    exact Iio_subset_Iio he
  · rintro _ ⟨M, hm, b, p, hb, he, hc, rfl⟩
    exact (h.system M hm).chart_system hc hb fun c hlt ↦
      hp M hm c (hc.sub hlt) (hlt.trans_le he)
  · rintro _ ⟨M, hm, b, p, hb, he, hc, rfl⟩
    obtain ⟨w, hw, hr⟩ := h.returns M hm
    exact hc.returns hd (h.system M hm) hb he hw hr

end TopologyByExample.Approachability
