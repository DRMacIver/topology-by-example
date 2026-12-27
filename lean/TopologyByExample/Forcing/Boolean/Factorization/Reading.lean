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
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily

/-!
# Reading conditions of a two-step forcing

The full pool of names in `ForcedPosetData` represents every condition of
the evaluated order. This works for any second step and any choice of pool.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TwoStep

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {D : ForcedPosetData M P}
  {p q σ τ : ZFSet.{u}}

theorem pair_of_mem {s : ZFSet.{u}} (h : s ∈ (twoStepPoset M P D).P) :
    ∃ p σ, s = ZFSet.pair p σ := by
  obtain ⟨p, -, σ, -, he⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset
    (show s ∈ twoStepP M P D from h))
  exact ⟨p, σ, he⟩

/-- Replacing a name by a pool name works simultaneously under a fixed condition. -/
theorem pool_pair (hp : p ∈ P.P) (hσ : σ ∈ M.carrier) (hn : IsName P.P σ)
    (hf : ForcesMem P p σ D.qP) :
    ∃ τ, ZFSet.pair p τ ∈ twoStepP M P D ∧
      ∀ G, IsGeneric P G → p ∈ G → val G τ = val G σ := by
  obtain ⟨τ, ht, he⟩ := D.B_full p hp σ hσ hn hf
  have htM := trans D.B_mem ht
  have htn := D.B_names _ ht
  have ha := (forcesEq_iff_forall_generic M P hp htM hσ htn hn).mp he
  refine ⟨τ, mem_twoStepP.mpr ⟨hp, ht, (forcesMem_iff_forall_generic M P hp htM
    D.Q_P_mem htn D.Q_P_name).mpr fun G hG hg ↦ ?_⟩, ha⟩
  rw [ha G hG hg]
  exact (truth_mem hG hσ D.Q_P_mem hn D.Q_P_name).mpr ⟨p, hg, hf⟩

variable {G : Set ZFSet.{u}} (hG : IsGeneric P G)

theorem eval_mem (hs : ZFSet.pair p σ ∈ twoStepP M P D) (hp : p ∈ G) :
    val G σ ∈ (D.eval hG).P := by
  obtain ⟨-, ht, hf⟩ := mem_twoStepP.mp hs
  rw [D.eval_P hG]
  exact (truth_mem hG (trans D.B_mem ht) D.Q_P_mem (D.B_names _ ht) D.Q_P_name).mpr
    ⟨p, hp, hf⟩

theorem exists_pair_of_eval_mem (hq : q ∈ (D.eval hG).P) :
    ∃ p ∈ G, ∃ σ, ZFSet.pair p σ ∈ twoStepP M P D ∧ val G σ = q := by
  have hm : q ∈ genericExtension M.carrier P.P G :=
    (M.extend P hG).model.trans (D.eval hG).P_mem hq
  obtain ⟨σ, hσ, hn, rfl⟩ := hm
  rw [D.eval_P hG] at hq
  obtain ⟨p, hp, hf⟩ := (truth_mem hG hσ D.Q_P_mem hn D.Q_P_name).mp hq
  obtain ⟨τ, ht, he⟩ := pool_pair (D := D) (hG.subset hp) hσ hn hf
  exact ⟨p, hp, τ, ht, he _ hG hp⟩

theorem eval_le_iff (hσ : σ ∈ D.B) (hτ : τ ∈ D.B) :
    (D.eval hG).Le (val G σ) (val G τ) ↔
      ∃ r ∈ G, ForcesMem P r (opairName P.one σ τ) D.qLe := by
  have h := truth_mem hG (opairName_mem P.one_mem (trans D.B_mem hσ) (trans D.B_mem hτ))
    D.Q_le_mem (isName_opairName P.one_mem_P (D.B_names _ hσ) (D.B_names _ hτ)) D.Q_le_name
  rw [val_opairName hG.one_mem, ← D.eval_le hG] at h
  exact h

theorem eval_le (hl : (twoStepPoset M P D).Le (ZFSet.pair p σ) (ZFSet.pair q τ))
    (hp : p ∈ G) : (D.eval hG).Le (val G σ) (val G τ) := by
  obtain ⟨hs, ht, -, hf⟩ := twoStepPoset_le_iff.mp hl
  exact (eval_le_iff hG (mem_twoStepP.mp hs).2.1
    (mem_twoStepP.mp ht).2.1).mpr ⟨p, hp, hf⟩

end TopologyByExample.Forcing.TwoStep
