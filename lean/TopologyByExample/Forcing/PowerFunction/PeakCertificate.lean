/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PowerFunction.PeakSecond
public import TopologyByExample.Forcing.PowerFunction.Plateau
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Cardinals.Continuum
import TopologyByExample.Forcing.Cardinals.TowerLength
import TopologyByExample.Forcing.Cohen.BoundingNumber
import TopologyByExample.Forcing.Cohen.Precaliber
import TopologyByExample.Forcing.Cohen.Profiles
import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
import TopologyByExample.Forcing.MartinAxiom.LadderChain
import TopologyByExample.Forcing.MartinAxiom.LadderPoset
import TopologyByExample.Forcing.Preservation.PowerBounds

/-!
# A strict increase between the powers of `ℵ₁` and the continuum

Adding Cohen reals to the second extension gives a model with `𝔠 = ℵ₇` and `ℵ_(ω+2) ≤ 2^ℵ₁ < 2^𝔠`.
The statements are expressed by sentences, which are therefore consistent together.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula
open scoped Cardinal Ordinal

/-- In the model there are at least ℵ_(ω+2) subsets of ℵ₁. -/
def PowerAleph1GeDoubleSuccIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (cardSuccIn M (cardSuccIn M (alephOmegaIn M)))
    (TransitiveModel.powersetIn M (aleph1In M))

/-- The sentence comparing ℵ_(ω+2) with the power set of ℵ₁. -/
def powerAleph1GeDoubleSuccSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and (isAlephOmegaF 3 0)
          (.ex (.and (isCardSuccF 1 0)
            (.ex (.and (isCardSuccF 1 0) (hasInjectionF 0 3))))))))))))

theorem isSentence_powerAleph1GeDoubleSuccSentence :
    powerAleph1GeDoubleSuccSentence.IsSentence := rfl

theorem satisfies_powerAleph1GeDoubleSuccSentence_iff {M : Set ZFSet.{u}}
    [TransitiveModel M] :
    Satisfies M powerAleph1GeDoubleSuccSentence ↔ PowerAleph1GeDoubleSuccIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := TransitiveModel.powersetIn_mem h1
  have hA : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hd := cardSuccIn_mem hA
  have hk := cardSuccIn_mem hd
  unfold Satisfies powerAleph1GeDoubleSuccSentence PowerAleph1GeDoubleSuccIn
  constructor
  · rintro ⟨w, hwM, hw, a, haM, ha, P, hPM, hpow, b, hbM, hb, d, hdM, hδ, k, hkM, hκ, hinj⟩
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
    rw [realize_isCardSuccF (by simpa using hA) hdM] at hδ
    simp only [envCons_zero, envCons_succ] at hδ
    subst d
    rw [realize_isCardSuccF (by simpa using hd) hkM] at hκ
    simp only [envCons_zero, envCons_succ] at hκ
    subst k
    rw [realize_hasInjectionF hT hkM (by simpa using hP)] at hinj
    exact hinj
  · intro hinj
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, h1, (realize_isCardSuccF_omega rfl h1).mpr rfl,
      TransitiveModel.powersetIn M (aleph1In M), hP,
      (realize_isPowersetF (by simpa using h1) hP).mpr rfl,
      alephOmegaIn M, alephOmegaIn_mem, (realize_isAlephOmegaF rfl alephOmegaIn_mem).mpr rfl,
      _, hd, (realize_isCardSuccF (by simpa using hA) hd).mpr rfl,
      _, hk, (realize_isCardSuccF (by simpa using hd) hk).mpr rfl, ?_⟩
    exact (realize_hasInjectionF hT hk (by simpa using hP)).mpr hinj

theorem satisfies_powerAleph1GeDoubleSuccSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) powerAleph1GeDoubleSuccSentence ↔
      Order.succ (Order.succ (Cardinal.aleph.{0} ω)) ≤ 2 ^ (ℵ₁ : Cardinal.{0}) := by
  rw [satisfies_powerAleph1GeDoubleSuccSentence_iff, PowerAleph1GeDoubleSuccIn,
    hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, card_aleph1In_univ,
    cardSuccIn_univ, Ordinal.card_toZFSet, Cardinal.card_ord, cardSuccIn_univ,
    Ordinal.card_toZFSet, Cardinal.card_ord, card_alephOmegaIn_univ]

