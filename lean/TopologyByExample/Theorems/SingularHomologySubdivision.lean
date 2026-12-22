/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyBase
import Mathlib.Tactic.TypeStar

/-!
# Barycentric subdivision and small singular chains

Barycentric subdivision, chain homotopy, and the `{U, V}`-small chains quasi-isomorphism.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function CategoryTheory Limits AlgebraicTopology
open Convexity
open scoped Simplicial

namespace TopologyByExample

universe u v

/-! ### Barycentric subdivision and the small-chains theorem -/

section BarycentricSubdivision

/-- The underlying function of an affine `n`-simplex in `Δ^m` determined by vertices `w`. -/
def affineSimplexFun {m n : ℕ} (w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1)))
    (t : StdSimplex ℝ (Fin (n + 1))) : StdSimplex ℝ (Fin (m + 1)) where
  weights := ∑ i : Fin (n + 1), t.weights i • (w i).weights
  nonneg := Finset.sum_nonneg fun i _ ↦ smul_nonneg (t.weights_nonneg i) (w i).nonneg
  total := by
    rw [← Finsupp.sum_finsetSum_index (by simp only [implies_true]) (by simp only [implies_true])]
    have hterm : ∀ i : Fin (n + 1),
        (t.weights i • (w i).weights).sum (fun _ r ↦ r) = t.weights i := fun i ↦ by
      rw [Finsupp.sum_smul_index' (by simp only [implies_true])]
      simp only [smul_eq_mul]
      rw [← Finsupp.mul_sum, (w i).total, mul_one]
    simp only [hterm, StdSimplex.total_of_fintype]

/-- The affine `n`-simplex `Δ^n → Δ^m` sending vertex `i` to `w i`. -/
def affineSimplex {m n : ℕ} (w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1))) :
    C(StdSimplex ℝ (Fin (n + 1)), StdSimplex ℝ (Fin (m + 1))) where
  toFun := affineSimplexFun w
  continuous_toFun := by
    rw [(StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (m + 1))).continuous_iff]
    refine continuous_pi fun j ↦ ?_
    have hfun : ∀ t : StdSimplex ℝ (Fin (n + 1)),
        (affineSimplexFun w t).weights j = ∑ i : Fin (n + 1), t.weights i * (w i).weights j := by
      intro t
      simp only [affineSimplexFun, Finsupp.coe_finsetSum, Finsupp.coe_smul, Finset.sum_apply,
          Pi.smul_apply, smul_eq_mul]
    simp only [Function.comp_def, hfun]
    have hterm : ∀ i : Fin (n + 1),
        Continuous (fun t : StdSimplex ℝ (Fin (n + 1)) ↦ t.weights i * (w i).weights j) :=
      fun i ↦ (continuous_stdSimplex_weights_apply i).mul continuous_const
    fun_prop

/-- Coordinate weights of an affine simplex `affineSimplex w t`. -/
@[simp]
theorem affineSimplex_weights_apply {m n : ℕ} (w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1)))
    (t : StdSimplex ℝ (Fin (n + 1))) (j : Fin (m + 1)) :
    (affineSimplex w t).weights j = ∑ i : Fin (n + 1), t.weights i * (w i).weights j := by
  simp only [affineSimplex, ContinuousMap.coe_mk, affineSimplexFun, Finsupp.coe_finsetSum,
      Finsupp.coe_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]

/-- Evaluating `affineSimplex w` at the `i`-th vertex gives `w i`. -/
@[simp]
theorem affineSimplex_single {m n : ℕ} (w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1)))
    (k : Fin (n + 1)) :
    affineSimplex w (.single k) = w k := by
  ext j
  rw [affineSimplex_weights_apply]
  simp only [StdSimplex.single, Finsupp.single_apply, ite_mul, one_mul, zero_mul,
      Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte]

/-- The affine simplex spanned by the standard vertices of `Δ^n` is the identity map. -/
@[simp]
theorem affineSimplex_stdVertex (n : ℕ) :
    affineSimplex (StdSimplex.single : Fin (n + 1) → StdSimplex ℝ (Fin (n + 1))) =
      ContinuousMap.id _ := by
  ext t j
  rw [affineSimplex_weights_apply]
  simp only [StdSimplex.single, Finsupp.single_apply, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte, ContinuousMap.id_apply]

/-- Precomposing an affine simplex with `stdFaceMap i` restricts its vertices via `i.succAbove`. -/
theorem affineSimplex_comp_stdFaceMap {m n : ℕ} (w : Fin (n + 2) → StdSimplex ℝ (Fin (m + 1)))
    (k : Fin (n + 2)) :
    (affineSimplex w).comp (stdFaceMap k) = affineSimplex (w ∘ k.succAbove) := by
  ext t j
  simp only [ContinuousMap.comp_apply, affineSimplex_weights_apply, Function.comp_apply]
  simp_rw [weights_stdFaceMap_apply, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  simp only [ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte]

/-- Composition of two affine simplices is the affine simplex on the image vertices. -/
theorem affineSimplex_comp_affineSimplex {m n p : ℕ}
    (u : Fin (m + 1) → StdSimplex ℝ (Fin (p + 1)))
    (w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1))) :
    (affineSimplex u).comp (affineSimplex w) = affineSimplex (fun i ↦ affineSimplex u (w i)) := by
  ext t j
  simp only [ContinuousMap.comp_apply, affineSimplex_weights_apply]
  simp_rw [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ ↦ Finset.sum_congr rfl fun k _ ↦ ?_
  ring

/-- The barycenter of an affine `n`-simplex with vertices `w : Fin (n + 1) → Δ^m`. -/
def barycenterOf {m n : ℕ} (w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1))) :
    StdSimplex ℝ (Fin (m + 1)) :=
  affineSimplex w StdSimplex.barycenter

/-- Coordinate weights of the barycenter `barycenterOf w`. -/
theorem barycenterOf_weights_apply {m n : ℕ} (w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1)))
    (j : Fin (m + 1)) :
    (barycenterOf w).weights j = ((n + 1 : ℝ)⁻¹) * ∑ i : Fin (n + 1), (w i).weights j := by
  rw [barycenterOf, affineSimplex_weights_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [StdSimplex.weights_barycenter_apply]
  simp only [Fintype.card_fin, Nat.cast_add, Nat.cast_one]

/-- Affine maps commute with taking barycenters. -/
theorem affineSimplex_barycenterOf {m n p : ℕ}
    (u : Fin (m + 1) → StdSimplex ℝ (Fin (p + 1)))
    (w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1))) :
    affineSimplex u (barycenterOf w) = barycenterOf (fun i ↦ affineSimplex u (w i)) := by
  have h := ContinuousMap.congr_fun (affineSimplex_comp_affineSimplex u w) StdSimplex.barycenter
  exact h

/-- Formal affine `n`-chains inside `Δ^m` with coefficients in `R`. -/
abbrev AffineChain (R : Type) [CommRing R] (m n : ℕ) : Type :=
  (Fin (n + 1) → StdSimplex ℝ (Fin (m + 1))) →₀ R

/-- Boundary map on formal affine chains in `Δ^m`. -/
def affineBoundary (R : Type) [CommRing R] (m n : ℕ) :
    AffineChain R m (n + 1) →ₗ[R] AffineChain R m n :=
  Finsupp.lsum R fun w ↦
    LinearMap.smulRight (LinearMap.id (R := R) (M := R))
      (∑ i : Fin (n + 2), (-1 : R) ^ i.val • Finsupp.single (w ∘ i.succAbove) (1 : R))

/-- Action of `affineBoundary` on a single formal affine simplex. -/
@[simp]
theorem affineBoundary_single (R : Type) [CommRing R] (m n : ℕ)
    (w : Fin (n + 2) → StdSimplex ℝ (Fin (m + 1))) (r : R) :
    affineBoundary R m n (Finsupp.single w r) =
      ∑ i : Fin (n + 2), (-1 : R) ^ i.val • Finsupp.single (w ∘ i.succAbove) r := by
  simp only [affineBoundary, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply,
    Finset.smul_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [smul_comm, Finsupp.smul_single, smul_eq_mul, mul_one]

/-- Simplicial identity `∂_L ∘ ∂_L = 0` on formal affine chains. -/
theorem affineBoundary_comp_affineBoundary (R : Type) [CommRing R] (m n : ℕ) :
    (affineBoundary R m n).comp (affineBoundary R m (n + 1)) = 0 := by
  refine Finsupp.lhom_ext' fun w ↦ LinearMap.ext fun r ↦ ?_
  simp only [LinearMap.comp_apply, LinearMap.zero_apply, Finsupp.lsingle_apply,
    affineBoundary_single, map_sum, map_smul]
  refine alternating_faces_cancel R n
    (fun i j ↦ Finsupp.single ((w ∘ i.succAbove) ∘ j.succAbove) r) ?_
  intro i j
  exact congrArg (fun g ↦ Finsupp.single (w ∘ g) r)
    (funext (Fin.succAbove_succAbove_succAbove_predAbove i j))

/-- Realize formal affine chains in `Δ^m` as concrete singular chains in `Δ^m`. -/
def evalAffine (R : Type) [CommRing R] (m n : ℕ) :
    AffineChain R m n →ₗ[R] ConcreteChain R (StdSimplex ℝ (Fin (m + 1))) n :=
  Finsupp.lmapDomain R R (affineSimplex (m := m) (n := n))

/-- Action of `evalAffine` on a single formal affine simplex. -/
@[simp]
theorem evalAffine_single (R : Type) [CommRing R] (m n : ℕ)
    (w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1))) (r : R) :
    evalAffine R m n (Finsupp.single w r) = Finsupp.single (affineSimplex w) r :=
  Finsupp.mapDomain_single

/-- `evalAffine` is a chain map from formal affine chains to concrete singular chains. -/
theorem concreteBoundary_comp_evalAffine (R : Type) [CommRing R] (m n : ℕ) :
    (concreteBoundary R (StdSimplex ℝ (Fin (m + 1))) n).comp (evalAffine R m (n + 1)) =
      (evalAffine R m n).comp (affineBoundary R m n) := by
  refine Finsupp.lhom_ext' fun w ↦ LinearMap.ext fun r ↦ ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, evalAffine_single,
    concreteBoundary_single, affineBoundary_single, map_sum, map_smul,
    affineSimplex_comp_stdFaceMap]

/-- Pushforward of formal affine chains along an affine map `affineSimplex u : Δ^m → Δ^p`. -/
def pushAff (R : Type) [CommRing R] {m p : ℕ}
    (u : Fin (m + 1) → StdSimplex ℝ (Fin (p + 1))) (n : ℕ) :
    AffineChain R m n →ₗ[R] AffineChain R p n :=
  Finsupp.lmapDomain R R (fun w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1)) ↦
    fun i ↦ affineSimplex u (w i))

/-- Action of `pushAff` on a single formal affine simplex. -/
@[simp]
theorem pushAff_single (R : Type) [CommRing R] {m p : ℕ}
    (u : Fin (m + 1) → StdSimplex ℝ (Fin (p + 1))) (n : ℕ)
    (w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1))) (r : R) :
    pushAff R u n (Finsupp.single w r) =
      Finsupp.single (fun i ↦ affineSimplex u (w i)) r :=
  Finsupp.mapDomain_single

/-- `evalAffine` intertwines `pushAff u` with `concreteMapChain (affineSimplex u)`. -/
theorem evalAffine_comp_pushAff (R : Type) [CommRing R] {m p : ℕ}
    (u : Fin (m + 1) → StdSimplex ℝ (Fin (p + 1))) (n : ℕ) :
    (evalAffine R p n).comp (pushAff R u n) =
      (concreteMapChain R (affineSimplex u) n).comp (evalAffine R m n) := by
  refine Finsupp.lhom_ext' fun w ↦ LinearMap.ext fun r ↦ ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, pushAff_single, evalAffine_single,
    concreteMapChain_single, affineSimplex_comp_affineSimplex]

/-- `pushAff` commutes with `affineBoundary`. -/
theorem affineBoundary_comp_pushAff (R : Type) [CommRing R] {m p : ℕ}
    (u : Fin (m + 1) → StdSimplex ℝ (Fin (p + 1))) (n : ℕ) :
    (affineBoundary R p n).comp (pushAff R u (n + 1)) =
      (pushAff R u n).comp (affineBoundary R m n) := by
  refine Finsupp.lhom_ext' fun w ↦ LinearMap.ext fun r ↦ ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, pushAff_single, affineBoundary_single,
    map_sum, map_smul]
  rfl

/-- Cone operator on formal affine chains in `Δ^m`, prepending vertex `b : Δ^m`. -/
def coneAff (R : Type) [CommRing R] (m : ℕ) (b : StdSimplex ℝ (Fin (m + 1))) (n : ℕ) :
    AffineChain R m n →ₗ[R] AffineChain R m (n + 1) :=
  Finsupp.lmapDomain R R (fun w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1)) ↦ Fin.cons b w)

/-- Action of `coneAff` on a single formal affine simplex. -/
@[simp]
theorem coneAff_single (R : Type) [CommRing R] (m : ℕ)
    (b : StdSimplex ℝ (Fin (m + 1))) (n : ℕ)
    (w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1))) (r : R) :
    coneAff R m b n (Finsupp.single w r) = Finsupp.single (Fin.cons b w) r :=
  Finsupp.mapDomain_single

