/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Primary
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Algebra.Category.Grp.Injective

/-!
# The divisible group of roots of prime-power order

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {p : ℕ}

/-- The target of the additive characters. -/
abbrev Angles := Additive Circle

/-- Roots of unity of p-power order, in additive notation. -/
def roots (p : ℕ) : AddSubgroup Angles where
  carrier := {z | ∃ i : ℕ, z.toMul ^ (p ^ i) = 1}
  zero_mem' := ⟨0, one_pow _⟩
  add_mem' := by
    rintro z w ⟨i, hi⟩ ⟨j, hj⟩
    refine ⟨max i j, ?_⟩
    change (z.toMul * w.toMul) ^ _ = 1
    rw [mul_pow, later_pow hi (le_max_left _ _),
      later_pow hj (le_max_right _ _), mul_one]
  neg_mem' := by
    rintro z ⟨i, hi⟩
    exact ⟨i, by change z.toMul⁻¹ ^ (p ^ i) = 1; rw [inv_pow, hi, inv_one]⟩

theorem mem_roots {z : Angles} : z ∈ roots p ↔ ∃ i : ℕ, (p ^ i) • z = 0 := by
  rfl

theorem angle_divides {m : ℤ} (hm : m ≠ 0) (z : Angles) : ∃ w : Angles, m • w = z := by
  refine ⟨Additive.ofMul (Circle.exp (Complex.arg (z.toMul : ℂ) / m)), ?_⟩
  apply Additive.toMul.injective
  change Circle.exp (Complex.arg (z.toMul : ℂ) / m) ^ m = z.toMul
  rw [← Circle.exp_zsmul, zsmul_eq_mul,
    mul_div_cancel₀ _ (Int.cast_ne_zero.mpr hm), Circle.exp_arg]

theorem coprime_divides {A : Type} [AddCommGroup A] {n m : ℕ} {z : A} (h : n.Coprime m)
    (hz : m • z = 0) : ∃ w : A, n • w = z := by
  have he := congrArg (fun k : ℤ ↦ k • z) (Nat.gcd_eq_gcd_ab n m)
  rw [h.gcd_eq_one, Nat.cast_one, one_smul, add_smul, mul_smul, mul_comm (m : ℤ),
    mul_smul, natCast_zsmul, natCast_zsmul, hz, smul_zero, add_zero] at he
  exact ⟨_, he.symm⟩

theorem roots_divide (hp : p.Prime) {n : ℕ} (hn : n ≠ 0) (z : roots p) :
    ∃ w : roots p, n • w = z := by
  obtain ⟨k, m, hm, rfl⟩ := Nat.exists_eq_pow_mul_and_not_dvd hn p hp.ne_one
  obtain ⟨i, hi⟩ := mem_roots.mp z.property
  obtain ⟨y, hy⟩ := angle_divides (Int.natCast_ne_zero.mpr (pow_ne_zero k hp.ne_zero)) z.val
  rw [natCast_zsmul] at hy
  have he : (p ^ (i + k)) • y = 0 := by rw [pow_add, mul_smul, hy, hi]
  let t : roots p := ⟨y, mem_roots.mpr ⟨_, he⟩⟩
  have ht : (p ^ (i + k)) • t = 0 := Subtype.ext he
  obtain ⟨w, hw⟩ := coprime_divides (hp.coprime_pow_of_not_dvd hm) ht
  exact ⟨w, by rw [mul_smul, hw]; exact Subtype.ext hy⟩

/-- Divisibility makes the group of p-power roots an injective abelian group. -/
@[instance_reducible] def divisibleRoots (hp : p.Prime) : DivisibleBy (roots p) ℤ :=
  letI : DivisibleBy (roots p) ℕ := divisibleByOfSMulRightSurj _ _
    (fun hn ↦ roots_divide hp hn)
  AddGroup.divisibleByIntOfDivisibleByNat _

end TopologyByExample.MinimalPowers
