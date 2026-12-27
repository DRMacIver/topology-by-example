/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Pseudointersection
public import TopologyByExample.Forcing.Combinatorics.Splitting
public import TopologyByExample.Forcing.MartinAxiom.Statement
import TopologyByExample.Forcing.Cardinals.Continuum
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
import TopologyByExample.Forcing.Preservation.PowerBounds
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.MartinAxiom.Hechler
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
import TopologyByExample.Forcing.MartinAxiom.SouslinTrees

/-!
# A Souslin tree with `MA(σ-centred)` and `𝔠 = ℵ₂`

Over a countable transitive model of `V = L`, the finite support iteration of length `ω₂` of all
`σ`-centred posets of size `ℵ₁` keeps a binary Souslin tree and forces `MA(σ-centred)` and `𝔠 = ℵ₂`
(`exists_ctm_st_ma_sigma_centred`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- Some countable transitive model has a binary Souslin tree and satisfies `MA(σ-centred)` and
`𝔠 = 2^ℵ₁ = ℵ₂`. Hence `𝔭 = 𝔱 = 𝔠` in it, while `𝔟`, `𝔱` and `𝔰` differ from `ℵ₁` and `MA(ℵ₁)`
fails. The proof forces over a model of GCH and `◇` with the finite support iteration of length `ω₂`
of `σ`-centred posets of size at most `ℵ₁`, which keeps the binary Souslin trees of the ground
model. -/
theorem exists_ctm_st_ma_sigma_centred :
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
  obtain ⟨P₂, hCCC₂, hPInj, hP⟩ := exists_forces_martinAxiomAleph1SigmaCentredIn M₀
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  obtain ⟨G, hG, _⟩ := exists_generic M₀ P₂ P₂.one_mem_P
  let MG := (M₀.extend P₂ hG).carrier
  have : TransitiveModel MG := (M₀.extend P₂ hG).model
  obtain ⟨hMA1SC, hT⟩ := hP G hG
  have hST : ExistsBinarySouslinTreeIn MG :=
    ⟨T₀, subset_genericExtension P₂ hG.one_mem hT₀M, hT T₀ hT₀M hST₀⟩
  have hNotB1 : ¬ BoundingNumberEqAleph1In MG :=
    ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMA1SC
  have hNotCH : ¬ CHIn MG := fun hCH => hNotB1 (chIn_implies_boundingNumberEqAleph1In hCH)
  have h2ToPowW : HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH
  have ⟨hPowWTo2, hPow1To2, hNotPowGe⟩ :=
    ccc_aleph2_poset_cardinal_bounds M₀ P₂ hCCC₂ hPInj hGCH hG
  have hC2 : ContinuumEqAleph2In MG := ⟨h2ToPowW, hPowWTo2⟩
  have hMASC : MartinAxiomSigmaCentredIn MG :=
    ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMA1SC hC2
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
