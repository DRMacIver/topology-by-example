/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Collapse.CH
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Sentences.Blocks
import TopologyByExample.Forcing.Ambient.Cardinals
import TopologyByExample.Forcing.Examples.StemForcing.Model

/-!
# A cardinal below the continuum with more than continuum many subsets

The statement that some cardinal `κ < 𝔠` satisfies `𝔠 < 2 ^ κ` is independent of ZFC. Under the
continuum hypothesis every cardinal below `𝔠` is countable, so the statement fails; in a model
where `ℵ₁ < 𝔠 < 2 ^ ℵ₁` it holds with `κ = ℵ₁`.

Inside a transitive model `M` the statement is expressed without cardinals: there is a set `x`
such that `𝒫^M(ω)` does not inject into `x` and `𝒫^M(x)` does not inject into `𝒫^M(ω)`
(`SmallPowerAboveContinuumIn`). The sentence `smallPowerAboveContinuumSentence` says this in the
language of set theory, and in the universe `ZFSet.{0}` it is equivalent to the Lean proposition
`∃ κ : Cardinal.{0}, κ < 𝔠 ∧ 𝔠 < 2 ^ κ`.

As for every bundle of this kind, what is certified is the independence of the set-theoretic
sentence; see `TopologyByExample.Forcing.Certificates.Basic`.

## Main results

* `satisfies_smallPowerAboveContinuumSentence_iff`: the sentence expresses
  `SmallPowerAboveContinuumIn` in every transitive model.
* `not_smallPowerAboveContinuumIn_of_chIn`: the statement fails in a model of `CH`.
* `smallPowerAboveContinuumIndependentOfZFC`: the independence bundle.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- Inside `M`, some set has fewer than continuum many elements and more than continuum many
subsets: `𝒫^M(ω)` does not inject into it, and its power set does not inject into `𝒫^M(ω)`. -/
def SmallPowerAboveContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ x ∈ M, ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) x ∧
    ¬ HasInjectionIn M (TransitiveModel.powersetIn M x) (TransitiveModel.powersetIn M ZFSet.omega)

/-- Closed sentence for `SmallPowerAboveContinuumIn`: there are `ω`, its power set `P`, a set `x`
and its power set `Q` such that `P` does not inject into `x` and `Q` does not inject into `P`. -/
def smallPowerAboveContinuumSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.ex (.and (isPowersetF 1 0)
        (.and (.not (hasInjectionF 2 1)) (.not (hasInjectionF 0 2)))))))))

theorem isSentence_smallPowerAboveContinuumSentence :
    smallPowerAboveContinuumSentence.IsSentence := rfl

theorem satisfies_smallPowerAboveContinuumSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M smallPowerAboveContinuumSentence ↔ SmallPowerAboveContinuumIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  unfold Satisfies smallPowerAboveContinuumSentence SmallPowerAboveContinuumIn
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, x, hxM, Q, hQM, hQ, hno1, hno2⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isPowersetF (by simpa using hxM) hQM] at hQ
    simp only [envCons_zero, envCons_succ] at hQ; subst hQ
    refine ⟨x, hxM, fun h ↦ hno1 ?_, fun h ↦ hno2 ?_⟩
    · exact (realize_hasInjectionF hT (by simpa using hPW) (by simpa using hxM)).mpr h
    · exact (realize_hasInjectionF hT hQM (by simpa using hPW)).mpr h
  · rintro ⟨x, hxM, h1, h2⟩
    have hQ := TransitiveModel.powersetIn_mem hxM
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
      x, hxM, TransitiveModel.powersetIn M x, hQ,
      (realize_isPowersetF (by simpa using hxM) hQ).mpr rfl, fun h ↦ h1 ?_, fun h ↦ h2 ?_⟩
    · exact (realize_hasInjectionF hT (by simpa using hPW) (by simpa using hxM)).mp h
    · exact (realize_hasInjectionF hT hQ (by simpa using hPW)).mp h

/-- In the universe `ZFSet.{0}` the statement says that some cardinal below the continuum has
more than continuum many subsets. -/
theorem smallPowerAboveContinuumIn_univ_iff :
    SmallPowerAboveContinuumIn (Set.univ : Set ZFSet.{0}) ↔
      ∃ κ : Cardinal.{0}, κ < Cardinal.continuum ∧ Cardinal.continuum < 2 ^ κ := by
  unfold SmallPowerAboveContinuumIn
  simp only [Set.mem_univ, true_and, hasInjectionIn_univ_iff, powersetIn_univ,
    ZFSet.card_powerset, card_omega, Cardinal.two_power_aleph0, not_le]
  constructor
  · rintro ⟨x, h1, h2⟩
    exact ⟨x.card, h1, h2⟩
  · rintro ⟨κ, h1, h2⟩
    refine ⟨κ.ord.toZFSet, ?_, ?_⟩ <;> rwa [Ordinal.card_toZFSet, Cardinal.card_ord]

theorem satisfies_smallPowerAboveContinuumSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) smallPowerAboveContinuumSentence ↔
      ∃ κ : Cardinal.{0}, κ < Cardinal.continuum ∧ Cardinal.continuum < 2 ^ κ :=
  satisfies_smallPowerAboveContinuumSentence_iff.trans smallPowerAboveContinuumIn_univ_iff

/-- Under `CH` in `M`, every set of `M` either receives an injection from `𝒫^M(ω)` or has its
power set inject into `𝒫^M(ω)`: a countable set has at most continuum many subsets, and an
uncountable set has at least `ℵ₁ = 𝔠` elements. -/
theorem not_smallPowerAboveContinuumIn_of_chIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) : ¬ SmallPowerAboveContinuumIn M := by
  rintro ⟨x, hxM, h1, h2⟩
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  by_cases hx : HasInjectionIn M x ZFSet.omega
  · exact h2 (hasInjectionIn_powersetIn_of_hasInjectionIn hxM hW hx)
  · exact h1 (hasInjectionIn_trans hPW aleph1In_mem hxM hCH
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hxM hW hx))

/-- A countable transitive model in which `ℵ₁` lies below the continuum and has more than
continuum many subsets. -/
theorem exists_ctm_smallPowerAboveContinuum :
    ∃ M : CTM.{u}, SmallPowerAboveContinuumIn M.carrier := by
  obtain ⟨M, -, -, -, -, hNotCH, hNotPow, -⟩ := exists_ctm_st_not_s1_large_2aleph1.{u}
  exact ⟨M, aleph1In M.carrier, aleph1In_mem, hNotCH, hNotPow⟩

/-- The sentence `smallPowerAboveContinuumSentence`, which in the universe `ZFSet.{0}` says that
some cardinal below the continuum has more than continuum many subsets, is independent of ZFC:
it fails in a countable transitive model of `CH` and holds in one where
`ℵ₁ < 𝔠 < 2 ^ ℵ₁`. -/
def smallPowerAboveContinuumIndependentOfZFC :
    IndependentOfZFC
      (∃ κ : Cardinal.{0}, κ < Cardinal.continuum ∧ Cardinal.continuum < 2 ^ κ) where
  sentence := smallPowerAboveContinuumSentence
  isSentence := isSentence_smallPowerAboveContinuumSentence
  faithful := satisfies_smallPowerAboveContinuumSentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_smallPowerAboveContinuum.{0}
    ⟨M, satisfies_smallPowerAboveContinuumSentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_ch_constructible.{0}
    ⟨M, fun hs ↦ not_smallPowerAboveContinuumIn_of_chIn h
      (satisfies_smallPowerAboveContinuumSentence_iff.mp hs)⟩

end TopologyByExample.Forcing
