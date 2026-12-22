/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HSpaceEulerCharacteristic
import all TopologyByExample.Theorems.CWHopf
import all TopologyByExample.Theorems.CWCompactTheorems
import Mathlib.FieldTheory.Finiteness
import Mathlib.LinearAlgebra.Quotient.Card

/-!
# Prime coefficients and the Euler characteristic of an H-space

Lift cycles modulo a prime to integral chains. Dividing the boundary by the
prime produces a torsion class one degree lower. The fibres are parametrised
by the integral homology in the original degree modulo multiples of the
prime. This computes the Euler characteristic over prime fields when the
positive integral homology is finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function Filter Module

namespace TopologyByExample.CWComplexes.PrimeCoefficients

variable {X : Type*} [TopologicalSpace X]

private abbrev C (X : Type*) [TopologicalSpace X] := ConcreteChain ℤ X

private abbrev d (X : Type*) [TopologicalSpace X] := concreteBoundary ℤ X

private abbrev Z (X : Type*) [TopologicalSpace X] : ∀ n, Submodule ℤ (C X n)
  | 0 => ⊤
  | n + 1 => concreteZSucc ℤ X n

private def q (X : Type*) [TopologicalSpace X] :
    ∀ n, Z X n →ₗ[ℤ] SingularHomology ℤ X n
  | 0 => (singularHomologyZeroEquivConcreteH0 X).symm.toLinearMap.comp
      (((LinearMap.range (d X 0)).mkQ).comp (Submodule.topEquiv.toLinearMap))
  | n + 1 => (singularHomologySuccEquivConcrete ℤ X n).symm.toLinearMap.comp
      (concreteBSucc ℤ X n).mkQ

private theorem q_surj (n : ℕ) : Surjective (q X n) := by
  cases n with
  | zero =>
    exact (singularHomologyZeroEquivConcreteH0 X).symm.surjective.comp
      ((Submodule.mkQ_surjective _).comp Submodule.topEquiv.surjective)
  | succ m =>
    exact (singularHomologySuccEquivConcrete ℤ X m).symm.surjective.comp
      (Submodule.mkQ_surjective (concreteBSucc ℤ X m))

private theorem q_eq {n : ℕ} (a b : Z X n) :
    q X n a = q X n b ↔ ∃ w, d X n w = a.val - b.val := by
  cases n with
  | zero =>
    exact (singularHomologyZeroEquivConcreteH0 X).symm.injective.eq_iff.trans
      (Submodule.Quotient.eq (LinearMap.range (d X 0)) (x := a.val) (y := b.val))
  | succ m =>
    exact (singularHomologySuccEquivConcrete ℤ X m).symm.injective.eq_iff.trans
      (concreteHSucc_mk_eq_iff ℤ m a b)

private theorem q_zero {n : ℕ} (a : Z X n) :
    q X n a = 0 ↔ ∃ w, d X n w = a.val := by
  simpa using q_eq a 0

private theorem p_cycle {n p : ℕ} (hp : p ≠ 0) (b : C X (n + 1)) (u : C X n)
    (hb : d X n b = p • u) : u ∈ Z X n := by
  cases n with
  | zero => exact Submodule.mem_top
  | succ m =>
    apply LinearMap.mem_ker.mpr
    apply nsmul_right_injective hp
    change p • d X m u = p • (0 : C X m)
    rw [← map_nsmul, ← hb, smul_zero]
    exact LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary ℤ X m) b

/-- Integral homology classes in degree `n` killed by `p`. -/
abbrev Torsion (X : Type*) [TopologicalSpace X] (n p : ℕ) :=
  LinearMap.ker (p • LinearMap.id : Module.End ℤ (SingularHomology ℤ X n))

/-- Integral homology classes modulo multiples of `p`. -/
abbrev Reduced (X : Type*) [TopologicalSpace X] (n p : ℕ) :=
  SingularHomology ℤ X n ⧸
    LinearMap.range (p • LinearMap.id : Module.End ℤ (SingularHomology ℤ X n))

variable (p n : ℕ)

private theorem choose_boundary (a : Torsion X n p) :
    ∃ (u : Z X n) (b : C X (n + 1)), q X n u = a.val ∧ d X n b = p • u.val := by
  obtain ⟨u, hu⟩ := q_surj n a.val
  have he : q X n (p • u) = 0 := by
    rw [map_nsmul, hu]
    exact a.property
  obtain ⟨b, hb⟩ := (q_zero _).mp he
  exact ⟨u, b, hu, hb⟩

