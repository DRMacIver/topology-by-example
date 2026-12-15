/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerPlateauBounds
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A constant power function from ℵ₁ to a prescribed continuum

In the constructible model put κ = ℵ_(ω+1). Adding κ subsets of ℵ₁
preserves CH and gives at least κ subsets of ℵ₁. At the same time it
gives at most κ subsets of each finite-index aleph. Adding ℵ_(n+1)
Cohen reals then makes the continuum ℵ_(n+1) and preserves these bounds
at ℵ₁ and ℵ_(n+1). Thus the power function is constant from ℵ₁ to the
continuum, with value at least ℵ_ω.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- The internal statement that the power sets of ℵ₁ and of the reals
inject into each other. -/
def PowerAleph1EqPowerContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  let P := TransitiveModel.powersetIn M
  HasInjectionIn M (P (aleph1In M)) (P (P ZFSet.omega)) ∧
    HasInjectionIn M (P (P ZFSet.omega)) (P (aleph1In M))

/-- A closed sentence for equality of the two powers. -/
def powerAleph1EqPowerContinuumSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and (isPowersetF 3 0)
          (.ex (.and (isPowersetF 1 0) (.and (hasInjectionF 2 0) (hasInjectionF 0 2)))))))))))

theorem isSentence_powerAleph1EqPowerContinuumSentence :
    powerAleph1EqPowerContinuumSentence.IsSentence := rfl

theorem satisfies_powerAleph1EqPowerContinuumSentence_iff {M : Set ZFSet.{u}}
    [TransitiveModel M] :
    Satisfies M powerAleph1EqPowerContinuumSentence ↔ PowerAleph1EqPowerContinuumIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := TransitiveModel.powersetIn_mem h1
  have hR := TransitiveModel.powersetIn_mem hW
  have hQ := TransitiveModel.powersetIn_mem hR
  unfold Satisfies powerAleph1EqPowerContinuumSentence PowerAleph1EqPowerContinuumIn
  constructor
  · rintro ⟨w, hwM, hw, a, haM, ha, P, hPM, hp, R, hRM, hr, Q, hQM, hq, h₁, h₂⟩
    rw [realize_isOmega_iff hT hwM] at hw
    simp only [envCons_zero] at hw
    subst w
    rw [realize_isCardSuccF_omega rfl haM] at ha
    simp only [envCons_zero] at ha
    subst a
    rw [realize_isPowersetF (by simpa using h1) hPM] at hp
    simp only [envCons_zero, envCons_succ] at hp
    subst P
    rw [realize_isPowersetF (by simpa using hW) hRM] at hr
    simp only [envCons_zero, envCons_succ] at hr
    subst R
    rw [realize_isPowersetF (by simpa using hR) hQM] at hq
    simp only [envCons_zero, envCons_succ] at hq
    subst Q
    rw [realize_hasInjectionF hT (by simpa using hP) hQM] at h₁
    rw [realize_hasInjectionF hT hQM (by simpa using hP)] at h₂
    exact ⟨h₁, h₂⟩
  · rintro ⟨h₁, h₂⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, h1, (realize_isCardSuccF_omega rfl h1).mpr rfl,
      TransitiveModel.powersetIn M (aleph1In M), hP,
      (realize_isPowersetF (by simpa using h1) hP).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hR,
      (realize_isPowersetF (by simpa using hW) hR).mpr rfl,
      TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega), hQ,
      (realize_isPowersetF (by simpa using hR) hQ).mpr rfl, ?_, ?_⟩
    · exact (realize_hasInjectionF hT (by simpa using hP) hQ).mpr h₁
    · exact (realize_hasInjectionF hT hQ (by simpa using hP)).mpr h₂

