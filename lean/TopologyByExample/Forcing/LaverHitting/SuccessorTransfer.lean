/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.LaverHitting.SuccessorSwap
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily

/-!
# Pulling a hit back to the two-step order

Suppose that the second coordinates of two conditions of a two-step iteration are compatible in the
extension, and that an index belongs to the value of a name there. Strengthen the first coordinate
to witness both facts together.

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
  {H u d a b i : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- A common extension of two conditions which forces the index into the set. -/
theorem common (hk : IsGeneric P K) (hu : u ∈ K) (ha : a ∈ K)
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

end TopologyByExample.Forcing.LaverHitting.Successor
