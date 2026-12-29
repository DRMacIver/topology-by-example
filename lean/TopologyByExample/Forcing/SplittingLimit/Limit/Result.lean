/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Limit.Transition

/-!
# Good traces at limits

For each move use a generic extension containing the prescribed prefix. The master
conditions at that stage ensure the extended system has enough good submodels.
The prefix is itself good, giving the two hypotheses for the local tests there.
The resulting countable search in the ground model has a run whose generated
trace satisfies all the tests at the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtLimit

open TransitiveModel CSIter FarRelationRows PPointLimit NoNewReals SplittingLimit.Frame

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {o H J θ₀ θ K X n a b p g v T : ZFSet.{u}}
  (h : AtLimit S o H J θ₀ θ K X n a)
include h

theorem plays (hv : Schedule M.carrier K v)
    (hg : GoodWith S K n a b p g (goodTraces M.carrier H J K)) :
    (h.search hv hg).Plays (csIterPoset M S h.stage) H J θ₀ K move := by
  intro R hR m hm x hx
  obtain ⟨c, t, u, rfl⟩ := stateWith_cases hx
  have hx' := (h.ctx.mem_statesWith h.stage).mp hx
  obtain ⟨hcK, hca, htk, -, -, hf, -, -, q, hq, _, hqc, hqu, -⟩ := hx'.1
  have hc := h.stage_mem hca
  have hc' := ZFSet.mem_insert_of_mem κ hc
  let Q := before S hc
  obtain ⟨G, hG, hqG⟩ := exists_generic M Q ((mem_stage hc').mpr ⟨hq, hqc⟩)
  have hF : GenFor Q K G := ⟨q, hqG, (genAt_iff hc').mp (hf.genAt hq hqc hqu)⟩
  have hsub : ∀ s ∈ u, s ∈ G := by
    intro s hs
    have hle := (le_stage hc' hqc (hf.sub _ hs).2.2).mpr (hqu _ hs)
    exact hG.upward hqG hle.mem_right hle
  obtain ⟨C, _, _, _, hB⟩ := h.ctx.base.base hc hcK
  let N := genericSubmodel Q K G
  let l := extension_stage h.ctx.iter.proper hc' (h.keep c hca hc) hG
  have hN : Model (M.extend Q hG).carrier θ₀ N := by
    obtain ⟨r, hr, hh⟩ := hF
    exact model_extend hG l.one hB.model hB.P_mem hB.le_mem hB.pow hh hr
  have hs : K ⊆ N := fun _ hk ↦ hB.sub hG hk
  have hgood := (mem_goodTraces hB.model.elem.1).mp hx'.2
  have hu := hgood.2.extend hG hB hF l (full S).P_mem
    (fun _ hp ↦ ((mem_stage hc').mp hp).1) h.data.names h.system.reg hgood.1.1 hsub
    (meets_stage hc' hf)
  have hr := (h.many c hca hc).rich hG l h.system.mem h.system.reg
  have hframe := h.frame _ hR
  have hframe' := hframe.extend l hs hN
  have hgen : genericSet Q G ∈ N :=
    (mem_genericSubmodel_iff Q hG.one_mem).mpr ⟨_, gDot_mem_model hB.model hB.one_mem hB.P_mem,
      isName_gDot Q.one_mem_P, val_gDot hG.toIsFilter⟩
  have he := allowed_mem hframe hG hN hs hcK htk hgen
  have hd := allowed_decides (p := t) hframe
    ((csIter_isOrdinal S h.stage).isTransitive _ hca) hG l
  exact ⟨_, _, l, N, hN, hs, height_extend hG hB hF l.one, hu,
    _, hframe'.single_internal he,
    hframe'.single_visible hr (hN.trans he) allowed_sub hd,
    fun D hD ↦ h.transition hv hg hx' hm hsub hD
      (h.reflected hx' hG hsub hF hB hN he hD.mem)⟩

theorem run (hi : Instructions M.carrier T H J) :
    LimitRun S K n a (goodTraces M.carrier H J K) := by
  intro b p g hg
  have hk := h.ctx.base.model.elem
  obtain ⟨v, hv⟩ := exists_schedule hk.1 hk.2.1 h.mem
  obtain ⟨f, hf, he⟩ := (h.plays hv hg).run h.frame hv rfl h.zero hi (h.total hv hg)
  refine ⟨f, hf.mem, fun i ↦ apply f (zfNat i), fun i ↦ apply v (zfNat i),
    hf.graph, fun i ↦ hf.state (zfNat_mem_omega i), hf.first,
    fun i ↦ hf.step _ (zfNat_mem_omega i), hv.late, ?_⟩
  intro gl hm hgen
  have hh := generates hf hgen
  exact (mem_goodTraces hk.1).mpr ⟨⟨hm, fun t ht ↦ ((hh t).mp ht).1⟩, he _ hh⟩

end TopologyByExample.Forcing.SplittingLimit.AtLimit