theorem satisfies_powerAleph1EqPowerContinuumSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) powerAleph1EqPowerContinuumSentence ↔
      (2 : Cardinal.{0}) ^ ℵ₁ = (2 : Cardinal.{0}) ^ 𝔠 := by
  rw [satisfies_powerAleph1EqPowerContinuumSentence_iff, PowerAleph1EqPowerContinuumIn]
  dsimp only
  rw [hasInjectionIn_univ_iff, hasInjectionIn_univ_iff, powersetIn_univ, powersetIn_univ,
    powersetIn_univ, ZFSet.card_powerset, ZFSet.card_powerset, card_powerset_omega,
    card_aleph1In_univ]
  exact ⟨fun h ↦ le_antisymm h.1 h.2, fun h ↦ ⟨h.le, h.ge⟩⟩

/-- In the first extension CH still holds, and the power set of any given
finite-index aleph injects into the power set of ℵ₁. -/
theorem exists_ctm_ch_large_power_alephNat (n : ℕ) :
    ∃ N : CTM.{u}, CHIn N.carrier ∧ PowerAleph1GeAlephOmegaIn N.carrier ∧
      HasInjectionIn N.carrier (TransitiveModel.powersetIn N.carrier (alephNatIn N.carrier n))
        (TransitiveModel.powersetIn N.carrier (aleph1In N.carrier)) := by
  obtain ⟨M, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  let κ := cardSuccIn M.carrier (alephOmegaIn M.carrier)
  have hκ : κ ∈ M.carrier := cardSuccIn_mem hA
  obtain ⟨hReg, hωκ⟩ := isRegularCardinalIn_cardSuccIn hA isCardinalIn_alephOmegaIn
    (alephNatIn_subset_alephOmegaIn 0)
  have hSub : alephOmegaIn M.carrier ⊆ κ :=
    hReg.1.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hA isOrdinal_alephOmegaIn)
  let P := addOmega1Poset M.carrier κ hκ
  have hClosed : IsCountablyClosedIn M.carrier P := addOmega1Poset_isCountablyClosed hκ
  have hcc : HasAleph2CC M.carrier P := addOmega1Poset_aleph2_cc_of_ch hCH hκ
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hκN : κ ∈ N.carrier := subset_genericExtension P hG.one_mem hκ
  have hP1 := TransitiveModel.powersetIn_mem (aleph1In_mem (M := N.carrier))
  have hLower := addOmega1Poset_adds_kappa_subsets M hκ hG
  refine ⟨N, countablyClosed_preserves_chIn M P hClosed hG hCH, ?_, ?_⟩
  · have hAκ : alephOmegaIn N.carrier ⊆ κ := by
      rw [aleph2CC_and_countablyClosed_preserves_alephOmega M P hClosed hcc hG]
      exact hSub
    exact hasInjectionIn_trans alephOmegaIn_mem hκN hP1
      (hasInjectionIn_of_subset alephOmegaIn_mem hAκ) hLower
  · rw [aleph2CC_and_countablyClosed_preserves_alephNat M P hClosed hcc hG n]
    have hα := hSub (alephNatIn_mem_alephOmegaIn n)
    have hUpper := addOmega1Poset_powerset_bound M hGCH hκ hReg hωκ
      (hSub (alephNatIn_mem_alephOmegaIn 1)) hG hα
    exact hasInjectionIn_trans
      (TransitiveModel.powersetIn_mem (subset_genericExtension P hG.one_mem (alephNatIn_mem n)))
      hκN hP1 hUpper hLower

/-- A forcing of size at most the infinite cardinal κ bounds the power set
of κ in the extension by the old power set of κ. -/
theorem forcing_powersetIn_bound_of_small (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκ : IsCardinalIn M.carrier κ) (hωκ : ZFSet.omega ⊆ κ)
    (hP : HasInjectionIn M.carrier P.P κ) :
    let N := (M.extend P hG).carrier
    HasInjectionIn N (TransitiveModel.powersetIn N κ)
      (TransitiveModel.powersetIn M.carrier κ) := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hprod := TransitiveModel.prod_mem P.P_mem hκM
  have hprodκ := hasInjectionIn_prod_of_bounds hκM hκ hωκ P.P_mem hκM hP
    (hasInjectionIn_refl hκM)
  have hBound := hasInjectionIn_powersetIn_of_hasInjectionIn hprod hκM hprodκ
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN hκM))
    (hMN (TransitiveModel.powersetIn_mem hprod)) (hMN (TransitiveModel.powersetIn_mem hκM))
    (forcing_powersetIn_bound M P hG hκM) (hBound.in_larger_model hMN)

