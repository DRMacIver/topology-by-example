/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularBound -- Internal bound
public import TopologyByExample.Forcing.Examples.LargePowerSingularCountablePower -- Function graphs
public import TopologyByExample.Cardinals.LargePowerSingularSCH -- Countable power bound
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A sentence for the countable power bound

For every cardinal strictly above the continuum require an injection
of the set of its countable sequences into a finite iterate of its cardinal successor.
Comparing injections in both directions expresses the strict inequality.
In the full universe, counting function graphs gives the corresponding
cardinal inequality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open scoped Cardinal Ordinal
open TopologyByExample.Cardinals ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- With κ in slot zero and ω in slot two, bound κ to the countable power. -/
def upperAtF (n : ℕ) : ZFFormula :=
  .ex (.and (isFunsInF 3 1 0) (.ex (.and (iterSuccF n 2) (hasInjectionF 1 0))))

private theorem realize_upperAtF (n : ℕ) {ρ : ℕ → ZFSet.{u}} (hκ : ρ 0 ∈ M) (hw : ρ 2 ∈ M) :
    Realize M (upperAtF n) ρ ↔
      HasInjectionIn M (TransitiveModel.funsIn M (ρ 2) (ρ 0)) ((cardSuccIn M)^[n] (ρ 0)) := by
  have hT := TransitiveModel.trans (M := M)
  have hF := TransitiveModel.funsIn_mem hw hκ
  have hs := iter_cardSuccIn_mem hκ n
  unfold upperAtF
  constructor
  · rintro ⟨F, hFM, hfe, s, hsM, hse, h⟩
    rw [realize_isFunsInF (by simpa using hw) (by simpa using hκ) hFM] at hfe
    rw [realize_iterSuccF n (by simpa using hκ) hsM] at hse
    rw [realize_hasInjectionF hT (by simpa using hFM) hsM] at h
    simp only [envCons_zero, envCons_succ] at hfe hse h
    rwa [hfe, hse] at h
  · intro h
    exact ⟨_, hF, (realize_isFunsInF (by simpa using hw) (by simpa using hκ) hF).mpr rfl,
      _, hs, (realize_iterSuccF n (by simpa using hκ) hs).mpr rfl,
      (realize_hasInjectionF hT (by simpa using hF) hs).mpr h⟩

/-- The countable power bound with a finite iterate of the cardinal successor. -/
def IterBound (M : Set ZFSet.{u}) [TransitiveModel M] (n : ℕ) : Prop :=
  ∀ κ ∈ M, IsCardinalIn M κ → ZFSet.omega ∈ κ →
    HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) κ →
    ¬ HasInjectionIn M κ (TransitiveModel.powersetIn M ZFSet.omega) →
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) ((cardSuccIn M)^[n] κ)

/-- Quantify over cardinals above the reals in slot zero, with ω in slot one. -/
def aboveContinuumAtF (n : ℕ) : ZFFormula :=
  .all (.imp (isCardinalF 0) (.imp (.mem 2 0) (.imp (hasInjectionF 1 0)
    (.imp (.not (hasInjectionF 0 1)) (upperAtF n)))))

private theorem realize_aboveContinuumAtF (n : ℕ) {ρ : ℕ → ZFSet.{u}}
    (hω : ρ 1 = ZFSet.omega) (hR : ρ 0 = TransitiveModel.powersetIn M ZFSet.omega) :
    Realize M (aboveContinuumAtF n) ρ ↔ IterBound M n := by
  have hT := TransitiveModel.trans (M := M)
  have hw : ρ 1 ∈ M := hω.symm ▸ TransitiveModel.omega_mem
  have hr : ρ 0 ∈ M := hR.symm ▸ TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  rw [aboveContinuumAtF, realize_all, IterBound]
  refine forall_congr' fun κ ↦ imp_congr_right fun hκ ↦ ?_
  rw [realize_imp, realize_isCardinalF hκ, realize_imp, realize_mem, realize_imp,
    realize_hasInjectionF hT (by simpa using hr) hκ, realize_imp, realize_not,
    realize_hasInjectionF hT hκ (by simpa using hr), realize_upperAtF n hκ (by simpa using hw)]
  simp only [envCons_zero, envCons_succ, hω, hR]

