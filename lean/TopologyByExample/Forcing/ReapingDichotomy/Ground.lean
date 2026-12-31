/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ReapingDichotomy.Axiom
import TopologyByExample.Forcing.Combinatorics.DiamondCH
import TopologyByExample.Forcing.PPoint.CH
import TopologyByExample.Forcing.ProperTreeAxiom.Ground

/-!
# A small reaping family and the proper forcing axiom preserving a P-point

First force diamond while preserving a supercompact cardinal. Start the proper
iteration with a P-point in this model of CH. Its old members form a reaping
family of size at most ℵ₁ in the final extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A P-point is small in rank relative to a supercompact cardinal. -/
theorem IsPPointIn.mem_vStageIn {M : CTM.{u}} {κ W : ZFSet.{u}}
    (h : IsPPointIn M.carrier W) (hSC : IsSupercompactIn M.carrier κ) :
    W ∈ vStageIn M.carrier κ := by
  have hc := hSC.2.2.1.1
  exact subset_mem_vStageIn hSC.1 hc h.mem
    (fun _ ha ↦ (mem_powersetIn TransitiveModel.omega_mem).mpr ⟨h.mem_model ha, h.subset ha⟩)
    (powersetIn_mem_vStageIn hSC.1 hSC.2.1 hc (mem_vStageIn_of_mem hSC hSC.2.1))

/-- Relative to a supercompact cardinal, reaping holds together with the
proper forcing axiom for posets preserving one fixed P-point. -/
theorem exists_ctm_reaping_properPPoint (M : CTM.{u}) {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) :
    ∃ (N : CTM.{u}) (W : ZFSet.{u}), MillerReapingIn N.carrier ∧
      ProperPPointAxiomIn W N.carrier := by
  obtain ⟨P, G, hG, -, hκ, hD, -⟩ := exists_supercompact_coherent_souslin M hSC
  let L := M.extend P hG
  have hCH : CHIn L.carrier := diamondIn_implies_chIn hD
  obtain ⟨W, hW⟩ := exists_pPoint_of_ch hCH
  have hb : IsPPointIn L.carrier (generatedPPoint L.carrier W) := hW.generated_eq.symm ▸ hW
  obtain ⟨Q, H, hH, hp, -, h, ha⟩ := isIterable_pPointBaseF.exists_keepingAxiom L
    hκ (hW.mem_vStageIn hκ) ((holds_pPointBaseF_iff hW.mem).mpr hb)
  have hw : W ∈ (L.extend Q hH).carrier := subset_genericExtension _ hH.one_mem hW.mem
  have hu := (holds_pPointBaseF_iff hw).mp h
  exact ⟨L.extend Q hH, W, hW.reaping hCH hp hH (hu.generates_base hw), hw, hu, ha⟩

end TopologyByExample.Forcing