/-- `pushAff` commutes with the affine cone operator `coneAff`. -/
theorem pushAff_comp_coneAff (R : Type) [CommRing R] {m p : ℕ}
    (u : Fin (m + 1) → StdSimplex ℝ (Fin (p + 1)))
    (b : StdSimplex ℝ (Fin (m + 1))) (n : ℕ) :
    (pushAff R u (n + 1)).comp (coneAff R m b n) =
      (coneAff R p (affineSimplex u b) n).comp (pushAff R u n) := by
  refine Finsupp.lhom_ext' fun w ↦ LinearMap.ext fun r ↦ ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, coneAff_single, pushAff_single]
  congr 1
  funext i
  refine Fin.cases ?_ ?_ i <;> simp

/-- Augmentation on formal affine `0`-chains. -/
def affineAug (R : Type) [CommRing R] (m : ℕ) : AffineChain R m 0 →ₗ[R] R :=
  Finsupp.lsum R fun _ ↦ LinearMap.id

/-- Action of `affineAug` on a single `0`-simplex. -/
@[simp]
theorem affineAug_single (R : Type) [CommRing R] (m : ℕ)
    (w : Fin 1 → StdSimplex ℝ (Fin (m + 1))) (r : R) :
    affineAug R m (Finsupp.single w r) = r := by
  simp only [affineAug, Nat.reduceAdd, Finsupp.coe_lsum, LinearMap.id_coe, id_eq,
      Finsupp.sum_single_index]

/-- The augmentation `affineAug` vanishes on `1`-boundaries. -/
theorem affineAug_comp_affineBoundary (R : Type) [CommRing R] (m : ℕ) :
    (affineAug R m).comp (affineBoundary R m 0) = 0 := by
  refine Finsupp.lhom_ext' fun w ↦ LinearMap.ext fun r ↦ ?_
  simp only [Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
      affineBoundary_single, Finsupp.smul_single, smul_eq_mul, Fin.sum_univ_two, Fin.isValue,
      Fin.succAbove_zero, Fin.coe_ofNat_eq_mod, Nat.zero_mod, pow_zero, one_mul, Nat.mod_succ,
      pow_one, neg_mul, Finsupp.single_neg, map_add, affineAug_single, map_neg, add_neg_cancel,
      LinearMap.zero_comp, LinearMap.zero_apply]

/-- Boundary of a cone over an affine `0`-chain. -/
theorem affineBoundary_zero_coneAff (R : Type) [CommRing R] (m : ℕ)
    (b : StdSimplex ℝ (Fin (m + 1))) (c : AffineChain R m 0) :
    affineBoundary R m 0 (coneAff R m b 0 c) =
      c - affineAug R m c • Finsupp.single (fun _ : Fin 1 ↦ b) (1 : R) := by
  refine Finsupp.induction_linear c (by simp) (fun x y hx hy ↦ by
    simp only [map_add, hx, hy, add_smul]
    abel) fun w r ↦ ?_
  rw [coneAff_single, affineBoundary_single, Fin.sum_univ_two, affineAug_single]
  simp only [Fin.val_zero, Fin.val_one, pow_zero, pow_one, one_smul, neg_smul, ← sub_eq_add_neg,
    Finsupp.smul_single, smul_eq_mul, mul_one]
  have h0 : Fin.cons b w ∘ (0 : Fin 2).succAbove = w := by
    funext i; fin_cases i; rfl
  have h1 : Fin.cons b w ∘ (1 : Fin 2).succAbove = fun _ ↦ b := by
    funext i; fin_cases i; rfl
  rw [h0, h1]

/-- Boundary of a cone over an affine `(n + 1)`-chain. -/
theorem affineBoundary_succ_coneAff (R : Type) [CommRing R] (m : ℕ)
    (b : StdSimplex ℝ (Fin (m + 1))) (n : ℕ) (c : AffineChain R m (n + 1)) :
    affineBoundary R m (n + 1) (coneAff R m b (n + 1) c) =
      c - coneAff R m b n (affineBoundary R m n c) := by
  refine Finsupp.induction_linear c (by simp only [map_zero, sub_self]) (fun x y hx hy ↦ by
    simp only [map_add, hx, hy]
    abel) fun w r ↦ ?_
  rw [coneAff_single, affineBoundary_single, Fin.sum_univ_succ, affineBoundary_single, map_sum]
  simp only [Fin.val_zero, pow_zero, one_smul, Fin.val_succ, pow_succ, mul_neg_one, neg_smul,
    Finset.sum_neg_distrib, map_smul, coneAff_single, ← sub_eq_add_neg]
  have h0 : Fin.cons b w ∘ (0 : Fin (n + 3)).succAbove = w := by
    funext i; simp only [Fin.succAbove_zero, Function.comp_apply, Fin.cons_succ]
  have hs : ∀ j : Fin (n + 2),
      Fin.cons b w ∘ j.succ.succAbove = Fin.cons b (w ∘ j.succAbove) := by
    intro j
    funext i
    refine Fin.cases ?_ ?_ i
    · simp only [Function.comp_apply, ne_eq, Fin.succ_ne_zero, not_false_eq_true,
        Fin.succAbove_ne_zero_zero, Fin.cons_zero]
    · intro k
      simp only [Function.comp_apply, Fin.cons_succ]
      have hsub : j.succ.succAbove k.succ = (j.succAbove k).succ := by
        simp only [Fin.succAbove]
        split_ifs with h1 h2 h2
        · rfl
        · exfalso; exact h2 (Fin.castSucc_lt_iff_succ_le.mpr (by
            have := Fin.lt_def.mp h1; simp [Fin.le_def] at *; omega))
        · exfalso; exact h1 (by
            have := Fin.lt_def.mp h2; simp [Fin.lt_def] at *; omega)
        · rfl
      rw [hsub, Fin.cons_succ]
  rw [h0]
  congr 1
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  rw [hs j]

/-- Helper: support of a finite sum of `Finsupp`s is contained in the union of their supports. -/
private theorem mem_support_finset_sum {α ι M : Type*} [AddCommMonoid M]
    {S : Finset ι} {f : ι → α →₀ M} {x : α} (hx : x ∈ (∑ i ∈ S, f i).support) :
    ∃ i ∈ S, x ∈ (f i).support := by
  by_contra h
  push Not at h
  have h0 : (∑ i ∈ S, f i) x = 0 := by
    rw [Finsupp.coe_finsetSum, Finset.sum_apply, Finset.sum_eq_zero]
    intro i hi
    exact Finsupp.notMem_support_iff.mp (h i hi)
  exact Finsupp.mem_support_iff.mp hx h0

/-- Barycentric subdivision on formal affine chains in `Δ^m`, defined recursively on degree. -/
def sdAff (R : Type) [CommRing R] (m : ℕ) :
    ∀ n : ℕ, AffineChain R m n →ₗ[R] AffineChain R m n :=
  fun n ↦ match n with
  | 0 => LinearMap.id
  | n + 1 =>
      Finsupp.lsum R fun w ↦
        LinearMap.smulRight (LinearMap.id (R := R) (M := R))
          (coneAff R m (barycenterOf w) n (sdAff R m n (affineBoundary R m n (Finsupp.single w 1))))

/-- In degree `0`, formal barycentric subdivision is the identity. -/
@[simp]
theorem sdAff_zero (R : Type) [CommRing R] (m : ℕ) :
    sdAff R m 0 = LinearMap.id := rfl

/-- Recursive formula for `sdAff` on a single `(n + 1)`-simplex. -/
theorem sdAff_succ_single (R : Type) [CommRing R] (m n : ℕ)
    (w : Fin (n + 2) → StdSimplex ℝ (Fin (m + 1))) (r : R) :
    sdAff R m (n + 1) (Finsupp.single w r) =
      r • coneAff R m (barycenterOf w) n
        (sdAff R m n (affineBoundary R m n (Finsupp.single w 1))) := by
  simp only [sdAff, affineBoundary_single, Finsupp.smul_single, smul_eq_mul, mul_one, map_sum,
      Finsupp.coe_lsum, LinearMap.coe_smulRight, LinearMap.id_coe, id_eq, zero_smul,
      Finsupp.sum_single_index]

/-- Barycentric subdivision on affine chains is a chain map. -/
theorem affineBoundary_comp_sdAff (R : Type) [CommRing R] (m : ℕ) (n : ℕ) :
    (affineBoundary R m n).comp (sdAff R m (n + 1)) =
      (sdAff R m n).comp (affineBoundary R m n) := by
  induction n with
  | zero =>
      refine Finsupp.lhom_ext' fun w ↦ LinearMap.ext fun r ↦ ?_
      simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, sdAff_succ_single, sdAff_zero,
        LinearMap.id_apply, map_smul, affineBoundary_zero_coneAff]
      have haug : affineAug R m (affineBoundary R m 0 (Finsupp.single w 1)) = 0 :=
        LinearMap.congr_fun (affineAug_comp_affineBoundary R m) (Finsupp.single w 1)
      rw [haug, zero_smul, sub_zero, ← map_smul, Finsupp.smul_single, smul_eq_mul, mul_one]
  | succ n ih =>
      refine Finsupp.lhom_ext' fun w ↦ LinearMap.ext fun r ↦ ?_
      simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, sdAff_succ_single, map_smul,
        affineBoundary_succ_coneAff]
      have hdd : affineBoundary R m n (sdAff R m (n + 1)
          (affineBoundary R m (n + 1) (Finsupp.single w 1))) = 0 := by
        have h1 := LinearMap.congr_fun ih (affineBoundary R m (n + 1) (Finsupp.single w 1))
        have h2 := LinearMap.congr_fun
          (affineBoundary_comp_affineBoundary R m n) (Finsupp.single w 1)
        simp only [LinearMap.comp_apply, LinearMap.zero_apply] at h1 h2
        rw [h1, h2, map_zero]
      rw [hdd, map_zero, sub_zero, ← map_smul, ← map_smul, Finsupp.smul_single, smul_eq_mul,
        mul_one]

/-- Barycentric subdivision on affine chains is natural with respect to affine maps. -/
theorem pushAff_comp_sdAff (R : Type) [CommRing R] {m p : ℕ}
    (u : Fin (m + 1) → StdSimplex ℝ (Fin (p + 1))) (n : ℕ) :
    (pushAff R u n).comp (sdAff R m n) = (sdAff R p n).comp (pushAff R u n) := by
  induction n with
  | zero =>
      simp only [Nat.reduceAdd, sdAff, LinearMap.comp_id, LinearMap.id_comp]
  | succ n ih =>
      refine Finsupp.lhom_ext' fun w ↦ LinearMap.ext fun r ↦ ?_
      simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, sdAff_succ_single, pushAff_single,
        map_smul]
      congr 1
      have h1 := LinearMap.congr_fun (pushAff_comp_coneAff R u (barycenterOf w) n)
        (sdAff R m n (affineBoundary R m n (Finsupp.single w 1)))
      have h2 := LinearMap.congr_fun ih (affineBoundary R m n (Finsupp.single w 1))
      have h3 := LinearMap.congr_fun (affineBoundary_comp_pushAff R u n) (Finsupp.single w 1)
      simp only [LinearMap.comp_apply, pushAff_single] at h1 h2 h3
      rw [h1, h2, ← h3, affineSimplex_barycenterOf]

/-- Chain homotopy operator `T_aff : LC_n(Δ^m) → LC_{n+1}(Δ^m)` satisfying
`∂_L T_aff + T_aff ∂_L = id - sdAff`. -/
def homotopyAff (R : Type) [CommRing R] (m : ℕ) :
    ∀ n : ℕ, AffineChain R m n →ₗ[R] AffineChain R m (n + 1) :=
  fun n ↦ match n with
  | 0 => 0
  | n + 1 =>
      Finsupp.lsum R fun w ↦
        LinearMap.smulRight (LinearMap.id (R := R) (M := R))
          (coneAff R m (barycenterOf w) (n + 1)
            (Finsupp.single w 1 - sdAff R m (n + 1) (Finsupp.single w 1) -
              homotopyAff R m n (affineBoundary R m n (Finsupp.single w 1))))

/-- Recursive formula for `homotopyAff` on a single `(n + 1)`-simplex. -/
theorem homotopyAff_succ_single (R : Type) [CommRing R] (m n : ℕ)
    (w : Fin (n + 2) → StdSimplex ℝ (Fin (m + 1))) (r : R) :
    homotopyAff R m (n + 1) (Finsupp.single w r) =
      r • coneAff R m (barycenterOf w) (n + 1)
        (Finsupp.single w 1 - sdAff R m (n + 1) (Finsupp.single w 1) -
          homotopyAff R m n (affineBoundary R m n (Finsupp.single w 1))) := by
  simp only [homotopyAff, affineBoundary_single, Finsupp.smul_single, smul_eq_mul, mul_one,
      map_sum, map_sub, coneAff_single, Finsupp.coe_lsum, LinearMap.coe_smulRight,
      LinearMap.id_coe, id_eq, zero_smul, Finsupp.sum_single_index]

