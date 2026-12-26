/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Ambient.Cardinals
public import TopologyByExample.Forcing.Sentences.Blocks

/-!
# The sentence `𝔠 = ℵ_n`

A sentence which says that the continuum is the cardinal `ℵ_n`, with its meaning in a transitive
model and in the universe.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula
open scoped Cardinal

/-- The variable with index i denotes the nth infinite cardinal. -/
def alephAtF : ℕ → ℕ → ZFFormula
  | 0, i => isOmega i
  | n + 1, i => .ex (.and (alephAtF n 0) (isCardSuccF 0 (i + 1)))

theorem realize_alephAtF {M : Set ZFSet.{u}} [TransitiveModel M]
    (n : ℕ) {i : ℕ} {ρ : ℕ → ZFSet.{u}} (hi : ρ i ∈ M) :
    Realize M (alephAtF n i) ρ ↔ ρ i = alephNatIn M n := by
  induction n generalizing i ρ with
  | zero => exact realize_isOmega_iff TransitiveModel.trans hi
  | succ n ih =>
    rw [alephAtF, realize_ex, alephNatIn]
    constructor
    · rintro ⟨a, ha, ha', hs⟩
      have h : a = alephNatIn M n :=
        (ih (i := 0) (ρ := envCons a ρ) ha).mp ha'
      rw [realize_isCardSuccF (by simpa using ha) (by simpa using hi)] at hs
      exact hs.trans (congrArg (cardSuccIn M) h)
    · intro he
      refine ⟨alephNatIn M n, alephNatIn_mem n, ?_, ?_⟩
      · exact (ih (i := 0) (ρ := envCons (alephNatIn M n) ρ) (alephNatIn_mem n)).mpr rfl
      · rw [realize_isCardSuccF (by simpa using alephNatIn_mem (M := M) n) (by simpa using hi)]
        exact he

/-- The continuum equals the nth infinite cardinal. -/
def continuumAtSentence (n : ℕ) : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (alephAtF n 0) (.and (hasInjectionF 0 1) (hasInjectionF 1 0)))))))

theorem satisfies_continuumAtSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] (n : ℕ) :
    Satisfies M (continuumAtSentence n) ↔
      HasInjectionIn M (alephNatIn M n) (TransitiveModel.powersetIn M ZFSet.omega) ∧
      HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (alephNatIn M n) := by
  have ht := TransitiveModel.trans (M := M)
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hp := TransitiveModel.powersetIn_mem hw
  unfold Satisfies continuumAtSentence
  constructor
  · rintro ⟨w, hwM, hω, P, hPM, hP, a, haM, ha, h₁, h₂⟩
    rw [realize_isOmega_iff ht hwM] at hω
    simp only [envCons_zero] at hω
    subst w
    rw [realize_isPowersetF (by simpa using hw) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP
    subst P
    rw [realize_alephAtF n haM] at ha
    simp only [envCons_zero] at ha
    subst a
    rw [realize_hasInjectionF ht (by simpa using haM) (by simpa using hp)] at h₁
    rw [realize_hasInjectionF ht (by simpa using hp) (by simpa using haM)] at h₂
    exact ⟨h₁, h₂⟩
  · rintro ⟨h₁, h₂⟩
    refine ⟨ZFSet.omega, hw, (realize_isOmega_iff ht hw).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hp,
      (realize_isPowersetF (by simpa using hw) hp).mpr rfl,
      alephNatIn M n, alephNatIn_mem n,
      ?_, ?_, ?_⟩
    · rw [realize_alephAtF n (by simpa using alephNatIn_mem (M := M) n)]
      rfl
    · rw [realize_hasInjectionF ht (by simpa using alephNatIn_mem (M := M) n)
        (by simpa using hp)]
      exact h₁
    · rw [realize_hasInjectionF ht (by simpa using hp)
        (by simpa using alephNatIn_mem (M := M) n)]
      exact h₂

theorem satisfies_continuumAtSentence_univ_iff (n : ℕ) :
    Satisfies (Set.univ : Set ZFSet.{0}) (continuumAtSentence n) ↔
      Cardinal.continuum.{0} = Cardinal.aleph n := by
  rw [satisfies_continuumAtSentence_iff, hasInjectionIn_univ_iff, hasInjectionIn_univ_iff,
    powersetIn_univ, card_powerset_omega, card_alephNatIn_univ]
  exact ⟨fun h ↦ le_antisymm h.2 h.1, fun h ↦ ⟨h.ge, h.le⟩⟩

assert_standard_axioms satisfies_continuumAtSentence_univ_iff

end TopologyByExample.Forcing
