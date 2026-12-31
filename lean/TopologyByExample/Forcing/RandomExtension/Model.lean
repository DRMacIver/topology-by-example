/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.FourModels
public import TopologyByExample.Forcing.LargePower.Ground
public import TopologyByExample.Forcing.Preservation.Continuum
public import TopologyByExample.Forcing.Random.AvoidanceDense
public import TopologyByExample.Forcing.Random.AvoidanceMeasure
public import TopologyByExample.Forcing.Random.Complement
public import TopologyByExample.Forcing.Random.ExhaustionSequence
public import TopologyByExample.Forcing.Random.NullAvoidance
public import TopologyByExample.Forcing.Random.Predense
public import TopologyByExample.Forcing.Random.Sierpinski
public import TopologyByExample.Forcing.Random.Uniformity
import TopologyByExample.Forcing.Examples.StemForcing.Model
import TopologyByExample.Forcing.MartinAxiom.CentredModel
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

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

section Arithmetic

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- If `𝔠 ≤ ℵ₂`, random forcing on at most `ℵ₂` coordinates has size at most `ℵ₂`. -/
theorem randomPoset_card_le_aleph2 {V : Set ZFSet.{u}} [TransitiveModel V]
    {κ : ZFSet.{u}} (hκ : κ ∈ V) (hω : ZFSet.omega ⊆ κ)
    (hi : HasInjectionIn V κ (aleph2In V))
    (hc : HasInjectionIn V (powersetIn V ZFSet.omega) (aleph2In V)) :
    HasInjectionIn V (randomPoset V κ hκ hω).P (aleph2In V) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h₂ : aleph2In V ∈ V := aleph2In_mem
  have hE := funsIn_mem hw hκ
  have hT := powersetIn_mem (rndBinSeqs_mem (M := V))
  have he := hasInjectionIn_trans hE (funsIn_mem hw h₂) h₂
    (hasInjectionIn_funsIn_of_codomain hw hκ h₂ hi) (hasInjectionIn_omega_aleph2 hc)
  have ht := hasInjectionIn_trans hT (powersetIn_mem hw) h₂
    (hasInjectionIn_powersetIn_of_hasInjectionIn rndBinSeqs_mem hw isCountableIn_rndBinSeqs) hc
  refine hasInjectionIn_trans (ForcingPoset.P_mem _) (prod_mem hE hT) h₂
    (hasInjectionIn_of_subset (ForcingPoset.P_mem _) ?_)
    (hasInjectionIn_trans (prod_mem hE hT) (prod_mem h₂ h₂) h₂
      (hasInjectionIn_prod_map hE hT h₂ h₂ he ht)
      (hasInjectionIn_card_prod_self h₂ isCardinalIn_aleph2In (omega_subset_alephNatIn 2)))
  change rndPosetP V κ ⊆ _
  unfold rndPosetP
  exact ZFSet.sep_subset

/-- Random forcing on at most `ℵ₂` coordinates preserves `𝔠 = ℵ₂`. -/
theorem randomPoset_continuum_of_le_aleph2 (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    {κ : ZFSet.{u}} {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}
    (hi : HasInjectionIn M.carrier κ (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    ContinuumEqAleph2In (M.extend _ hG).carrier :=
  ccc_preserves_continuumEqAleph2In (randomPoset_hasCCC hκ hω)
    (randomPoset_card_le_aleph2 hκ hω hi hc.2) hG hc

/-- In particular, one random real preserves `𝔠 = ℵ₂`. -/
theorem oneRandom_continuum (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier ZFSet.omega omega_mem (fun _ h ↦ h)) G) :
    ContinuumEqAleph2In (M.extend _ hG).carrier :=
  randomPoset_continuum_of_le_aleph2 M hc
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2)) hG

/-- The poset adding `ℵ₂` random reals has size at most `ℵ₂` when `𝔠 ≤ ℵ₂`. -/
private theorem randomPoset_card_le
    (hc : HasInjectionIn M (powersetIn M ZFSet.omega) (aleph2In M)) :
    HasInjectionIn M (randomPoset M (aleph2In M) aleph2In_mem (omega_subset_alephNatIn 2)).P
      (aleph2In M) :=
  randomPoset_card_le_aleph2 aleph2In_mem (omega_subset_alephNatIn 2)
    (hasInjectionIn_refl aleph2In_mem) hc