/-- Chain homotopy identity `∂_L T_aff + T_aff ∂_L = id - sdAff` on affine chains. -/
theorem homotopyAff_identity (R : Type) [CommRing R] (m : ℕ) (n : ℕ) :
    (affineBoundary R m (n + 1)).comp (homotopyAff R m (n + 1)) +
      (homotopyAff R m n).comp (affineBoundary R m n) =
    LinearMap.id - sdAff R m (n + 1) := by
  induction n with
  | zero =>
      refine Finsupp.lhom_ext' fun w ↦ LinearMap.ext fun r ↦ ?_
      simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.sub_apply,
        LinearMap.id_apply, Finsupp.lsingle_apply]
      rw [homotopyAff_succ_single]
      have h0_zero : homotopyAff R m 0 = 0 := rfl
      rw [h0_zero, LinearMap.zero_apply, LinearMap.zero_apply, add_zero, sub_zero, map_smul,
        affineBoundary_succ_coneAff]
      have h0 :
          affineBoundary R m 0 (Finsupp.single w 1 - sdAff R m 1 (Finsupp.single w 1)) = 0 := by
        rw [map_sub]
        have hsd := LinearMap.congr_fun (affineBoundary_comp_sdAff R m 0) (Finsupp.single w 1)
        simp only [LinearMap.comp_apply, sdAff_zero, LinearMap.id_apply] at hsd
        rw [hsd, sub_self]
      rw [h0, map_zero, sub_zero, smul_sub, Finsupp.smul_single, smul_eq_mul, mul_one,
        ← map_smul, Finsupp.smul_single, smul_eq_mul, mul_one]
  | succ n ih =>
      refine Finsupp.lhom_ext' fun w ↦ LinearMap.ext fun r ↦ ?_
      simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.sub_apply,
        LinearMap.id_apply, Finsupp.lsingle_apply, homotopyAff_succ_single, map_smul,
        affineBoundary_succ_coneAff]
      have hinner : affineBoundary R m (n + 1)
          (Finsupp.single w 1 - sdAff R m (n + 2) (Finsupp.single w 1) -
            homotopyAff R m (n + 1) (affineBoundary R m (n + 1) (Finsupp.single w 1))) = 0 := by
        rw [map_sub, map_sub]
        have hsd := LinearMap.congr_fun (affineBoundary_comp_sdAff R m (n + 1)) (Finsupp.single w 1)
        have hih := LinearMap.congr_fun ih (affineBoundary R m (n + 1) (Finsupp.single w 1))
        have hdd := LinearMap.congr_fun (affineBoundary_comp_affineBoundary R m n)
          (Finsupp.single w 1)
        simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.sub_apply,
          LinearMap.id_apply, LinearMap.zero_apply] at hsd hih hdd
        rw [hdd, map_zero, add_zero] at hih
        rw [hsd, hih, sub_self]
      rw [hinner, map_zero, sub_zero, smul_sub, smul_sub]
      have hr1 : r • Finsupp.single w (1 : R) = Finsupp.single w r := by simp only [
          Finsupp.smul_single, smul_eq_mul, mul_one]
      rw [← map_smul, ← map_smul, ← map_smul, hr1]
      abel

/-- Naturality of `homotopyAff` under affine maps. -/
theorem pushAff_comp_homotopyAff (R : Type) [CommRing R] {m p : ℕ}
    (u : Fin (m + 1) → StdSimplex ℝ (Fin (p + 1))) (n : ℕ) :
    (pushAff R u (n + 1)).comp (homotopyAff R m n) =
      (homotopyAff R p n).comp (pushAff R u n) := by
  induction n with
  | zero =>
      simp only [Nat.reduceAdd, homotopyAff, LinearMap.comp_zero, LinearMap.zero_comp]
  | succ n ih =>
      refine Finsupp.lhom_ext' fun w ↦ LinearMap.ext fun r ↦ ?_
      simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, homotopyAff_succ_single,
        pushAff_single, map_smul]
      congr 1
      have h1 := LinearMap.congr_fun (pushAff_comp_coneAff R u (barycenterOf w) (n + 1))
        (Finsupp.single w 1 - sdAff R m (n + 1) (Finsupp.single w 1) -
          homotopyAff R m n (affineBoundary R m n (Finsupp.single w 1)))
      have hsd := LinearMap.congr_fun (pushAff_comp_sdAff R u (n + 1)) (Finsupp.single w 1)
      have hih := LinearMap.congr_fun ih (affineBoundary R m n (Finsupp.single w 1))
      have hbd := LinearMap.congr_fun (affineBoundary_comp_pushAff R u n) (Finsupp.single w 1)
      simp only [LinearMap.comp_apply, pushAff_single] at h1 hsd hih hbd
      rw [h1, map_sub (pushAff R u (n + 1)), map_sub (pushAff R u (n + 1)), pushAff_single, hsd,
        hih, ← hbd, affineSimplex_barycenterOf]

/-! #### Mesh shrinking under barycentric subdivision -/

/-- Sup-norm distance between two points of `Δ^m` via their weight vectors in
`Fin (m + 1) → ℝ`. -/
def simplexDist {m : ℕ} (x y : StdSimplex ℝ (Fin (m + 1))) : ℝ :=
  dist (fun j ↦ x.weights j) (fun j ↦ y.weights j)

/-- Characterization of `simplexDist x y ≤ d` by coordinatewise weight differences. -/
theorem simplexDist_le_iff {m : ℕ} {x y : StdSimplex ℝ (Fin (m + 1))} {d : ℝ} (hd : 0 ≤ d) :
    simplexDist x y ≤ d ↔ ∀ j : Fin (m + 1), |x.weights j - y.weights j| ≤ d := by
  simp only [simplexDist, dist_pi_le_iff hd, Real.dist_eq]

/-- An affine `n`-simplex with vertices `w` has mesh at most `d` if all pairwise vertex distances
are at most `d`. -/
def HasMesh {m n : ℕ} (w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1))) (d : ℝ) : Prop :=
  ∀ i j : Fin (n + 1), simplexDist (w i) (w j) ≤ d

/-- `p` lies in the convex hull of the vertices `w`. -/
def InSimplexHull {m n : ℕ} (w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1)))
    (p : StdSimplex ℝ (Fin (m + 1))) : Prop :=
  ∃ t : StdSimplex ℝ (Fin (n + 1)), affineSimplex w t = p

/-- Any point of an affine simplex of mesh `d` lies within distance `d` of every vertex. -/
theorem simplexDist_affineSimplex_le {m n : ℕ} {w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1))}
    {d : ℝ} (hd : 0 ≤ d) (hw : HasMesh w d) (t₁ t₂ : StdSimplex ℝ (Fin (n + 1))) :
    simplexDist (affineSimplex w t₁) (affineSimplex w t₂) ≤ d := by
  rw [simplexDist_le_iff hd]
  intro k
  rw [affineSimplex_weights_apply, affineSimplex_weights_apply]
  have hdiff :
      (∑ i : Fin (n + 1), t₁.weights i * (w i).weights k) -
        (∑ j : Fin (n + 1), t₂.weights j * (w j).weights k) =
      ∑ i : Fin (n + 1), ∑ j : Fin (n + 1),
        (t₁.weights i * t₂.weights j) * ((w i).weights k - (w j).weights k) := by
    have h1 : ∑ i : Fin (n + 1), t₁.weights i * (w i).weights k =
        ∑ i : Fin (n + 1), ∑ j : Fin (n + 1),
          (t₁.weights i * t₂.weights j) * (w i).weights k := by
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      have htot := t₂.total_of_fintype
      calc t₁.weights i * (w i).weights k
          = (t₁.weights i * (∑ j, t₂.weights j)) * (w i).weights k := by rw [htot, mul_one]
        _ = ∑ j, (t₁.weights i * t₂.weights j) * (w i).weights k := by
            rw [Finset.mul_sum, Finset.sum_mul]
    have h2 : ∑ j : Fin (n + 1), t₂.weights j * (w j).weights k =
        ∑ i : Fin (n + 1), ∑ j : Fin (n + 1),
          (t₁.weights i * t₂.weights j) * (w j).weights k := by
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun j _ ↦ ?_
      have htot := t₁.total_of_fintype
      calc t₂.weights j * (w j).weights k
          = ((∑ i, t₁.weights i) * t₂.weights j) * (w j).weights k := by rw [htot, one_mul]
        _ = ∑ i, (t₁.weights i * t₂.weights j) * (w j).weights k := by
            rw [Finset.sum_mul, Finset.sum_mul]
    rw [h1, h2, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    ring
  rw [hdiff]
  calc |∑ i, ∑ j, (t₁.weights i * t₂.weights j) * ((w i).weights k - (w j).weights k)|
      ≤ ∑ i, |∑ j, (t₁.weights i * t₂.weights j) * ((w i).weights k - (w j).weights k)| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, ∑ j, |(t₁.weights i * t₂.weights j) * ((w i).weights k - (w j).weights k)| :=
        Finset.sum_le_sum fun i _ ↦ Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, ∑ j, (t₁.weights i * t₂.weights j) * d := by
        refine Finset.sum_le_sum fun i _ ↦ Finset.sum_le_sum fun j _ ↦ ?_
        rw [abs_mul, abs_of_nonneg (mul_nonneg (t₁.weights_nonneg i) (t₂.weights_nonneg j))]
        exact mul_le_mul_of_nonneg_left ((simplexDist_le_iff hd).mp (hw i j) k)
          (mul_nonneg (t₁.weights_nonneg i) (t₂.weights_nonneg j))
    _ = d := by
        simp_rw [← Finset.sum_mul, ← Finset.mul_sum, t₂.total_of_fintype, mul_one,
          t₁.total_of_fintype, one_mul]

/-- Distance from the barycenter of an `n`-simplex of mesh `d` to any vertex is at most
`(n / (n + 1)) * d`. -/
theorem simplexDist_barycenterOf_le {m n : ℕ} {w : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1))}
    {d : ℝ} (hd : 0 ≤ d) (hw : HasMesh w d) {p : StdSimplex ℝ (Fin (m + 1))}
    (hp : InSimplexHull w p) :
    simplexDist (barycenterOf w) p ≤ ((n : ℝ) / (n + 1 : ℝ)) * d := by
  have hfrac_nonneg : 0 ≤ ((n : ℝ) / (n + 1 : ℝ)) * d :=
    mul_nonneg (div_nonneg (Nat.cast_nonneg n) (by positivity)) hd
  -- First prove the bound for every vertex `w i`.
  have hvertex : ∀ i : Fin (n + 1),
      simplexDist (barycenterOf w) (w i) ≤ ((n : ℝ) / (n + 1 : ℝ)) * d := by
    intro i
    rw [simplexDist_le_iff hfrac_nonneg]
    intro k
    rw [barycenterOf_weights_apply]
    have hpos : (0 : ℝ) < (n + 1 : ℝ) := by positivity
    have hdiff :
        (n + 1 : ℝ)⁻¹ * (∑ j : Fin (n + 1), (w j).weights k) - (w i).weights k =
        (n + 1 : ℝ)⁻¹ *
          ∑ j ∈ Finset.univ.erase i, ((w j).weights k - (w i).weights k) := by
      have hcard : (∑ _ : Fin (n + 1), (w i).weights k) = (n + 1 : ℝ) * (w i).weights k := by
        simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
            Nat.cast_add, Nat.cast_one]
      have hsum_sub :
          (∑ j : Fin (n + 1), (w j).weights k) - (n + 1 : ℝ) * (w i).weights k =
          ∑ j ∈ Finset.univ.erase i, ((w j).weights k - (w i).weights k) := by
        rw [← hcard, ← Finset.sum_sub_distrib, ← Finset.add_sum_erase _ _ (Finset.mem_univ i),
          sub_self, zero_add]
      rw [← hsum_sub, mul_sub, inv_mul_cancel_left₀ (ne_of_gt hpos)]
    rw [hdiff, abs_mul, abs_of_nonneg (inv_nonneg.mpr (le_of_lt hpos))]
    calc (n + 1 : ℝ)⁻¹ * |∑ j ∈ Finset.univ.erase i, ((w j).weights k - (w i).weights k)|
        ≤ (n + 1 : ℝ)⁻¹ *
            ∑ j ∈ Finset.univ.erase i, |(w j).weights k - (w i).weights k| := by
          gcongr
          exact Finset.abs_sum_le_sum_abs _ _
      _ ≤ (n + 1 : ℝ)⁻¹ * ∑ _ ∈ Finset.univ.erase i, d := by
          gcongr with j _
          exact (simplexDist_le_iff hd).mp (hw j i) k
      _ = ((n : ℝ) / (n + 1 : ℝ)) * d := by
          rw [Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ i), Finset.card_univ,
            Fintype.card_fin, Nat.add_sub_cancel, nsmul_eq_mul, div_eq_inv_mul]
          ring
  rcases hp with ⟨t, rfl⟩
  rw [simplexDist_le_iff hfrac_nonneg]
  intro k
  rw [affineSimplex_weights_apply]
  have hdiff :
      (barycenterOf w).weights k - (∑ i : Fin (n + 1), t.weights i * (w i).weights k) =
      ∑ i : Fin (n + 1), t.weights i * ((barycenterOf w).weights k - (w i).weights k) := by
    have h1 : (barycenterOf w).weights k =
        ∑ i : Fin (n + 1), t.weights i * (barycenterOf w).weights k := by
      rw [← Finset.sum_mul, t.total_of_fintype, one_mul]
    conv_lhs => rw [h1]
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    ring
  rw [hdiff]
  calc |∑ i, t.weights i * ((barycenterOf w).weights k - (w i).weights k)|
      ≤ ∑ i, |t.weights i * ((barycenterOf w).weights k - (w i).weights k)| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, t.weights i * (((n : ℝ) / (n + 1 : ℝ)) * d) := by
        refine Finset.sum_le_sum fun i _ ↦ ?_
        rw [abs_mul, abs_of_nonneg (t.weights_nonneg i)]
        exact mul_le_mul_of_nonneg_left ((simplexDist_le_iff hfrac_nonneg).mp (hvertex i) k)
          (t.weights_nonneg i)
    _ = ((n : ℝ) / (n + 1 : ℝ)) * d := by
        rw [← Finset.sum_mul, t.total_of_fintype, one_mul]

