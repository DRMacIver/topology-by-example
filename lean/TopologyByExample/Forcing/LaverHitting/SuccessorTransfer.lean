/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.SuccessorQuotient
public import TopologyByExample.Forcing.LaverHitting.SuccessorMix

/-!
# Pulling a hit back to the two-step order

Predensity gives compatible conditions in the iterand and a table index
belonging to the hitting set. Strengthen the first coordinate to witness all
three facts together, including membership of the index in the hitting set.

The comparison with a common extension adapts the countable support proof
written by Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHitting.Successor

open TransitiveModel PPointLimit

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
  {θ N q S T H F u d a b i : ZFSet.{u}} {K : Set ZFSet.{u}}

private theorem common (hk : IsGeneric P K) (hu : u ∈ K) (ha : a ∈ K)
    (hud : ZFSet.pair u d ∈ twoStepP M P Q) (hab : ZFSet.pair a b ∈ twoStepP M P Q)
    (hc : (Q.eval hk).Compat (val K d) (val K b))
    (hh : H ∈ M.carrier) (hn : IsName P.P H) (hi : i ∈ ZFSet.omega) (hiv : i ∈ val K H) :
    ∃ p σ, (twoStepPoset M P Q).Le (ZFSet.pair p σ) (ZFSet.pair u d) ∧
      (twoStepPoset M P Q).Le (ZFSet.pair p σ) (ZFSet.pair a b) ∧
      ForcesMem P p (check P.one i) H := by
  obtain ⟨w, hw, hwd, hwb⟩ := hc
  obtain ⟨τ, ht, htn, htv⟩ := (M.extend P hk).model.trans (Q.eval hk).P_mem hw
  obtain ⟨c, hc, hcf⟩ := (truth_mem hk ht Q.Q_P_mem htn Q.Q_P_name).mp
    (by rw [htv, ← Q.eval_P hk]; exact hw)
  obtain ⟨σ, hs, hse⟩ := Q.B_full c (hk.subset hc) τ ht htn hcf
  have hsm := trans Q.B_mem hs
  have hsv := ((truth_eq hk hsm ht (Q.B_names _ hs) htn).mpr ⟨c, hc, hse⟩).trans htv
  obtain ⟨r, hr, hrf⟩ := (truth_mem hk hsm Q.Q_P_mem (Q.B_names _ hs) Q.Q_P_name).mp
    (by rw [hsv, ← Q.eval_P hk]; exact hw)
  have compare (t) (ht' : t ∈ Q.B) (hle : (Q.eval hk).Le w (val K t)) :=
    (truth_mem hk (opairName_mem P.one_mem hsm (trans Q.B_mem ht')) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names _ hs) (Q.B_names _ ht')) Q.Q_le_name).mp
      (by rw [val_opairName hk.one_mem, hsv, ← Q.eval_le hk]; exact hle)
  obtain ⟨s, hs', hsd⟩ := compare d (mem_twoStepP.mp hud).2.1 hwd
  obtain ⟨t, ht', htb⟩ := compare b (mem_twoStepP.mp hab).2.1 hwb
  obtain ⟨j, hj, hf⟩ := (truth_mem hk (check_mem P.one_mem (trans omega_mem hi)) hh
    (isName_check P.one_mem_P i) hn).mp (by rwa [val_check hk.one_mem])
  obtain ⟨x, hx, hxu, hxa⟩ := hk.directed hu ha
  obtain ⟨y, hy, hys, hyt⟩ := hk.directed hs' ht'
  obtain ⟨z, hz, hzr, hzj⟩ := hk.directed hr hj
  obtain ⟨l, hl, hlx, hly⟩ := hk.directed hx hy
  obtain ⟨p, hp, hpl, hpz⟩ := hk.directed hl hz
  have hps : ZFSet.pair p σ ∈ twoStepP M P Q :=
    mem_twoStepP.mpr ⟨hk.subset hp, hs, hrf.mono (hpz.trans hzr)⟩
  exact ⟨p, σ, twoStepPoset_le_iff.mpr ⟨hps, hud, hpl.trans (hlx.trans hxu),
    hsd.mono (hpl.trans (hly.trans hys))⟩,
    twoStepPoset_le_iff.mpr ⟨hps, hab, hpl.trans (hlx.trans hxa),
      htb.mono (hpl.trans (hly.trans hyt))⟩, hf.mono (hpz.trans hzj)⟩

/-- Densely below the chosen two-step condition one can witness a hit. -/
theorem transfer (h : Model M.carrier θ N) (ho : P.one ∈ N) (ha : twoStepP M P Q ∈ N)
    (hf : F ∈ N) (hs : F ⊆ ZFSet.prod (twoStepP M P Q) ZFSet.omega)
    (hu : UnboundedTable (twoStepPoset M P Q) F) (hh : H ∈ M.carrier) (hn : IsName P.P H)
    (hg : ∀ K (hk : IsGeneric P K), q ∈ K →
      Good (Q.eval hk) (genericSubmodel P N K) (val K S) (val K T) (val K H))
    (hle : (twoStepPoset M P Q).Le (ZFSet.pair u d) (ZFSet.pair q S)) :
    ∃ p σ a b i, (twoStepPoset M P Q).Le (ZFSet.pair p σ) (ZFSet.pair u d) ∧
      (twoStepPoset M P Q).Le (ZFSet.pair p σ) (ZFSet.pair a b) ∧
      ZFSet.pair (ZFSet.pair a b) i ∈ F ∧ ZFSet.pair p i ∈ positive P H := by
  obtain ⟨hud, hqs, huq, hds⟩ := twoStepPoset_le_iff.mp hle
  obtain ⟨K, hk, huk⟩ := exists_generic M P huq.mem_left
  have hqk := hk.upward huk huq.mem_right huq
  have hd := (mem_twoStepP.mp hud).2.1
  have hS := (mem_twoStepP.mp hqs).2.1
  have hval : (Q.eval hk).Le (val K d) (val K S) := by
    change ZFSet.pair _ _ ∈ (Q.eval hk).le
    rw [Q.eval_le hk, ← val_opairName hk.one_mem]
    exact (truth_mem hk (opairName_mem P.one_mem (trans Q.B_mem hd) (trans Q.B_mem hS))
      Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names _ hd) (Q.B_names _ hS))
      Q.Q_le_name).mpr ⟨u, huk, hds⟩
  obtain ⟨E, he, heu, heq⟩ := quotient Q h ho ha hf hs hu hk
  obtain ⟨x, hx, hc⟩ := (hg K hk hqk).2.2 E he heu _ hval
  obtain ⟨-, i, hi, hxi⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨a, hak, b, hfi, rfl⟩ := heq x i hxi
  obtain ⟨hab, hi'⟩ := ZFSet.pair_mem_prod.mp (hs hfi)
  obtain ⟨p, σ, hp, hpa, hpos⟩ := common Q hk huk hak hud hab hc hh hn hi' hi
  exact ⟨p, σ, a, b, i, hp, hpa, hfi,
    pair_positive.mpr ⟨(mem_twoStepP.mp hp.mem_left).1, hi', hpos⟩⟩

end TopologyByExample.Forcing.LaverHitting.Successor
