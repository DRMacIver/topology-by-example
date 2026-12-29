/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PowerFunction.Plateau
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Power set comparisons for the cleavability questions

Express an upper bound for a power set by an infinite cardinal or by its power
set. We will use three successive finite alephs at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.PowerCleavers

open Forcing Forcing.ZFFormula
open scoped Cardinal

/-- An injection from the power set at the nth aleph into the mth aleph
or, when the flag is set, its power set. -/
def comparison (n m : ℕ) (b : Bool) : ZFFormula :=
  .ex (.and (alephAtF n 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (alephAtF m 0)
        (.ex (.and (if b then isPowersetF 1 0 else .eq 0 1) (hasInjectionF 2 0))))))))

private theorem right {M : Set ZFSet.{0}} [TransitiveModel M] (b : Bool)
    {ρ : ℕ → ZFSet.{0}} (h : ρ 1 ∈ M) (hy : ρ 0 ∈ M) :
    Realize M (if b then isPowersetF 1 0 else .eq 0 1) ρ ↔
      ρ 0 = (if b then TransitiveModel.powersetIn M (ρ 1) else ρ 1) := by
  cases b
  · rfl
  · exact realize_isPowersetF h hy

theorem comparison_iff {M : Set ZFSet.{0}} [TransitiveModel M] (n m : ℕ) (b : Bool) :
    Satisfies M (comparison n m b) ↔
      HasInjectionIn M (TransitiveModel.powersetIn M (alephNatIn M n))
        (if b then TransitiveModel.powersetIn M (alephNatIn M m) else alephNatIn M m) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := alephNatIn_mem (M := M) n
  have hp := TransitiveModel.powersetIn_mem hn
  have hm := alephNatIn_mem (M := M) m
  have hy : (if b then TransitiveModel.powersetIn M (alephNatIn M m)
      else alephNatIn M m) ∈ M := by
    split
    · exact TransitiveModel.powersetIn_mem hm
    · exact hm
  unfold Satisfies comparison
  constructor
  · rintro ⟨a, ha, ha', P, hP, hP', c, hc, hc', y, hY, hY', hi⟩
    rw [realize_alephAtF n ha] at ha'
    simp only [envCons_zero] at ha'
    subst a
    rw [realize_isPowersetF (by simpa using hn) hP] at hP'
    simp only [envCons_zero, envCons_succ] at hP'
    subst P
    rw [realize_alephAtF m hc] at hc'
    simp only [envCons_zero] at hc'
    subst c
    rw [right b (by simpa using hm) hY] at hY'
    simp only [envCons_zero, envCons_succ] at hY'
    subst y
    rw [realize_hasInjectionF ht (by simpa using hp) hy] at hi
    exact hi
  · intro hi
    refine ⟨alephNatIn M n, hn, ?_, TransitiveModel.powersetIn M (alephNatIn M n), hp,
      (realize_isPowersetF (by simpa using hn) hp).mpr rfl,
      alephNatIn M m, hm, ?_, _, hy, ?_, ?_⟩
    · rw [realize_alephAtF n (by simpa using hn)]
      rfl
    · rw [realize_alephAtF m (by simpa using hm)]
      rfl
    · rw [right b (by simpa using hm) hy]
      rfl
    · exact (realize_hasInjectionF ht (by simpa using hp) hy).mpr hi

theorem upper (n m : ℕ) :
    Satisfies (Set.univ : Set ZFSet.{0}) (comparison n m false) ↔
      (2 : Cardinal.{0}) ^ Cardinal.aleph n ≤ Cardinal.aleph m := by
  rw [comparison_iff, hasInjectionIn_univ_iff]
  simp only [Bool.false_eq_true, ↓reduceIte, powersetIn_univ, ZFSet.card_powerset,
    card_alephNatIn_univ]

theorem flat (n m : ℕ) :
    Satisfies (Set.univ : Set ZFSet.{0}) (comparison n m true) ↔
      (2 : Cardinal.{0}) ^ Cardinal.aleph n ≤ 2 ^ Cardinal.aleph m := by
  rw [comparison_iff, hasInjectionIn_univ_iff]
  simp only [↓reduceIte, powersetIn_univ, ZFSet.card_powerset, card_alephNatIn_univ]

/-- CH with equal powers at the first two uncountable cardinals. -/
def closureModel : ConsistentWithZFC
    ((2 : Cardinal.{0}) ^ ℵ₀ ≤ ℵ₁ ∧ (2 : Cardinal.{0}) ^ Cardinal.aleph 2 ≤ 2 ^ ℵ₁) where
  sentence := (comparison 0 1 false).and (comparison 2 1 true)
  isSentence := rfl
  faithful := by
    have h := and_congr (upper 0 1) (flat 2 1)
    simp only [Nat.cast_zero, Nat.cast_one, Nat.cast_ofNat, Cardinal.aleph_zero] at h
    exact h
  model := by
    obtain ⟨N, hCH, _, he⟩ := exists_ctm_ch_large_power_alephNat.{0} 2
    exact ⟨N, (comparison_iff 0 1 false).mpr hCH, (comparison_iff 2 1 true).mpr he⟩

assert_standard_axioms closureModel

end TopologyByExample.OpenProblems.Resolved.PowerCleavers
