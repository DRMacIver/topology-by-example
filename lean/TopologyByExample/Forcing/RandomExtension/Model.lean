/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.RandomExtension.Bounding
import TopologyByExample.Forcing.RandomExtension.Splitting

/-!
# Adding ℵ₂ random reals to a model with small continuum

Let `M` satisfy `𝔠 ≤ ℵ₂`, and add `ℵ₂` random reals. In the extension
`𝔠 = ℵ₂`, `𝔰 = 𝔱 = cov(ℳ) = ℵ₁` and `non(ℳ) > ℵ₁`. The truth of `𝔟 = ℵ₁` and of `𝔡 = ℵ₁`
does not change, and `2^ℵ₁ = 𝔠` holds in the extension exactly when `2^ℵ₁ ≤ ℵ₂` in `M`.
Binary Souslin trees of `M` survive.

Different ground models give six universes. In all of them there is a binary Souslin tree,
and the three possible patterns of `𝔟` and `𝔡` occur both with `2^ℵ₁ = 𝔠` and with
`2^ℵ₁ > 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

section Arithmetic

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- If `𝔠 ≤ ℵ₂`, there are at most `ℵ₂` countable sequences in `ℵ₂`. -/
private theorem hasInjectionIn_omega_aleph2
    (hc : HasInjectionIn M (powersetIn M ZFSet.omega) (aleph2In M)) :
    HasInjectionIn M (funsIn M ZFSet.omega (aleph2In M)) (aleph2In M) := by
  by_cases hCH : CHIn M
  · exact b3_hasInjectionIn_funsIn_omega_aleph2_of_ch hCH
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := powersetIn_mem hW
  have hWW := prod_mem hW hW
  have h2 : HasInjectionIn M (aleph2In M) (powersetIn M ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hP aleph1In_mem hCH
  exact hasInjectionIn_trans (funsIn_mem hW aleph2In_mem) (funsIn_mem hW hP) aleph2In_mem
    (hasInjectionIn_funsIn_of_codomain hW aleph2In_mem hP h2)
    (hasInjectionIn_trans (funsIn_mem hW hP) (powersetIn_mem hWW) aleph2In_mem
      (hasInjectionIn_funsIn_powersetIn hW hW)
      (hasInjectionIn_trans (powersetIn_mem hWW) hP aleph2In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW hasInjectionIn_omega_prod_omega) hc))

/-- If `2^ℵ₁ ≤ ℵ₂`, there are at most `ℵ₂` sequences of length `ℵ₁` in `ℵ₂`. -/
private theorem hasInjectionIn_aleph1_aleph2
    (hc : HasInjectionIn M (powersetIn M (aleph1In M)) (aleph2In M)) :
    HasInjectionIn M (funsIn M (aleph1In M) (aleph2In M)) (aleph2In M) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := powersetIn_mem h1
  have h11 := prod_mem h1 h1
  exact hasInjectionIn_trans (funsIn_mem h1 aleph2In_mem) (funsIn_mem h1 hP) aleph2In_mem
    (hasInjectionIn_funsIn_of_codomain h1 aleph2In_mem hP (hasInjectionIn_cardSuccIn_powersetIn h1))
    (hasInjectionIn_trans (funsIn_mem h1 hP) (powersetIn_mem h11) aleph2In_mem
      (hasInjectionIn_funsIn_powersetIn h1 h1)
      (hasInjectionIn_trans (powersetIn_mem h11) hP aleph2In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn h11 h1
          (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)) hc))

/-- The poset adding `ℵ₂` random reals has size at most `ℵ₂` when `𝔠 ≤ ℵ₂`. -/
private theorem randomPoset_card_le
    (hc : HasInjectionIn M (powersetIn M ZFSet.omega) (aleph2In M)) :
    HasInjectionIn M (randomPoset M (aleph2In M) aleph2In_mem (omega_subset_alephNatIn 2)).P
      (aleph2In M) := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hB := rndBinSeqs_mem (M := M)
  have hE := funsIn_mem hW h2
  have hT := powersetIn_mem hB
  have hTi : HasInjectionIn M (powersetIn M rndBinSeqs.{u}) (aleph2In M) :=
    hasInjectionIn_trans hT (powersetIn_mem hW) h2
      (hasInjectionIn_powersetIn_of_hasInjectionIn hB hW isCountableIn_rndBinSeqs) hc
  have hs : (randomPoset M (aleph2In M) h2 (omega_subset_alephNatIn 2)).P ⊆
      ZFSet.prod (funsIn M ZFSet.omega (aleph2In M)) (powersetIn M rndBinSeqs.{u}) := by
    change rndPosetP M (aleph2In M) ⊆ _
    unfold rndPosetP
    exact ZFSet.sep_subset
  exact hasInjectionIn_trans (ForcingPoset.P_mem _) (prod_mem hE hT) h2
    (hasInjectionIn_of_subset (ForcingPoset.P_mem _) hs)
    (hasInjectionIn_trans (prod_mem hE hT) (prod_mem h2 h2) h2
      (hasInjectionIn_prod_map hE hT h2 h2 (hasInjectionIn_omega_aleph2 hc) hTi)
      (hasInjectionIn_card_prod_self h2 isCardinalIn_aleph2In (omega_subset_alephNatIn 2)))

/-- A ccc poset of size `ℵ₂` has at most `ℵ₂` antichains when `𝔠 ≤ ℵ₂`. -/
private theorem antichains_card_le (P : ForcingPoset M) (hccc : HasCCC M P)
    (hP : HasInjectionIn M P.P (aleph2In M))
    (hc : HasInjectionIn M (powersetIn M ZFSet.omega) (aleph2In M)) :
    HasInjectionIn M (antichainsIn M P) (aleph2In M) := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hA := antichainsIn_mem P
  obtain ⟨e, he, hei⟩ := hP
  obtain ⟨D, hD, hDs, hsurj⟩ := b3_ch_ccc_surj_antichains P hccc h2 he hei
  have hF := funsIn_mem hW (insert_mem h2 h2)
  exact hasInjectionIn_trans hA hD h2 (hasInjectionIn_of_hasSurjectionIn hA hD hsurj)
    (hasInjectionIn_trans hD hF h2 (hasInjectionIn_of_subset hD hDs)
      (hasInjectionIn_trans hF (funsIn_mem hW h2) h2
        (b3_ch_ccc_funs_k1_inj h2 (b3_card_insert_self_inj h2 (omega_subset_alephNatIn 2)))
        (hasInjectionIn_omega_aleph2 hc)))

end Arithmetic

/-- A ccc extension does not lower `2^ℵ₁` to `ℵ₂`. -/
private theorem power_le_of_ccc_extension (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h : HasInjectionIn (M.extend P hG).carrier
      (powersetIn (M.extend P hG).carrier (aleph1In (M.extend P hG).carrier))
      (aleph2In (M.extend P hG).carrier)) :
    HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier) := by
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h1e : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hG
  have h3e : aleph3In N = aleph3In M.carrier := ccc_alephNatIn_eq M _ hccc hG 3
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP := powersetIn_mem h1
  by_contra hno
  obtain ⟨e, he, hei⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hP aleph2In_mem hno
  have h3 : HasInjectionIn N (aleph3In N) (powersetIn N (aleph1In N)) := by
    rw [h3e, h1e]
    exact hasInjectionIn_trans (hs aleph3In_mem) (hs hP) (powersetIn_mem (hs h1))
      ⟨e, hs he, hei⟩ (hasInjectionIn_of_subset (hs hP) fun X hX ↦
        have hX := (mem_powersetIn h1).mp hX
        (mem_powersetIn (hs h1)).mpr ⟨hs hX.1, hX.2⟩)
  exact not_hasInjectionIn_cardSuccIn aleph2In_mem
    (hasInjectionIn_trans aleph3In_mem (powersetIn_mem aleph1In_mem) aleph2In_mem h3 h)

/-- The poset adding `ℵ₂` random reals to `M`. -/
abbrev randomAleph2 (M : CTM.{u}) : ForcingPoset M.carrier :=
  randomPoset M.carrier (aleph2In M.carrier) aleph2In_mem (omega_subset_alephNatIn 2)

section Extension

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (randomAleph2 M) G)

/-- The continuum is `ℵ₂` after adding `ℵ₂` random reals to a model of `𝔠 ≤ ℵ₂`. -/
theorem randomAleph2_continuum
    (hc : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) (aleph2In M.carrier)) :
    ContinuumEqAleph2In (M.extend (randomAleph2 M) hG).carrier := by
  have hccc : HasCCC M.carrier (randomAleph2 M) := randomPoset_hasCCC _ _
  have h2 := ccc_aleph2In_eq M _ hccc hG
  refine ⟨?_, ?_⟩
  · rw [h2]
    exact randomPoset_adds_kappa_reals M _ _ (hasInjectionIn_infinite_ord_prod_omega aleph2In_mem
      isOrdinal_aleph2In (omega_subset_alephNatIn 2)) hG
  · rw [h2]
    exact b3_ch_ccc_powerset_omega_bound M _ hccc aleph2In_mem (omega_subset_alephNatIn 2)
      (hasInjectionIn_omega_aleph2 hc) (randomPoset_card_le hc) hG

/-- After adding `ℵ₂` random reals to a model of `𝔠 ≤ ℵ₂`, the equation `2^ℵ₁ = 𝔠` holds
exactly when `2^ℵ₁ ≤ ℵ₂` held before. -/
theorem randomAleph2_power_iff
    (hc : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) (aleph2In M.carrier)) :
    PowerAleph1EqContinuumIn (M.extend (randomAleph2 M) hG).carrier ↔
      HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
        (aleph2In M.carrier) := by
  let N := (M.extend (randomAleph2 M) hG).carrier
  have hccc : HasCCC M.carrier (randomAleph2 M) := randomPoset_hasCCC _ _
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h1e : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hG
  have h2e : aleph2In N = aleph2In M.carrier := ccc_aleph2In_eq M _ hccc hG
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hcN := randomAleph2_continuum M hG hc
  constructor
  · exact fun hp ↦ power_le_of_ccc_extension M _ hccc hG
      (hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
        aleph2In_mem hp hcN.2)
  · intro hp
    have hA := antichainsIn_mem (randomAleph2 M)
    have hF := funsIn_mem h1 hA
    obtain ⟨e, he, hei⟩ := hasInjectionIn_trans hF (funsIn_mem h1 h2) h2
      (hasInjectionIn_funsIn_of_codomain h1 hA h2
        (antichains_card_le _ hccc (randomPoset_card_le hc) hc))
      (hasInjectionIn_aleph1_aleph2 hp)
    have hle : HasInjectionIn N (powersetIn N (aleph1In N)) (aleph2In N) := by
      rw [h1e, h2e]
      exact hasInjectionIn_trans (powersetIn_mem (hs h1)) (hs hF) (hs h2)
        (ccc_powersetIn_injects_funsIn_antichains M _ hG h1) ⟨e, hs he, hei⟩
    exact hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem
      (powersetIn_mem omega_mem) hle hcN.1

/-- The values which adding `ℵ₂` random reals gives over every model of `𝔠 ≤ ℵ₂`. -/
structure RandomProfile (N : CTM.{u}) : Prop where
  /-- The continuum is `ℵ₂`. -/
  continuum : ContinuumEqAleph2In N.carrier
  /-- The splitting number is `ℵ₁`. -/
  splitting : SplittingNumberEqAleph1In N.carrier
  /-- The tower number is `ℵ₁`. -/
  tower : TowerNumberEqAleph1In N.carrier
  /-- The real line is a union of `ℵ₁` meagre sets. -/
  covering : MeagreCoveringEqAleph1In N.carrier
  /-- Every set of `ℵ₁` reals is meagre. -/
  uniformity : ¬ MeagreUniformityEqAleph1In N.carrier
  /-- There is a Sierpiński set. -/
  sierpinski : ExistsSierpinskiSetIn N.carrier
  /-- There is a binary Souslin tree. -/
  souslin : ExistsBinarySouslinTreeIn N.carrier

include hG in
/-- Adding `ℵ₂` random reals to a model of `𝔠 ≤ ℵ₂` with a binary Souslin tree. -/
theorem randomAleph2_profile
    (hc : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) (aleph2In M.carrier))
    (hS : ExistsBinarySouslinTreeIn M.carrier) :
    RandomProfile (M.extend (randomAleph2 M) hG) := by
  have hω : ZFSet.omega.{u} ⊆ aleph2In M.carrier := omega_subset_alephNatIn 2
  have hprod := hasInjectionIn_infinite_ord_prod_omega (M := M.carrier) aleph2In_mem
    isOrdinal_aleph2In hω
  have hs := randomPoset_existsSierpinskiSetIn M aleph2In_mem hω
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) hprod hG
  have hsp := existsSierpinskiSetIn_implies_splittingNumberEqAleph1In hs
  obtain ⟨T, hT, hTS⟩ := hS
  exact ⟨randomAleph2_continuum M hG hc, hsp,
    splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hsp,
    existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In hs,
    randomPoset_not_meagreUniformityEqAleph1In M aleph2In_mem hω (fun _ h ↦ h) hprod hG, hs,
    ⟨T, subset_genericExtension _ hG.one_mem hT,
      randomPoset_preserves_binarySouslinTree M aleph2In_mem hω hG hT hTS⟩⟩

end Extension

/-- The random extension of a ground model, with every value that the ground determines. -/
theorem exists_random_extension (M : CTM.{u})
    (hc : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) (aleph2In M.carrier))
    (hS : ExistsBinarySouslinTreeIn M.carrier) :
    ∃ N : CTM.{u}, RandomProfile N ∧
      (BoundingNumberEqAleph1In N.carrier ↔ BoundingNumberEqAleph1In M.carrier) ∧
      (DominatingNumberEqAleph1In N.carrier ↔ DominatingNumberEqAleph1In M.carrier) ∧
      (PowerAleph1EqContinuumIn N.carrier ↔
        HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
          (aleph2In M.carrier)) := by
  obtain ⟨G, hG, -⟩ := exists_generic M (randomAleph2 M) (randomAleph2 M).one_mem_P
  exact ⟨M.extend _ hG, randomAleph2_profile M hG hc hS,
    randomPoset_boundingNumberEqAleph1In_iff M _ _ hG,
    randomPoset_dominatingNumberEqAleph1In_iff M _ _ hG, randomAleph2_power_iff M hG hc⟩

private theorem power_iff_of_continuum {M : Set ZFSet.{u}} [TransitiveModel M]
    (hc : ContinuumEqAleph2In M) : HasInjectionIn M (powersetIn M (aleph1In M)) (aleph2In M) ↔
      PowerAleph1EqContinuumIn M :=
  ⟨fun h ↦ hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem
    (powersetIn_mem omega_mem) h hc.1,
   fun h ↦ hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
    aleph2In_mem h hc.2⟩

/-- Random reals over a model of `ℵ₁ < 𝔟`, with `2^ℵ₁ = 𝔠`. -/
theorem exists_ctm_random_over_large_bounding :
    ∃ N : CTM.{u}, RandomProfile N ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, hS, -, -, hc, hp, -, -, hb, -⟩ := exists_ctm_model7a_st_ma_sigma_centred.{u}
  obtain ⟨N, hN, hbN, hdN, hpN⟩ := exists_random_extension M hc.2 hS
  exact ⟨N, hN, fun h ↦ hb (hbN.mp h),
    fun h ↦ hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In (hdN.mp h)),
    hpN.mpr ((power_iff_of_continuum hc).mpr hp)⟩

/-- Random reals over a model of `ℵ₁ < 𝔟`, with `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_random_over_large_bounding_large_power :
    ∃ N : CTM.{u}, RandomProfile N ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, hS, -, hb, hc, -, hp, -⟩ := exists_ctm_model7b_st_not_s1_large_2aleph1.{u}
  obtain ⟨N, hN, hbN, hdN, hpN⟩ := exists_random_extension M hc.2 hS
  exact ⟨N, hN, fun h ↦ hb (hbN.mp h),
    fun h ↦ hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In (hdN.mp h)),
    fun h ↦ hp ((power_iff_of_continuum hc).mp (hpN.mp h))⟩

