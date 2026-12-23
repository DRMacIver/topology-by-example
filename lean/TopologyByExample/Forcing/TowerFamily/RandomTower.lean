/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.TowerFamilyModels
import all TopologyByExample.Forcing.ConvergenceModels.TowerFamilyModels
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CanjarIteration.Cardinals
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.TowerFamily.UnboundedFamily

/-!
# Large tower families with small splitting, bounding and covering numbers

Start with a model of `𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂` and add `ℵ₂` Cohen reals, so that `𝔟 = ℵ₁ < 𝔡`. Then
add `ℵ₂` random reals, either at once or after an iteration giving Martin's axiom for the posets
which keep an increasing family of `ℵ₁` functions unbounded. All these posets are ccc. So the last
model has a tower family with more than `𝔠` chains, and in it `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡, non(ℳ)`
and `2^ℵ₁ = 𝔠 = ℵ₂`. The first choice gives a Souslin tree, and the second one gives none.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TowerFamily

open TransitiveModel UniverseProfile CanjarIteration

/-- Models `M` of `𝔱 = 𝔠 = ℵ₂` and `N`, an extension of `M` by `ℵ₂` Cohen reals. In `N` there is a
Souslin tree coding a pair of Souslin trees with ccc product. -/
private theorem exists_cohen_base : ∃ M N : CTM.{u}, KeepsCardinals M N ∧
    TowerNumberEqContinuumIn M.carrier ∧ ¬ CHIn M.carrier ∧
    ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
    BoundingNumberEqAleph1In N.carrier ∧ ¬ DominatingNumberEqAleph1In N.carrier ∧
    ∃ W ∈ N.carrier, IsBinarySouslinTreeIn N.carrier W ∧
      ∀ (K : Set ZFSet.{u}) [TransitiveModel K], N.carrier ⊆ K →
        aleph1In K = aleph1In N.carrier → IsBinarySouslinTreeIn K W → SouslinPairIn K := by
  obtain ⟨M, ⟨W, hW, hWT, hN⟩, hc, hp, hMA, hCH, -, -⟩ := exists_ctm_sigmaCentred_souslinPair.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (cohenAleph2 M) (cohenAleph2 M).one_mem_P
  have hccc : HasCCC M.carrier (cohenAleph2 M) := cohenPoset_hasCCC _
  obtain ⟨hcG, hpG⟩ := cohenAleph2_cardinals M hc hp hG
  have hcov := cohenPoset_not_meagreCoveringEqAleph1In M aleph2In_mem
    not_hasInjectionIn_aleph2In_aleph1In hG
  have hs := subset_genericExtension (cohenAleph2 M) hG.one_mem
  exact ⟨M, M.extend _ hG, keepsCardinals_of_ccc M _ hccc hG,
    towerNumberEqContinuumIn_of_martin hMA, hCH, hcG, hpG,
    meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In
      (cohenPoset_meagreUniformityEqAleph1In M aleph2In_mem
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) hG),
    mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov,
    W, hs hW, cohenPoset_preserves_binarySouslinTree M aleph2In_mem hG hW hWT,
    fun K _ hK h1 hT ↦ hN K (hs.trans hK) (h1.trans (ccc_aleph1In_eq M _ hccc hG)) hT⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡, non(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, a Souslin tree, no uncountable
`Q`-set and a large tower family. -/
theorem realised_random_cohen_towerFamily :
    ∃ N : CTM.{u}, (withTree false true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨M₀, M, hM, ht, hCH, hc, hp, hb, hd, hW⟩ := exists_cohen_base.{u}
  obtain ⟨G, hG, hT, hR, hpN⟩ := exists_random_souslinPair M (Or.inl hc)
    ((power_iff_of_continuum hc).mpr hp) hW
  have hbN := (randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).mpr hb
  have hdN := mt (randomPoset_dominatingNumberEqAleph1In_iff M _ _ hG).mp hd
  have hBN := not_borelIn_of_boundingNumberEqAleph1In hbN
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hdN
  have h0 := continuumEqAleph2In_implies_not_chIn hR.continuum
  have h1 := hR.splitting
  have h2 := hR.covering
  have h3 := hR.uniformity
  obtain ⟨N, hMN, h⟩ := exists_treeStep_of_pair _
    (s := true) (b := false) (d := true) (c := false) (n := true) (B := false) (P := false)
    (by constructor <;> simp [withTree, *]) hT (by simp) (by simp)
  have hcN := hMN.lastStep.continuumEqAleph2In hR.continuum
  exact ⟨N, h, hcN, ((hM.trans (keepsCardinals_of_ccc M _ (randomPoset_hasCCC _ _) hG)).trans
    hMN.keepsCardinals).largeTowerFamilyIn ht hCH hcN.2⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡, non(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, no Souslin tree, no uncountable
`Q`-set and a large tower family. -/
theorem realised_random_keeping_towerFamily :
    ∃ N : CTM.{u}, (withoutTree false true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨M₀, M, hM, ht, hCH, hc, hp, hb, -, -⟩ := exists_cohen_base.{u}
  have hpow := (power_iff_of_continuum hc).mpr hp
  obtain ⟨B, hB, h0, hinc, S, hS, hSf, hBS⟩ := exists_family_of_boundingNumberEqAleph1In hb
  obtain ⟨P, G, hG, hccc, hP, hu, hMA⟩ := exists_keepingMartinAxiom_of_pow M hpow hB hinc h0
  let V := M.extend P hG
  have hsub : M.carrier ⊆ V.carrier := subset_genericExtension P hG.one_mem
  have e1 : aleph1In V.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hBV : B ∈ V.carrier := hsub hB
  have hinc' : Increasing (aleph1In V.carrier) B := e1.symm ▸ hinc
  have hu' : Unbounded V.carrier (aleph1In V.carrier) B := e1.symm ▸ hu
  -- The restricted axiom applies to the countable posets.
  have hC : ¬ MeagreCoveringEqAleph1In V.carrier :=
    not_meagreCoveringEqAleph1In_of_countable_forcing fun Q hQ D hD hDi hDd ↦ by
      have hQc : HasCCC V.carrier Q := fun A hA hAa ↦
        isCountableIn_of_subset hA Q.P_mem hAa.1 hQ
      exact hMA Q hQc (keepsFamily_of_hasUniformFamilies hBV hinc' hu' hQc
        (hasUniformFamilies_of_countable hQ)) (hasInjectionIn_trans Q.P_mem omega_mem aleph1In_mem
          hQ (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) D hD hDi hDd
  obtain ⟨h3, h4⟩ := ccc_aleph2_poset_pow1To2_of_pow1To2 M P hccc hP hpow hG
  obtain ⟨H, hH, -⟩ := exists_generic V (randomAleph2 V) (randomAleph2 V).one_mem_P
  have h := randomPoset_keepingProfile V aleph2In_mem isOrdinal_aleph2In
    (omega_subset_alephNatIn 2) (fun _ h ↦ h) hBV hinc' hu' hMA
    (boundingNumberEqAleph1In hsub e1 hu hS hSf hBS) hC hH
  have hcN := randomAleph2_continuum V hH h3
  exact ⟨V.extend _ hH, (InvariantValues.of_randomKeeping h).holds_withoutTree
    (continuumEqAleph2In_implies_not_chIn hcN) (iff_of_false Bool.false_ne_true
      (not_not_intro ((randomAleph2_power_iff V hH h3).mpr h4))) h.souslin h.qSet, hcN,
    ((hM.trans (keepsCardinals_of_ccc M P hccc hG)).trans
      (keepsCardinals_of_ccc V _ (randomPoset_hasCCC _ _) hH)).largeTowerFamilyIn ht hCH hcN.2⟩

end TopologyByExample.Forcing.TowerFamily

assert_standard_axioms
  TopologyByExample.Forcing.TowerFamily.realised_random_cohen_towerFamily
assert_standard_axioms
  TopologyByExample.Forcing.TowerFamily.realised_random_keeping_towerFamily
