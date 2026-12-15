/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerModel
public import TopologyByExample.Forcing.Examples.LargePowerSentence
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A large power set of ℵ₁ with continuum ℵ₇

Start in a model of CH with at least ℵ_ω subsets of the reals. By CH,
this gives at least ℵ_ω subsets of ℵ₁. Adding ℵ₇ Cohen reals preserves
both ℵ₁ and ℵ_ω, so the old subsets still give the lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- In the model there are at least ℵ_ω subsets of ℵ₁. -/
def PowerAleph1GeAlephOmegaIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (alephOmegaIn M) (TransitiveModel.powersetIn M (aleph1In M))

/-- The sentence comparing ℵ_ω with the power set of ℵ₁. -/
def powerAleph1GeAlephOmegaSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and (isAlephOmegaF 3 0) (hasInjectionF 0 1))))))))

theorem isSentence_powerAleph1GeAlephOmegaSentence :
    powerAleph1GeAlephOmegaSentence.IsSentence := rfl

theorem satisfies_powerAleph1GeAlephOmegaSentence_iff {M : Set ZFSet.{u}}
    [TransitiveModel M] :
    Satisfies M powerAleph1GeAlephOmegaSentence ↔ PowerAleph1GeAlephOmegaIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := TransitiveModel.powersetIn_mem h1
  unfold Satisfies powerAleph1GeAlephOmegaSentence PowerAleph1GeAlephOmegaIn
  constructor
  · rintro ⟨w, hwM, hw, a, haM, ha, P, hPM, hpow, b, hbM, hb, hinj⟩
    rw [realize_isOmega_iff hT hwM] at hw
    simp only [envCons_zero] at hw
    subst w
    rw [realize_isCardSuccF_omega rfl haM] at ha
    simp only [envCons_zero] at ha
    subst a
    rw [realize_isPowersetF (by simpa using h1) hPM] at hpow
    simp only [envCons_zero, envCons_succ] at hpow
    subst P
    rw [realize_isAlephOmegaF rfl hbM] at hb
    simp only [envCons_zero] at hb
    subst b
    rw [realize_hasInjectionF hT hbM (by simpa using hP)] at hinj
    exact hinj
  · intro hinj
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, h1, (realize_isCardSuccF_omega rfl h1).mpr rfl,
      TransitiveModel.powersetIn M (aleph1In M), hP,
      (realize_isPowersetF (by simpa using h1) hP).mpr rfl,
      alephOmegaIn M, alephOmegaIn_mem, (realize_isAlephOmegaF rfl alephOmegaIn_mem).mpr rfl, ?_⟩
    exact (realize_hasInjectionF hT alephOmegaIn_mem (by simpa using hP)).mpr hinj

theorem satisfies_powerAleph1GeAlephOmegaSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) powerAleph1GeAlephOmegaSentence ↔
      Cardinal.aleph.{0} ω ≤ 2 ^ (ℵ₁ : Cardinal.{0}) := by
  rw [satisfies_powerAleph1GeAlephOmegaSentence_iff, PowerAleph1GeAlephOmegaIn,
    hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, card_aleph1In_univ,
    card_alephOmegaIn_univ]

/-- Injections between old sets remain injections in larger transitive models. -/
theorem HasInjectionIn.in_larger_model {M N : Set ZFSet.{u}} {a b : ZFSet.{u}}
    (h : HasInjectionIn M a b) (hMN : M ⊆ N) : HasInjectionIn N a b := by
  obtain ⟨f, hf, hinj⟩ := h
  exact ⟨f, hMN hf, hinj⟩

/-- An old power set injects into the power set computed in a larger model. -/
theorem hasInjectionIn_old_powerset {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] (hMN : M ⊆ N) {a : ZFSet.{u}} (ha : a ∈ M) :
    HasInjectionIn N (TransitiveModel.powersetIn M a) (TransitiveModel.powersetIn N a) := by
  refine hasInjectionIn_of_subset (hMN (TransitiveModel.powersetIn_mem ha)) fun b hb ↦ ?_
  obtain ⟨hbM, hba⟩ := (TransitiveModel.mem_powersetIn ha).mp hb
  exact (TransitiveModel.mem_powersetIn (hMN ha)).mpr ⟨hMN hbM, hba⟩

/-- The lower bound at ℵ₁ persists under ccc forcing. -/
theorem ccc_preserves_powerAleph1GeAlephOmega (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hp : PowerAleph1GeAlephOmegaIn M.carrier) :
    PowerAleph1GeAlephOmegaIn (M.extend P hG).carrier := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  unfold PowerAleph1GeAlephOmegaIn at *
  rw [ccc_alephOmegaIn_eq M P hccc hG, ccc_aleph1In_eq M P hccc hG]
  exact hasInjectionIn_trans (hMN alephOmegaIn_mem)
    (hMN (TransitiveModel.powersetIn_mem aleph1In_mem))
    (TransitiveModel.powersetIn_mem (hMN aleph1In_mem)) (hp.in_larger_model hMN)
    (hasInjectionIn_old_powerset hMN aleph1In_mem)

/-- A single model with continuum ℵ₇ and at least ℵ_ω subsets of ℵ₁. -/
theorem exists_ctm_two_gaps_at_aleph_one :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence 7) ∧
      Satisfies N.carrier powerAleph1GeAlephOmegaSentence := by
  obtain ⟨M, hCH, _, hp, _⟩ := exists_ctm_model5a_ch_large_power.{u}
  have hw := TransitiveModel.omega_mem (M := M.carrier)
  have hP := TransitiveModel.powersetIn_mem hw
  have hp₁ : PowerAleph1GeAlephOmegaIn M.carrier :=
    hasInjectionIn_trans alephOmegaIn_mem (TransitiveModel.powersetIn_mem hP)
      (TransitiveModel.powersetIn_mem aleph1In_mem) hp
      (hasInjectionIn_powersetIn_of_hasInjectionIn hP aleph1In_mem hCH)
  let P := cohenPoset M.carrier (alephNatIn M.carrier 7) (alephNatIn_mem 7)
  have hc : HasCCC M.carrier P := cohenPoset_hasCCC (M := M.carrier) (alephNatIn_mem 7)
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, (satisfies_continuumAtSentence_iff 7).mpr
    (cohenPoset_aleph7_continuumEqAleph7_of_ch M hCH hG),
    satisfies_powerAleph1GeAlephOmegaSentence_iff.mpr
      (ccc_preserves_powerAleph1GeAlephOmega M P hc hG hp₁)⟩

/-- Faithful consistency certificate for the lower bound at ℵ₁. -/
def twoGapsAtAlephOneConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Cardinal.aleph.{0} ω ≤ 2 ^ (ℵ₁ : Cardinal.{0})) where
  sentence := (continuumAtSentence 7).and powerAleph1GeAlephOmegaSentence
  isSentence := rfl
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 7)
    satisfies_powerAleph1GeAlephOmegaSentence_univ_iff
  model := exists_ctm_two_gaps_at_aleph_one.{0}

assert_standard_axioms twoGapsAtAlephOneConsistentWithZFC

end TopologyByExample.Forcing