/-- Random reals over the Cohen model: `𝔟 = ℵ₁ < 𝔡`, with `2^ℵ₁ = 𝔠`. -/
theorem exists_ctm_random_over_cohen :
    ∃ N : CTM.{u}, RandomProfile N ∧ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, -, hc, hp, -, -, hS, hb, hd, -⟩ := exists_ctm_model2_cohen_cichon_profile.{u}
  obtain ⟨N, hN, hbN, hdN, hpN⟩ := exists_random_extension M hc.2 hS
  exact ⟨N, hN, hbN.mpr hb, fun h ↦ hd (hdN.mp h),
    hpN.mpr ((power_iff_of_continuum hc).mpr hp)⟩

/-- A model of CH with `2^ℵ₁ > ℵ₂` and a binary Souslin tree. -/
private theorem exists_ctm_ch_large_power :
    ∃ M : CTM.{u}, CHIn M.carrier ∧ ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
        (aleph2In M.carrier) := by
  obtain ⟨M, hCH, -, -, -, hge, -, -, -, -, -, hS, -⟩ := exists_ctm_model5a_full.{u}
  have hP := powersetIn_mem (M := M.carrier) omega_mem
  have h1 := aleph1In_mem (M := M.carrier)
  refine ⟨M, hCH, hS, fun h ↦ not_hasInjectionIn_cardSuccIn (aleph2In_mem (M := M.carrier)) ?_⟩
  exact hasInjectionIn_trans aleph3In_mem alephOmegaIn_mem aleph2In_mem
    (hasInjectionIn_of_subset aleph3In_mem (alephNatIn_subset_alephOmegaIn 3))
    (hasInjectionIn_trans alephOmegaIn_mem (powersetIn_mem hP) aleph2In_mem hge
      (hasInjectionIn_trans (powersetIn_mem hP) (powersetIn_mem h1) aleph2In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hP h1 hCH) h))

