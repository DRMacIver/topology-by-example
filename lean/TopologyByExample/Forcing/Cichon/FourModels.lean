/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Random.CantorReals
public import TopologyByExample.Forcing.Random.Cylinders
public import TopologyByExample.Forcing.Random.FiniteExhaustion
public import TopologyByExample.Forcing.Random.MeasureAlgebra
public import TopologyByExample.Forcing.Random.Sierpinski
public import TopologyByExample.Forcing.Random.SouslinTrees
public import TopologyByExample.Forcing.Random.Uniformity
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FieldSimp

/-!
# Four models for Cichoń's diagram

The values of `cov(ℳ)`, `non(ℳ)`, `𝔟` and `𝔡`, and the existence of Luzin sets, Sierpiński sets and
Souslin trees, in the constructible universe, in the Cohen and random models and under Martin's
axiom.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver. Codex (OpenAI's AI model) extended the two forcing profiles under
the same direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section FourUniverses

/-- A model of `V = L`. `CH` and `♢` hold, there are a binary Souslin tree, a Luzin set and a
Sierpiński set, and `𝔟`, `𝔡`, `cov(ℳ)` and `non(ℳ)` are all `ℵ₁`. -/
theorem exists_ctm_constructible_cichon_profile :
    ∃ M : CTM.{u},
      CHIn M.carrier ∧
      DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      DominatingNumberEqAleph1In M.carrier ∧
      MeagreCoveringEqAleph1In M.carrier ∧
      MeagreUniformityEqAleph1In M.carrier ∧
      ExistsLuzinSetIn M.carrier ∧
      ExistsSierpinskiSetIn M.carrier := by
  obtain ⟨M, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  have hD1 : DominatingNumberEqAleph1In M.carrier := chIn_implies_dominatingNumberEqAleph1In hCH
  exact ⟨M, hCH, hD, diamondIn_implies_existsBinarySouslinTreeIn hD,
    chIn_implies_boundingNumberEqAleph1In hCH, hD1,
    dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hD1,
    existsLuzinSetIn_implies_meagreUniformityEqAleph1In (chIn_implies_existsLuzinSetIn hCH),
    chIn_implies_existsLuzinSetIn hCH, chIn_implies_existsSierpinskiSetIn hCH⟩

/-- Adding `ℵ₂` Cohen reals to a model of `V = L` gives a model of `𝔠 = ℵ₂` with `𝔟 = non(ℳ) = ℵ₁`,
`𝔡 > ℵ₁` and `cov(ℳ) > ℵ₁`. It has a binary Souslin tree and a Luzin set, but no Sierpiński set. -/
theorem exists_ctm_cohen_cichon_profile :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      ¬ DominatingNumberEqAleph1In M.carrier ∧
      ¬ MeagreCoveringEqAleph1In M.carrier ∧
      MeagreUniformityEqAleph1In M.carrier ∧
      ExistsLuzinSetIn M.carrier ∧
      ¬ ExistsSierpinskiSetIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  let κ := aleph2In M₀.carrier
  let poset := cohenPoset M₀.carrier κ aleph2In_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨hC2, hP1, hNotCH, _⟩ := cohenPoset_aleph2_cardinal_axioms M₀ hGCH hG
  have hPInj : HasInjectionIn M₀.carrier poset.P (aleph2In M₀.carrier) :=
    hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  obtain ⟨_, _, hNotPowGe⟩ := ccc_aleph2_poset_cardinal_bounds M₀ poset
    (cohenPoset_hasCCC aleph2In_mem) hPInj hGCH hG
  have h1Sub : aleph1In M₀.carrier ⊆ κ := fun _ hx =>
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hx
  exact ⟨M₀.extend poset hG, hNotCH, hC2, hP1, hNotPowGe,
    cohenPoset_preserves_splitting_aleph1 M₀ hCH₀ aleph2In_mem hG,
    ⟨S₀, subset_genericExtension poset hG.one_mem hS₀M,
      cohenPoset_preserves_binarySouslinTree M₀ aleph2In_mem hG hS₀M hS₀⟩,
    cohenPoset_preserves_boundingNumberEqAleph1 M₀ hCH₀ aleph2In_mem hG,
    cohenPoset_aleph2_not_dominatingNumberEqAleph1In M₀ hG,
    cohenPoset_not_meagreCoveringEqAleph1In M₀ aleph2In_mem
      (not_hasInjectionIn_aleph2In_aleph1In (M := M₀.carrier)) hG,
    cohenPoset_meagreUniformityEqAleph1In M₀ aleph2In_mem h1Sub hG,
    cohenPoset_existsLuzinSetIn M₀ aleph2In_mem h1Sub hG,
    cohenPoset_not_existsSierpinskiSetIn M₀ aleph2In_mem
      (not_hasInjectionIn_aleph2In_aleph1In (M := M₀.carrier)) hG⟩

/-- Adding `ℵ₂` random reals to a model of `V = L` gives a model of `𝔠 = ℵ₂` with
`𝔟 = 𝔡 = cov(ℳ) = ℵ₁` and `non(ℳ) > ℵ₁`. It has a binary Souslin tree and a Sierpiński set, but no
Luzin set. -/
theorem exists_ctm_random_cichon_profile :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      DominatingNumberEqAleph1In M.carrier ∧
      MeagreCoveringEqAleph1In M.carrier ∧
      ¬ MeagreUniformityEqAleph1In M.carrier ∧
      ¬ ExistsLuzinSetIn M.carrier ∧
      ExistsSierpinskiSetIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  have hD1₀ : DominatingNumberEqAleph1In M₀.carrier := chIn_implies_dominatingNumberEqAleph1In hCH₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  let κ := aleph2In M₀.carrier
  have hκM : κ ∈ M₀.carrier := aleph2In_mem
  have hωκ : ZFSet.omega.{u} ⊆ κ := omega_subset_alephNatIn 2
  have h1Sub : aleph1In M₀.carrier ⊆ κ := fun _ hx =>
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hx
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
  have hP1 : PowerAleph1EqContinuumIn MG :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1Le hRealsGe
  have hC2 : ContinuumEqAleph2In MG := ⟨hRealsGe, hRealsLe⟩
  have hD1 : DominatingNumberEqAleph1In MG :=
    randomPoset_preserves_dominatingNumberEqAleph1 M₀ hκM hωκ hG hD1₀
  exact ⟨M₀.extend poset hG, continuumEqAleph2In_implies_not_chIn hC2, hC2, hP1, hNotPowGe,
    dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hD1,
    ⟨S₀, subset_genericExtension poset hG.one_mem hS₀M,
      randomPoset_preserves_binarySouslinTree M₀ hκM hωκ hG hS₀M hS₀⟩,
    dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hD1, hD1,
    dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hD1,
    randomPoset_not_meagreUniformityEqAleph1In M₀ hκM hωκ (fun _ h => h) hProdInj hG,
    randomPoset_not_existsLuzinSetIn M₀ hκM hωκ (fun _ h => h) hProdInj hG,
    randomPoset_existsSierpinskiSetIn M₀ hκM hωκ h1Sub hProdInj hG⟩

/-- There is a model of `MA(ℵ₁)` and `𝔠 = ℵ₂`. In it `𝔟`, `𝔡`, `cov(ℳ)` and `non(ℳ)` are larger than
`ℵ₁`, and there are no binary Souslin trees, no Luzin sets and no Sierpiński sets. -/
theorem exists_ctm_ma_aleph1_cichon_profile :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      MartinAxiomAleph1In M.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ BoundingNumberEqAleph1In M.carrier ∧
      ¬ DominatingNumberEqAleph1In M.carrier ∧
      ¬ MeagreCoveringEqAleph1In M.carrier ∧
      ¬ MeagreUniformityEqAleph1In M.carrier ∧
      ¬ ExistsLuzinSetIn M.carrier ∧
      ¬ ExistsSierpinskiSetIn M.carrier := by
  obtain ⟨M, hNotCH, hC2, _, _, _, _, hNotB1, _, _, _, hNotST, _, hMA⟩ :=
    exists_ctm_ma_aleph1_profile.{u}
  have hNotCov : ¬ MeagreCoveringEqAleph1In M.carrier :=
    martinAxiomAleph1In_implies_not_meagreCoveringEqAleph1In hMA
  have hNotNon : ¬ MeagreUniformityEqAleph1In M.carrier := fun h =>
    hNotB1 (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In h)
  exact ⟨M, hNotCH, hC2, hMA, hNotST, hNotB1,
    martinAxiomAleph1In_implies_not_dominatingNumberEqAleph1In hMA, hNotCov, hNotNon,
    fun h => hNotNon (existsLuzinSetIn_implies_meagreUniformityEqAleph1In h),
    fun h => hNotCov (existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In h)⟩

/-- Four models realise all four combinations of truth values of `cov(ℳ) = ℵ₁` and `non(ℳ) = ℵ₁`.
In each of them there is a Sierpiński set iff `cov(ℳ) = ℵ₁`, and a Luzin set iff `non(ℳ) = ℵ₁`. The
truth values of `cov(ℳ) = ℵ₁` and `non(ℳ) = ℵ₁` are:
* `L`: `(true, true)`
* Cohen: `(false, true)`
* Random: `(true, false)`
* `MA(ℵ₁)`: `(false, false)`. -/
theorem four_universes_cichon_separation :
    (∃ M : CTM.{u}, MeagreCoveringEqAleph1In M.carrier ∧ MeagreUniformityEqAleph1In M.carrier ∧
      ExistsSierpinskiSetIn M.carrier ∧ ExistsLuzinSetIn M.carrier) ∧
    (∃ M : CTM.{u}, ¬ MeagreCoveringEqAleph1In M.carrier ∧ MeagreUniformityEqAleph1In M.carrier ∧
      ¬ ExistsSierpinskiSetIn M.carrier ∧ ExistsLuzinSetIn M.carrier) ∧
    (∃ M : CTM.{u}, MeagreCoveringEqAleph1In M.carrier ∧ ¬ MeagreUniformityEqAleph1In M.carrier ∧
      ExistsSierpinskiSetIn M.carrier ∧ ¬ ExistsLuzinSetIn M.carrier) ∧
    (∃ M : CTM.{u}, ¬ MeagreCoveringEqAleph1In M.carrier ∧ ¬ MeagreUniformityEqAleph1In M.carrier ∧
      ¬ ExistsSierpinskiSetIn M.carrier ∧ ¬ ExistsLuzinSetIn M.carrier) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · obtain ⟨M, _, _, _, _, _, hCov, hNon, hLuz, hSier⟩ :=
      exists_ctm_constructible_cichon_profile.{u}
    exact ⟨M, hCov, hNon, hSier, hLuz⟩
  · obtain ⟨M, _, _, _, _, _, _, _, _, hNotCov, hNon, hLuz, hNotSier⟩ :=
      exists_ctm_cohen_cichon_profile.{u}
    exact ⟨M, hNotCov, hNon, hNotSier, hLuz⟩
  · obtain ⟨M, _, _, _, _, _, _, _, _, hCov, hNotNon, hNotLuz, hSier⟩ :=
      exists_ctm_random_cichon_profile.{u}
    exact ⟨M, hCov, hNotNon, hSier, hNotLuz⟩
  · obtain ⟨M, _, _, _, _, _, _, hNotCov, hNotNon, hNotLuz, hNotSier⟩ :=
      exists_ctm_ma_aleph1_cichon_profile.{u}
    exact ⟨M, hNotCov, hNotNon, hNotSier, hNotLuz⟩

end FourUniverses

end TopologyByExample.Forcing
