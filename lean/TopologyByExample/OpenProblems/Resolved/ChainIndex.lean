/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Algebra.Ring.Pi
import Mathlib.Algebra.CharP.Two
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# A lemma of Ky Fan for chains with an involution

Let `c₀, …, cₙ` be mod 2 chains of a complex with an involution `ν`, such that the boundary of
`cₖ₊₁` is `cₖ + ν cₖ`. Suppose that there are `n` pairs of families of cells, each closed under
passing to faces, such that the members of a pair are disjoint and interchanged by `ν`, and such
that every cell of the chains belongs to one of the families. Then the number of points in `c₀` is
even.

This is a combinatorial form of the theorem of Borsuk and Ulam: a space with a free involution which
carries such chains with an odd number of points in `c₀` has no equivariant map to the sphere of
dimension `n - 1`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.GraphProduct

/-- A boundary operator on the mod 2 chains with cells in `T`, with an involution. -/
structure ChainSystem (T : Type) where
  /-- The boundary operator. -/
  bd : (T → ZMod 2) →+ (T → ZMod 2)
  /-- The involution. -/
  nu : T → T
  /-- The first cell is a face of the second one. -/
  inc : T → T → Prop
  /-- The number of points of a chain. -/
  eps : (T → ZMod 2) →+ ZMod 2
  /-- This is an involution. -/
  nu_nu : ∀ t, nu (nu t) = t
  /-- The boundary of a boundary vanishes. -/
  bd_bd : ∀ c, bd (bd c) = 0
  /-- The boundary commutes with the involution. -/
  bd_nu : ∀ c, bd (c ∘ nu) = bd c ∘ nu
  /-- The involution preserves faces. -/
  inc_nu : ∀ t u, inc t u → inc (nu t) (nu u)
  /-- The boundary at a cell is determined by the cells of which it is a face. -/
  bd_local : ∀ c t, (∀ u, inc t u → c u = 0) → bd c t = 0
  /-- A boundary has an even number of points. -/
  eps_bd : ∀ c, eps (bd c) = 0
  /-- The involution preserves the number of points. -/
  eps_nu : ∀ c, eps (c ∘ nu) = eps c

variable {T : Type} (S : ChainSystem T)

theorem two_eq_zero : (2 : T → ZMod 2) = 0 := by
  funext t
  exact (by decide : (2 : ZMod 2) = 0)

