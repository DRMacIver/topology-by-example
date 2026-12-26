/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.NyikosExtensions.Rigid

/-!
# Tzannes's question C65 under Martin's axiom and failure of CH

Apply the ℝ-rigid Nyikos space theorem of Bardyla, Nyikos and Zdomskyy.
Martin's axiom implies 𝔭 = 𝔠, hence 𝔟 = 𝔰 = 𝔠. The failure of CH supplies
the strict inequality ℵ₁ < 𝔠 needed in the construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.NyikosExtensions

open SetTheory PearlTopologyProceedings1

/-- TBE-OP-3708 under Martin's axiom and the failure of CH. -/
theorem tzannes_of_ma_not_ch (h : MartinsAxiom ∧ continuum.{0} ≠ ℵ₁) :
    PearlC65RegularCountablyCompactOnlyConstantReals := by
  have hp := pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred
    (martinsAxiomSigmaCentred_of_martinsAxiom h.1)
  obtain ⟨X, t, hx, _, hs, hf, hc, hr⟩ := Nyikos.exists_rigid_nyikos
    (CardinalCharacteristics.boundingNumber_eq_continuum_of_p_eq_c hp)
    (CardinalCharacteristics.splittingNumber_eq_continuum_of_p_eq_c hp)
    (lt_of_le_of_ne aleph_one_le_continuum h.2.symm)
  exact ⟨X, t, hx, inferInstance, inferInstance, hf, hs, hc,
    fun f h ↦ hr.apply_eq_apply ⟨f, h⟩⟩

/-- TBE-OP-3708 under MA(ℵ₁) and 𝔠 = ℵ₂. -/
theorem tzannes_of_ma_aleph_one (h : MartinsAxiomKappa ℵ₁ ∧ continuum.{0} = aleph 2) :
    PearlC65RegularCountablyCompactOnlyConstantReals := by
  have hc : continuum.{0} = Order.succ ℵ₁ := by rw [h.2, succ_aleph]; norm_num
  refine tzannes_of_ma_not_ch ⟨fun κ hκ ↦ martinsAxiomKappa_of_le h.1 ?_, ?_⟩
  · exact Order.lt_succ_iff.mp (hκ.trans_eq hc)
  exact hc.trans_ne (Order.lt_succ _).ne'

end TopologyByExample.OpenProblems.Solutions.NyikosExtensions