private theorem continuum_le_of_ch {M : Set ZFSet.{u}} [TransitiveModel M] (h : CHIn M) :
    HasInjectionIn M (powersetIn M ZFSet.omega) (aleph2In M) :=
  hasInjectionIn_trans (powersetIn_mem omega_mem) aleph1In_mem aleph2In_mem h
    (hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))

/-- Random reals over a model of CH: `𝔡 = ℵ₁`, with `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_random_over_ch_large_power :
    ∃ N : CTM.{u}, RandomProfile N ∧ BoundingNumberEqAleph1In N.carrier ∧
      DominatingNumberEqAleph1In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, hCH, hS, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨N, hN, hbN, hdN, hpN⟩ := exists_random_extension M (continuum_le_of_ch hCH) hS
  have hd := chIn_implies_dominatingNumberEqAleph1In hCH
  exact ⟨N, hN, hbN.mpr (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd),
    hdN.mpr hd, fun h ↦ hp (hpN.mp h)⟩

/-- Random reals over a model of GCH: `𝔡 = ℵ₁`, with `2^ℵ₁ = 𝔠`. -/
theorem exists_ctm_random_over_gch :
    ∃ N : CTM.{u}, RandomProfile N ∧ BoundingNumberEqAleph1In N.carrier ∧
      DominatingNumberEqAleph1In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨N, hN, hbN, hdN, hpN⟩ := exists_random_extension M (continuum_le_of_ch hCH)
    (diamondIn_implies_existsBinarySouslinTreeIn hD)
  have hd := chIn_implies_dominatingNumberEqAleph1In hCH
  exact ⟨N, hN, hbN.mpr (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd),
    hdN.mpr hd, hpN.mpr (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)⟩

/-- Random reals over Cohen reals, starting with many subsets of `ω₁`: `𝔟 = ℵ₁ < 𝔡`,
with `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_random_over_cohen_large_power :
    ∃ N : CTM.{u}, RandomProfile N ∧ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  let P := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let K := M.extend P hG
  obtain ⟨N, hN, hbN, hdN, hpN⟩ := exists_random_extension K
    (cohenPoset_aleph2_continuumEqAleph2_of_ch M hCH hG).2
    ⟨T, subset_genericExtension P hG.one_mem hT,
      cohenPoset_preserves_binarySouslinTree M aleph2In_mem hG hT hTS⟩
  exact ⟨N, hN, hbN.mpr (cohenPoset_preserves_boundingNumberEqAleph1 M hCH aleph2In_mem hG),
    fun h ↦ cohenPoset_aleph2_not_dominatingNumberEqAleph1In M hG (hdN.mp h),
    fun h ↦ hp (power_le_of_ccc_extension M P (cohenPoset_hasCCC aleph2In_mem) hG (hpN.mp h))⟩

end TopologyByExample.Forcing