/-- A closed formula for the bound on powers of all cardinals above the continuum. -/
def iterBoundSentence (n : ℕ) : ZFFormula :=
  .ex (.and (isOmega 0) (.ex (.and (isPowersetF 1 0) (aboveContinuumAtF n))))

theorem isSentence_iterBoundSentence (n : ℕ) : (iterBoundSentence n).IsSentence := by
  simp only [IsSentence, iterBoundSentence, aboveContinuumAtF, upperAtF,
    ZFFormula.all, ZFFormula.imp, freeBound, iterSuccF_freeBound]
  rfl

theorem satisfies_iterBoundSentence_iff (n : ℕ) :
    Satisfies M (iterBoundSentence n) ↔ IterBound M n := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hR := TransitiveModel.powersetIn_mem hW
  unfold Satisfies iterBoundSentence
  constructor
  · rintro ⟨w, hw, he, R, hr, hrw, h⟩
    rw [realize_isOmega_iff hT hw] at he
    simp only [envCons_zero] at he
    subst w
    rw [realize_isPowersetF (by simpa using hW) hr] at hrw
    exact (realize_aboveContinuumAtF n rfl hrw).mp h
  · exact fun h ↦ ⟨_, hW, (realize_isOmega_iff hT hW).mpr rfl,
      _, hR, (realize_isPowersetF (by simpa using hW) hR).mpr rfl,
      (realize_aboveContinuumAtF n rfl rfl).mpr h⟩

private theorem initial_cardinal (κ : Cardinal.{u}) :
    IsCardinalIn (Set.univ : Set ZFSet.{u}) κ.ord.toZFSet := by
  refine ⟨ZFSet.isOrdinal_toZFSet _, fun α hα hi ↦ ?_⟩
  obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hα
  rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Ordinal.card_toZFSet,
    Cardinal.card_ord] at hi
  exact (Cardinal.lt_ord.mp ho).not_ge hi

theorem satisfies_iterBoundSentence_univ_iff (n : ℕ) :
    Satisfies (Set.univ : Set ZFSet.{u}) (iterBoundSentence n) ↔
      ∀ κ : Cardinal.{u}, 𝔠 < κ → κ ^ ℵ₀ ≤ Order.succ^[n] κ := by
  rw [satisfies_iterBoundSentence_iff]
  constructor
  · intro h κ hk
    have hw : ZFSet.omega ∈ κ.ord.toZFSet := by
      rw [← omega0_toZFSet_eq_omega, Ordinal.toZFSet_mem_toZFSet_iff, ← Cardinal.ord_aleph0]
      exact Cardinal.ord_lt_ord.mpr (Cardinal.aleph0_le_continuum.trans_lt hk)
    have hi := h _ (Set.mem_univ _) (initial_cardinal κ) hw
    simp only [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, card_funsIn_univ,
      card_omega, card_iter_cardSuccIn_univ, Ordinal.card_toZFSet, Cardinal.card_ord] at hi
    exact hi hk.le hk.not_ge
  · intro h κ _ _ _ _ hn
    rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega] at hn
    rw [hasInjectionIn_univ_iff, card_funsIn_univ, card_omega, card_iter_cardSuccIn_univ]
    exact h _ (lt_of_not_ge hn)

/-- The one-successor instance of the upper bound on countable sequences. -/
abbrev upperF : ZFFormula := upperAtF 1

/-- Restrict the one-successor bound to cardinals above the reals. -/
abbrev aboveContinuumF : ZFFormula := aboveContinuumAtF 1

/-- The sentence for the one-successor countable power bound. -/
abbrev boundSentence : ZFFormula := iterBoundSentence 1

theorem isSentence_boundSentence : boundSentence.IsSentence := rfl

theorem satisfies_boundSentence_iff : Satisfies M boundSentence ↔ Bound M :=
  satisfies_iterBoundSentence_iff 1

theorem satisfies_boundSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{u}) boundSentence ↔ CountablePowerBound.{u} :=
  satisfies_iterBoundSentence_univ_iff 1

assert_standard_axioms satisfies_iterBoundSentence_univ_iff
assert_standard_axioms satisfies_boundSentence_iff
assert_standard_axioms satisfies_boundSentence_univ_iff

end TopologyByExample.Forcing.Singular