/-- The lower bound at ℵ₁ persists under ccc forcing. -/
theorem ccc_preserves_powerAleph1GeDoubleSucc (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hp : PowerAleph1GeDoubleSuccIn M.carrier) :
    PowerAleph1GeDoubleSuccIn (M.extend P hG).carrier := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  unfold PowerAleph1GeDoubleSuccIn at *
  have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  rw [ccc_alephOmegaIn_eq M P hccc hG, ccc_aleph1In_eq M P hccc hG,
    ccc_cardSuccIn_eq M P hccc hG hA isCardinalIn_alephOmegaIn,
    ccc_cardSuccIn_eq M P hccc hG (cardSuccIn_mem hA) (isCardinalIn_cardSuccIn hA)]
  exact hasInjectionIn_trans (hMN (cardSuccIn_mem (cardSuccIn_mem hA)))
    (hMN (TransitiveModel.powersetIn_mem aleph1In_mem))
    (TransitiveModel.powersetIn_mem (hMN aleph1In_mem)) (hp.in_larger_model hMN)
    (hasInjectionIn_old_powerset hMN aleph1In_mem)

/-- The negation of the equality expresses the strict comparison. -/
theorem satisfies_powerAleph1LtPowerContinuumSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) (.not powerAleph1EqPowerContinuumSentence) ↔
      (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ 𝔠 := by
  change (¬ Satisfies (Set.univ : Set ZFSet.{0}) powerAleph1EqPowerContinuumSentence) ↔ _
  rw [satisfies_powerAleph1EqPowerContinuumSentence_univ_iff]
  exact ⟨fun h => lt_of_le_of_ne
    (Cardinal.power_le_power_left two_ne_zero Cardinal.aleph_one_le_continuum) h,
    fun h => h.ne⟩

/-- Add Cohen reals to a model with the two power bounds in place.
The predicate V records further conclusions in this extension. -/
theorem exists_ctm_peak_final_from (n : ℕ) (M : CTM.{u}) (hCH : CHIn M.carrier)
    {κ Λ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hΛ : Λ ∈ M.carrier)
    (hc : IsCardinalIn M.carrier κ) (hc' : IsCardinalIn M.carrier Λ) (hκΛ : κ ∈ Λ)
    (hΩ : alephOmegaIn M.carrier ⊆ κ) (hp : PowerAleph1GeDoubleSuccIn M.carrier)
    (hpow : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ)
    (hL : HasInjectionIn M.carrier Λ (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)))
    (V : Set ZFSet.{u} → Prop)
    (hv : ∀ G, ∀ hG : IsGeneric
      (cohenPoset M.carrier (alephNatIn M.carrier (n + 3)) (alephNatIn_mem (n + 3))) G,
        V (M.extend _ hG).carrier) :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence (n + 3)) ∧
      Satisfies N.carrier powerAleph1GeDoubleSuccSentence ∧
      Satisfies N.carrier (.not powerAleph1EqPowerContinuumSentence) ∧ V N.carrier := by
  have hα := alephNatIn_mem (M := M.carrier) (n + 3)
  have hαcard := isCardinalIn_alephNatIn (M := M.carrier) (n + 3)
  have hωα := omega_subset_alephNatIn (M := M.carrier) (n + 3)
  let P := cohenPoset M.carrier (alephNatIn M.carrier (n + 3)) hα
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hα
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hEq := cohenPoset_alephNat_continuumEqAlephNat_of_ch M hCH (n + 2) hG
  refine ⟨N, (satisfies_continuumAtSentence_iff _).mpr hEq,
    satisfies_powerAleph1GeDoubleSuccSentence_iff.mpr
      (ccc_preserves_powerAleph1GeDoubleSucc M P hccc hG hp), ?_, hv G hG⟩
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hR := TransitiveModel.powersetIn_mem (hMN hW)
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h2α : aleph2In M.carrier ⊆ alephNatIn M.carrier (n + 3) :=
    hαcard.1.isTransitive _ (alephNatIn_mem_of_lt (m := 2) (by omega))
  have hαR : HasInjectionIn N.carrier (alephNatIn M.carrier (n + 3))
      (TransitiveModel.powersetIn N.carrier ZFSet.omega) := by
    rw [← ccc_alephNatIn_eq M P hccc hG (n + 3)]
    exact hEq.1
  have h2R := hasInjectionIn_trans (hMN h2) (hMN hα) hR
    (hasInjectionIn_of_subset (hMN h2) h2α) hαR
  have hP2 := TransitiveModel.powersetIn_mem h2
  have hQ2 := TransitiveModel.powersetIn_mem (hMN h2)
  have hQ := TransitiveModel.powersetIn_mem hR
  have hLower := hasInjectionIn_trans (hMN hΛ) (hMN hP2) hQ (hL.in_larger_model hMN)
    (hasInjectionIn_trans (hMN hP2) hQ2 hQ (hasInjectionIn_old_powerset hMN h2)
      (hasInjectionIn_powersetIn_of_hasInjectionIn (hMN h2) hR h2R))
  have hcc : HasAleph2CC M.carrier P := fun A hA hAnt =>
    hasInjectionIn_trans hA hW aleph1In_mem (hccc A hA hAnt)
      (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))
  have hακ : alephNatIn M.carrier (n + 3) ⊆ κ :=
    fun _ h => hΩ (alephNatIn_subset_alephOmegaIn (n + 3) h)
  have hPκ := hasInjectionIn_trans P.P_mem hα hκ
    (hasInjectionIn_cohenPoset_card hα hαcard hωα) (hasInjectionIn_of_subset hα hακ)
  have hUpper := aleph2CC_powerset_aleph1_bound M P hcc hG hκ hc
    (fun _ h => hακ (hωα h)) hPκ hpow
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hQ1 := TransitiveModel.powersetIn_mem (hMN h1)
  intro he
  have hBack := (satisfies_powerAleph1EqPowerContinuumSentence_iff.mp he).2
  rw [ccc_aleph1In_eq M P hccc hG] at hBack
  exact (ccc_preserves_cardinals M P hccc hG hΛ hc').2 κ hκΛ
    (hasInjectionIn_trans (hMN hΛ) hQ (hMN hκ) hLower
      (hasInjectionIn_trans hQ hQ1 (hMN hκ) hBack hUpper))

/-- The final extension adds enough Cohen reals for the continuum to
reach ℵ_(n+3), retaining the strict power inequality. -/
theorem exists_ctm_large_power_peak_with (n : ℕ) (W : CTM.{u} → Prop)
    (V : Set ZFSet.{u} → Prop)
    (hw : ∀ (M : CTM.{u}), CHIn M.carrier → ∀ κ, ∀ hκ : κ ∈ M.carrier,
      alephOmegaIn M.carrier ⊆ κ → ∀ G, ∀ hG : IsGeneric (addOmega1Poset M.carrier κ hκ) G,
        W (M.extend _ hG))
    (hv : ∀ (M : CTM.{u}), W M → Singular.OldBound M.carrier → ∀ G, ∀ hG : IsGeneric
      (cohenPoset M.carrier (alephNatIn M.carrier (n + 3)) (alephNatIn_mem (n + 3))) G,
        V (M.extend _ hG).carrier) :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence (n + 3)) ∧
      Satisfies N.carrier powerAleph1GeDoubleSuccSentence ∧
      Satisfies N.carrier (.not powerAleph1EqPowerContinuumSentence) ∧ V N.carrier := by
  obtain ⟨M, hwM, hCH, ho, _, κ, hκ, Λ, hΛ, hc, hc', hκΛ, hΩ, hp, hpow, hL⟩ :=
    exists_ctm_peak_second.{u} W hw
  exact exists_ctm_peak_final_from n M hCH hκ hΛ hc hc' hκΛ hΩ hp hpow hL V (hv M hwM ho)