private theorem choose_cycle (c : Reduced X (n + 1) p) :
    ∃ z : concreteZSucc ℤ X n, (Submodule.Quotient.mk (q X (n + 1) z) :
      Reduced X (n + 1) p) = c := by
  obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ c
  obtain ⟨z, rfl⟩ := q_surj _ x
  exact ⟨z, rfl⟩

private theorem reduced_eq (z w : concreteZSucc ℤ X n) :
    (Submodule.Quotient.mk (q X (n + 1) z) : Reduced X (n + 1) p) =
      Submodule.Quotient.mk (q X (n + 1) w) ↔
      ∃ (v : concreteZSucc ℤ X n) (t : C X (n + 2)),
        d X (n + 1) t = z.val - w.val - p • v.val := by
  rw [Submodule.Quotient.eq, LinearMap.mem_range]
  constructor
  · rintro ⟨x, hx⟩
    obtain ⟨v, rfl⟩ := q_surj _ x
    have he : q X (n + 1) (z - w) = q X (n + 1) (p • v) := by
      rw [map_nsmul, map_sub]
      exact hx.symm
    exact ⟨v, (q_eq _ _).mp he⟩
  · rintro ⟨v, t, ht⟩
    have he : q X (n + 1) (z - w) = q X (n + 1) (p • v) := (q_eq _ _).mpr ⟨t, ht⟩
    rw [map_nsmul, map_sub] at he
    exact ⟨_, he.symm⟩

private theorem reduce_multiple (u : C X n) : reduce p n (p • u) = 0 := by
  rw [map_nsmul]
  ext s
  simp [nsmul_eq_mul]

private theorem reduction_eq (x y : C X (n + 1)) :
    reduce p (n + 1) x - reduce p (n + 1) y ∈
      LinearMap.range (concreteBoundary (ZMod p) X (n + 1)) ↔
      ∃ (t : C X (n + 2)) (v : C X (n + 1)),
        d X (n + 1) t = x - y - p • v := by
  constructor
  · rintro ⟨r, hr⟩
    obtain ⟨t, rfl⟩ := reduce_onto p _ r
    rw [reduce_d] at hr
    have hh : reduce p (n + 1) (x - y - d X (n + 1) t) = 0 := by
      rw [map_sub, map_sub, hr, sub_self]
    obtain ⟨v, hv⟩ := reduce_ker _ _ _ hh
    exact ⟨t, v, by rw [← hv, sub_sub_cancel]⟩
  · rintro ⟨t, v, ht⟩
    refine ⟨reduce p _ t, ?_⟩
    rw [reduce_d, ht, map_sub, reduce_multiple, sub_zero, map_sub]

