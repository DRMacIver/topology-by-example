/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SmallSplitting.Reaping
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A closed sentence for the reaping number being the continuum

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open ZFFormula TransitiveModel

/-- For each family of infinite subsets of ω, either the power set of ω
injects into it or some infinite subset of ω splits every member. -/
@[expose] def reapingNumberEqContinuumSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.all (.imp (ball 0 (isInfSubOmegaF 3 0))
        (.or (hasInjectionF 1 0)
          (bex 1 (.and (isInfSubOmegaF 3 0) (ball 1 (splitsF 4 1 0))))))))))

theorem isSentence_reapingNumberEqContinuumSentence :
    reapingNumberEqContinuumSentence.IsSentence := rfl

theorem satisfies_reapingNumberEqContinuumSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M reapingNumberEqContinuumSentence ↔ ReapingNumberEqContinuumIn M := by
  have ht := TransitiveModel.trans (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hp := powersetIn_mem hw
  have key (ρ : ℕ → ZFSet.{u}) (h₀ : ρ 0 = powersetIn M ZFSet.omega)
      (h₁ : ρ 1 = ZFSet.omega) :
      Realize M (.all (.imp (ball 0 (isInfSubOmegaF 3 0))
        (.or (hasInjectionF 1 0)
          (bex 1 (.and (isInfSubOmegaF 3 0) (ball 1 (splitsF 4 1 0))))))) ρ ↔
        ReapingNumberEqContinuumIn M := by
    rw [realize_all]
    refine forall₂_congr fun F hF ↦ ?_
    rw [realize_imp, realize_ball_of_transitive ht (by simpa using hF)]
    have hi : (∀ Y ∈ F, Realize M (isInfSubOmegaF 3 0) (envCons Y (envCons F ρ))) ↔
        (∀ Y ∈ F, IsInfiniteSubOmega Y) := by
      refine forall₂_congr fun Y hY ↦ ?_
      rw [realize_isInfSubOmegaF (by simpa using h₁) (ht hF hY)]
      rfl
    rw [envCons_zero, hi]
    refine imp_congr_right fun h ↦ ?_
    rw [realize_or, realize_hasInjectionF ht (by simpa [h₀] using hp) hF,
      realize_bex_of_transitive ht (by simpa [h₀] using hp)]
    simp only [envCons_succ, envCons_zero, h₀]
    refine or_congr Iff.rfl (exists_congr fun X ↦ and_congr_right fun hX ↦ ?_)
    rw [realize_and, realize_isInfSubOmegaF (by simpa using h₁) (ht hp hX),
      realize_ball_of_transitive ht (by simpa using hF)]
    refine and_congr Iff.rfl (forall₂_congr fun Y hY ↦ ?_)
    rw [realize_splitsF (by simpa using h₁) (by simpa using ht hF hY) (h Y hY).1]
    rfl
  unfold Satisfies reapingNumberEqContinuumSentence
  constructor
  · rintro ⟨w, hw', hω, p, hp', hpow, hr⟩
    obtain rfl : w = ZFSet.omega := (realize_isOmega_iff ht hw').mp hω
    obtain rfl : p = powersetIn M ZFSet.omega :=
      (realize_isPowersetF (by simpa using hw) hp').mp hpow
    exact (key _ rfl rfl).mp hr
  · intro h
    exact ⟨_, hw, (realize_isOmega_iff ht hw).mpr rfl, _, hp,
      (realize_isPowersetF (by simpa using hw) hp).mpr rfl, (key _ rfl rfl).mpr h⟩

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.satisfies_reapingNumberEqContinuumSentence_iff
