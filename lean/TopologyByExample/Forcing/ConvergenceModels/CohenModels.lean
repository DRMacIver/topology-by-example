/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.LastStep
public import TopologyByExample.Axioms.Independence.SplittingCompacta
public import TopologyByExample.Forcing.Examples.SigmaCentredPart1
import TopologyByExample.Forcing.ConvergenceModels.Cohen
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import TopologyByExample.Forcing.SplittingCompacta.CohenModels
import all TopologyByExample.Forcing.Examples.SigmaCentredPart1
import all TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import all TopologyByExample.Forcing.Examples.ModelProfiles
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Cohen models with the splitting columns condition

The splitting columns condition holds in the models obtained by adding `ℵ₂` or `ℵ_ω` Cohen reals to
the constructible universe. This file states it in one theorem with the known values of the cardinal
invariants in the same model. It also gives a model with the profile of the cell of the Cohen model,
which is obtained from a Cohen extension by forcing with a Souslin tree.

This file was written by Claude (Anthropic's AI model), with proofs adapted from files written by
Gemini (Google's AI model), working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel UniverseProfile
open TopologyByExample.Forcing.SplittingCompacta

/-- In a ccc extension the number of subsets of a set `D` of the ground model is at most the
number of the subsets of `D × P` in the ground model. -/
theorem powersetIn_le_ground (M : CTM.{u}) (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {D : ZFSet.{u}} (hD : D ∈ M.carrier) :
    HasInjectionIn (M.extend P hG).carrier (powersetIn (M.extend P hG).carrier D)
      (powersetIn M.carrier (ZFSet.prod P.P D)) := by
  let N := (M.extend P hG).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hP := P.P_mem
  have hPD : ZFSet.prod P.P D ∈ M.carrier := prod_mem hP hD
  have hg : genericSet P G ∈ N := genericSet_mem_genericExtension P hG.toIsFilter
  have hDN := hMN hD
  have hB := hMN (powersetIn_mem (M := M.carrier) hPD)
  obtain ⟨f, hf, hff, hfE⟩ := exists_selector_of_definable (M := N)
    (P := fun Y E ↦ ∀ z ∈ D, z ∈ Y ↔ ∃ p ∈ genericSet P G, ZFSet.pair p z ∈ E)
    (powersetIn_mem hDN) hB (by zfdef) fun Y hY ↦ by
      obtain ⟨E, hE, -, h⟩ := exists_decisions M P hG ((mem_powersetIn hDN).mp hY).1 hD
      refine ⟨E ∩ ZFSet.prod P.P D, (mem_powersetIn hPD).mpr
        ⟨inter_mem hE hPD, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩, fun z hz ↦
          (h z hz).trans (exists_congr fun p ↦ ?_)⟩
      rw [mem_genericSet hG.subset, ZFSet.mem_inter, ZFSet.pair_mem_prod]
      exact and_congr_right fun hp ↦ ⟨fun h ↦ ⟨h, hG.subset hp, hz⟩, fun h ↦ h.1⟩
  refine ⟨f, hf, hff, fun x hx y hy E _ hxE hyE ↦ ?_⟩
  have h := hfE x hx
  have h' := hfE y hy
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) hxE] at h
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) hyE] at h'
  ext z
  exact ⟨fun hz ↦ (h' z (((mem_powersetIn hDN).mp hx).2 hz)).mpr
      ((h z (((mem_powersetIn hDN).mp hx).2 hz)).mp hz),
    fun hz ↦ (h z (((mem_powersetIn hDN).mp hy).2 hz)).mpr
      ((h' z (((mem_powersetIn hDN).mp hy).2 hz)).mp hz)⟩

/-- After adding `ℵ₂` Cohen reals to a model of GCH the splitting columns condition holds. -/
theorem splittingColumnsIn_cohen_aleph2 (M : CTM.{u}) (hGCH : GCHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    SplittingColumnsIn (M.extend _ hG).carrier := by
  obtain ⟨hc, hp, hn, -⟩ := cohenPoset_aleph2_cardinal_axioms M hGCH hG
  exact splittingColumnsIn_cohen (gchIn_implies_chIn hGCH) aleph2In_mem hG hn
    (power_le_continuum hc hp)

/-- After adding `ℵ_ω` Cohen reals to a model of GCH the splitting columns condition holds. -/
theorem splittingColumnsIn_cohen_alephOmega (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem) G) :
    SplittingColumnsIn (M.extend _ hG).carrier := by
  let P := cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem
  let N := (M.extend P hG).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC alephOmegaIn_mem
  have hw : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  have hwN : alephOmegaIn M.carrier ∈ N := hMN hw
  have hAω : alephOmegaIn N = alephOmegaIn M.carrier := ccc_alephOmegaIn_eq M P hccc hG
  have hsub : ZFSet.omega.{u} ⊆ alephOmegaIn M.carrier := fun x hx ↦
    alephNatIn_subset_alephOmegaIn 1 (omega_subset_aleph1In hx)
  have hS : cardSuccIn N (alephOmegaIn M.carrier) = cardSuccIn M.carrier (alephOmegaIn M.carrier) :=
    ccc_cardSuccIn_eq M P hccc hG hw isCardinalIn_alephOmegaIn
  have hSM : cardSuccIn M.carrier (alephOmegaIn M.carrier) ∈ M.carrier := cardSuccIn_mem hw
  have hSN := hMN hSM
  have hRN : powersetIn N ZFSet.omega ∈ N := powersetIn_mem omega_mem
  have hge : ContinuumGeAlephOmegaIn N := (cohenPoset_alephOmega_axioms M hG).1
  -- The power set of `ℵ_ω` has size at most the successor of `ℵ_ω`.
  have hpow : HasInjectionIn N (powersetIn N (alephOmegaIn M.carrier))
      (cardSuccIn M.carrier (alephOmegaIn M.carrier)) := by
    have hPw : ZFSet.prod P.P (alephOmegaIn M.carrier) ∈ M.carrier := prod_mem P.P_mem hw
    have hww := prod_mem hw hw
    obtain ⟨i, hi, hii⟩ := hasInjectionIn_trans (powersetIn_mem hPw) (powersetIn_mem hw) hSM
      (hasInjectionIn_powersetIn_of_hasInjectionIn hPw hw (hasInjectionIn_trans hPw hww hw
        (hasInjectionIn_prod_map P.P_mem hw hw hw
          (hasInjectionIn_cohenPoset_card hw isCardinalIn_alephOmegaIn hsub)
          (hasInjectionIn_refl hw))
        (hasInjectionIn_card_prod_self hw isCardinalIn_alephOmegaIn hsub)))
      (hGCH _ hw isCardinalIn_alephOmegaIn hsub)
    exact hasInjectionIn_trans (powersetIn_mem hwN) (hMN (powersetIn_mem hPw)) hSN
      (powersetIn_le_ground M P hG hw) ⟨i, hMN hi, hii⟩
  have hSc : HasInjectionIn N (cardSuccIn M.carrier (alephOmegaIn M.carrier))
      (powersetIn N ZFSet.omega) := by
    have := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hRN (alephOmegaIn_mem (M := N))
      (konig_not_hasInjectionIn_powersetIn_omega_alephOmegaIn hge)
    rwa [hAω, hS] at this
  refine splittingColumnsIn_cohen (gchIn_implies_chIn hGCH) hw hG
    (continuumGeAlephOmegaIn_implies_not_chIn hge) fun S hSN' hSR hn ↦ ?_
  have hSw : HasInjectionIn N S (alephOmegaIn M.carrier) := by
    by_contra h
    refine hn (hasInjectionIn_trans hRN (powersetIn_mem hwN) hSN'
      (hasInjectionIn_powersetIn_of_hasInjectionIn omega_mem hwN
        (hasInjectionIn_of_subset omega_mem hsub))
      (hasInjectionIn_trans (powersetIn_mem hwN) hSN hSN' hpow ?_))
    rw [← hS]
    exact hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hSN' hwN h
  exact hasInjectionIn_trans (powersetIn_mem hSN') (powersetIn_mem hwN) hRN
    (hasInjectionIn_powersetIn_of_hasInjectionIn hSN' hwN hSw)
    (hasInjectionIn_trans (powersetIn_mem hwN) hSN hRN hpow hSc)

/-- **Model 2, `L[Add(ω, ω₂)]`, with the splitting columns condition.** All known values in the
Cohen model hold together with the splitting columns condition. -/
theorem exists_ctm_model2_cohen_splittingColumns :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ DominatingNumberEqAleph1In M.carrier ∧
      ¬ MeagreCoveringEqAleph1In M.carrier ∧
      MeagreUniformityEqAleph1In M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      ExistsLuzinSetIn M.carrier ∧
      ¬ ExistsSierpinskiSetIn M.carrier ∧
      SupportedSplittingIn M.carrier ∧
      SplittingColumnsIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  let poset := cohenPoset M₀.carrier (aleph2In M₀.carrier) aleph2In_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := chIn_implies_towerNumberEqAleph1In hCH₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨hC2, hP1, hNotCH, hNotD⟩ := cohenPoset_aleph2_cardinal_axioms M₀ hGCH hG
  have hPInj : HasInjectionIn M₀.carrier poset.P (aleph2In M₀.carrier) :=
    hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  obtain ⟨_, _, hNotPowGe⟩ := ccc_aleph2_poset_cardinal_bounds M₀ poset
    (cohenPoset_hasCCC aleph2In_mem) hPInj hGCH hG
  have h1Sub : aleph1In M₀.carrier ⊆ aleph2In M₀.carrier :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
  have h2 := not_hasInjectionIn_aleph2In_aleph1In (M := M₀.carrier)
  have hT1 : TowerNumberEqAleph1In (M₀.extend poset hG).carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      cohenPoset_preserves_omega1_tower M₀ aleph2In_mem hG hT₀M hT₀⟩
  exact ⟨M₀.extend poset hG, hNotCH, hC2,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hC2,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hC2, hNotPowGe, hP1,
    cohenPoset_preserves_splitting_aleph1 M₀ hCH₀ aleph2In_mem hG,
    cohenPoset_preserves_boundingNumberEqAleph1 M₀ hCH₀ aleph2In_mem hG, hT1,
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1,
    cohenPoset_aleph2_not_dominatingNumberEqAleph1In M₀ hG,
    cohenPoset_not_meagreCoveringEqAleph1In M₀ aleph2In_mem h2 hG,
    cohenPoset_meagreUniformityEqAleph1In M₀ aleph2In_mem h1Sub hG, hNotD,
    ⟨S₀, subset_genericExtension poset hG.one_mem hS₀M,
      cohenPoset_preserves_binarySouslinTree M₀ aleph2In_mem hG hS₀M hS₀⟩,
    cohenPoset_existsLuzinSetIn M₀ aleph2In_mem h1Sub hG,
    cohenPoset_not_existsSierpinskiSetIn M₀ aleph2In_mem h2 hG,
    cohenPoset_aleph2_supportedSplittingIn M₀ hCH₀ hG, splittingColumnsIn_cohen_aleph2 M₀ hGCH hG⟩

/-- **Model 3, `L[Add(ω, ℵ_ω)]`, with the splitting columns condition.** The known values in the
model with `𝔠 = 2 ^ ℵ₁ = ℵ_{ω+1}` hold together with the splitting columns condition. -/
theorem exists_ctm_model3_cohen_splittingColumns :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ¬ ContinuumEqAleph2In M.carrier ∧
      ContinuumGtAleph2In M.carrier ∧
      ContinuumGeAlephOmegaIn M.carrier ∧
      PowerContinuumGeAlephOmegaIn M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      SplittingColumnsIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  let poset := cohenPoset M₀.carrier (alephOmegaIn M₀.carrier) alephOmegaIn_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := chIn_implies_towerNumberEqAleph1In hCH₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨hGeAω, hGt2, hPowGe⟩ := cohenPoset_alephOmega_axioms M₀ hG
  have hNotCH := continuumGeAlephOmegaIn_implies_not_chIn hGeAω
  have hT1 : TowerNumberEqAleph1In (M₀.extend poset hG).carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      cohenPoset_preserves_omega1_tower M₀ alephOmegaIn_mem hG hT₀M hT₀⟩
  exact ⟨M₀.extend poset hG, hNotCH, continuumGeAlephOmegaIn_implies_not_continuumEqAleph2In hGeAω,
    hGt2, hGeAω, hPowGe, cohenPoset_alephOmega_powerAleph1EqContinuum M₀ hGCH hG,
    cohenPoset_preserves_boundingNumberEqAleph1 M₀ hCH₀ alephOmegaIn_mem hG, hT1,
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1,
    fun hD' ↦ hNotCH (diamondIn_implies_chIn hD'),
    ⟨S₀, subset_genericExtension poset hG.one_mem hS₀M,
      cohenPoset_preserves_binarySouslinTree M₀ alephOmegaIn_mem hG hS₀M hS₀⟩,
    splittingColumnsIn_cohen_alephOmega M₀ hGCH hG⟩

/-- **The profile of the Cohen cell with the splitting columns condition**: `𝔰 = 𝔟 = non(ℳ) = ℵ₁`
and `𝔡, cov(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠`. -/
theorem realised_cohen_splittingColumns :
    ∃ M : CTM.{u}, (withTree false true false true true false false false).Holds M.carrier ∧
      SplittingColumnsIn M.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  let P := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hc, hp, h0, -⟩ := cohenPoset_aleph2_cardinal_axioms M hGCH hG
  have hSC := (splittingColumnsIn_iff hc).mp (splittingColumnsIn_cohen_aleph2 M hGCH hG)
  have hs := cohenPoset_preserves_splitting_aleph1 M hCH aleph2In_mem hG
  have hb := cohenPoset_preserves_boundingNumberEqAleph1 M hCH aleph2In_mem hG
  have hd := cohenPoset_aleph2_not_dominatingNumberEqAleph1In M hG
  have hcov := cohenPoset_not_meagreCoveringEqAleph1In M aleph2In_mem
    not_hasInjectionIn_aleph2In_aleph1In hG
  have hn := cohenPoset_meagreUniformityEqAleph1In M aleph2In_mem
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) hG
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  obtain ⟨N, hN, h⟩ := exists_of_pair (s := true) (b := false) (d := true) (c := true) (n := false)
    (B := false) (P := false) (M.extend P hG) (by constructor <;> simp [withTree, P, *])
    (hN _ (subset_genericExtension P hG.one_mem)
      (ccc_aleph1In_eq M P (cohenPoset_hasCCC aleph2In_mem) hG)
      (cohenPoset_preserves_binarySouslinTree M aleph2In_mem hG hW hWT)) (by simp) (by simp)
  have hp' : PowerAleph1EqContinuumIn N.carrier := by
    by_contra h'
    exact Bool.false_ne_true (h.largePower.mpr h')
  exact ⟨N, h, hN.splittingColumnsIn hc hSC.2 hp'⟩

end TopologyByExample.Forcing.SplittingColumns