/-- Every simplex in the support of `sdAff R m n (single w 1)` has all vertices in the convex hull
of `w` and mesh shrunk by `n / (n + 1)`. -/
theorem sdAff_support_props (R : Type) [CommRing R] (m : ℕ) (n : ℕ) :
    ∀ (w u : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1))),
      u ∈ (sdAff R m n (Finsupp.single w 1)).support →
      (∀ a : Fin (n + 1), InSimplexHull w (u a)) ∧
      (∀ d : ℝ, 0 ≤ d → HasMesh w d → HasMesh u (((n : ℝ) / (n + 1 : ℝ)) * d)) := by
  induction n with
  | zero =>
      intro w u hu
      simp only [sdAff_zero, LinearMap.id_apply] at hu
      have hwu : w = u := by
        by_contra hne
        have : (Finsupp.single w (1 : R)) u = 0 := Finsupp.single_eq_of_ne (Ne.symm hne)
        exact Finsupp.mem_support_iff.mp hu this
      subst hwu
      refine ⟨fun a ↦ ⟨.single a, affineSimplex_single w a⟩, fun d _ _ i j ↦ ?_⟩
      fin_cases i; fin_cases j
      simp only [simplexDist, Nat.reduceAdd, Fin.zero_eta, Fin.isValue, dist_self,
          CharP.cast_eq_zero, zero_add, div_one, zero_mul, Std.le_refl]
  | succ n ih =>
      intro w u hu
      classical
      rw [sdAff_succ_single, one_smul, affineBoundary_single, map_sum, map_sum] at hu
      obtain ⟨k, _, hk⟩ := mem_support_finset_sum hu
      rw [map_smul, map_smul] at hk
      have hk' := Finsupp.support_smul hk
      change u ∈ (Finsupp.mapDomain (Fin.cons (barycenterOf w))
        (sdAff R m n (Finsupp.single (w ∘ k.succAbove) 1))).support at hk'
      obtain ⟨u', hu', rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hk')
      have ih' := ih (w ∘ k.succAbove) u' hu'
      have hface_hull : ∀ p, InSimplexHull (w ∘ k.succAbove) p → InSimplexHull w p := by
        rintro p ⟨t, rfl⟩
        refine ⟨stdFaceMap k t, ?_⟩
        exact ContinuousMap.congr_fun (affineSimplex_comp_stdFaceMap w k) t
      refine ⟨fun a ↦ ?_, fun d hd hw i j ↦ ?_⟩
      · refine Fin.cases ?_ ?_ a
        · exact ⟨StdSimplex.barycenter, rfl⟩
        · intro a'
          exact hface_hull (u' a') (ih'.1 a')
      · have hface_mesh : HasMesh (w ∘ k.succAbove) d :=
          fun a b ↦ hw (k.succAbove a) (k.succAbove b)
        have hfrac :
            (n : ℝ) / (n + 1 : ℝ) ≤ ((n + 1 : ℕ) : ℝ) / ((n + 1 : ℕ) + 1 : ℝ) := by
          push_cast
          rw [div_le_div_iff₀ (by positivity) (by positivity)]
          nlinarith
        refine Fin.cases ?_ ?_ i <;> refine Fin.cases ?_ ?_ j
        · simp only [Fin.cons_zero, simplexDist, dist_self]
          positivity
        · intro j'
          simpa only [Fin.cons_zero, Fin.cons_succ, Nat.cast_add, Nat.cast_one,
              ge_iff_le] using simplexDist_barycenterOf_le hd hw (hface_hull (u' j') (ih'.1 j'))
        · intro i'
          have hsymm : simplexDist (u' i') (barycenterOf w) =
              simplexDist (barycenterOf w) (u' i') := dist_comm _ _
          simpa only [Fin.cons_succ, Fin.cons_zero, hsymm, Nat.cast_add, Nat.cast_one,
              ge_iff_le] using simplexDist_barycenterOf_le hd hw (hface_hull (u' i') (ih'.1 i'))
        · intro i' j'
          simpa using (ih'.2 d hd hface_mesh _ _).trans
            (mul_le_mul_of_nonneg_right hfrac hd)

/-- Support mesh bound after `k` iterations of `sdAff R m n`. -/
theorem sdAff_pow_support_mesh (R : Type) [CommRing R] (m n : ℕ) (k : ℕ) :
    ∀ (w u : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1))),
      u ∈ (((sdAff R m n) ^ k) (Finsupp.single w 1)).support →
      ∀ d : ℝ, 0 ≤ d → HasMesh w d → HasMesh u (((n : ℝ) / (n + 1 : ℝ)) ^ k * d) := by
  induction k with
  | zero =>
      intro w u hu d _ hw
      simp only [pow_zero, one_apply_eq_self] at hu
      have hwu : w = u := by
        by_contra hne
        exact Finsupp.mem_support_iff.mp hu (Finsupp.single_eq_of_ne (Ne.symm hne))
      subst hwu
      simpa only [pow_zero, one_mul] using hw
  | succ k ih =>
      intro w u hu d hd hw
      rw [pow_succ', mul_apply_eq_comp] at hu
      have hexp : ((sdAff R m n) ^ k) (Finsupp.single w 1) =
          ∑ v ∈ (((sdAff R m n) ^ k) (Finsupp.single w 1)).support,
            (((sdAff R m n) ^ k) (Finsupp.single w 1) v) • Finsupp.single v (1 : R) := by
        conv_lhs => rw [← Finsupp.sum_single (((sdAff R m n) ^ k) (Finsupp.single w 1))]
        rw [Finsupp.sum]
        refine Finset.sum_congr rfl fun v _ ↦ ?_
        simp only [Finsupp.smul_single, smul_eq_mul, mul_one]
      rw [hexp, map_sum] at hu
      obtain ⟨v, hv, hvu⟩ := mem_support_finset_sum hu
      rw [map_smul] at hvu
      have hvu' := Finsupp.support_smul hvu
      have hv_mesh := ih w v hv d hd hw
      have hd' : 0 ≤ ((n : ℝ) / (n + 1 : ℝ)) ^ k * d :=
        mul_nonneg (pow_nonneg (div_nonneg (Nat.cast_nonneg n) (by positivity)) k) hd
      have hu_mesh := (sdAff_support_props R m n v u hvu').2 _ hd' hv_mesh
      intro i j
      calc simplexDist (u i) (u j)
          ≤ ((n : ℝ) / (n + 1 : ℝ)) * (((n : ℝ) / (n + 1 : ℝ)) ^ k * d) := hu_mesh i j
        _ = ((n : ℝ) / (n + 1 : ℝ)) ^ (k + 1) * d := by rw [pow_succ']; ring

/-! #### Barycentric subdivision and chain homotopy on arbitrary topological spaces -/

/-- Barycentric subdivision on concrete singular `n`-chains of any topological space `X`. -/
def sdSingular (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] (n : ℕ) :
    ConcreteChain R X n →ₗ[R] ConcreteChain R X n :=
  Finsupp.lsum R fun s ↦
    LinearMap.smulRight (LinearMap.id (R := R) (M := R))
      (concreteMapChain R s n
        (evalAffine R n n (sdAff R n n (Finsupp.single StdSimplex.single 1))))

/-- Action of `sdSingular` on a single generator `Finsupp.single s r`. -/
theorem sdSingular_single (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] (n : ℕ)
    (s : C(StdSimplex ℝ (Fin (n + 1)), X)) (r : R) :
    sdSingular R X n (Finsupp.single s r) =
      r • concreteMapChain R s n
        (evalAffine R n n (sdAff R n n (Finsupp.single StdSimplex.single 1))) := by
  simp only [sdSingular, Finsupp.coe_lsum, LinearMap.coe_smulRight, LinearMap.id_coe, id_eq,
      zero_smul, Finsupp.sum_single_index]

/-- In degree `0`, `sdSingular` is the identity map. -/
theorem sdSingular_zero (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] :
    sdSingular R X 0 = LinearMap.id := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp only [Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
      sdSingular_single, sdAff_zero, LinearMap.id_coe, id_eq, evalAffine_single,
      affineSimplex_stdVertex, concreteMapChain_single, ContinuousMap.comp_id, Finsupp.smul_single,
      smul_eq_mul, mul_one, LinearMap.id_comp]

/-- Naturality of `sdSingular` with respect to continuous maps. -/
theorem concreteMapChain_comp_sdSingular (R : Type) [CommRing R] {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, Y)) (n : ℕ) :
    (concreteMapChain R f n).comp (sdSingular R X n) =
      (sdSingular R Y n).comp (concreteMapChain R f n) := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, sdSingular_single,
    concreteMapChain_single, map_smul]
  rw [← LinearMap.comp_apply, ← concreteMapChain_comp]

/-- `sdSingular` is a chain map on concrete singular chains. -/
theorem concreteBoundary_comp_sdSingular (R : Type) [CommRing R] (X : Type u)
    [TopologicalSpace X] (n : ℕ) :
    (concreteBoundary R X n).comp (sdSingular R X (n + 1)) =
      (sdSingular R X n).comp (concreteBoundary R X n) := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, sdSingular_single,
    concreteBoundary_single, map_smul, map_sum]
  rw [← LinearMap.comp_apply, concreteBoundary_comp_mapChain, LinearMap.comp_apply,
    ← LinearMap.comp_apply (concreteBoundary _ _ _), concreteBoundary_comp_evalAffine,
    LinearMap.comp_apply, ← LinearMap.comp_apply (affineBoundary _ _ _),
    affineBoundary_comp_sdAff,
    LinearMap.comp_apply, affineBoundary_single, map_sum, map_sum, map_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  simp only [map_smul]
  have hface : (StdSimplex.single : Fin (n + 2) → _) ∘ i.succAbove =
      fun j ↦
        affineSimplex (fun k ↦ StdSimplex.single (i.succAbove k)) (StdSimplex.single j) := by
    funext j; simp only [Function.comp_apply, affineSimplex_single]
  have haff_face :
      affineSimplex (fun k : Fin (n + 1) ↦ StdSimplex.single (R := ℝ) (i.succAbove k)) =
      stdFaceMap i := by
    have h := affineSimplex_comp_stdFaceMap (StdSimplex.single : Fin (n + 2) → _) i
    rw [affineSimplex_stdVertex, ContinuousMap.id_comp] at h
    exact h.symm
  have hpush : sdAff R (n + 1) n (Finsupp.single (StdSimplex.single ∘ i.succAbove) (1 : R)) =
      pushAff R (fun k ↦ StdSimplex.single (i.succAbove k)) n
        (sdAff R n n (Finsupp.single StdSimplex.single 1)) := by
    have h := LinearMap.congr_fun
      (pushAff_comp_sdAff R
        (fun k : Fin (n + 1) ↦ StdSimplex.single (R := ℝ) (i.succAbove k)) n)
      (Finsupp.single StdSimplex.single 1)
    simp only [LinearMap.comp_apply, pushAff_single] at h
    rw [hface]
    exact h.symm
  rw [hpush]
  have hev := LinearMap.congr_fun
    (evalAffine_comp_pushAff R
      (fun k : Fin (n + 1) ↦ StdSimplex.single (R := ℝ) (i.succAbove k)) n)
    (sdAff R n n (Finsupp.single StdSimplex.single 1))
  simp only [LinearMap.comp_apply] at hev
  rw [hev, haff_face, concreteMapChain_comp, LinearMap.comp_apply, smul_comm]

/-- Chain homotopy operator on concrete singular chains of `X`. -/
def homotopySingular (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] (n : ℕ) :
    ConcreteChain R X n →ₗ[R] ConcreteChain R X (n + 1) :=
  Finsupp.lsum R fun s ↦
    LinearMap.smulRight (LinearMap.id (R := R) (M := R))
      (concreteMapChain R s (n + 1)
        (evalAffine R n (n + 1) (homotopyAff R n n (Finsupp.single StdSimplex.single 1))))

/-- Action of `homotopySingular` on a single generator `Finsupp.single s r`. -/
theorem homotopySingular_single (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] (n : ℕ)
    (s : C(StdSimplex ℝ (Fin (n + 1)), X)) (r : R) :
    homotopySingular R X n (Finsupp.single s r) =
      r • concreteMapChain R s (n + 1)
        (evalAffine R n (n + 1) (homotopyAff R n n (Finsupp.single StdSimplex.single 1))) := by
  simp only [homotopySingular, Finsupp.coe_lsum, LinearMap.coe_smulRight, LinearMap.id_coe, id_eq,
      zero_smul, Finsupp.sum_single_index]

/-- In degree `0`, `homotopySingular` is the zero map. -/
theorem homotopySingular_zero (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] :
    homotopySingular R X 0 = 0 := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp only [Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
      homotopySingular_single, homotopyAff, LinearMap.zero_apply, map_zero, smul_zero,
      LinearMap.zero_comp]

/-- Chain homotopy identity `∂ T + T ∂ = id - sd` on concrete singular chains. -/
theorem homotopySingular_identity (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X]
    (n : ℕ) :
    (concreteBoundary R X (n + 1)).comp (homotopySingular R X (n + 1)) +
      (homotopySingular R X n).comp (concreteBoundary R X n) =
    LinearMap.id - sdSingular R X (n + 1) := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.id_apply,
    Finsupp.lsingle_apply, homotopySingular_single, concreteBoundary_single, sdSingular_single,
    map_smul, map_sum]
  rw [← LinearMap.comp_apply, concreteBoundary_comp_mapChain, LinearMap.comp_apply,
    ← LinearMap.comp_apply (concreteBoundary _ _ _), concreteBoundary_comp_evalAffine,
    LinearMap.comp_apply]
  -- Rewrite the second sum via `pushAff` naturality of `homotopyAff`.
  have hsecond :
      ∑ i : Fin (n + 2), (-1 : R) ^ i.val •
        (r • concreteMapChain R (s.comp (stdFaceMap i)) (n + 1)
          (evalAffine R n (n + 1) (homotopyAff R n n (Finsupp.single StdSimplex.single 1)))) =
      r • concreteMapChain R s (n + 1)
        (evalAffine R (n + 1) (n + 1)
          (homotopyAff R (n + 1) n (affineBoundary R (n + 1) n
            (Finsupp.single StdSimplex.single 1)))) := by
    rw [affineBoundary_single, map_sum, map_sum, map_sum, Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    simp only [map_smul]
    have hface : (StdSimplex.single : Fin (n + 2) → _) ∘ i.succAbove =
        fun j ↦
          affineSimplex (fun k ↦ StdSimplex.single (i.succAbove k)) (StdSimplex.single j) := by
      funext j; simp only [Function.comp_apply, affineSimplex_single]
    have haff_face :
        affineSimplex (fun k : Fin (n + 1) ↦ StdSimplex.single (R := ℝ) (i.succAbove k)) =
        stdFaceMap i := by
      have h := affineSimplex_comp_stdFaceMap (StdSimplex.single : Fin (n + 2) → _) i
      rw [affineSimplex_stdVertex, ContinuousMap.id_comp] at h
      exact h.symm
    have hpush : homotopyAff R (n + 1) n
          (Finsupp.single (StdSimplex.single ∘ i.succAbove) (1 : R)) =
        pushAff R (fun k ↦ StdSimplex.single (i.succAbove k)) (n + 1)
          (homotopyAff R n n (Finsupp.single StdSimplex.single 1)) := by
      have h := LinearMap.congr_fun
        (pushAff_comp_homotopyAff R
          (fun k : Fin (n + 1) ↦ StdSimplex.single (R := ℝ) (i.succAbove k)) n)
        (Finsupp.single StdSimplex.single 1)
      simp only [LinearMap.comp_apply, pushAff_single] at h
      rw [hface]
      exact h.symm
    rw [hpush]
    have hev := LinearMap.congr_fun
      (evalAffine_comp_pushAff R
        (fun k : Fin (n + 1) ↦ StdSimplex.single (R := ℝ) (i.succAbove k))
        (n + 1))
      (homotopyAff R n n (Finsupp.single StdSimplex.single 1))
    simp only [LinearMap.comp_apply] at hev
    rw [hev, haff_face, concreteMapChain_comp, LinearMap.comp_apply, smul_comm]
  rw [hsecond, ← smul_add, ← map_add, ← map_add]
  have hid := LinearMap.congr_fun (homotopyAff_identity R (n + 1) n)
    (Finsupp.single StdSimplex.single 1)
  simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.sub_apply,
    LinearMap.id_apply] at hid
  rw [hid, map_sub, map_sub, evalAffine_single, affineSimplex_stdVertex, concreteMapChain_single,
    ContinuousMap.comp_id, smul_sub, Finsupp.smul_single, smul_eq_mul, mul_one]

