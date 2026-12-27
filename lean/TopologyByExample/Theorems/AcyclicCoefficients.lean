/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyBase
import all TopologyByExample.Theorems.AcyclicChains
import TopologyByExample.Theorems.SparseTwin032

/-!
# Acyclicity with arbitrary constant coefficients

An integral contraction on the positive singular chains extends linearly to
every commutative coefficient ring. To construct each successive operator,
subtract the filling of the boundary and then fill the resulting cycle.
Only integer cycles have to be filled.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.AcyclicSpace

open AcyclicFactor CWComplexes

universe u

variable {X : Type u} [TopologicalSpace X] {n : ℕ}

private abbrev Operator (X : Type u) [TopologicalSpace X] (n : ℕ) :=
  ConcreteChain ℤ X n →ₗ[ℤ] ConcreteChain ℤ X (n + 1)

private theorem fill_zero [PathConnectedSpace X] :
    ∃ P : Operator X 0, ∀ z,
      concreteBoundary ℤ X 0 (P (concreteBoundary ℤ X 0 z)) = concreteBoundary ℤ X 0 z := by
  let x := Classical.arbitrary X
  let t := ContinuousMap.const (Simplex 0) x
  choose c hc using fun s ↦ vertices (R := ℤ) s t
  let P : Operator X 0 := Finsupp.lsum ℤ fun s ↦
    LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ)) (c s)
  have he (s : C(Simplex 0, X)) (r : ℤ) :
      concreteBoundary ℤ X 0 (P (Finsupp.single s r)) =
        Finsupp.single s r - Finsupp.single t r := by
    simp only [P, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply,
      map_zsmul, hc, smul_sub, Finsupp.smul_single, zsmul_eq_mul, mul_one, Int.cast_id]
  refine ⟨P, fun z ↦ ?_⟩
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add _ _ ha hb => simp only [map_add, ha, hb]
  | single s r =>
    rw [concreteBoundary_single, Fin.sum_univ_two]
    simp only [Fin.val_zero, Fin.val_one, pow_zero, pow_one, one_smul, neg_smul,
      ← sub_eq_add_neg, map_sub, he, sub_sub_sub_cancel_right]

private theorem step [ha : AcyclicSpace X] (P : Operator X n)
    (hp : ∀ z, concreteBoundary ℤ X n (P (concreteBoundary ℤ X n z)) = concreteBoundary ℤ X n z) :
    ∃ Q : Operator X (n + 1), ∀ z,
      concreteBoundary ℤ X (n + 1) (Q z) = z - P (concreteBoundary ℤ X n z) := by
  have := ha.vanish (n + 1) (Nat.succ_pos n)
  have fill (s : C(Simplex (n + 1), X)) :
      ∃ c, concreteBoundary ℤ X (n + 1) c = Finsupp.single s 1 -
        P (concreteBoundary ℤ X n (Finsupp.single s 1)) :=
    concrete_boundary_exists _ (by rw [map_sub, hp, sub_self])
  choose c hc using fill
  let Q : Operator X (n + 1) := Finsupp.lsum ℤ fun s ↦
    LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ)) (c s)
  refine ⟨Q, fun z ↦ ?_⟩
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add _ _ ha hb => simp only [map_add, ha, hb, add_sub_add_comm]
  | single s r =>
    simp only [Q, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply,
      map_zsmul, hc, smul_sub]
    rw [← map_zsmul, ← map_zsmul, Finsupp.smul_single, zsmul_eq_mul, mul_one, Int.cast_id]

private theorem fill [ha : AcyclicSpace X] (n : ℕ) :
    ∃ P : Operator X n, ∀ z,
      concreteBoundary ℤ X n (P (concreteBoundary ℤ X n z)) = concreteBoundary ℤ X n z := by
  have := ha.pathConnected
  induction n with
  | zero => exact fill_zero
  | succ n ih =>
    obtain ⟨P, hp⟩ := ih
    obtain ⟨Q, hq⟩ := step P hp
    refine ⟨Q, fun z ↦ ?_⟩
    have h : concreteBoundary ℤ X n (concreteBoundary ℤ X (n + 1) z) = 0 :=
      LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary ℤ X n) z
    rw [hq, h, map_zero, sub_zero]

variable (R : Type) [CommRing R]

