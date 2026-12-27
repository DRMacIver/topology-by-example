/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Finset.Max
import Mathlib.Tactic.TypeStar
public import TopologyByExample.Forcing.Examples.DominatingNumberBase
public import TopologyByExample.Forcing.Random.Bounding
public import TopologyByExample.Forcing.Random.ChainCondition
public import TopologyByExample.Forcing.Random.Poset
public import TopologyByExample.Forcing.Random.Reals

/-!
# The model with `ℵ₂` random reals

Adding `ℵ₂` random reals to the constructible universe gives a model of `𝔡 = ℵ₁ < 𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ### Model 9: Random-Real Extension `L[Random(ω₂)]` -/

/-- Forcing with `randomPoset` of length `ω₂` over `L ⊨ GCH` yields
a countable transitive model of ZFC separating `𝔡 = ℵ₁ < 𝔠 = ℵ₂` from both `L` (where `CH` holds)
and Cohen Model 2 `L[Add(ω, ω₂)]` (where `𝔟 = 𝔰 = ℵ₁ < 𝔡 = ℵ₂`):
- True: `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, `𝔡 = ℵ₁`, `𝔟 = ℵ₁`, `𝔰 = ℵ₁`, `𝔱 = ℵ₁`.
- False: `CH`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`, `𝔱 = 𝔠`, `𝔭 = 𝔠`, `MA(σ-centred)`, `MA(ℵ₁)`,
  `♢`. -/
theorem exists_ctm_model9_random_aleph2 :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      DominatingNumberEqAleph1In M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier ∧
      ¬ DiamondIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  have hD1₀ : DominatingNumberEqAleph1In M₀.carrier := chIn_implies_dominatingNumberEqAleph1In hCH₀
  let κ := aleph2In M₀.carrier
  have hκM : κ ∈ M₀.carrier := aleph2In_mem
  have hωκ : ZFSet.omega.{u} ⊆ κ := omega_subset_alephNatIn 2
  let poset := randomPoset M₀.carrier κ hκM hωκ
  have hccc : HasCCC M₀.carrier poset := randomPoset_hasCCC (M := M₀.carrier) hκM hωκ
  have hPInj : HasInjectionIn M₀.carrier poset.P (aleph2In M₀.carrier) :=
    randomPoset_P_inj_aleph2_of_gch (M := M₀.carrier) hGCH
  have hProdInj : HasInjectionIn M₀.carrier (ZFSet.prod κ ZFSet.omega.{u}) κ :=
    hasInjectionIn_infinite_ord_prod_omega hκM isOrdinal_aleph2In hωκ
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  let MG := (M₀.extend poset hG).carrier
  have h2Eq : aleph2In MG = aleph2In M₀.carrier := ccc_aleph2In_eq M₀ poset hccc hG
  have hRealsGe : HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega.{u}) :=
    h2Eq.symm ▸ randomPoset_adds_kappa_reals M₀ hκM hωκ hProdInj hG
  obtain ⟨hRealsLe, hPow1Le, hNotPowGe⟩ :=
    ccc_aleph2_poset_cardinal_bounds M₀ poset hccc hPInj hGCH hG
  have hC2 : ContinuumEqAleph2In MG := ⟨hRealsGe, hRealsLe⟩
  have hP1 : PowerAleph1EqContinuumIn MG :=
    hasInjectionIn_trans (M := MG) (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1Le hRealsGe
  have hNotCH : ¬ CHIn MG := continuumEqAleph2In_implies_not_chIn hC2
  have hD1 : DominatingNumberEqAleph1In MG :=
    randomPoset_preserves_dominatingNumberEqAleph1 M₀ hκM hωκ hG hD1₀
  have hB1 : BoundingNumberEqAleph1In MG :=
    dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hD1
  have hS1 : SplittingNumberEqAleph1In MG :=
    dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hD1
  have hT1 : TowerNumberEqAleph1In MG :=
    splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hS1
  have hNotTC : ¬ TowerNumberEqContinuumIn MG :=
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn MG := fun h =>
    hNotTC (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn h)
  have hNotMASig : ¬ MartinAxiomSigmaCentredIn MG := fun h =>
    hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn h)
  have hNotMA1 : ¬ MartinAxiomAleph1In MG := fun h =>
    martinAxiomAleph1In_implies_not_dominatingNumberEqAleph1In h hD1
  have hNotDiam : ¬ DiamondIn MG := fun h => hNotCH (diamondIn_implies_chIn h)
  exact ⟨M₀.extend poset hG, hNotCH, hC2,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hC2,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hC2,
    hNotPowGe, hP1, hD1, hB1, hS1, hT1, hNotTC, hNotPC, hNotMASig, hNotMA1, hNotDiam⟩

end TopologyByExample.Forcing
