/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyBase
public import Mathlib.Data.ZMod.Basic
import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Theorems.TinyBundle041
import all TopologyByExample.Theorems.PrimeCoefficientHomology
import all TopologyByExample.Theorems.CWHopf
import all TopologyByExample.Theorems.Consolidated.CWFirstHomology

/-!
# Integral multipliers on singular homology over two fields

Every rational cycle becomes integral after clearing denominators. Every
cycle modulo two lifts to an integral cycle if integral homology in the
preceding degree has no torsion. Thus a scalar action on integral homology
gives the same scalar action after either change of coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.CWPower

open CWComplexes

variable {X : Type} [TopologicalSpace X]

/-- The image of a generator determines the integral multiplier. -/
public theorem exists_scalar (f : C(X, X)) (n : ℕ) (e : SingularHomology ℤ X n ≃ₗ[ℤ] ℤ) :
    ∃ a : ℤ, (singularHomologyMap ℤ f n).hom = a • LinearMap.id := by
  let F := (singularHomologyMap ℤ f n).hom
  let u := e.symm 1
  refine ⟨e (F u), LinearMap.ext fun x ↦ ?_⟩
  have hx : e x • u = x := by
    apply e.injective
    rw [map_zsmul, show e u = 1 from e.apply_symm_apply _, smul_eq_mul, mul_one]
  change F x = e (F u) • x
  apply e.injective
  conv_lhs => rw [← hx, map_zsmul, map_zsmul]
  rw [map_zsmul, smul_eq_mul, smul_eq_mul, mul_comm]

private theorem scalar_iff (R : Type) [CommRing R] (f : C(X, X)) (n : ℕ) (a : ℤ) :
    (singularHomologyMap R f (n + 1)).hom = a • LinearMap.id ↔
      ∀ z : concreteZSucc R X n, concreteMapChain R f (n + 1) z.val - a • z.val ∈
        LinearMap.range (concreteBoundary R X (n + 1)) := by
  let e := singularHomologySuccEquivConcrete R X n
  have test (z : concreteZSucc R X n) :
      singularHomologyMap R f (n + 1) (e.symm (Submodule.Quotient.mk z)) =
        a • e.symm (Submodule.Quotient.mk z) ↔
      concreteMapChain R f (n + 1) z.val - a • z.val ∈
        LinearMap.range (concreteBoundary R X (n + 1)) := by
    rw [← e.injective.eq_iff, map_zsmul, e.apply_symm_apply]
    unfold e
    rw [CWManifolds.singularHomologySuccEquivConcrete_map, ← Submodule.Quotient.mk_smul,
      concreteHSucc_mk_eq_iff]
    rfl
  constructor
  · exact fun h z ↦ (test z).mp (LinearMap.congr_fun h _)
  · intro h
    apply LinearMap.ext
    intro x
    obtain ⟨c, rfl⟩ := e.symm.surjective x
    obtain ⟨z, rfl⟩ := Submodule.Quotient.mk_surjective _ c
    exact (test z).mpr (h z)

open PrimeCoefficients in
private theorem lift_mod (n : ℕ) (fr : TorsionFreeHomologySpace X)
    (z : concreteZSucc (ZMod 2) X n) :
    ∃ w : concreteZSucc ℤ X n, reduce 2 (n + 1) w.val = z.val := by
  obtain ⟨t, ht⟩ := reduce_onto 2 _ z.val
  have hd : reduce 2 n (concreteBoundary ℤ X n t) = 0 := by
    rw [← reduce_d, ht]
    exact LinearMap.mem_ker.mp z.property
  obtain ⟨u, hu⟩ := reduce_ker 2 n _ hd
  let k : Z X n := ⟨u, p_cycle (by decide : 2 ≠ 0) t u hu⟩
  have hk : q X n k = 0 := by
    apply fr.out n _ 2 (by decide)
    rw [← map_nsmul]
    exact (q_zero _).mpr ⟨t, hu⟩
  obtain ⟨v, hv⟩ := (q_zero _).mp hk
  change concreteBoundary ℤ X n v = u at hv
  refine ⟨⟨t - (2 : ℕ) • v, ?_⟩, ?_⟩
  · rw [LinearMap.mem_ker, map_sub, map_nsmul, hv, hu, sub_self]
  · change reduce 2 _ (t - (2 : ℕ) • v) = z.val
    rw [map_sub, reduce_multiple, sub_zero, ht]

private theorem map_mod (f : C(X, X)) (n : ℕ) (z : ConcreteChain ℤ X n) :
    reduce 2 n (concreteMapChain ℤ f n z) =
      concreteMapChain (ZMod 2) f n (reduce 2 n z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add x y hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]
  | single s r =>
    rw [concreteMapChain_single, reduce_single, reduce_single, concreteMapChain_single]