/-- Iterated chain homotopy `D_k = ∑_{j < k} T ∘ sd^j` satisfying
`∂ D_k + D_k ∂ = id - sd^k`. -/
def homotopySingularIter (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] (n k : ℕ) :
    ConcreteChain R X n →ₗ[R] ConcreteChain R X (n + 1) :=
  ∑ j ∈ Finset.range k, (homotopySingular R X n).comp ((sdSingular R X n) ^ j)

/-- Iterated barycentric subdivision `sdSingular ^ k` commutes with `concreteBoundary`. -/
theorem concreteBoundary_comp_sdSingular_pow (R : Type) [CommRing R] (X : Type u)
    [TopologicalSpace X] (n k : ℕ) :
    (concreteBoundary R X n).comp ((sdSingular R X (n + 1)) ^ k) =
      ((sdSingular R X n) ^ k).comp (concreteBoundary R X n) := by
  induction k with
  | zero =>
      rw [pow_zero, pow_zero, Module.End.one_eq_id, Module.End.one_eq_id, LinearMap.comp_id,
        LinearMap.id_comp]
  | succ k ih =>
      calc (concreteBoundary R X n).comp ((sdSingular R X (n + 1)) ^ (k + 1))
          = ((concreteBoundary R X n).comp (sdSingular R X (n + 1))).comp
              ((sdSingular R X (n + 1)) ^ k) := by
            rw [pow_succ', Module.End.mul_eq_comp, LinearMap.comp_assoc]
        _ = (sdSingular R X n).comp
              ((concreteBoundary R X n).comp ((sdSingular R X (n + 1)) ^ k)) := by
            rw [concreteBoundary_comp_sdSingular, LinearMap.comp_assoc]
        _ = (sdSingular R X n).comp
              (((sdSingular R X n) ^ k).comp (concreteBoundary R X n)) := by
            rw [ih]
        _ = ((sdSingular R X n) ^ (k + 1)).comp (concreteBoundary R X n) := by
            rw [pow_succ', Module.End.mul_eq_comp, LinearMap.comp_assoc]

/-- Chain homotopy identity `∂ D_k + D_k ∂ = id - sd^k` for `homotopySingularIter`. -/
theorem homotopySingularIter_identity (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X]
    (n k : ℕ) :
    (concreteBoundary R X (n + 1)).comp (homotopySingularIter R X (n + 1) k) +
      (homotopySingularIter R X n k).comp (concreteBoundary R X n) =
    LinearMap.id - (sdSingular R X (n + 1)) ^ k := by
  induction k with
  | zero =>
      simp only [homotopySingularIter, Finset.range_zero, Finset.sum_empty, LinearMap.comp_zero,
        LinearMap.zero_comp, add_zero, pow_zero, Module.End.one_eq_id]
      exact (sub_self
        (LinearMap.id : ConcreteChain R X (n + 1) →ₗ[R] ConcreteChain R X (n + 1))).symm
  | succ k ih =>
      simp only [homotopySingularIter, Finset.sum_range_succ, LinearMap.comp_add,
        LinearMap.add_comp]
      have hterm :
          (concreteBoundary R X (n + 1)).comp
              ((homotopySingular R X (n + 1)).comp ((sdSingular R X (n + 1)) ^ k)) +
            ((homotopySingular R X n).comp ((sdSingular R X n) ^ k)).comp
              (concreteBoundary R X n) =
          (sdSingular R X (n + 1)) ^ k - (sdSingular R X (n + 1)) ^ (k + 1) := by
        calc (concreteBoundary R X (n + 1)).comp
                ((homotopySingular R X (n + 1)).comp ((sdSingular R X (n + 1)) ^ k)) +
              ((homotopySingular R X n).comp ((sdSingular R X n) ^ k)).comp
                (concreteBoundary R X n)
            = ((concreteBoundary R X (n + 1)).comp (homotopySingular R X (n + 1))).comp
                ((sdSingular R X (n + 1)) ^ k) +
              (homotopySingular R X n).comp
                (((sdSingular R X n) ^ k).comp (concreteBoundary R X n)) := by
              simp only [LinearMap.comp_assoc]
          _ = ((concreteBoundary R X (n + 1)).comp (homotopySingular R X (n + 1))).comp
                ((sdSingular R X (n + 1)) ^ k) +
              ((homotopySingular R X n).comp (concreteBoundary R X n)).comp
                ((sdSingular R X (n + 1)) ^ k) := by
              rw [← concreteBoundary_comp_sdSingular_pow, ← LinearMap.comp_assoc]
          _ = ((concreteBoundary R X (n + 1)).comp (homotopySingular R X (n + 1)) +
                (homotopySingular R X n).comp (concreteBoundary R X n)).comp
                ((sdSingular R X (n + 1)) ^ k) := by
              rw [LinearMap.add_comp]
          _ = (LinearMap.id - sdSingular R X (n + 1)).comp ((sdSingular R X (n + 1)) ^ k) := by
              rw [homotopySingular_identity]
          _ = (sdSingular R X (n + 1)) ^ k - (sdSingular R X (n + 1)) ^ (k + 1) := by
              rw [LinearMap.sub_comp, LinearMap.id_comp, pow_succ', Module.End.mul_eq_comp]
      change (concreteBoundary R X (n + 1)).comp (homotopySingularIter R X (n + 1) k) +
          (concreteBoundary R X (n + 1)).comp
            ((homotopySingular R X (n + 1)).comp ((sdSingular R X (n + 1)) ^ k)) +
          ((homotopySingularIter R X n k).comp (concreteBoundary R X n) +
            ((homotopySingular R X n).comp ((sdSingular R X n) ^ k)).comp
              (concreteBoundary R X n)) = _
      calc (concreteBoundary R X (n + 1)).comp (homotopySingularIter R X (n + 1) k) +
            (concreteBoundary R X (n + 1)).comp
              ((homotopySingular R X (n + 1)).comp ((sdSingular R X (n + 1)) ^ k)) +
            ((homotopySingularIter R X n k).comp (concreteBoundary R X n) +
              ((homotopySingular R X n).comp ((sdSingular R X n) ^ k)).comp
                (concreteBoundary R X n))
          = ((concreteBoundary R X (n + 1)).comp (homotopySingularIter R X (n + 1) k) +
              (homotopySingularIter R X n k).comp (concreteBoundary R X n)) +
            ((concreteBoundary R X (n + 1)).comp
                ((homotopySingular R X (n + 1)).comp ((sdSingular R X (n + 1)) ^ k)) +
              ((homotopySingular R X n).comp ((sdSingular R X n) ^ k)).comp
                (concreteBoundary R X n)) := by abel
        _ = (LinearMap.id - (sdSingular R X (n + 1)) ^ k) +
            ((sdSingular R X (n + 1)) ^ k - (sdSingular R X (n + 1)) ^ (k + 1)) := by
            rw [ih, hterm]
        _ = LinearMap.id - (sdSingular R X (n + 1)) ^ (k + 1) := by abel

/-- Formula for `k`-fold barycentric subdivision of a single singular `n`-simplex `s`. -/
theorem sdSingular_pow_single (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X]
    (n k : ℕ) (s : C(StdSimplex ℝ (Fin (n + 1)), X)) :
    ((sdSingular R X n) ^ k) (Finsupp.single s 1) =
      concreteMapChain R s n
        (evalAffine R n n (((sdAff R n n) ^ k) (Finsupp.single StdSimplex.single 1))) := by
  induction k with
  | zero =>
      simp
  | succ k ih =>
      rw [pow_succ', mul_apply_eq_comp, ih, pow_succ', mul_apply_eq_comp]
      generalize ((sdAff R n n) ^ k) (Finsupp.single StdSimplex.single (1 : R)) = c
      refine Finsupp.induction_linear c (by simp only [map_zero]) (fun a b ha hb ↦ by
        simp only [map_add, ha, hb]) fun w r ↦ ?_
      rw [evalAffine_single, concreteMapChain_single, sdSingular_single]
      have hpush := LinearMap.congr_fun (pushAff_comp_sdAff R w n)
        (Finsupp.single StdSimplex.single 1)
      simp only [LinearMap.comp_apply, pushAff_single] at hpush
      have hw : (fun i ↦ affineSimplex w (StdSimplex.single i)) = w := by
        funext i; simp only [affineSimplex_single]
      rw [hw] at hpush
      rw [show Finsupp.single w r = r • Finsupp.single w (1 : R) by simp, map_smul, map_smul,
        map_smul, ← hpush]
      have hev := LinearMap.congr_fun (evalAffine_comp_pushAff R w n)
        (sdAff R n n (Finsupp.single StdSimplex.single 1))
      simp only [LinearMap.comp_apply] at hev
      rw [hev, concreteMapChain_comp, LinearMap.comp_apply]

/-! #### `{U, V}`-small singular chains and quasi-isomorphism -/

/-- A singular simplex is `{U, V}`-small if its image lies in `U` or in `V`. -/
def IsSmallSimplex {X : Type u} [TopologicalSpace X] (U V : Set X) {n : ℕ}
    (s : C(StdSimplex ℝ (Fin (n + 1)), X)) : Prop :=
  Set.range s ⊆ U ∨ Set.range s ⊆ V

/-- Precomposing a `{U, V}`-small simplex with any continuous map preserves smallness. -/
theorem isSmallSimplex_comp {X : Type u} [TopologicalSpace X] {U V : Set X} {m n : ℕ}
    {s : C(StdSimplex ℝ (Fin (n + 1)), X)} (hs : IsSmallSimplex U V s)
    (g : C(StdSimplex ℝ (Fin (m + 1)), StdSimplex ℝ (Fin (n + 1)))) :
    IsSmallSimplex U V (s.comp g) := by
  have hsub : Set.range (s.comp g) ⊆ Set.range s := by
    rintro _ ⟨t, rfl⟩
    exact ⟨g t, rfl⟩
  rcases hs with hU | hV
  · exact Or.inl (hsub.trans hU)
  · exact Or.inr (hsub.trans hV)

/-- Every simplex in the support of `sdSingular R X n c` factors through some simplex in `c`,
hence `sdSingular` preserves `{U, V}`-smallness. -/
theorem sdSingular_preserves_small (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    {U V : Set X} {n : ℕ} {c : ConcreteChain R X n}
    (hc : ∀ s ∈ c.support, IsSmallSimplex U V s) :
    ∀ t ∈ (sdSingular R X n c).support, IsSmallSimplex U V t := by
  classical
  intro t ht
  have hexp : c = ∑ s ∈ c.support, Finsupp.single s (c s) := by
    conv_lhs => rw [← Finsupp.sum_single c]
    rfl
  rw [hexp, map_sum] at ht
  obtain ⟨s, hs, hts⟩ := mem_support_finset_sum ht
  rw [sdSingular_single] at hts
  have hts' := Finsupp.support_smul hts
  obtain ⟨g, _, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hts')
  exact isSmallSimplex_comp (hc s hs) g

/-- `homotopySingular` preserves `{U, V}`-smallness. -/
theorem homotopySingular_preserves_small (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    {U V : Set X} {n : ℕ} {c : ConcreteChain R X n}
    (hc : ∀ s ∈ c.support, IsSmallSimplex U V s) :
    ∀ t ∈ (homotopySingular R X n c).support, IsSmallSimplex U V t := by
  classical
  intro t ht
  have hexp : c = ∑ s ∈ c.support, Finsupp.single s (c s) := by
    conv_lhs => rw [← Finsupp.sum_single c]
    rfl
  rw [hexp, map_sum] at ht
  obtain ⟨s, hs, hts⟩ := mem_support_finset_sum ht
  rw [homotopySingular_single] at hts
  have hts' := Finsupp.support_smul hts
  obtain ⟨g, _, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hts')
  exact isSmallSimplex_comp (hc s hs) g

/-- Iterated barycentric subdivision preserves `{U, V}`-smallness of singular chains. -/
theorem sdSingular_pow_preserves_small (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    {U V : Set X} {n : ℕ} (k : ℕ) {c : ConcreteChain R X n}
    (hc : ∀ s ∈ c.support, IsSmallSimplex U V s) :
    ∀ t ∈ (((sdSingular R X n) ^ k) c).support, IsSmallSimplex U V t := by
  induction k with
  | zero => exact hc
  | succ k ih =>
      rw [pow_succ', mul_apply_eq_comp]
      exact sdSingular_preserves_small R ih

/-- The iterated chain homotopy `homotopySingularIter` preserves `{U, V}`-smallness. -/
theorem homotopySingularIter_preserves_small (R : Type) [CommRing R] {X : Type u}
    [TopologicalSpace X] {U V : Set X} {n k : ℕ} {c : ConcreteChain R X n}
    (hc : ∀ s ∈ c.support, IsSmallSimplex U V s) :
    ∀ t ∈ (homotopySingularIter R X n k c).support, IsSmallSimplex U V t := by
  intro t ht
  simp only [homotopySingularIter, LinearMap.sum_apply, LinearMap.comp_apply] at ht
  obtain ⟨j, _, htj⟩ := mem_support_finset_sum ht
  exact homotopySingular_preserves_small R (sdSingular_pow_preserves_small R j hc) t htj

/-- Lebesgue number lemma for barycentric subdivision: for any open cover `{U, V}` of `X` and any
singular `n`-simplex `s : Δⁿ → X`, sufficiently many subdivisions of `s` produce only
`{U, V}`-small simplices. -/
theorem exists_sdSingular_pow_small_single (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ)
    {n : ℕ} (s : C(StdSimplex ℝ (Fin (n + 1)), X)) :
    ∃ k : ℕ, ∀ t ∈ (((sdSingular R X n) ^ k) (Finsupp.single s 1)).support,
      IsSmallSimplex U V t := by
  classical
  let emb : StdSimplex ℝ (Fin (n + 1)) → (Fin (n + 1) → ℝ) := fun x j ↦ x.weights j
  have hemb : Topology.IsEmbedding emb :=
    StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (n + 1))
  have hS_compact : IsCompact (Set.range emb) := isCompact_range hemb.continuous
  obtain ⟨AU, hAU_open, hAU_eq⟩ := hemb.isOpen_iff.mp (hU.preimage s.continuous)
  obtain ⟨AV, hAV_open, hAV_eq⟩ := hemb.isOpen_iff.mp (hV.preimage s.continuous)
  have hcover : Set.range emb ⊆ ⋃ b : Bool, if b then AU else AV := by
    rintro _ ⟨x, rfl⟩
    have hx : s x ∈ U ∪ V := by rw [hUV]; exact Set.mem_univ _
    simp only [Set.mem_iUnion]
    rcases hx with hxU | hxV
    · refine ⟨true, ?_⟩
      have : x ∈ emb ⁻¹' AU := by rw [hAU_eq]; exact hxU
      simpa only [↓reduceIte, mem_preimage] using this
    · refine ⟨false, ?_⟩
      have : x ∈ emb ⁻¹' AV := by rw [hAV_eq]; exact hxV
      simpa only [Bool.false_eq_true, ↓reduceIte, mem_preimage] using this
  obtain ⟨δ, hδ_pos, hleb⟩ := lebesgue_number_lemma_of_metric hS_compact
    (fun b : Bool ↦ by cases b <;> assumption) hcover
  -- Choose `k` such that `(n / (n + 1))^k < δ`.
  have hratio_lt : ((n : ℝ) / (n + 1 : ℝ)) < 1 := by
    rw [div_lt_one (by positivity)]
    linarith
  have hratio_nonneg : 0 ≤ ((n : ℝ) / (n + 1 : ℝ)) :=
    div_nonneg (Nat.cast_nonneg n) (by positivity)
  have htend : Filter.Tendsto (fun k : ℕ ↦ ((n : ℝ) / (n + 1 : ℝ)) ^ k)
      Filter.atTop (nhds 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one hratio_nonneg hratio_lt
  obtain ⟨k, hk⟩ := (htend.eventually (gt_mem_nhds hδ_pos)).exists
  refine ⟨k, fun t ht ↦ ?_⟩
  rw [sdSingular_pow_single] at ht
  obtain ⟨g, hg, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support ht)
  obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hg)
  have hstd_mesh :
      HasMesh (StdSimplex.single : Fin (n + 1) → StdSimplex ℝ (Fin (n + 1))) 1 := by
    intro i j
    rw [simplexDist_le_iff zero_le_one]
    intro l
    simp only [StdSimplex.single, Finsupp.single_apply]
    split_ifs <;> norm_num
  have hu_mesh : HasMesh u (((n : ℝ) / (n + 1 : ℝ)) ^ k * 1) :=
    sdAff_pow_support_mesh R n n k StdSimplex.single u hu 1 zero_le_one hstd_mesh
  have hball : Set.range (emb ∘ affineSimplex u) ⊆ Metric.ball (emb (u 0)) δ := by
    rintro _ ⟨x, rfl⟩
    rw [Metric.mem_ball]
    have hdist : simplexDist (affineSimplex u x) (affineSimplex u (.single 0)) ≤
        ((n : ℝ) / (n + 1 : ℝ)) ^ k * 1 :=
      simplexDist_affineSimplex_le
        (mul_nonneg (pow_nonneg hratio_nonneg k) zero_le_one) hu_mesh x (.single 0)
    rw [affineSimplex_single] at hdist
    calc dist (emb (affineSimplex u x)) (emb (u 0))
        = simplexDist (affineSimplex u x) (u 0) := rfl
      _ ≤ ((n : ℝ) / (n + 1 : ℝ)) ^ k * 1 := hdist
      _ < δ := by linarith
  obtain ⟨b, hb⟩ := hleb (emb (u 0)) ⟨u 0, rfl⟩
  cases b with
  | true =>
      refine Or.inl ?_
      rintro _ ⟨x, rfl⟩
      have hx : emb (affineSimplex u x) ∈ AU := hb (hball ⟨x, rfl⟩)
      have hx' : affineSimplex u x ∈ emb ⁻¹' AU := hx
      rw [hAU_eq] at hx'
      exact hx'
  | false =>
      refine Or.inr ?_
      rintro _ ⟨x, rfl⟩
      have hx : emb (affineSimplex u x) ∈ AV := hb (hball ⟨x, rfl⟩)
      have hx' : affineSimplex u x ∈ emb ⁻¹' AV := hx
      rw [hAV_eq] at hx'
      exact hx'

/-- For any finite singular `n`-chain `c`, sufficiently many barycentric subdivisions make `c`
supported entirely on `{U, V}`-small simplices. -/
theorem exists_sdSingular_pow_small (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ)
    {n : ℕ} (c : ConcreteChain R X n) :
    ∃ k : ℕ, ∀ t ∈ (((sdSingular R X n) ^ k) c).support, IsSmallSimplex U V t := by
  classical
  choose K hK using fun s : C(StdSimplex ℝ (Fin (n + 1)), X) ↦
    exists_sdSingular_pow_small_single R hU hV hUV s
  let m : ℕ := c.support.sup K
  refine ⟨m, fun t ht ↦ ?_⟩
  have hexp : c = ∑ s ∈ c.support, c s • Finsupp.single s (1 : R) := by
    conv_lhs => rw [← Finsupp.sum_single c]
    rw [Finsupp.sum]
    refine Finset.sum_congr rfl fun s _ ↦ ?_
    simp only [Finsupp.smul_single, smul_eq_mul, mul_one]
  rw [hexp, map_sum] at ht
  obtain ⟨s, hs, hts⟩ := mem_support_finset_sum ht
  rw [map_smul] at hts
  have hts' := Finsupp.support_smul hts
  have hle : K s ≤ m := Finset.le_sup hs
  have hpow : ((sdSingular R X n) ^ m) (Finsupp.single s 1) =
      ((sdSingular R X n) ^ (m - K s)) (((sdSingular R X n) ^ (K s)) (Finsupp.single s 1)) := by
    rw [← mul_apply_eq_comp, ← pow_add, Nat.sub_add_cancel hle]
  rw [hpow] at hts'
  exact sdSingular_pow_preserves_small R (m - K s) (hK s) t hts'

/-- The subtype of `{U, V}`-small singular `n`-simplices. -/
abbrev SmallSimplex {X : Type u} [TopologicalSpace X] (U V : Set X) (n : ℕ) : Type u :=
  { s : C(StdSimplex ℝ (Fin (n + 1)), X) // IsSmallSimplex U V s }

/-- The module of `{U, V}`-small singular `n`-chains on `X` with coefficients in `R`. -/
abbrev SmallChain (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) : Type u :=
  SmallSimplex U V n →₀ R

/-- Inclusion of `{U, V}`-small `n`-chains into all concrete singular `n`-chains. -/
def smallChainIncl (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) : SmallChain R U V n →ₗ[R] ConcreteChain R X n :=
  Finsupp.lmapDomain R R (Subtype.val : SmallSimplex U V n → _)

/-- The inclusion `smallChainIncl` of `{U, V}`-small chains into all chains is injective. -/
theorem smallChainIncl_injective (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) : Function.Injective (smallChainIncl R U V n) :=
  Finsupp.mapDomain_injective Subtype.val_injective

/-- A singular chain lies in the range of `smallChainIncl` iff every simplex in its support is
`{U, V}`-small. -/
theorem mem_range_smallChainIncl_iff (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) (c : ConcreteChain R X n) :
    c ∈ LinearMap.range (smallChainIncl R U V n) ↔
      ∀ s ∈ c.support, IsSmallSimplex U V s := by
  classical
  constructor
  · rintro ⟨a, rfl⟩ s hs
    obtain ⟨⟨t, ht⟩, _, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hs)
    exact ht
  · intro hc
    let a : SmallChain R U V n :=
      Finsupp.comapDomain Subtype.val c (Subtype.val_injective.injOn)
    refine ⟨a, ?_⟩
    ext s
    by_cases hs : IsSmallSimplex U V s
    · have h1 : smallChainIncl R U V n a s = a ⟨s, hs⟩ := by
        change (Finsupp.mapDomain Subtype.val a) (Subtype.val (⟨s, hs⟩ : SmallSimplex U V n)) =
          a (⟨s, hs⟩ : SmallSimplex U V n)
        exact Finsupp.mapDomain_apply_of_injective Subtype.val_injective a ⟨s, hs⟩
      rw [h1]
      exact Finsupp.comapDomain_apply _ _ _ _
    · have hc0 : c s = 0 := by
        by_contra hne
        exact hs (hc s (Finsupp.mem_support_iff.mpr hne))
      rw [hc0]
      by_contra hne
      obtain ⟨⟨t, ht⟩, _, hts⟩ := Finset.mem_image.mp
        (Finsupp.mapDomain_support (Finsupp.mem_support_iff.mpr hne))
      exact hs (hts ▸ ht)

/-- Boundary map on `{U, V}`-small singular chains. -/
def smallBoundary (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) : SmallChain R U V (n + 1) →ₗ[R] SmallChain R U V n :=
  Finsupp.lsum R fun s ↦
    LinearMap.smulRight (LinearMap.id (R := R) (M := R))
      (∑ i : Fin (n + 2), (-1 : R) ^ i.val •
        Finsupp.single
          (⟨s.val.comp (stdFaceMap i), isSmallSimplex_comp s.property (stdFaceMap i)⟩ :
          SmallSimplex U V n) (1 : R))

/-- Action of `smallBoundary` on a single `{U, V}`-small simplex generator. -/
@[simp]
theorem smallBoundary_single (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) (s : SmallSimplex U V (n + 1)) (r : R) :
    smallBoundary R U V n (Finsupp.single s r) =
      ∑ i : Fin (n + 2), (-1 : R) ^ i.val •
        Finsupp.single
          (⟨s.val.comp (stdFaceMap i), isSmallSimplex_comp s.property (stdFaceMap i)⟩ :
          SmallSimplex U V n) r := by
  simp only [smallBoundary, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply,
    Finset.smul_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [smul_comm, Finsupp.smul_single, smul_eq_mul, mul_one]

/-- `smallChainIncl` intertwines `smallBoundary` with `concreteBoundary`. -/
theorem smallChainIncl_comp_smallBoundary (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) :
    (smallChainIncl R U V n).comp (smallBoundary R U V n) =
      (concreteBoundary R X n).comp (smallChainIncl R U V (n + 1)) := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, smallBoundary_single,
    smallChainIncl, Finsupp.lmapDomain_apply, map_sum, map_smul, Finsupp.mapDomain_single,
    concreteBoundary_single]

/-- The boundary of a small boundary is zero (`∂² = 0`). -/
theorem smallBoundary_comp_smallBoundary (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) :
    (smallBoundary R U V n).comp (smallBoundary R U V (n + 1)) = 0 := by
  refine LinearMap.ext fun c ↦ ?_
  apply smallChainIncl_injective R U V n
  rw [LinearMap.zero_apply, map_zero]
  have h1 := LinearMap.congr_fun (smallChainIncl_comp_smallBoundary R U V n)
    (smallBoundary R U V (n + 1) c)
  have h2 := LinearMap.congr_fun (smallChainIncl_comp_smallBoundary R U V (n + 1)) c
  have h3 := LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary R X n)
    (smallChainIncl R U V (n + 2) c)
  simp only [LinearMap.comp_apply, LinearMap.zero_apply] at h1 h2 h3 ⊢
  rw [h1, h2, h3]

/-- The chain complex of `{U, V}`-small singular chains on `X` with coefficients in `R`. -/
abbrev smallSingularChainComplex (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) : ChainComplex (ModuleCat.{u} R) ℕ where
  X n := ModuleCat.of R (SmallChain R U V n)
  d i j :=
    if h : j + 1 = i then
      eqToHom (by rw [h]) ≫ ModuleCat.ofHom (smallBoundary R U V j)
    else 0
  shape i j hij := by
    have hne : ¬ (j + 1 = i) := fun h ↦ hij h
    simp only [hne, ↓reduceDIte]
  d_comp_d' i j k hij hjk := by
    change j + 1 = i at hij
    change k + 1 = j at hjk
    subst hij
    subst hjk
    simp only [↓reduceDIte, eqToHom_refl, Category.id_comp]
    apply ModuleCat.hom_ext
    exact smallBoundary_comp_smallBoundary R U V k

/-- The differential `d (n + 1) n` of `smallSingularChainComplex` is `smallBoundary`. -/
theorem smallSingularChainComplex_d_succ (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (j : ℕ) :
    (smallSingularChainComplex R U V).d (j + 1) j =
      ModuleCat.ofHom (smallBoundary R U V j) := by
  simp [smallSingularChainComplex]

/-- The inclusion morphism from `{U, V}`-small singular chains into all singular chains. -/
@[simps f]
def smallChainInclusion (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) :
    smallSingularChainComplex R U V ⟶ concreteSingularChainComplex R X where
  f n := ModuleCat.ofHom (smallChainIncl R U V n)
  comm' i j hij := by
    change j + 1 = i at hij
    subst hij
    rw [smallSingularChainComplex_d_succ, concreteSingularChainComplex_d_succ]
    apply ModuleCat.hom_ext
    exact (smallChainIncl_comp_smallBoundary R U V j).symm

private theorem chainComplex_d_eq_left {C : Type*} [Category C] [HasZeroMorphisms C]
    (K : ChainComplex C ℕ) {i i' j : ℕ} (h : i = i') :
    K.d i j = eqToHom (congrArg K.X h) ≫ K.d i' j := by
  subst h
  simp only [eqToHom_refl, Category.id_comp]

private theorem chainComplex_d_eq_right {C : Type*} [Category C] [HasZeroMorphisms C]
    (K : ChainComplex C ℕ) {i j j' : ℕ} (h : j = j') :
    K.d i j = K.d i j' ≫ eqToHom (congrArg K.X h.symm) := by
  subst h
  simp only [eqToHom_refl, Category.comp_id]

private theorem chainComplex_sc_f_eq {C : Type*} [Category C] [HasZeroMorphisms C]
    (K : ChainComplex C ℕ) (n : ℕ) :
    (K.sc n).f = eqToHom (congrArg K.X (by simp : (ComplexShape.down ℕ).prev n = n + 1)) ≫
      K.d (n + 1) n :=
  chainComplex_d_eq_left K (by simp)

private theorem chainComplex_sc_g_eq {C : Type*} [Category C] [HasZeroMorphisms C]
    (K : ChainComplex C ℕ) (m : ℕ) :
    (K.sc (m + 1)).g =
      K.d (m + 1) m ≫
        eqToHom (congrArg K.X (by simp only [ChainComplex.next_nat_succ])) :=
  chainComplex_d_eq_right K (by simp only [ChainComplex.next_nat_succ])

private theorem smallChainInclusion_fMod_compat (R : Type) [CommRing R] {X : Type u}
    [TopologicalSpace X] (U V : Set X) (n : ℕ)
    (a : LinearMap.ker ((smallSingularChainComplex R U V).sc n).g.hom) :
    (((smallSingularChainComplex R U V).sc n).moduleCatHomologyIso.inv ≫
      HomologicalComplex.homologyMap (smallChainInclusion R U V) n ≫
      ((concreteSingularChainComplex R X).sc n).moduleCatHomologyIso.hom)
      (Submodule.Quotient.mk a) =
      Submodule.Quotient.mk ⟨((smallChainInclusion R U V).f n) a.val, by
        rw [LinearMap.mem_ker]
        let K := smallSingularChainComplex R U V
        let L := concreteSingularChainComplex R X
        let ι : K ⟶ L := smallChainInclusion R U V
        let q := (ComplexShape.down ℕ).next n
        have hcomm := congrArg (fun m : K.X n ⟶ L.X q ↦ m a.val) (ι.comm n q)
        have ha : (K.sc n).g a.val = 0 := a.property
        change (ι.f n ≫ L.d n q) a.val = 0
        rw [hcomm]
        change (ι.f q) ((K.sc n).g a.val) = 0
        rw [ha, map_zero]⟩ := by
  let K := smallSingularChainComplex R U V
  let L := concreteSingularChainComplex R X
  let ι : K ⟶ L := smallChainInclusion R U V
  let eK := (K.sc n).moduleCatHomologyIso
  let eL := (L.sc n).moduleCatHomologyIso
  let fMod : (K.sc n).moduleCatLeftHomologyData.H ⟶ (L.sc n).moduleCatLeftHomologyData.H :=
    eK.inv ≫ HomologicalComplex.homologyMap ι n ≫ eL.hom
  let sMap : K.sc n ⟶ L.sc n := (HomologicalComplex.shortComplexFunctor _ _ n).map ι
  have hcomm1 : (K.sc n).moduleCatLeftHomologyData.π ≫ fMod =
      (K.sc n).moduleCatCyclesIso.inv ≫ ShortComplex.cyclesMap sMap ≫
        (L.sc n).moduleCatCyclesIso.hom ≫ (L.sc n).moduleCatLeftHomologyData.π := by
    dsimp only [fMod, eK, eL]
    change (K.sc n).moduleCatLeftHomologyData.π ≫ (K.sc n).moduleCatHomologyIso.inv ≫
      ShortComplex.homologyMap sMap ≫ (L.sc n).moduleCatHomologyIso.hom = _
    rw [← ShortComplex.moduleCatCyclesIso_inv_π_assoc]
    simp only [ShortComplex.homologyπ_naturality_assoc, ShortComplex.π_moduleCatCyclesIso_hom]
  change ((K.sc n).moduleCatLeftHomologyData.π ≫ fMod) a = _
  rw [hcomm1]
  simp only [ConcreteCategory.comp_apply]
  change Submodule.Quotient.mk _ = Submodule.Quotient.mk _
  congr 1
  apply Subtype.ext
  have hi_mor :
      (K.sc n).moduleCatCyclesIso.inv ≫ ShortComplex.cyclesMap sMap ≫
          (L.sc n).moduleCatCyclesIso.hom ≫ (L.sc n).moduleCatLeftHomologyData.i =
        (K.sc n).moduleCatLeftHomologyData.i ≫ sMap.τ₂ := by
    rw [ShortComplex.moduleCatCyclesIso_hom_i, ShortComplex.cyclesMap_i,
      ShortComplex.moduleCatCyclesIso_inv_iCycles_assoc]
  have hi := congrArg (fun m ↦ m a) hi_mor
  simp only [ConcreteCategory.comp_apply] at hi
  exact hi

private theorem smallChainInclusion_fMod_injective (R : Type) [CommRing R] {X : Type u}
    [TopologicalSpace X] {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ)
    (n : ℕ) :
    Function.Injective
      (((smallSingularChainComplex R U V).sc n).moduleCatHomologyIso.inv ≫
        HomologicalComplex.homologyMap (smallChainInclusion R U V) n ≫
        ((concreteSingularChainComplex R X).sc n).moduleCatHomologyIso.hom) := by
  let K := smallSingularChainComplex R U V
  let L := concreteSingularChainComplex R X
  let ι : K ⟶ L := smallChainInclusion R U V
  intro x₁ x₂ hx
  refine Submodule.Quotient.induction_on _ x₁ (fun a₁ ↦
    Submodule.Quotient.induction_on _ x₂ (fun a₂ ↦ ?_)) hx
  intro hEq
  rw [smallChainInclusion_fMod_compat, smallChainInclusion_fMod_compat,
    Submodule.Quotient.eq] at hEq
  rcases hEq with ⟨w, hw⟩
  have hw_val : (L.sc n).f w = (ι.f n) (a₁.val - a₂.val) := by
    have h := congrArg Subtype.val hw
    change (L.sc n).f w = (ι.f n) a₁.val - (ι.f n) a₂.val at h
    rw [← map_sub] at h
    exact h
  let w' : ConcreteChain R X (n + 1) :=
    (eqToHom (by simp) : L.X ((ComplexShape.down ℕ).prev n) ⟶ L.X (n + 1)) w
  have hdw' : concreteBoundary R X n w' = smallChainIncl R U V n (a₁.val - a₂.val) := by
    have hfL := congrArg (fun m ↦ m w) (chainComplex_sc_f_eq L n)
    rw [concreteSingularChainComplex_d_succ] at hfL
    exact hfL.symm.trans hw_val
  obtain ⟨k, hk⟩ := exists_sdSingular_pow_small R hU hV hUV w'
  obtain ⟨wSmall, hwSmall⟩ := (mem_range_smallChainIncl_iff R U V (n + 1) _).2 hk
  have hz_mem : a₁.val - a₂.val ∈ LinearMap.range (smallBoundary R U V n) := by
    cases n with
    | zero =>
        refine ⟨wSmall, ?_⟩
        apply smallChainIncl_injective R U V 0
        have hbd := LinearMap.congr_fun (smallChainIncl_comp_smallBoundary R U V 0) wSmall
        have hsd := LinearMap.congr_fun (concreteBoundary_comp_sdSingular_pow R X 0 k) w'
        simp only [LinearMap.comp_apply, sdSingular_zero] at hbd hsd
        rw [← Module.End.one_eq_id, one_pow, one_apply_eq_self] at hsd
        rw [hbd, hwSmall, hsd, hdw']
    | succ m =>
        have hsmall_z : ∀ s ∈ (smallChainIncl R U V (m + 1) (a₁.val - a₂.val)).support,
            IsSmallSimplex U V s :=
          (mem_range_smallChainIncl_iff R U V (m + 1) _).1 ⟨a₁.val - a₂.val, rfl⟩
        have hsmall_Dz : ∀ s ∈ (homotopySingularIter R X (m + 1) k
            (smallChainIncl R U V (m + 1) (a₁.val - a₂.val))).support,
            IsSmallSimplex U V s :=
          homotopySingularIter_preserves_small R hsmall_z
        obtain ⟨dSmall, hdSmall⟩ :=
          (mem_range_smallChainIncl_iff R U V (m + 2) _).2 hsmall_Dz
        refine ⟨wSmall + dSmall, ?_⟩
        apply smallChainIncl_injective R U V (m + 1)
        have hbd := LinearMap.congr_fun (smallChainIncl_comp_smallBoundary R U V (m + 1))
          (wSmall + dSmall)
        have hsd := LinearMap.congr_fun
          (concreteBoundary_comp_sdSingular_pow R X (m + 1) k) w'
        have hht := LinearMap.congr_fun (homotopySingularIter_identity R X m k)
          (smallChainIncl R U V (m + 1) (a₁.val - a₂.val))
        have hdz0 :
            concreteBoundary R X m (smallChainIncl R U V (m + 1) (a₁.val - a₂.val)) = 0 := by
          have hsub : (K.sc (m + 1)).g (a₁.val - a₂.val) = 0 := by
            rw [map_sub, LinearMap.mem_ker.1 a₁.property, LinearMap.mem_ker.1 a₂.property,
              sub_self]
          have hgK := congrArg (fun m' ↦ m' (a₁.val - a₂.val)) (chainComplex_sc_g_eq K m)
          rw [hsub] at hgK
          have hdiff0 : (K.d (m + 1) m) (a₁.val - a₂.val) = 0 := by
            have hinv :
                (eqToHom (by simp) : K.X ((ComplexShape.down ℕ).next (m + 1)) ⟶ K.X m)
                ((K.d (m + 1) m ≫ eqToHom (by simp)) (a₁.val - a₂.val)) = 0 := by
              rw [← hgK, map_zero]
            have hcomp :
                (K.d (m + 1) m ≫
                  (eqToHom (by simp only [ChainComplex.next_nat_succ]) :
                    K.X m ⟶ K.X ((ComplexShape.down ℕ).next (m + 1))) ≫
                  (eqToHom (by simp) : K.X ((ComplexShape.down ℕ).next (m + 1)) ⟶ K.X m))
                    (a₁.val - a₂.val) = 0 := hinv
            simpa only [HomologicalComplex.shortComplexFunctor_obj_X₂,
                HomologicalComplex.shortComplexFunctor_obj_X₃,
                HomologicalComplex.shortComplexFunctor_obj_g, ChainComplex.next_nat_succ,
                Nat.add_left_cancel_iff, map_sub, eqToHom_trans, eqToHom_refl,
                Category.comp_id] using hcomp
          rw [smallSingularChainComplex_d_succ] at hdiff0
          have hcb := LinearMap.congr_fun (smallChainIncl_comp_smallBoundary R U V m)
            (a₁.val - a₂.val)
          simp only [LinearMap.comp_apply] at hcb
          rw [← hcb]
          change smallChainIncl R U V m (smallBoundary R U V m (a₁.val - a₂.val)) = 0
          rw [show smallBoundary R U V m (a₁.val - a₂.val) = 0 from hdiff0, map_zero]
        simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.sub_apply,
          LinearMap.id_apply] at hbd hsd hht
        rw [hdz0, map_zero, add_zero] at hht
        rw [hbd, map_add, map_add, hwSmall, hdSmall, hsd, hdw', hht]
        abel
  rcases hz_mem with ⟨uSmall, huSmall⟩
  rw [Submodule.Quotient.eq]
  let u' : (K.sc n).X₁ :=
    (eqToHom (by simp) : K.X (n + 1) ⟶ K.X ((ComplexShape.down ℕ).prev n)) uSmall
  refine ⟨u', ?_⟩
  apply Subtype.ext
  have hcomp :
      ((eqToHom (by simp) : K.X (n + 1) ⟶ K.X ((ComplexShape.down ℕ).prev n)) ≫
        (K.sc n).f) = K.d (n + 1) n := by
    rw [chainComplex_sc_f_eq K n, ← Category.assoc, eqToHom_trans, eqToHom_refl,
      Category.id_comp]
  have hfK := congrArg (fun m ↦ m uSmall) hcomp
  rw [smallSingularChainComplex_d_succ] at hfK
  exact hfK.trans huSmall

private theorem smallChainInclusion_fMod_surjective (R : Type) [CommRing R] {X : Type u}
    [TopologicalSpace X] {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ)
    (n : ℕ) :
    Function.Surjective
      (((smallSingularChainComplex R U V).sc n).moduleCatHomologyIso.inv ≫
        HomologicalComplex.homologyMap (smallChainInclusion R U V) n ≫
        ((concreteSingularChainComplex R X).sc n).moduleCatHomologyIso.hom) := by
  let K := smallSingularChainComplex R U V
  let L := concreteSingularChainComplex R X
  intro y
  refine Submodule.Quotient.induction_on _ y fun b ↦ ?_
  let bVal : ConcreteChain R X n := b.val
  obtain ⟨k, hk⟩ := exists_sdSingular_pow_small R hU hV hUV bVal
  obtain ⟨zSmall, hzSmall⟩ := (mem_range_smallChainIncl_iff R U V n _).2 hk
  have hz_ker : zSmall ∈ LinearMap.ker (K.sc n).g.hom := by
    rw [LinearMap.mem_ker]
    cases n with
    | zero =>
        have hshape : (K.sc 0).g = 0 := K.shape 0 _ (by simp)
        rw [hshape]; rfl
    | succ m =>
        have hb0 : concreteBoundary R X m bVal = 0 := by
          have hgL := congrArg (fun m' ↦ m' b.val) (chainComplex_sc_g_eq L m)
          rw [LinearMap.mem_ker.1 b.property] at hgL
          have hinv :
              (eqToHom (by simp) : L.X ((ComplexShape.down ℕ).next (m + 1)) ⟶ L.X m)
              ((L.d (m + 1) m ≫ eqToHom (by simp)) b.val) = 0 := by
            rw [← hgL, map_zero]
          have hcomp :
              (L.d (m + 1) m ≫
                (eqToHom (by simp) : L.X m ⟶ L.X ((ComplexShape.down ℕ).next (m + 1))) ≫
                (eqToHom (by simp) : L.X ((ComplexShape.down ℕ).next (m + 1)) ⟶ L.X m))
                  b.val = 0 := hinv
          have h1 : (L.d (m + 1) m) bVal = 0 := by simpa only [eqToHom_trans, eqToHom_refl,
              Category.comp_id, HomologicalComplex.shortComplexFunctor_obj_X₂,
              HomologicalComplex.shortComplexFunctor_obj_X₃,
              HomologicalComplex.shortComplexFunctor_obj_g, ChainComplex.next_nat_succ,
              Nat.add_left_cancel_iff] using hcomp
          rw [concreteSingularChainComplex_d_succ] at h1
          exact h1
        have hsm0 : smallBoundary R U V m zSmall = 0 := by
          apply smallChainIncl_injective R U V m
          have hcb := LinearMap.congr_fun (smallChainIncl_comp_smallBoundary R U V m) zSmall
          have hsd := LinearMap.congr_fun (concreteBoundary_comp_sdSingular_pow R X m k) bVal
          simp only [LinearMap.comp_apply] at hcb hsd
          rw [hcb, hzSmall, hsd, hb0, map_zero, map_zero]
        have hgK := congrArg (fun m' ↦ m' zSmall) (chainComplex_sc_g_eq K m)
        rw [smallSingularChainComplex_d_succ] at hgK
        change (K.sc (m + 1)).g zSmall = 0
        rw [hgK]
        change (eqToHom (by simp) : K.X m ⟶ _) (smallBoundary R U V m zSmall) = 0
        rw [hsm0, map_zero]
  refine ⟨Submodule.Quotient.mk ⟨zSmall, hz_ker⟩, ?_⟩
  rw [smallChainInclusion_fMod_compat, Submodule.Quotient.eq]
  cases n with
  | zero =>
      refine ⟨0, ?_⟩
      apply Subtype.ext
      simp only [map_zero, ZeroMemClass.coe_zero, AddSubgroupClass.coe_sub]
      have hsd : ((sdSingular R X 0) ^ k) bVal = bVal := by
        rw [sdSingular_zero, ← Module.End.one_eq_id, one_pow, one_apply_eq_self]
      change 0 = smallChainIncl R U V 0 zSmall - bVal
      rw [hzSmall, hsd, sub_self]
  | succ m =>
      have hb0 : concreteBoundary R X m bVal = 0 := by
        have hgL := congrArg (fun m' ↦ m' b.val) (chainComplex_sc_g_eq L m)
        rw [LinearMap.mem_ker.1 b.property] at hgL
        have hinv : (eqToHom (by simp) : L.X ((ComplexShape.down ℕ).next (m + 1)) ⟶ L.X m)
            ((L.d (m + 1) m ≫ eqToHom (by simp only [ChainComplex.next_nat_succ])) b.val) = 0 := by
          rw [← hgL, map_zero]
        have hcomp :
            (L.d (m + 1) m ≫
              (eqToHom (by simp) : L.X m ⟶ L.X ((ComplexShape.down ℕ).next (m + 1))) ≫
              (eqToHom (by simp) : L.X ((ComplexShape.down ℕ).next (m + 1)) ⟶ L.X m))
                b.val = 0 := hinv
        have h1 : (L.d (m + 1) m) bVal = 0 := by simpa only [eqToHom_trans, eqToHom_refl,
            Category.comp_id, HomologicalComplex.shortComplexFunctor_obj_X₂,
            HomologicalComplex.shortComplexFunctor_obj_X₃,
            HomologicalComplex.shortComplexFunctor_obj_g, ChainComplex.next_nat_succ,
            Nat.add_left_cancel_iff] using hcomp
        rw [concreteSingularChainComplex_d_succ] at h1
        exact h1
      have hht := LinearMap.congr_fun (homotopySingularIter_identity R X m k) bVal
      simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.sub_apply,
        LinearMap.id_apply] at hht
      rw [hb0, map_zero, add_zero] at hht
      let w : ConcreteChain R X (m + 2) := -(homotopySingularIter R X (m + 1) k bVal)
      let w' : (L.sc (m + 1)).X₁ :=
        (eqToHom (congrArg L.X (by simp only [ChainComplex.prev, Nat.reduceEqDiff]))) w
      refine ⟨w', ?_⟩
      apply Subtype.ext
      have hcomp :
          (eqToHom (congrArg L.X (by simp only [ChainComplex.prev, Nat.reduceEqDiff])) ≫
            (L.sc (m + 1)).f) = L.d (m + 2) (m + 1) := by
        rw [chainComplex_sc_f_eq L (m + 1), ← Category.assoc, eqToHom_trans, eqToHom_refl,
          Category.id_comp]
      have hfL := congrArg (fun m' ↦ m' w) hcomp
      rw [concreteSingularChainComplex_d_succ] at hfL
      change (L.sc (m + 1)).f w' = smallChainIncl R U V (m + 1) zSmall - bVal
      rw [show (L.sc (m + 1)).f w' = concreteBoundary R X (m + 1) w from hfL]
      change concreteBoundary R X (m + 1) (-(homotopySingularIter R X (m + 1) k bVal)) =
        smallChainIncl R U V (m + 1) zSmall - bVal
      rw [map_neg, hht, hzSmall, neg_sub]

/-- Small-chains theorem: for any open cover `U ∪ V = Set.univ` of `X`, the inclusion of
`{U, V}`-small singular chains induces an isomorphism on singular homology in every degree `n`. -/
theorem isIso_smallChainInclusion_homology (R : Type) [CommRing R] {X : Type u}
    [TopologicalSpace X] {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ)
    (n : ℕ) :
    IsIso (HomologicalComplex.homologyMap (smallChainInclusion R U V) n) := by
  let K := smallSingularChainComplex R U V
  let L := concreteSingularChainComplex R X
  let ι : K ⟶ L := smallChainInclusion R U V
  have hbij : Function.Bijective (HomologicalComplex.homologyMap ι n).hom := by
    let eK := (K.sc n).moduleCatHomologyIso
    let eL := (L.sc n).moduleCatHomologyIso
    let fMod : (K.sc n).moduleCatLeftHomologyData.H ⟶ (L.sc n).moduleCatLeftHomologyData.H :=
      eK.inv ≫ HomologicalComplex.homologyMap ι n ≫ eL.hom
    have hfMod_bij : Function.Bijective fMod :=
      ⟨smallChainInclusion_fMod_injective R hU hV hUV n,
        smallChainInclusion_fMod_surjective R hU hV hUV n⟩
    have hEq : HomologicalComplex.homologyMap ι n = eK.hom ≫ fMod ≫ eL.inv := by
      dsimp only [fMod]; simp only [ShortComplex.moduleCatLeftHomologyData_H,
          HomologicalComplex.shortComplexFunctor_obj_X₂,
          HomologicalComplex.shortComplexFunctor_obj_X₃,
          HomologicalComplex.shortComplexFunctor_obj_g,
          HomologicalComplex.shortComplexFunctor_obj_X₁, Category.assoc, Iso.hom_inv_id,
          Category.comp_id, Iso.hom_inv_id_assoc]
    rw [hEq]
    have heK : Function.Bijective eK.hom.hom := eK.toLinearEquiv.bijective
    have heL : Function.Bijective eL.inv.hom := eL.symm.toLinearEquiv.bijective
    exact heL.comp (hfMod_bij.comp heK)
  let eqv := LinearEquiv.ofBijective (HomologicalComplex.homologyMap ι n).hom hbij
  refine ⟨⟨ModuleCat.ofHom eqv.symm.toLinearMap, ?_, ?_⟩⟩
  · apply ModuleCat.hom_ext
    ext x
    exact eqv.symm_apply_apply x
  · apply ModuleCat.hom_ext
    ext x
    exact eqv.apply_symm_apply x

end BarycentricSubdivision

end TopologyByExample