/-- Adding ℵ_(n+1) Cohen reals to the first extension preserves both
comparisons and yields the prescribed continuum. -/
theorem exists_ctm_large_power_plateau (n : ℕ) :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence (n + 1)) ∧
      Satisfies N.carrier powerAleph1GeAlephOmegaSentence ∧
      Satisfies N.carrier powerAleph1EqPowerContinuumSentence := by
  obtain ⟨M, hCH, hp, hUpper⟩ := exists_ctm_ch_large_power_alephNat.{u} (n + 1)
  have hκM := alephNatIn_mem (M := M.carrier) (n + 1)
  have hκ := isCardinalIn_alephNatIn (M := M.carrier) (n + 1)
  have hωκ := omega_subset_alephNatIn (M := M.carrier) (n + 1)
  let P := cohenPoset M.carrier (alephNatIn M.carrier (n + 1)) hκM
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκM
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hEq := cohenPoset_alephNat_continuumEqAlephNat_of_ch M hCH n hG
  refine ⟨N, (satisfies_continuumAtSentence_iff _).mpr hEq,
    satisfies_powerAleph1GeAlephOmegaSentence_iff.mpr
      (ccc_preserves_powerAleph1GeAlephOmega M P hccc hG hp),
    satisfies_powerAleph1EqPowerContinuumSentence_iff.mpr ?_⟩
  have hw := TransitiveModel.omega_mem (M := N.carrier)
  have hR := TransitiveModel.powersetIn_mem hw
  refine ⟨hasInjectionIn_powersetIn_of_hasInjectionIn aleph1In_mem hR
    (hasInjectionIn_cardSuccIn_powersetIn hw), ?_⟩
  have hNew := hasInjectionIn_powersetIn_of_hasInjectionIn hR (alephNatIn_mem (n + 1)) hEq.2
  rw [ccc_alephNatIn_eq M P hccc hG (n + 1)] at hNew
  have hBound := forcing_powersetIn_bound_of_small M P hG hκM hκ hωκ
    (hasInjectionIn_cohenPoset_card hκM hκ hωκ)
  have hOld := hasInjectionIn_old_powerset hMN aleph1In_mem
  have hPκ := hMN (TransitiveModel.powersetIn_mem hκM)
  have hP1 := hMN (TransitiveModel.powersetIn_mem aleph1In_mem)
  have hQ := TransitiveModel.powersetIn_mem (hMN aleph1In_mem)
  rw [ccc_aleph1In_eq M P hccc hG]
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hR)
    (TransitiveModel.powersetIn_mem (hMN hκM)) hQ hNew
    (hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN hκM)) hPκ hQ hBound
      (hasInjectionIn_trans hPκ hP1 hQ (hUpper.in_larger_model hMN) hOld))

/-- Faithful certificate with the continuum at ℵ₇ and equal powers at ℵ₁
and the continuum, both at least ℵ_ω. -/
def largePowerPlateauConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Cardinal.aleph.{0} ω ≤ 2 ^ (ℵ₁ : Cardinal.{0}) ∧
      (2 : Cardinal.{0}) ^ ℵ₁ = (2 : Cardinal.{0}) ^ 𝔠) where
  sentence := (continuumAtSentence 7).and
    (powerAleph1GeAlephOmegaSentence.and powerAleph1EqPowerContinuumSentence)
  isSentence := rfl
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 7)
    (and_congr satisfies_powerAleph1GeAlephOmegaSentence_univ_iff
      satisfies_powerAleph1EqPowerContinuumSentence_univ_iff)
  model := exists_ctm_large_power_plateau.{0} 6

assert_standard_axioms largePowerPlateauConsistentWithZFC

end TopologyByExample.Forcing
