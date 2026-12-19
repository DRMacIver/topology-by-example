/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWOctOrthonormal
import Mathlib.Tactic.FinCases

/-!
# The multiplication table of a Cayley frame

The seven oriented triples of imaginary basis vectors are 123, 145,
246, 347, 257, 176 and 365. Each determines the products on its three
pairs by skew-adjointness and anticommutation. Thus the linear map
taking one Cayley basis to another preserves the products of basis vectors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped InnerProductSpace

namespace TopologyByExample.CWOct

variable {i j k x y z : O}

theorem Frame.associator (h : Frame i j k) :
    mul i (mul j k) = -mul (mul i j) k := by
  have ed := (pair h.ni h.nj h.ei h.ej h.ij).2.1
  rw [anti h.ej h.ek h.jk, mul_neg, anti_left h.ei h.ek h.ik, neg_neg]
  exact (neg_eq_iff_eq_neg.mpr (anti ed h.ek h.ijk)).symm

private theorem product257 (h : Frame i j k) : mul j (mul i k) = mul (mul i j) k := by
  rw [← neg_eq_iff_eq_neg.mpr (anti_left h.ei h.ej h.ij k), h.associator, neg_neg]

private theorem product176 (h : Frame i j k) : mul i (mul (mul i j) k) = mul j k := by
  rw [← neg_eq_iff_eq_neg.mpr h.associator, mul_neg, square_left h.ei h.ni, neg_neg]

private theorem product365 (h : Frame i j k) : mul (mul i j) (mul j k) = mul i k := by
  have hd := (pair h.ni h.nj h.ei h.ej h.ij).2
  rw [← neg_eq_iff_eq_neg.mpr (anti_left h.ej hd.1 hd.2.2 k),
    ← product257 h, square_left h.ej h.nj, neg_neg]

private def OnLine (P : Fin 8 → Fin 8 → Prop) (a b c : Fin 8) : Prop :=
  P a b ∧ P a c ∧ P b c

private theorem lines (P : Fin 8 → Fin 8 → Prop)
    (one : ∀ a, P 0 a) (diag : ∀ a, P a a) (symm : ∀ a b, P a b → P b a)
    (l₁ : OnLine P 1 2 3) (l₂ : OnLine P 1 4 5) (l₃ : OnLine P 2 4 6)
    (l₄ : OnLine P 3 4 7) (l₅ : OnLine P 2 5 7) (l₆ : OnLine P 1 7 6)
    (l₇ : OnLine P 3 6 5) : ∀ a b, P a b := by
  obtain ⟨_, _, _⟩ := l₁
  obtain ⟨_, _, _⟩ := l₂
  obtain ⟨_, _, _⟩ := l₃
  obtain ⟨_, _, _⟩ := l₄
  obtain ⟨_, _, _⟩ := l₅
  obtain ⟨_, _, _⟩ := l₆
  obtain ⟨_, _, _⟩ := l₇
  intro a b
  fin_cases a <;> fin_cases b <;>
    first | apply one | apply diag | assumption | apply symm; first | apply one | assumption

private structure Table (u : Fin 8 → O) : Prop where
  orth : Orthonormal ℝ u
  unit : u 0 = e
  h₁ : mul (u 1) (u 2) = u 3
  h₂ : mul (u 1) (u 4) = u 5
  h₃ : mul (u 2) (u 4) = u 6
  h₄ : mul (u 3) (u 4) = u 7
  h₅ : mul (u 2) (u 5) = u 7
  h₆ : mul (u 1) (u 7) = u 6
  h₇ : mul (u 3) (u 6) = u 5

private theorem table (h : Frame i j k) : Table (basisVec i j k) :=
  ⟨orthonormal h, rfl, rfl, rfl, rfl, rfl, product257 h, product176 h, product365 h⟩

