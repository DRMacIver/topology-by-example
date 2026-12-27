/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Forcing.Ambient.Cardinals
public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Cohen.AlephOmega
public import TopologyByExample.Forcing.Cohen.AlephTwoModel
public import TopologyByExample.Forcing.Collapse.CH
public import TopologyByExample.Forcing.Sentences.Cardinals

/-!
# The continuum hypothesis and cardinal arithmetic: faithfulness and independence

The forcing library expresses the continuum hypothesis by a first-order sentence `chSentence`,
equivalent in every transitive model `M` to the internal statement `CHIn M`, and it constructs
countable transitive models of ZFC in which `CHIn` holds and in which it fails. Elsewhere the
continuum hypothesis is the Lean proposition `Cardinal.continuum.{0} = Cardinal.aleph 1`.

This file proves that the two agree in the ambient universe: `CHIn (Set.univ : Set ZFSet.{0})`
holds iff `Cardinal.continuum.{0} = Cardinal.aleph 1` (`chIn_univ_iff`). With the library's
models this gives `chIndependentOfZFC`: the sentence `chSentence`, which says exactly
`Cardinal.continuum.{0} = Cardinal.aleph 1` when read in `ZFSet.{0}`, is independent of ZFC.

The same is done for the other cardinal-arithmetic statements that the library treats:
`𝔠 = ℵ₂`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠` and `2^ℵ₁ = 𝔠`, each against the Lean proposition
used for it elsewhere.

What these bundles certify is the independence of the set-theoretic sentences. They do not
certify the independence of any statement proved in Lean from one of these propositions: such a
proof is a theorem of Lean's type theory, not a derivation from ZFC.

## Main results

* `chIn_univ_iff`, `satisfies_chSentence_univ_iff`, `chIndependentOfZFC`.
* `continuumEqAleph2IndependentOfZFC`, `continuumGtAleph2IndependentOfZFC`,
  `continuumGeAlephOmegaIndependentOfZFC`, `powerContinuumGeAlephOmegaIndependentOfZFC`,
  `powerAleph1EqContinuumIndependentOfZFC`, with their faithfulness lemmas.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

/-! ### The continuum hypothesis -/

/-- The continuum hypothesis computed in the universe `ZFSet.{0}` is
`Cardinal.continuum.{0} = Cardinal.aleph 1`. -/
theorem chIn_univ_iff :
    CHIn (Set.univ : Set ZFSet.{0}) ↔ Cardinal.continuum.{0} = Cardinal.aleph 1 := by
  rw [CHIn, hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, card_aleph1In_univ]
  exact ⟨fun h => le_antisymm h (Cardinal.aleph_one_le_iff.2 Cardinal.aleph0_lt_continuum),
    fun h => h.le⟩

theorem satisfies_chSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) chSentence ↔
      Cardinal.continuum.{0} = Cardinal.aleph 1 :=
  satisfies_chSentence_iff.trans chIn_univ_iff

/-- The sentence `chSentence`, which in the universe `ZFSet.{0}` says
`Cardinal.continuum.{0} = Cardinal.aleph 1`, is independent of ZFC: it holds in a countable
transitive model (the collapse model) and fails in another (the Cohen model). -/
def chIndependentOfZFC : IndependentOfZFC (Cardinal.continuum.{0} = Cardinal.aleph 1) where
  sentence := chSentence
  isSentence := isSentence_chSentence
  faithful := satisfies_chSentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_ch_constructible.{0}; ⟨M, satisfies_chSentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_CH.{0}
    ⟨M, fun hs => h (satisfies_chSentence_iff.mp hs)⟩

/-! ### `𝔠 = ℵ₂` -/

theorem continuumEqAleph2In_univ_iff :
    ContinuumEqAleph2In (Set.univ : Set ZFSet.{0}) ↔
      Cardinal.continuum.{0} = Cardinal.aleph 2 := by
  rw [ContinuumEqAleph2In, hasInjectionIn_univ_iff, hasInjectionIn_univ_iff, powersetIn_univ,
    card_powerset_omega, card_aleph2In_univ]
  exact ⟨fun h => le_antisymm h.2 h.1, fun h => ⟨h.ge, h.le⟩⟩

theorem satisfies_continuumEqAleph2Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) continuumEqAleph2Sentence ↔
      Cardinal.continuum.{0} = Cardinal.aleph 2 :=
  satisfies_continuumEqAleph2Sentence_iff.trans continuumEqAleph2In_univ_iff

/-- The sentence `continuumEqAleph2Sentence`, which in the universe `ZFSet.{0}` says
`Cardinal.continuum.{0} = Cardinal.aleph 2`, is independent of ZFC. -/
def continuumEqAleph2IndependentOfZFC :
    IndependentOfZFC (Cardinal.continuum.{0} = Cardinal.aleph 2) where
  sentence := continuumEqAleph2Sentence
  isSentence := isSentence_continuumEqAleph2Sentence
  faithful := satisfies_continuumEqAleph2Sentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_continuumEqAleph2.{0}
    ⟨M, satisfies_continuumEqAleph2Sentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_continuumEqAleph2.{0}
    ⟨M, fun hs => h (satisfies_continuumEqAleph2Sentence_iff.mp hs)⟩

/-! ### `ℵ₂ < 𝔠` -/

theorem continuumGtAleph2In_univ_iff :
    ContinuumGtAleph2In (Set.univ : Set ZFSet.{0}) ↔
      (Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.continuum := by
  rw [ContinuumGtAleph2In, hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega,
    card_aleph2In_univ, not_le]

theorem satisfies_continuumGtAleph2Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) continuumGtAleph2Sentence ↔
      (Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.continuum :=
  satisfies_continuumGtAleph2Sentence_iff.trans continuumGtAleph2In_univ_iff

/-- The sentence `continuumGtAleph2Sentence`, which in the universe `ZFSet.{0}` says
`Cardinal.aleph 2 < Cardinal.continuum`, is independent of ZFC. -/
def continuumGtAleph2IndependentOfZFC :
    IndependentOfZFC ((Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.continuum) where
  sentence := continuumGtAleph2Sentence
  isSentence := isSentence_continuumGtAleph2Sentence
  faithful := satisfies_continuumGtAleph2Sentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_continuumGtAleph2.{0}
    ⟨M, satisfies_continuumGtAleph2Sentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_continuumGtAleph2.{0}
    ⟨M, fun hs => h (satisfies_continuumGtAleph2Sentence_iff.mp hs)⟩

/-! ### `ℵ_ω ≤ 𝔠` -/

theorem continuumGeAlephOmegaIn_univ_iff :
    ContinuumGeAlephOmegaIn (Set.univ : Set ZFSet.{0}) ↔
      Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum := by
  rw [ContinuumGeAlephOmegaIn, hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega,
    card_alephOmegaIn_univ]

theorem satisfies_continuumGeAlephOmegaSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) continuumGeAlephOmegaSentence ↔
      Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum :=
  satisfies_continuumGeAlephOmegaSentence_iff.trans continuumGeAlephOmegaIn_univ_iff

/-- The sentence `continuumGeAlephOmegaSentence`, which in the universe `ZFSet.{0}` says
`Cardinal.aleph ω ≤ Cardinal.continuum`, is independent of ZFC. -/
def continuumGeAlephOmegaIndependentOfZFC :
    IndependentOfZFC (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) where
  sentence := continuumGeAlephOmegaSentence
  isSentence := isSentence_continuumGeAlephOmegaSentence
  faithful := satisfies_continuumGeAlephOmegaSentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_continuumGeAlephOmega.{0}
    ⟨M, satisfies_continuumGeAlephOmegaSentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_continuumGeAlephOmega.{0}
    ⟨M, fun hs => h (satisfies_continuumGeAlephOmegaSentence_iff.mp hs)⟩

/-! ### `ℵ_ω ≤ 2^𝔠` -/

theorem powerContinuumGeAlephOmegaIn_univ_iff :
    PowerContinuumGeAlephOmegaIn (Set.univ : Set ZFSet.{0}) ↔
      Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum := by
  rw [PowerContinuumGeAlephOmegaIn, hasInjectionIn_univ_iff, powersetIn_univ, powersetIn_univ,
    ZFSet.card_powerset, card_powerset_omega, card_alephOmegaIn_univ]

theorem satisfies_powerContinuumGeAlephOmegaSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) powerContinuumGeAlephOmegaSentence ↔
      Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum :=
  satisfies_powerContinuumGeAlephOmegaSentence_iff.trans powerContinuumGeAlephOmegaIn_univ_iff

/-- The sentence `powerContinuumGeAlephOmegaSentence`, which in the universe `ZFSet.{0}` says
`Cardinal.aleph ω ≤ 2 ^ Cardinal.continuum`, is independent of ZFC. -/
def powerContinuumGeAlephOmegaIndependentOfZFC :
    IndependentOfZFC (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) where
  sentence := powerContinuumGeAlephOmegaSentence
  isSentence := isSentence_powerContinuumGeAlephOmegaSentence
  faithful := satisfies_powerContinuumGeAlephOmegaSentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_powerContinuumGeAlephOmega.{0}
    ⟨M, satisfies_powerContinuumGeAlephOmegaSentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_powerContinuumGeAlephOmega.{0}
    ⟨M, fun hs => h (satisfies_powerContinuumGeAlephOmegaSentence_iff.mp hs)⟩

/-! ### `2^ℵ₁ = 𝔠` -/

theorem powerAleph1EqContinuumIn_univ_iff :
    PowerAleph1EqContinuumIn (Set.univ : Set ZFSet.{0}) ↔
      2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum := by
  rw [PowerAleph1EqContinuumIn, hasInjectionIn_univ_iff, powersetIn_univ, powersetIn_univ,
    ZFSet.card_powerset, card_aleph1In_univ, card_powerset_omega]
  refine ⟨fun h => le_antisymm h ?_, fun h => h.le⟩
  rw [← Cardinal.two_power_aleph0]
  exact Cardinal.power_le_power_left two_ne_zero (Cardinal.aleph0_le_aleph 1)

theorem satisfies_powerAleph1EqContinuumSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) powerAleph1EqContinuumSentence ↔
      2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum :=
  satisfies_powerAleph1EqContinuumSentence_iff.trans powerAleph1EqContinuumIn_univ_iff

/-- The sentence `powerAleph1EqContinuumSentence`, which in the universe `ZFSet.{0}` says
`2 ^ Cardinal.aleph 1 = Cardinal.continuum`, is independent of ZFC. -/
def powerAleph1EqContinuumIndependentOfZFC :
    IndependentOfZFC (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) where
  sentence := powerAleph1EqContinuumSentence
  isSentence := isSentence_powerAleph1EqContinuumSentence
  faithful := satisfies_powerAleph1EqContinuumSentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_powerAleph1EqContinuum.{0}
    ⟨M, satisfies_powerAleph1EqContinuumSentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_powerAleph1EqContinuum.{0}
    ⟨M, fun hs => h (satisfies_powerAleph1EqContinuumSentence_iff.mp hs)⟩

end TopologyByExample.Forcing
