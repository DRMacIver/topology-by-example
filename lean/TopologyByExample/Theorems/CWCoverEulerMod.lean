/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Factorization.Induction
public import TopologyByExample.Theorems.CWAbelian
import TopologyByExample.Theorems.CWCyclicHomology

/-!
# Detecting torsion in homology by reducing modulo primes

If every cycle modulo a prime is a boundary, every integral homology class
in that degree is divisible by the prime. A finite abelian group divisible
by all primes is trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes

open Convexity

variable {X : Type*} [TopologicalSpace X]

private def reduce (p n : ℕ) : ConcreteChain ℤ X n →ₗ[ℤ] ConcreteChain (ZMod p) X n :=
  Finsupp.mapRange.linearMap (Int.castAddHom (ZMod p)).toIntLinearMap

private lemma reduce_single (p n : ℕ) (s : C(StdSimplex ℝ (Fin (n + 1)), X)) (r : ℤ) :
    reduce p n (Finsupp.single s r) = Finsupp.single s (r : ZMod p) := by
  simp [reduce, Finsupp.mapRange_single]

private lemma reduce_d (p n : ℕ) (c : ConcreteChain ℤ X (n + 1)) :
    concreteBoundary (ZMod p) X n (reduce p (n + 1) c) =
      reduce p n (concreteBoundary ℤ X n c) := by
  refine Finsupp.induction_linear c (by simp) (fun a b ha hb ↦ by simp [ha, hb]) fun s r ↦ ?_
  simp only [reduce_single, concreteBoundary_single, map_sum, map_zsmul]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  simp only [Finsupp.smul_single, smul_eq_mul, zsmul_eq_mul, Int.cast_pow, Int.cast_neg,
    Int.cast_one]

private lemma reduce_onto (p n : ℕ) : Function.Surjective (reduce (X := X) p n) :=
  Finsupp.mapRange_surjective ((↑) : ℤ → ZMod p) (Int.cast_zero) ZMod.intCast_surjective

private lemma reduce_ker (p n : ℕ) (c : ConcreteChain ℤ X n) (hc : reduce p n c = 0) :
    ∃ z, c = p • z := by
  refine ⟨c.mapRange (fun r ↦ r / (p : ℤ)) (Int.zero_ediv _), ?_⟩
  ext s
  have h : (c s : ZMod p) = 0 := DFunLike.congr_fun hc s
  have hd := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h
  rw [Finsupp.smul_apply, Finsupp.mapRange_apply, nsmul_eq_mul, Int.mul_ediv_cancel' hd]

/-- If homology modulo `p` vanishes, integral homology in the same positive
degree is divisible by `p`. -/
theorem homology_divisible_of_mod_zero (p m : ℕ) (hp : p ≠ 0)
    [Subsingleton (SingularHomology (ZMod p) X (m + 1))] (x : ConcreteHSucc ℤ X m) :
    ∃ y, p • y = x := by
  obtain ⟨⟨z, hz⟩, rfl⟩ := Submodule.Quotient.mk_surjective (concreteBSucc ℤ X m) x
  obtain ⟨w, hw⟩ := concrete_boundary_exists (reduce p (m + 1) z)
    (by rw [reduce_d, LinearMap.mem_ker.mp hz, map_zero])
  obtain ⟨a, rfl⟩ := reduce_onto p _ w
  have hh : reduce p (m + 1) (z - concreteBoundary ℤ X (m + 1) a) = 0 := by
    rw [map_sub, ← reduce_d, hw, sub_self]
  obtain ⟨b, hb⟩ := reduce_ker p _ _ hh
  have hc : concreteBoundary ℤ X m b = 0 := by
    apply nsmul_right_injective hp
    change p • concreteBoundary ℤ X m b = p • (0 : ConcreteChain ℤ X m)
    have hdd : concreteBoundary ℤ X m (concreteBoundary ℤ X (m + 1) a) = 0 :=
      LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary ℤ X m) a
    rw [← map_nsmul, ← hb, map_sub, LinearMap.mem_ker.mp hz, hdd, sub_zero, smul_zero]
  refine ⟨(concreteBSucc ℤ X m).mkQ ⟨b, hc⟩, ?_⟩
  rw [← map_nsmul, Submodule.mkQ_apply, eq_comm, concreteHSucc_mk_eq_iff]
  refine ⟨a, ?_⟩
  change concreteBoundary ℤ X (m + 1) a = z - p • b
  rw [← hb, sub_sub_cancel]

private lemma divisible_zero {A : Type*} [AddCommGroup A] [Finite A]
    (h : ∀ p : ℕ, p.Prime → ∀ x : A, ∃ y, p • y = x) : Subsingleton A := by
  have hd : ∀ n : ℕ, n ≠ 0 → ∀ x : A, ∃ y, n • y = x := by
    refine Nat.recOnMul (fun hn ↦ (hn rfl).elim) (fun _ x ↦ ⟨x, one_smul _ _⟩)
      (fun p hp _ ↦ h p hp) ?_
    intro a b ha hb hn x
    obtain ⟨y, rfl⟩ := ha (left_ne_zero_of_mul hn) x
    obtain ⟨z, rfl⟩ := hb (right_ne_zero_of_mul hn) y
    exact ⟨z, mul_smul a b z⟩
  have h0 (x : A) : x = 0 := by
    obtain ⟨y, rfl⟩ := hd (Nat.card A) Nat.card_pos.ne' x
    exact card_nsmul_eq_zero'
  exact ⟨fun x y ↦ (h0 x).trans (h0 y).symm⟩

/-- For spaces with finitely generated homology, rational acyclicity together
with vanishing positive homology over all prime fields implies integral acyclicity. -/
theorem rationallyAcyclic_acyclic_of_mod_primes [h : RationallyAcyclicSpace X]
    [FinitelyGeneratedHomologySpace X]
    (hz : ∀ (p : ℕ) [Fact p.Prime] (m : ℕ), Subsingleton (SingularHomology (ZMod p) X (m + 1))) :
    AcyclicSpace X := by
  refine ⟨h.pathConnected, fun n hn ↦ ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have := rationallyAcyclic_finite_homology (X := X) m
  let e := singularHomologySuccEquivConcrete ℤ X m
  have : Finite (ConcreteHSucc ℤ X m) := Finite.of_equiv _ e.toEquiv
  have : Subsingleton (ConcreteHSucc ℤ X m) := by
    apply divisible_zero
    intro p hp
    have : Fact p.Prime := ⟨hp⟩
    have := hz p m
    exact homology_divisible_of_mod_zero p m hp.ne_zero
  exact e.toEquiv.subsingleton

end TopologyByExample.CWComplexes