private theorem preserve {u v : Fin 8 → O} (s : Table u) (t : Table v)
    (f : O →ₗ[ℝ] O) (hf : ∀ n, f (u n) = v n)
    (a b : Fin 8) : f (mul (u a) (u b)) = mul (v a) (v b) := by
  let P (a b : Fin 8) := f (mul (u a) (u b)) = mul (v a) (v b)
  have fe : f e = e := by simpa only [s.unit, t.unit] using hf 0
  have hu := s.orth
  have hv := t.orth
  have eu (a : Fin 8) (ha : 0 ≠ a) : ⟪e, u a⟫_ℝ = 0 :=
    by rw [← s.unit, hu.inner_eq_zero ha]
  have ev (a : Fin 8) (ha : 0 ≠ a) : ⟪e, v a⟫_ℝ = 0 :=
    by rw [← t.unit, hv.inner_eq_zero ha]
  have unit₁ (a : Fin 8) : P 0 a := by
    unfold P
    rw [s.unit, t.unit, e_mul, e_mul, hf]
  have unit₂ (a : Fin 8) : P a 0 := by
    unfold P
    rw [s.unit, t.unit, mul_e, mul_e, hf]
  have diag (a : Fin 8) : P a a := by
    by_cases ha : 0 = a
    · subst a; exact unit₁ 0
    unfold P
    rw [square (eu _ ha) (hu.1 a), square (ev _ ha) (hv.1 a), map_neg, fe]
  have symm (a b : Fin 8) (hp : P a b) : P b a := by
    by_cases ha : 0 = a
    · subst a; exact unit₂ b
    by_cases hb : 0 = b
    · subst b; exact unit₁ a
    by_cases hab : b = a
    · subst b; exact diag a
    unfold P at hp ⊢
    rw [anti (eu _ hb) (eu _ ha) (hu.inner_eq_zero hab),
      anti (ev _ hb) (ev _ ha) (hv.inner_eq_zero hab), map_neg, hp]
  have line (a b c : Fin 8) (ha : 0 ≠ a) (hb : 0 ≠ b) (hab : a ≠ b)
      (h₁ : mul (u a) (u b) = u c) (h₂ : mul (v a) (v b) = v c) : OnLine P a b c := by
    refine ⟨?_, ?_, ?_⟩ <;> unfold P
    · rw [h₁, h₂]
      exact hf c
    · rw [← h₁, ← h₂, square_left (eu _ ha) (hu.1 a), square_left (ev _ ha) (hv.1 a), map_neg]
      exact congrArg Neg.neg (hf b)
    · rw [← h₁, ← h₂, cycle_pair (eu _ ha) (eu _ hb) (hu.inner_eq_zero hab) (hu.1 b),
        cycle_pair (ev _ ha) (ev _ hb) (hv.inner_eq_zero hab) (hv.1 b)]
      exact hf a
  exact lines P unit₁ diag symm
    (line 1 2 3 (by decide) (by decide) (by decide) s.h₁ t.h₁)
    (line 1 4 5 (by decide) (by decide) (by decide) s.h₂ t.h₂)
    (line 2 4 6 (by decide) (by decide) (by decide) s.h₃ t.h₃)
    (line 3 4 7 (by decide) (by decide) (by decide) s.h₄ t.h₄)
    (line 2 5 7 (by decide) (by decide) (by decide) s.h₅ t.h₅)
    (line 1 7 6 (by decide) (by decide) (by decide) s.h₆ t.h₆)
    (line 3 6 5 (by decide) (by decide) (by decide) s.h₇ t.h₇) a b

/-- Every linear map taking corresponding frame vectors to one another
preserves the octonion products of basis vectors. -/
theorem map_mul_basis (h : Frame i j k) (h' : Frame x y z)
    (f : O →ₗ[ℝ] O) (hf : ∀ n, f (basisVec i j k n) = basisVec x y z n)
    (a b : Fin 8) : f (mul (basisVec i j k a) (basisVec i j k b)) =
      mul (basisVec x y z a) (basisVec x y z b) :=
  preserve (table h) (table h') f hf a b

end TopologyByExample.CWOct