/-- Lifting cycles modulo `p` gives a bijection with pairs consisting of a
torsion class in degree `n` and a class modulo multiples in degree `n+1`. -/
theorem product_equiv (hp : p ≠ 0) :
    Nonempty ((Torsion X n p × Reduced X (n + 1) p) ≃
      SingularHomology (ZMod p) X (n + 1)) := by
  classical
  choose u b hu hb using (choose_boundary (X := X) p n)
  choose z hz using (choose_cycle (X := X) p n)
  let D := Torsion X n p × Reduced X (n + 1) p
  let w (i : D) : concreteZSucc (ZMod p) X n :=
    ⟨reduce p (n + 1) (b i.1 + (z i.2).val), by
      rw [LinearMap.mem_ker, reduce_d, map_add, hb, LinearMap.mem_ker.mp (z i.2).property,
        add_zero, reduce_multiple]⟩
  let f (i : D) := (concreteBSucc (ZMod p) X n).mkQ (w i)
  refine ⟨(Equiv.ofBijective f ⟨?_, ?_⟩).trans
    (singularHomologySuccEquivConcrete (ZMod p) X n).symm.toEquiv⟩
  · rintro ⟨a, c⟩ ⟨a', c'⟩ he
    obtain ⟨t, v, ht⟩ := (reduction_eq p n _ _).mp
      ((concreteHSucc_mk_eq_iff _ n (w (a, c)) (w (a', c'))).mp he)
    have hd : d X n (d X (n + 1) t) = 0 :=
      LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary _ _ _) t
    change d X (n + 1) t = b a + (z c).val - (b a' + (z c').val) - p • v at ht
    rw [ht, map_sub, map_sub, map_add, map_add, hb, hb, LinearMap.mem_ker.mp (z c).property,
      LinearMap.mem_ker.mp (z c').property, add_zero, add_zero, map_nsmul,
      ← smul_sub, sub_eq_zero] at hd
    have hv : d X n v = (u a).val - (u a').val := nsmul_right_injective hp hd.symm
    have haa : a = a' := Subtype.ext <| by
      rw [← hu, ← hu]
      exact (q_eq _ _).mpr ⟨v, hv⟩
    subst a'
    rw [sub_self] at hv
    rw [add_sub_add_left_eq_sub] at ht
    have hcc : c = c' := by
      rw [← hz c, ← hz c']
      exact (reduced_eq _ _ _ _).mpr ⟨⟨v, hv⟩, t, ht⟩
    exact congrArg (a, ·) hcc
  · intro r
    obtain ⟨⟨c, hc⟩, rfl⟩ := Submodule.Quotient.mk_surjective _ r
    obtain ⟨t, rfl⟩ := reduce_onto p _ c
    rw [LinearMap.mem_ker, reduce_d] at hc
    obtain ⟨j, hj⟩ := reduce_ker _ _ _ hc
    let k : Z X n := ⟨j, p_cycle hp t j hj⟩
    let a : Torsion X n p := ⟨q X n k, by
      change p • q X n k = 0
      rw [← map_nsmul]
      exact (q_zero _).mpr ⟨t, hj⟩⟩
    obtain ⟨v, hv⟩ := (q_eq k (u a)).mp (hu a).symm
    let l : concreteZSucc ℤ X n := ⟨t - b a - p • v, by
      rw [LinearMap.mem_ker, map_sub, map_sub, hj, hb, map_nsmul, hv, smul_sub]
      exact sub_self _⟩
    let i : Reduced X (n + 1) p := Submodule.Quotient.mk (q X (n + 1) l)
    obtain ⟨s, t', ht'⟩ := (reduced_eq p n (z i) l).mp (hz i)
    refine ⟨(a, i), (concreteHSucc_mk_eq_iff _ n (w (a, i)) _).mpr ?_⟩
    apply (reduction_eq p n _ t).mpr
    refine ⟨t', s.val - v, ?_⟩
    change d X (n + 1) t' = b a + (z i).val - t - p • (s.val - v)
    rw [ht', smul_sub]
    dsimp [l]
    abel

private theorem card_reduced [Finite (SingularHomology ℤ X n)] :
    Nat.card (Reduced X n p) = Nat.card (Torsion X n p) := by
  let f : Module.End ℤ (SingularHomology ℤ X n) := p • LinearMap.id
  change Nat.card (_ ⧸ f.range) = Nat.card f.ker
  apply Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := f.range))
  rw [← Submodule.card_eq_card_quotient_mul_card, mul_comm,
    Submodule.card_eq_card_quotient_mul_card f.ker,
    Nat.card_congr f.quotKerEquivRange.toEquiv]

/-- With finite integral homology in degree `n+1`, the size of homology modulo
`p` in that degree is the product of the sizes of two consecutive kernels. -/
theorem card_homology (hp : p ≠ 0) [Finite (SingularHomology ℤ X (n + 1))] :
    Nat.card (SingularHomology (ZMod p) X (n + 1)) =
      Nat.card (Torsion X n p) * Nat.card (Torsion X (n + 1) p) := by
  obtain ⟨e⟩ := product_equiv (X := X) p n hp
  rw [← Nat.card_congr e, Nat.card_prod, card_reduced]

variable [hp : Fact p.Prime]

private theorem torsion_zero : Subsingleton (Torsion X 0 p) := by
  refine ⟨fun x y ↦ Subtype.ext ?_⟩
  exact (singularHomology_zero_torsionFree x.val p hp.out.ne_zero x.property).trans
    (singularHomology_zero_torsionFree y.val p hp.out.ne_zero y.property).symm

variable [ha : RationallyAcyclicSpace X] [hf : FinitelyGeneratedHomologySpace X]

private theorem finite_mod : Module.Finite (ZMod p) (SingularHomology (ZMod p) X n) := by
  cases n with
  | zero =>
    have := ha.pathConnected
    exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv (ZMod p)).symm
  | succ m =>
    have := rationallyAcyclic_finite_homology (X := X) m
    have ht : Finite (Torsion X m p) := by
      cases m with
      | zero =>
        have := torsion_zero (X := X) p
        infer_instance
      | succ k =>
        have := rationallyAcyclic_finite_homology (X := X) k
        infer_instance
    have hpos : Nat.card (SingularHomology (ZMod p) X (m + 1)) ≠ 0 := by
      rw [card_homology p m hp.out.ne_zero]
      exact mul_ne_zero Nat.card_pos.ne' Nat.card_pos.ne'
    have := Finite.of_equiv _ (Nat.equivFinOfCardPos hpos).symm
    infer_instance

private theorem card_power :
    p ^ finrank (ZMod p) (SingularHomology (ZMod p) X (n + 1)) =
      Nat.card (Torsion X n p) * Nat.card (Torsion X (n + 1) p) := by
  have := finite_mod (X := X) p (n + 1)
  have := rationallyAcyclic_finite_homology (X := X) n
  rw [← card_homology p n hp.out.ne_zero, Module.natCard_eq_pow_finrank (K := ZMod p),
    Nat.card_zmod]

/-- The Euler characteristic over a prime field equals one on a rationally
acyclic space with finitely generated total integral homology. -/
theorem mod_euler : HasEulerOver (ZMod p) X 1 := by
  have := ha.pathConnected
  have ht (j : ℕ) : ∃ r : ℕ, Nat.card (Torsion X j p) = p ^ r := by
    obtain ⟨r, _, hr⟩ := (Nat.dvd_prime_pow hp.out).mp
      (show Nat.card (Torsion X j p) ∣
        p ^ finrank (ZMod p) (SingularHomology (ZMod p) X (j + 1)) by
        rw [card_power]; exact dvd_mul_right _ _)
    exact ⟨r, hr⟩
  choose r hr using ht
  have hzero (j : ℕ) [Subsingleton (Torsion X j p)] : r j = 0 := by
    apply Nat.pow_right_injective hp.out.two_le
    dsimp only
    rw [← hr, Nat.card_unique, pow_zero]
  have hdim (j : ℕ) : finrank (ZMod p) (SingularHomology (ZMod p) X (j + 1)) =
      r j + r (j + 1) := by
    apply Nat.pow_right_injective hp.out.two_le
    dsimp only
    rw [card_power, hr, hr, pow_add]
  obtain ⟨N, hN⟩ := hf.bounded
  have hvan (j : ℕ) (hj : N ≤ j) : r j = 0 := by
    have := hN j hj
    exact hzero j
  refine ⟨fun j ↦ finite_mod p j, ?_, ?_⟩
  · filter_upwards [eventually_ge_atTop (N + 1)] with j hj
    obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show j ≠ 0 by omega)
    have := rationallyAcyclic_finite_homology (X := X) i
    refine (Nat.card_eq_one_iff_unique.mp ?_).1
    rw [card_homology p i hp.out.ne_zero, hr, hr, hvan i (by omega), hvan _ (by omega)]
    simp
  · have he (j : ℕ) : partialEuler (ZMod p) X j = 1 + (-1 : ℤ) ^ j * r j := by
      induction j with
      | zero =>
        have := torsion_zero (X := X) p
        let e := pathConnectedSingularHomologyZeroEquiv (ZMod p) (X := X)
        simp [partialEuler, hzero 0, e.finrank_eq]
      | succ j ih =>
        unfold partialEuler at *
        rw [Finset.sum_range_succ, ih, hdim, pow_succ, Nat.cast_add]
        ring
    filter_upwards [eventually_ge_atTop N] with j hj
    rw [he, hvan j hj]
    simp

end TopologyByExample.CWComplexes.PrimeCoefficients

namespace TopologyByExample.CWComplexes

/-- Finite generation of total integral homology makes rational acyclicity
of an H-space imply integral acyclicity. -/
theorem hSpace_fg_rational_acyclic {X : Type*} [TopologicalSpace X]
    [AdmitsHSpaceStructure X] [h : RationallyAcyclicSpace X]
    [FinitelyGeneratedHomologySpace X] : AcyclicSpace X := by
  have := h.pathConnected
  apply rationallyAcyclic_acyclic_of_mod_primes
  intro p hp n
  by_contra hn
  have hz := euler_in_field (ZMod p) (PrimeCoefficients.mod_euler (X := X) p)
    ⟨n + 1, Nat.succ_pos _, hn⟩
  exact one_ne_zero ((Int.cast_one (R := ZMod p)).symm.trans hz)

end TopologyByExample.CWComplexes
