/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HSpaceOneDegree
public import TopologyByExample.Theorems.PrimeCoefficientHomology
import TopologyByExample.Theorems.CWCompactTheorems
import all TopologyByExample.Theorems.HomologyLocalization
import Mathlib.Data.Nat.Factorization.Induction
import Mathlib.RingTheory.Noetherian.Orzech
import Mathlib.RingTheory.Localization.Module

/-!
# Integral homology from a single positive degree over fields

A finitely generated homology group containing p-torsion contributes to
two adjacent degrees over the prime field. Without finite generation,
vanishing over the rationals and over the prime fields one degree higher
suffices for integral vanishing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CWComplexes

open Hopf.Split

variable {X : Type*} [TopologicalSpace X]

namespace PrimeCoefficients

/-- If degree n+1 vanishes modulo p, degree n has no p-torsion. -/
theorem no_torsion {p n : ℕ} (hp : p ≠ 0)
    (h : Subsingleton (SingularHomology (ZMod p) X (n + 1)))
    (x : SingularHomology ℤ X n) (hx : p • x = 0) : x = 0 := by
  obtain ⟨e⟩ := product_equiv (X := X) p n hp
  have he := e.subsingleton
  let t : Torsion X n p := ⟨x, hx⟩
  exact congrArg (fun a : Torsion X n p × Reduced X (n + 1) p ↦ a.1.val)
    (he.elim (t, 0) (0, 0))

/-- Vanishing modulo p also makes multiplication by p surjective in that degree. -/
theorem divisible {p n : ℕ} (hp : p ≠ 0)
    (h : Subsingleton (SingularHomology (ZMod p) X (n + 1))) :
    Function.Surjective (p • LinearMap.id : Module.End ℤ (SingularHomology ℤ X (n + 1))) := by
  obtain ⟨e⟩ := product_equiv (X := X) p n hp
  intro x
  change x ∈ LinearMap.range (p • LinearMap.id : Module.End ℤ (SingularHomology ℤ X (n + 1)))
  apply (Submodule.Quotient.mk_eq_zero _).mp
  exact congrArg Prod.snd
    (e.subsingleton.elim (0, Submodule.Quotient.mk x) (0, 0))

private theorem no_torsion_of_primes {M : Type*} [AddCommGroup M]
    (h : ∀ p : ℕ, p.Prime → ∀ x : M, p • x = 0 → x = 0) :
    ∀ k : ℕ, k ≠ 0 → ∀ x : M, k • x = 0 → x = 0 := by
  apply Nat.recOnMul
  · exact fun hk ↦ (hk rfl).elim
  · exact fun _ x hx ↦ (one_smul ℕ x).symm.trans hx
  · exact fun p hp _ ↦ h p hp
  · intro a b ha hb hab x hx
    rw [mul_smul] at hx
    exact hb (right_ne_zero_of_mul hab) x (ha (left_ne_zero_of_mul hab) _ hx)

/-- Vanishing rationally in positive degree and modulo all primes in the next
degree forces integral vanishing, without a finite generation hypothesis. -/
theorem integral_vanish (n : ℕ) (hq : Subsingleton (SingularHomology ℚ X (n + 1)))
    (hp : ∀ p : ℕ, p.Prime → Subsingleton (SingularHomology (ZMod p) X (n + 2))) :
    Subsingleton (SingularHomology ℤ X (n + 1)) := by
  let e := singularHomologySuccEquivConcrete ℤ X n
  have := localization X n
  have := (singularHomologySuccEquivConcrete ℚ X n).symm.toEquiv.subsingleton
  have hz (x : SingularHomology ℤ X (n + 1)) : x = 0 := by
    obtain ⟨k, hk⟩ := (IsLocalizedModule.eq_zero_iff (Submonoid.pos ℤ) (castHomology X n)).mp
      (Subsingleton.elim (castHomology X n (e x)) 0)
    rw [Submonoid.smul_def, ← map_zsmul, ← e.map_zero] at hk
    have hk' := e.injective hk
    have hkpos : 0 < (k : ℤ) := k.property
    rw [← Int.toNat_of_nonneg hkpos.le, natCast_zsmul] at hk'
    exact no_torsion_of_primes (fun p h ↦ no_torsion h.ne_zero (hp p h))
      _ (by omega) x hk'
  exact ⟨fun x y ↦ (hz x).trans (hz y).symm⟩

end PrimeCoefficients

open PrimeCoefficients

/-- With multiplicity two on finite families of simplices, finite generation
degree by degree suffices for torsion-freeness of an H-space's homology. -/
theorem hSpace_torsionFree_of_order_two [PathPreconnectedSpace X] [AdmitsHSpaceStructure X]
    (hs : LocalHomotopy.SemiContractible X) (hb : BoundedSupports X 1)
    (hf : ∀ n, Module.Finite ℤ (SingularHomology ℤ X n)) : TorsionFreeHomologySpace X := by
  constructor
  rintro (_ | n) x k hk hx
  · exact singularHomology_zero_torsionFree x k hk hx
  have := hf (n + 1)
  refine no_torsion_of_primes ?_ k hk x hx
  intro p hp a ha
  have : Fact p.Prime := ⟨hp⟩
  by_cases hv : Subsingleton (SingularHomology (ZMod p) X (n + 1))
  · let f : Module.End ℤ (SingularHomology ℤ X (n + 1)) := p • LinearMap.id
    apply IsNoetherian.injective_of_surjective_endomorphism f (divisible hp.ne_zero hv)
    rw [map_zero]
    exact ha
  · have hv' := (one_degree hs hb (ZMod p) (Nat.succ_pos n) hv).2
      (n + 2) (by omega) (by omega)
    exact no_torsion hp.ne_zero hv' a ha

end TopologyByExample.CWComplexes
