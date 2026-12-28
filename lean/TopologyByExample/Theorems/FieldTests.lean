/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomologyLocalization
public import TopologyByExample.Theorems.PrimeCoefficientHomology
import all TopologyByExample.Theorems.HomologyLocalization
import Mathlib.Data.Nat.Factorization.Induction

/-!
# Detecting integral homology over fields

A torsion class has a nonzero prime-order multiple, detected by homology
over the corresponding prime field one degree up. Rational localization
detects all elements of infinite order. Neither argument requires finite
generation of the integral homology groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function

namespace TopologyByExample

open CWComplexes

variable {X : Type*} [TopologicalSpace X] {n : ℕ}

/-- Vanishing one degree up over prime fields implies torsion-freeness
of integral singular homology. -/
theorem homology_torsionFree_of_prime_fields
    (h : ∀ p : ℕ, p.Prime → Subsingleton (SingularHomology (ZMod p) X (n + 1)))
    (x : SingularHomology ℤ X n) (k : ℕ) (hk : k ≠ 0) (hx : k • x = 0) : x = 0 := by
  have hp (p : ℕ) (hp : p.Prime) (y : SingularHomology ℤ X n) (hy : p • y = 0) : y = 0 := by
    obtain ⟨e⟩ := PrimeCoefficients.product_equiv (X := X) p n hp.ne_zero
    have := h p hp
    have hz := e.subsingleton.elim (⟨y, hy⟩, 0) 0
    exact congrArg (fun w ↦ w.1.val) hz
  induction k using induction_on_primes with
  | zero => exact (hk rfl).elim
  | one => simpa using hx
  | prime_mul p a hprime ih =>
    rw [mul_smul] at hx
    exact ih (right_ne_zero_of_mul hk) (hp _ hprime _ hx)

/-- In positive degrees, rational and prime-field vanishing in the
specified two degrees imply integral vanishing. -/
theorem singularHomology_subsingleton_of_fields (hn : 1 ≤ n)
    (hq : Subsingleton (SingularHomology ℚ X n))
    (hp : ∀ p : ℕ, p.Prime → Subsingleton (SingularHomology (ZMod p) X (n + 1))) :
    Subsingleton (SingularHomology ℤ X n) := by
  obtain _ | m := n
  · omega
  have := localization X m
  let e := singularHomologySuccEquivConcrete ℤ X m
  have hs := (singularHomologySuccEquivConcrete ℚ X m).symm.toEquiv.subsingleton
  refine subsingleton_of_forall_eq 0 fun x ↦ ?_
  obtain ⟨k, hk⟩ := IsLocalizedModule.exists_of_eq (S := Submonoid.pos ℤ)
    (f := castHomology X m) (hs.elim (castHomology X m (e x)) (castHomology X m 0))
  have hpos : 0 < k.val := k.property
  change k.val • e x = k.val • (0 : ConcreteHSucc ℤ X m) at hk
  rw [smul_zero, ← map_zsmul, map_eq_zero_iff _ e.injective] at hk
  exact homology_torsionFree_of_prime_fields hp x k.val.natAbs
    (Int.natAbs_ne_zero.mpr hpos.ne') (natAbs_nsmul_eq_zero.mpr hk)

end TopologyByExample