private theorem map_rat (f : C(X, X)) (n : ℕ) (z : ConcreteChain ℤ X n) :
    castChainIntToRat n (concreteMapChain ℤ f n z) =
      concreteMapChain ℚ f n (castChainIntToRat n z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add x y hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]
  | single s r =>
    rw [concreteMapChain_single, castChainIntToRat_single, castChainIntToRat_single,
      concreteMapChain_single]

/-- In positive degrees the assertion only needs the integral scalar action
and torsion-free homology, with no rank assumption. -/
public theorem parity_succ (f : C(X, X)) (n : ℕ) (a : ℤ)
    (h : (singularHomologyMap ℤ f (n + 1)).hom = a • LinearMap.id)
    (fr : TorsionFreeHomologySpace X) :
    (singularHomologyMap (ZMod 2) f (n + 1)).hom = a • LinearMap.id ∧
    (singularHomologyMap ℚ f (n + 1)).hom = a • LinearMap.id := by
  have b := (scalar_iff ℤ f n a).mp h
  constructor
  · apply (scalar_iff (ZMod 2) f n a).mpr
    intro z
    obtain ⟨w, hw⟩ := lift_mod n fr z
    obtain ⟨c, hc⟩ := b w
    refine ⟨reduce 2 _ c, ?_⟩
    rw [reduce_d, hc, map_sub, map_zsmul, map_mod, hw]
  · apply (scalar_iff ℚ f n a).mpr
    intro z
    obtain ⟨k, hk, w, hw⟩ := CWFirstHomology.integral_multiple (n + 1) z.val
    have cycle : w ∈ concreteZSucc ℤ X n := by
      apply LinearMap.mem_ker.mpr
      apply castChainIntToRat_injective n
      rw [← concreteBoundary_castChainIntToRat, hw, map_nsmul, LinearMap.mem_ker.mp z.property,
        smul_zero, map_zero]
    obtain ⟨c, hc⟩ := b ⟨w, cycle⟩
    apply (Submodule.smul_mem_iff_of_isUnit _
      (isUnit_iff_ne_zero.mpr ((Nat.cast_ne_zero (R := ℚ)).mpr hk))).mp
    refine ⟨castChainIntToRat _ c, ?_⟩
    change concreteBoundary ℤ X (n + 1) c = concreteMapChain ℤ f (n + 1) w - a • w at hc
    rw [concreteBoundary_castChainIntToRat, hc, map_sub, map_zsmul, map_rat, hw, map_nsmul,
      Nat.cast_smul_eq_nsmul, smul_sub, smul_comm a k]

private theorem path_of_h0 (e : SingularHomology ℤ X 0 ≃ₗ[ℤ] ℤ) :
    PathConnectedSpace X := by
  let g := (singularHomologyZeroEquivFinsupp ℤ X).symm.trans e
  have : Finite (ZerothHomotopy X) :=
    (Module.finite_finsupp_self_iff.mp (Module.Finite.equiv g.symm)).resolve_left
      (not_subsingleton ℤ)
  let : Fintype (ZerothHomotopy X) := Fintype.ofFinite _
  have h := g.finrank_eq
  rw [Module.finrank_finsupp_self, Module.finrank_self] at h
  obtain ⟨p, hp⟩ := Fintype.card_eq_one_iff.mp h
  exact pathConnectedSpace_iff_zerothHomotopy.mpr
    ⟨⟨p⟩, ⟨fun x y ↦ (hp x).trans (hp y).symm⟩⟩

private theorem scalar_zero (R : Type) [CommRing R] [PathConnectedSpace X] (f : C(X, X)) :
    (singularHomologyMap R f 0).hom = (1 : ℤ) • LinearMap.id := by
  rw [one_smul]
  refine LinearMap.ext fun x ↦ ?_
  exact (TopologyByExample.pathConnectedSingularHomologyZeroEquiv R).injective
    (singularHomologyZeroAug_naturality R f x)

/-- An integral multiplier acts by its reduction modulo two and by the same
integer on rational homology. -/
public theorem parity (f : C(X, X)) (n : ℕ) (e : SingularHomology ℤ X n ≃ₗ[ℤ] ℤ) (a : ℤ)
    (h : (singularHomologyMap ℤ f n).hom = a • LinearMap.id) (fr : TorsionFreeHomologySpace X) :
    (singularHomologyMap (ZMod 2) f n).hom = a • LinearMap.id ∧
    (singularHomologyMap ℚ f n).hom = a • LinearMap.id := by
  cases n with
  | succ n => exact parity_succ f n a h fr
  | zero =>
    have := path_of_h0 e
    have he := congrArg e (LinearMap.congr_fun (h.symm.trans (scalar_zero ℤ f)) (e.symm 1))
    change e (a • e.symm 1) = e ((1 : ℤ) • e.symm 1) at he
    rw [map_zsmul, map_zsmul, e.apply_symm_apply, smul_eq_mul, mul_one, one_smul] at he
    subst a
    exact ⟨scalar_zero _ f, scalar_zero _ f⟩

end TopologyByExample.CWPower