/-- A ccc poset of size `ℵ₂` has at most `ℵ₂` antichains when `𝔠 ≤ ℵ₂`. -/
theorem antichains_card_le (P : ForcingPoset M) (hccc : HasCCC M P)
    (hP : HasInjectionIn M P.P (aleph2In M))
    (hc : HasInjectionIn M (powersetIn M ZFSet.omega) (aleph2In M)) :
    HasInjectionIn M (antichainsIn M P) (aleph2In M) :=
  hasInjectionIn_antichains_of_countable_power aleph2In_mem isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2) (hasInjectionIn_omega_aleph2 hc) P hccc hP

end Arithmetic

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
  refine ⟨?_, ccc_preserves_continuum_le_aleph2 hccc (randomPoset_card_le hc) hG hc⟩
  rw [ccc_aleph2In_eq M _ hccc hG]
  exact randomPoset_adds_kappa_reals M _ _ (hasInjectionIn_infinite_ord_prod_omega aleph2In_mem
    isOrdinal_aleph2In (omega_subset_alephNatIn 2)) hG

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
  · exact fun hp ↦ power_le_of_extension M _ hG (ccc_alephNatIn_eq M _ hccc hG)
      (hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
        aleph2In_mem hp hcN.2)
  · intro hp
    have hA := antichainsIn_mem (randomAleph2 M)
    have hF := funsIn_mem h1 hA
    obtain ⟨e, he, hei⟩ := hasInjectionIn_trans hF (funsIn_mem h1 h2) h2
      (hasInjectionIn_funsIn_of_codomain h1 hA h2
        (antichains_card_le _ hccc (randomPoset_card_le hc) hc))
      (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hp)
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

theorem power_iff_of_continuum {M : Set ZFSet.{u}} [TransitiveModel M]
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
  obtain ⟨M, hS, -, -, hc, hp, -, -, hb, -⟩ := exists_ctm_st_ma_sigma_centred.{u}
  obtain ⟨N, hN, hbN, hdN, hpN⟩ := exists_random_extension M hc.2 hS
  exact ⟨N, hN, fun h ↦ hb (hbN.mp h),
    fun h ↦ hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In (hdN.mp h)),
    hpN.mpr ((power_iff_of_continuum hc).mpr hp)⟩

/-- Random reals over a model of `ℵ₁ < 𝔟`, with `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_random_over_large_bounding_large_power :
    ∃ N : CTM.{u}, RandomProfile N ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, hS, -, hb, hc, -, hp, -⟩ := exists_ctm_st_not_s1_large_2aleph1.{u}
  obtain ⟨N, hN, hbN, hdN, hpN⟩ := exists_random_extension M hc.2 hS
  exact ⟨N, hN, fun h ↦ hb (hbN.mp h),
    fun h ↦ hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In (hdN.mp h)),
    fun h ↦ hp ((power_iff_of_continuum hc).mp (hpN.mp h))⟩

/-- Random reals over the Cohen model: `𝔟 = ℵ₁ < 𝔡`, with `2^ℵ₁ = 𝔠`. -/
theorem exists_ctm_random_over_cohen :
    ∃ N : CTM.{u}, RandomProfile N ∧ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, -, hc, hp, -, -, hS, hb, hd, -⟩ := exists_ctm_cohen_cichon_profile.{u}
  obtain ⟨N, hN, hbN, hdN, hpN⟩ := exists_random_extension M hc.2 hS
  exact ⟨N, hN, hbN.mpr hb, fun h ↦ hd (hdN.mp h),
    hpN.mpr ((power_iff_of_continuum hc).mpr hp)⟩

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
    fun h ↦ hp (power_le_of_extension M P hG
      (ccc_alephNatIn_eq M P (cohenPoset_hasCCC aleph2In_mem) hG) (hpN.mp h))⟩

end TopologyByExample.Forcing