/-- The final extension adds enough Cohen reals for the continuum to
reach ℵ_(n+3), retaining the strict power inequality. -/
theorem exists_ctm_large_power_peak (n : ℕ) :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence (n + 3)) ∧
      Satisfies N.carrier powerAleph1GeDoubleSuccSentence ∧
      Satisfies N.carrier (.not powerAleph1EqPowerContinuumSentence) := by
  obtain ⟨N, hc, hp, hlt, _⟩ := exists_ctm_large_power_peak_with.{u} n
    (fun _ ↦ True) (fun _ ↦ True) (by intros; trivial) (by intros; trivial)
  exact ⟨N, hc, hp, hlt⟩

/-- Consistency with ZFC of 𝔠 = ℵ₇ and ℵ_(ω+2) ≤ 2^ℵ₁ < 2^𝔠. -/
def largePowerPeakConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Order.succ (Order.succ (Cardinal.aleph.{0} ω)) ≤ 2 ^ (ℵ₁ : Cardinal.{0}) ∧
      (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ 𝔠) where
  sentence := (continuumAtSentence 7).and
    (powerAleph1GeDoubleSuccSentence.and (.not powerAleph1EqPowerContinuumSentence))
  isSentence := rfl
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 7)
    (and_congr satisfies_powerAleph1GeDoubleSuccSentence_univ_iff
      satisfies_powerAleph1LtPowerContinuumSentence_univ_iff)
  model := exists_ctm_large_power_peak.{0} 4

assert_standard_axioms exists_ctm_peak_final_from
assert_standard_axioms largePowerPeakConsistentWithZFC

end TopologyByExample.Forcing