private def castChain (n : ℕ) : ConcreteChain ℤ X n →ₗ[ℤ] ConcreteChain R X n :=
  Finsupp.mapRange.linearMap (Int.castAddHom R).toIntLinearMap

private theorem cast_single (s : C(Simplex n, X)) (r : ℤ) :
    castChain R n (Finsupp.single s r) = Finsupp.single s (r : R) := by
  simp only [castChain, Finsupp.mapRange.linearMap_apply, AddMonoidHom.coe_toIntLinearMap,
    Int.coe_castAddHom, Finsupp.mapRange_single]

private theorem boundary_cast (z : ConcreteChain ℤ X (n + 1)) :
    concreteBoundary R X n (castChain R (n + 1) z) =
      castChain R n (concreteBoundary ℤ X n z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add _ _ ha hb => simp only [map_add, ha, hb]
  | single s r =>
    simp only [cast_single, concreteBoundary_single, map_sum, map_zsmul]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    simp only [Finsupp.smul_single, smul_eq_mul, zsmul_eq_mul, Int.cast_pow, Int.cast_neg,
      Int.cast_one]

private def extend (P : Operator X n) :
    ConcreteChain R X n →ₗ[R] ConcreteChain R X (n + 1) :=
  Finsupp.lsum R fun s ↦ LinearMap.smulRight (LinearMap.id (R := R) (M := R))
    (castChain R (n + 1) (P (Finsupp.single s 1)))

private theorem extend_cast (P : Operator X n) (z : ConcreteChain ℤ X n) :
    extend R P (castChain R n z) = castChain R (n + 1) (P z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add _ _ ha hb => simp only [map_add, ha, hb]
  | single s r =>
    simp only [extend, cast_single, Finsupp.lsum_single, LinearMap.smulRight_apply,
      LinearMap.id_apply]
    rw [Int.cast_smul_eq_zsmul, ← map_zsmul, ← map_zsmul, Finsupp.smul_single,
      zsmul_eq_mul, mul_one, Int.cast_id]

private theorem contraction [AcyclicSpace X] (n : ℕ) :
    ∃ Q : ConcreteChain R X (n + 1) →ₗ[R] ConcreteChain R X (n + 2),
      ∀ z, concreteBoundary R X n z = 0 → concreteBoundary R X (n + 1) (Q z) = z := by
  obtain ⟨P, hp⟩ := fill (X := X) n
  obtain ⟨Q, hq⟩ := step P hp
  have he (z : ConcreteChain R X (n + 1)) :
      concreteBoundary R X (n + 1) (extend R Q z) = z - extend R P (concreteBoundary R X n z) := by
    induction z using Finsupp.induction_linear with
    | zero => simp
    | add _ _ ha hb => simp only [map_add, ha, hb, add_sub_add_comm]
    | single s r =>
      have hs : Finsupp.single s r =
          r • castChain R (n + 1) (Finsupp.single s 1) := by
        rw [cast_single, Int.cast_one, Finsupp.smul_single, smul_eq_mul, mul_one]
      rw [hs, map_smul, map_smul, map_smul, map_smul, extend_cast, boundary_cast, hq,
        map_sub, boundary_cast, extend_cast, smul_sub]
  exact ⟨extend R Q, fun z hz ↦ by rw [he, hz, map_zero, sub_zero]⟩

/-- Integral acyclicity implies vanishing of all positive singular homology
with arbitrary constant coefficients. -/
public theorem vanish_coefficients [AcyclicSpace X] (n : ℕ) (hn : 1 ≤ n) :
    Subsingleton (SingularHomology R X n) := by
  obtain _ | n := n
  · omega
  obtain ⟨Q, hQ⟩ := contraction (X := X) R n
  suffices Subsingleton (ConcreteHSucc R X n) from
    (singularHomologySuccEquivConcrete R X n).toEquiv.subsingleton
  constructor
  intro a b
  obtain ⟨a, rfl⟩ := Submodule.Quotient.mk_surjective _ a
  obtain ⟨b, rfl⟩ := Submodule.Quotient.mk_surjective _ b
  apply (concreteHSucc_mk_eq_iff R n a b).mpr
  exact ⟨Q (a - b).val, hQ _ (LinearMap.mem_ker.mp (a - b).property)⟩

end TopologyByExample.AcyclicSpace
