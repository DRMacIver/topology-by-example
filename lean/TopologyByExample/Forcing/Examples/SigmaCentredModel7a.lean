/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Axioms.HechlerBounding
public import TopologyByExample.Forcing.Examples.ModelProfiles
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred

/-!
# A Souslin tree with `MA(σ-centred)` and `𝔠 = ℵ₂`

Over a countable transitive model of `V = L`, the finite support iteration of length `ω₂` of all
`σ`-centred posets of size `ℵ₁` keeps a binary Souslin tree and forces `MA(σ-centred)` and `𝔠 = ℵ₂`
(`exists_ctm_model7a_st_ma_sigma_centred`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- **Model 7a (`ST + MA(σ-centred) + 𝔠 = ℵ₂`):**
Over `L ⊨ GCH + ⋄` (carrying a normal binary Souslin tree `T₀`), forcing with the length-`ω₂`
finite-support iteration of `σ`-centred posets of size `≤ ℵ₁` yields a countable transitive model
of ZFC satisfying all 13 bundled axioms (separating `MA(σ-centred)` from `MA(ℵ₁)` while preserving
a binary Souslin tree by Kunen VII Exercise H10). -/
theorem exists_ctm_model7a_st_ma_sigma_centred :
    ∃ M : CTM.{u},
      ExistsBinarySouslinTreeIn M.carrier ∧
      MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      TowerNumberEqContinuumIn M.carrier ∧
      ¬ BoundingNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqAleph1In M.carrier ∧
      ¬ SplittingNumberEqAleph1In M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier := by
  obtain ⟨M₀, _, hGCH, hDiam⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  obtain ⟨T₀, hT₀M, hST₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hDiam.2
  obtain ⟨book, hBookM, hBookFunc, hBookSC, hBookHit⟩ :=
    exists_sigmaCentred_book_of_gch (M := M₀.carrier) hGCH
  let P₂ :=
    fsIterPoset M₀.carrier book hBookM hBookFunc (aleph2In M₀.carrier) (ZFSet.mem_insert _ _)
  have hCCC₂ : HasCCC M₀.carrier P₂ :=
    fsIter_hasCCC M₀ hBookM hBookFunc (aleph2In M₀.carrier) (ZFSet.mem_insert _ _)
  have hPInj : HasInjectionIn M₀.carrier P₂.P (aleph2In M₀.carrier) :=
    hasInjectionIn_fsDomain_aleph2 (M := M₀.carrier)
  obtain ⟨G, hG, _⟩ := exists_generic M₀ P₂ P₂.one_mem_P
  let MG := (M₀.extend P₂ hG).carrier
  have : TransitiveModel MG := (M₀.extend P₂ hG).model
  have hST : ExistsBinarySouslinTreeIn MG :=
    ⟨T₀, subset_genericExtension P₂ hG.one_mem hT₀M,
      fsIter_sigmaCentred_preserves_binarySouslinTree M₀ hBookM hBookFunc
        (fun β hβ2 hGood Gβ hGβ => (b3_fsIter_isSigmaCentred_iff M₀ hBookM hBookFunc
          (ZFSet.mem_insert_of_mem _ hβ2) (apply_mem_codomain hBookFunc hβ2) hGood.1).mp
          (hBookSC β hβ2 hGood) Gβ hGβ)
        (ZFSet.mem_insert _ _) hG hT₀M hST₀⟩
  have hMA1SC : b3MAaleph1SigmaCentred MG :=
    b3_fsIter_satisfies_MA_aleph1_sigmaCentred M₀ hBookM hBookFunc hBookHit hG
  have hNotB1 : ¬ BoundingNumberEqAleph1In MG :=
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMA1SC
  have hNotCH : ¬ CHIn MG := fun hCH => hNotB1 (chIn_implies_boundingNumberEqAleph1In hCH)
  have h2ToPowW : HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH
  have ⟨hPowWTo2, hPow1To2, hNotPowGe⟩ :=
    ccc_aleph2_poset_cardinal_bounds M₀ P₂ hCCC₂ hPInj hGCH hG
  have hC2 : ContinuumEqAleph2In MG := ⟨h2ToPowW, hPowWTo2⟩
  have hMASC : MartinAxiomSigmaCentredIn MG :=
    b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMA1SC hC2
  have hP1 : PowerAleph1EqContinuumIn MG :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1To2 h2ToPowW
  have hPC : PseudoIntersectionNumberEqContinuumIn MG :=
    martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMASC
  have hTC : TowerNumberEqContinuumIn MG :=
    pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hPC
  have hNotT1 : ¬ TowerNumberEqAleph1In MG := fun hT1 =>
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1 hTC
  have hNotS1 : ¬ SplittingNumberEqAleph1In MG := fun hS1 =>
    hNotT1 (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hS1)
  have hNotMA1 : ¬ MartinAxiomAleph1In MG := fun hMA1 =>
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA1 hST
  have hNotDiam : ¬ DiamondIn MG := fun hD => hNotCH (diamondIn_implies_chIn hD)
  exact ⟨M₀.extend P₂ hG, hST, hMASC, hNotCH, hC2, hP1, hPC, hTC, hNotB1, hNotT1, hNotS1,
    hNotMA1, hNotDiam, hNotPowGe⟩

end TopologyByExample.Forcing