/-- The lemma of Ky Fan for chains. -/
theorem ChainSystem.eps_eq_zero {pos : ℕ → T → Prop}
    (hmono : ∀ i t u, S.inc t u → pos i u → pos i t) (hdisj : ∀ i t, pos i t → ¬ pos i (S.nu t))
    (n : ℕ) : ∀ c : ℕ → T → ZMod 2, (∀ k < n, S.bd (c (k + 1)) = c k + c k ∘ S.nu) →
      (∀ k ≤ n, ∀ t, c k t ≠ 0 → ∃ i < n, pos i t ∨ pos i (S.nu t)) → S.eps (c 0) = 0 := by
  classical
  induction n with
  | zero =>
    intro c _ hs
    have : c 0 = 0 := funext fun t ↦ by
      by_contra h
      obtain ⟨i, hi, -⟩ := hs 0 le_rfl t h
      exact absurd hi (Nat.not_lt_zero i)
    rw [this, map_zero]
  | succ n ih =>
    intro c hc hs
    let p : T → ZMod 2 := fun t ↦ if pos n t then 1 else 0
    let p' : T → ZMod 2 := p ∘ S.nu
    let q : T → ZMod 2 := 1 + p + p'
    have h2 : (2 : T → ZMod 2) = 0 := two_eq_zero
    have hpp : p' ∘ S.nu = p := funext fun t ↦ congrArg p (S.nu_nu t)
    have hcc : ∀ d : T → ZMod 2, (d ∘ S.nu) ∘ S.nu = d := fun d ↦
      funext fun t ↦ congrArg d (S.nu_nu t)
    have hmul : ∀ d e : T → ZMod 2, (d * e) ∘ S.nu = (d ∘ S.nu) * (e ∘ S.nu) := fun _ _ ↦ rfl
    have hadd : ∀ d e : T → ZMod 2, (d + e) ∘ S.nu = d ∘ S.nu + e ∘ S.nu := fun _ _ ↦ rfl
    have hq : q ∘ S.nu = q := by
      change (1 + p') + p' ∘ S.nu = 1 + p + p'
      rw [hpp]
      ring
    let d : ℕ → T → ZMod 2 := fun k ↦
      S.bd (p * c (k + 1)) + p * S.bd (c (k + 1)) + (q * c k) ∘ S.nu
    have hd0 : S.eps (d 0) = S.eps (c 0) := by
      change S.eps (S.bd (p * c 1) + p * S.bd (c 1) + (q * c 0) ∘ S.nu) = _
      rw [map_add, map_add, S.eps_bd, S.eps_nu, hc 0 (Nat.succ_pos n), mul_add, map_add]
      have h3 : S.eps (p * c 0 ∘ S.nu) = S.eps (p' * c 0) := by
        rw [← S.eps_nu (p' * c 0), hmul, hpp]
      rw [h3, zero_add, ← map_add, ← map_add]
      congr 1
      change p * c 0 + p' * c 0 + (1 + p + p') * c 0 = c 0
      linear_combination (p * c 0 + p' * c 0) * h2
    rw [← hd0]
    refine ih d (fun k hk ↦ ?_) fun k hk t ht ↦ ?_
    · have h3 := hc (k + 1) (by omega)
      have h4 := hc k (by omega)
      change S.bd (S.bd (p * c (k + 2)) + p * S.bd (c (k + 2)) + (q * c (k + 1)) ∘ S.nu) =
        (S.bd (p * c (k + 1)) + p * S.bd (c (k + 1)) + (q * c k) ∘ S.nu) +
        (S.bd (p * c (k + 1)) + p * S.bd (c (k + 1)) + (q * c k) ∘ S.nu) ∘ S.nu
      have h5 : p * c (k + 1) ∘ S.nu = (p' * c (k + 1)) ∘ S.nu := by rw [hmul, hpp]
      have h6 : q * c (k + 1) = c (k + 1) + p * c (k + 1) + p' * c (k + 1) := by
        change (1 + p + p') * _ = _
        ring
      rw [map_add, map_add, S.bd_bd, h3, mul_add, map_add, h5, S.bd_nu, S.bd_nu, h6, map_add,
        map_add, h4]
      simp only [hadd, hmul, hcc, hq]
      change 0 + _ + _ = (_ + p * _ + _) + (_ + p' * _ + _)
      change _ = (_ + p * _ + (1 + p + p') * _) + (_ + p' * _ + (1 + p + p') * _)
      linear_combination (S.bd (p' * c (k + 1)) ∘ S.nu - (p + p') * (c k + c k ∘ S.nu)) * h2
    · by_contra hno
      have key : ∀ u, c k u ≠ 0 ∨ c (k + 1) u ≠ 0 → ¬ pos n u → ¬ pos n (S.nu u) →
          ∃ i < n, pos i u ∨ pos i (S.nu u) := by
        intro u hu h3 h4
        obtain ⟨i, hi, hi'⟩ : ∃ i < n + 1, pos i u ∨ pos i (S.nu u) := by
          rcases hu with hu | hu
          · exact hs k (by omega) u hu
          · exact hs (k + 1) (by omega) u hu
        refine ⟨i, ?_, hi'⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h5 | rfl
        · exact h5
        · exact (hi'.elim h3 h4).elim
      have h1 : S.bd (p * c (k + 1)) t + p t * S.bd (c (k + 1)) t = 0 := by
        by_cases hpt : pos n t
        · have h3 : p t = 1 := ite_eq_left hpt
          rw [h3, one_mul]
          have h4 := S.bd_local (p * c (k + 1) + c (k + 1)) t fun u hu ↦ by
            by_cases hpu : pos n u
            · change (if pos n u then 1 else 0) * c (k + 1) u + c (k + 1) u = 0
              rw [ite_eq_left hpu, one_mul]
              exact CharTwo.add_self_eq_zero _
            · change (if pos n u then 1 else 0) * c (k + 1) u + c (k + 1) u = 0
              rw [ite_eq_right hpu, zero_mul, zero_add]
              by_contra hcu
              have h5 : ¬ pos n (S.nu u) := fun h ↦
                hdisj n t hpt (hmono n _ _ (S.inc_nu t u hu) h)
              obtain ⟨i, hi, hi'⟩ := key u (.inr hcu) hpu h5
              exact hno ⟨i, hi, hi'.imp (hmono i t u hu) (hmono i _ _ (S.inc_nu t u hu))⟩
          rw [map_add] at h4
          exact h4
        · have h3 : p t = 0 := ite_eq_right hpt
          rw [h3, zero_mul, add_zero]
          refine S.bd_local _ t fun u hu ↦ ?_
          change (if pos n u then 1 else 0) * c (k + 1) u = 0
          rw [ite_eq_right fun h ↦ hpt (hmono n t u hu h), zero_mul]
      have h2' : q (S.nu t) * c k (S.nu t) ≠ 0 := by
        intro h3
        refine ht ?_
        change S.bd (p * c (k + 1)) t + p t * S.bd (c (k + 1)) t + q (S.nu t) * c k (S.nu t) = 0
        rw [h1, h3, add_zero]
      have h3 : q (S.nu t) = q t := congrFun hq t
      have h4 : ¬ pos n t ∧ ¬ pos n (S.nu t) := by
        by_contra h5
        refine h2' ?_
        have h6 : q t = 0 := by
          change 1 + (if pos n t then 1 else 0) + (if pos n (S.nu t) then 1 else 0) = (0 : ZMod 2)
          by_cases h7 : pos n t
          · rw [ite_eq_left h7, ite_eq_right (hdisj n t h7)]
            decide
          · have h8 : pos n (S.nu t) := by
              by_contra h8
              exact h5 ⟨h7, h8⟩
            rw [ite_eq_right h7, ite_eq_left h8]
            decide
        rw [h3, h6, zero_mul]
      obtain ⟨i, hi, hi'⟩ := key (S.nu t) (.inl fun h ↦ h2' (by rw [h, mul_zero])) h4.2
        (by rw [S.nu_nu]; exact h4.1)
      rw [S.nu_nu] at hi'
      exact hno ⟨i, hi, hi'.symm⟩

end TopologyByExample.OpenProblems.Resolved.GraphProduct
