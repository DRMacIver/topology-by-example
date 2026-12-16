/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Core.Part01
public import HSFormal.Core.Part02
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Algebra.Category.ModuleCat.Projective
public import Mathlib.Algebra.Category.ModuleCat.ProjectiveDimension
public import Mathlib.Algebra.Category.Ring.Basic
public import Mathlib.Algebra.Homology.Linear
public import Mathlib.Algebra.Order.Group.Abs
public import Mathlib.Algebra.Polynomial.Laurent
public import Mathlib.Algebra.Polynomial.Module.TensorProduct
public import Mathlib.CategoryTheory.Limits.Constructions.FiniteProductsOfBinaryProducts
public import Mathlib.CategoryTheory.Limits.Preserves.Shapes.Biproducts
public import Mathlib.CategoryTheory.ObjectProperty.ContainsZero
public import Mathlib.CategoryTheory.ObjectProperty.Retract
public import Mathlib.Data.Int.Interval
public import Mathlib.LinearAlgebra.DFinsupp
public import Mathlib.LinearAlgebra.Matrix.Dual
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Finiteness.Prod
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.LocalProperties.ProjectiveDimension
public import Mathlib.RingTheory.Localization.Submodule
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.RingTheory.SimpleModule.Basic

/-!
# `HSFormal.LTheory.Part01`

Consolidated from 13 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.LTheory.Model.NegK.High.RegPd
section _Consolidated_001

@[expose] public section

/-!
# Theorem R, part 1: projective dimension bounds (NegKHigh module N9, `RegPd`)

`blueprint/negK-high.md` §4, steps (R1) and (R2).

We work with unbundled modules in the universe of the ring and write `PdLE R M d` for mathlib's
`HasProjectiveDimensionLE (ModuleCat.of R M) d`, and `GlobalDimLE R d` for "every module has
`pd ≤ d`".

* Short exact sequence calculus (`pdLE_ker`, `pdLE_of_ker`), invariance under linear
  equivalences and ring isomorphisms (`GlobalDimLE.of_ringEquiv`).
* **(R2) Maschke averaging** over a commutative `k` with `|G|` invertible:
  `projective_monoidAlgebra` (`k`-projective `k[G]`-modules are `k[G]`-projective, by averaging
  a `k`-linear section with mathlib's `equivariantProjection`), `pdLE_monoidAlgebra`
  (`pd_{k[G]} M ≤ pd_k M`) and `GlobalDimLE.monoidAlgebra`.
* Flat base change does not increase `pd` (`pdLE_baseChange`).
* **(R1) The polynomial step** `pdLE_polynomial`: `pd_{A[X]} N ≤ pd_A N + 1`, from the canonical
  sequence `0 → N[X] → N[X] → N → 0` (`canD`, `canE`, `canD_injective`, `range_canD`) with
  `N[X] = PolynomialModule A N ≅ A[X] ⊗[A] N`. Hence `GlobalDimLE.polynomial`.
* Localization (`GlobalDimLE.localization`, via mathlib's
  `localizedModule_hasProjectiveDimensionLE`) and Laurent extensions (`GlobalDimLE.laurent`).
* `lpComm n A`: the `n`-fold Laurent extension with the newest variable innermost (the recursion
  of `Lpow`), and the conclusion of (R1)+(R2):
  `globalDimLE_lpComm_polynomial_monoidAlgebra : GlobalDimLE (C[G]) (n + 1)` for
  `C = lpComm n (K[X])`, `K` a field with `|G| ≠ 0` in `K`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open CategoryTheory

namespace HSFormal.LTheory.Reg

universe u

section Pd

variable (R : Type u) [Ring R]

/-- `pd_R M ≤ d` for an unbundled module `M` in the universe of `R`. -/
abbrev PdLE (M : Type u) [AddCommGroup M] [Module R M] (d : ℕ) : Prop :=
  HasProjectiveDimensionLE (ModuleCat.of R M) d

/-- Global dimension `≤ d`: every module (in the universe of `R`) has `pd ≤ d`. -/
def GlobalDimLE (d : ℕ) : Prop :=
  ∀ (M : Type u) [AddCommGroup M] [Module R M], PdLE R M d

variable {R}
variable {M N P : Type u} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
  [AddCommGroup P] [Module R P]

lemma pdLE_zero_iff : PdLE R M 0 ↔ Module.Projective R M := by
  rw [IsProjective.iff_projective, projective_iff_hasProjectiveDimensionLT_one]

lemma pdLE_zero_of_projective [Module.Projective R M] : PdLE R M 0 := pdLE_zero_iff.2 ‹_›

lemma PdLE.projective (h : PdLE R M 0) : Module.Projective R M := pdLE_zero_iff.1 h

lemma PdLE.mono {d d' : ℕ} (h : PdLE R M d) (hd : d ≤ d') : PdLE R M d' :=
  hasProjectiveDimensionLT_of_ge _ (d + 1) (d' + 1) (by omega)

lemma pdLE_of_projective [Module.Projective R M] (d : ℕ) : PdLE R M d :=
  (pdLE_zero_of_projective (M := M)).mono (Nat.zero_le d)

lemma PdLE.of_equiv {d : ℕ} (e : M ≃ₗ[R] N) (h : PdLE R M d) : PdLE R N d :=
  ModuleCat.hasProjectiveDimensionLE_of_linearEquiv (M := ModuleCat.of R M) (N := ModuleCat.of R N) e d

/-- Kernel of a surjection with middle term of `pd ≤ d`: `pd ker ≤ d` when `pd M ≤ d + 1`. -/
lemma pdLE_ker {d : ℕ} (f : P →ₗ[R] M) (hf : Function.Surjective f) (hP : PdLE R P d)
    (hM : PdLE R M (d + 1)) : PdLE R (LinearMap.ker f) d :=
  (LinearMap.shortExact_shortComplexKer hf).hasProjectiveDimensionLT_X₁ (d + 1) hP hM

/-- `pd M ≤ d + 1` from a surjection `P ↠ M` with `pd P ≤ d + 1` and `pd ker ≤ d`. -/
lemma pdLE_of_ker {d : ℕ} (f : P →ₗ[R] M) (hf : Function.Surjective f)
    (hK : PdLE R (LinearMap.ker f) d) (hP : PdLE R P (d + 1)) : PdLE R M (d + 1) :=
  (LinearMap.shortExact_shortComplexKer hf).hasProjectiveDimensionLT_X₃ (d + 1) hK hP

end Pd


section Transfer

variable {R R' : Type u} [Ring R] [Ring R']

attribute [local instance] RingHomInvPair.of_ringEquiv in
/-- Global dimension is invariant under ring isomorphisms. -/
lemma GlobalDimLE.of_ringEquiv {d : ℕ} (e : R ≃+* R') (h : GlobalDimLE R d) :
    GlobalDimLE R' d := by
  intro N _ _
  let : Module R N := Module.compHom N e.toRingHom
  let e' : (ModuleCat.of R N) ≃ₛₗ[RingHomClass.toRingHom e] (ModuleCat.of R' N) :=
    { toFun := fun x ↦ x
      invFun := fun x ↦ x
      map_add' := fun _ _ ↦ rfl
      map_smul' := fun _ _ ↦ rfl
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  have := h N
  exact ModuleCat.hasProjectiveDimensionLE_of_semiLinearEquiv.{u, u} e e' d

/-- Division rings have global dimension `0`. -/
lemma globalDimLE_zero_of_divisionRing (K : Type u) [DivisionRing K] : GlobalDimLE K 0 :=
  fun _ _ _ ↦ pdLE_zero_of_projective

end Transfer


section Maschke

open MonoidAlgebra

variable {k : Type u} [CommRing k] {G : Type u} [Group G] [Fintype G]

/-- **Maschke averaging** (projective form): a `k[G]`-module which is `k`-projective is
`k[G]`-projective, when `|G|` is invertible in `k`. -/
lemma projective_monoidAlgebra (hG : IsUnit (Nat.card G : k))
    (M : Type u) [AddCommGroup M] [Module k M] [Module (MonoidAlgebra k G) M]
    [IsScalarTower k (MonoidAlgebra k G) M] [Module.Projective k M] :
    Module.Projective (MonoidAlgebra k G) M := by
  let s : (M →₀ MonoidAlgebra k G) →ₗ[MonoidAlgebra k G] M := Finsupp.linearCombination _ id
  have hs : Function.Surjective s := Finsupp.linearCombination_surjective _ Function.surjective_id
  obtain ⟨σ, hσ⟩ := Module.projective_lifting_property (s.restrictScalars k) LinearMap.id hs
  refine Module.Projective.of_split (σ.equivariantProjection G) s ?_
  ext m
  have hc : ∀ g : G, s (σ.conjugate g m) = m := by
    intro g
    rw [LinearMap.conjugate_apply, LinearMap.map_smul]
    have := congrArg (fun f ↦ f (MonoidAlgebra.single g (1 : k) • m)) hσ
    simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.coe_restrictScalars,
      LinearMap.id_apply] at this
    rw [this, ← mul_smul, single_mul_single, mul_one, inv_mul_cancel, ← one_def, one_smul]
  rw [LinearMap.coe_comp, Function.comp_apply, LinearMap.equivariantProjection_apply,
    LinearMap.map_smul_of_tower, map_sum]
  simp only [hc, Finset.sum_const, Finset.card_univ, LinearMap.id_apply]
  rw [← Nat.cast_smul_eq_nsmul k, smul_smul, Fintype.card_eq_nat_card,
    Ring.inverse_mul_cancel _ hG, one_smul]


/-- The kernel of a `k[G]`-linear map, seen `k`-linearly. -/
def kerRestrictScalarsEquiv {M N : Type u} [AddCommGroup M] [Module k M]
    [Module (MonoidAlgebra k G) M] [IsScalarTower k (MonoidAlgebra k G) M] [AddCommGroup N]
    [Module k N] [Module (MonoidAlgebra k G) N] [IsScalarTower k (MonoidAlgebra k G) N]
    (f : M →ₗ[MonoidAlgebra k G] N) :
    LinearMap.ker (f.restrictScalars k) ≃ₗ[k] LinearMap.ker f where
  toFun x := ⟨x.1, x.2⟩
  invFun x := ⟨x.1, x.2⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv _ := rfl
  right_inv _ := rfl

/-- **Maschke averaging** (dimension form): `pd_{k[G]} M ≤ pd_k M`. -/
lemma pdLE_monoidAlgebra (hG : IsUnit (Nat.card G : k)) (d : ℕ) :
    ∀ (M : Type u) [AddCommGroup M] [Module k M] [Module (MonoidAlgebra k G) M]
      [IsScalarTower k (MonoidAlgebra k G) M], PdLE k M d → PdLE (MonoidAlgebra k G) M d := by
  induction d with
  | zero =>
    intro M _ _ _ _ hM
    have := hM.projective
    exact pdLE_zero_iff.2 (projective_monoidAlgebra hG M)
  | succ d ih =>
    intro M _ _ _ _ hM
    let s : (M →₀ MonoidAlgebra k G) →ₗ[MonoidAlgebra k G] M := Finsupp.linearCombination _ id
    have hs : Function.Surjective s :=
      Finsupp.linearCombination_surjective _ Function.surjective_id
    have hK : PdLE k (LinearMap.ker (s.restrictScalars k)) d :=
      pdLE_ker (s.restrictScalars k) hs (pdLE_of_projective _) hM
    exact pdLE_of_ker s hs (ih _ (hK.of_equiv (kerRestrictScalarsEquiv s)))
      (pdLE_of_projective _)

/-- **Maschke averaging** (global form): `gldim k[G] ≤ gldim k`. -/
lemma GlobalDimLE.monoidAlgebra (hG : IsUnit (Nat.card G : k)) {d : ℕ} (h : GlobalDimLE k d) :
    GlobalDimLE (MonoidAlgebra k G) d := by
  intro M _ _
  let : Module k M := Module.compHom M (algebraMap k (MonoidAlgebra k G))
  have : IsScalarTower k (MonoidAlgebra k G) M :=
    ⟨fun r s m ↦ by
      change (r • s) • m = algebraMap k (MonoidAlgebra k G) r • (s • m)
      rw [Algebra.smul_def, mul_smul]⟩
  exact pdLE_monoidAlgebra hG d M (h M)

end Maschke


section BaseChange

open TensorProduct

variable {A : Type u} [CommRing A] (B : Type u) [CommRing B] [Algebra A B] [Module.Flat A B]

/-- The inductive step of `pdLE_baseChange`, for a projective cover `f : P ↠ M`. -/
lemma pdLE_baseChange_of_ker {d : ℕ} {M P : Type u} [AddCommGroup M] [Module A M] [AddCommGroup P]
    [Module A P] [Module.Projective A P] (f : P →ₗ[A] M) (hf : Function.Surjective f)
    (hK : PdLE B (B ⊗[A] LinearMap.ker f) d) : PdLE B (B ⊗[A] M) (d + 1) := by
  let g : B ⊗[A] P →ₗ[B] B ⊗[A] M := f.baseChange B
  have hg : Function.Surjective g := LinearMap.lTensor_surjective B hf
  let i : B ⊗[A] LinearMap.ker f →ₗ[B] B ⊗[A] P := (LinearMap.ker f).subtype.baseChange B
  have hi : Function.Injective i :=
    Module.Flat.lTensor_preserves_injective_linearMap _ (LinearMap.ker f).injective_subtype
  have hex : Function.Exact i g := lTensor_exact B (LinearMap.exact_subtype_ker_map f) hf
  let e : B ⊗[A] LinearMap.ker f ≃ₗ[B] LinearMap.ker g :=
    (LinearEquiv.ofInjective i hi).trans (LinearEquiv.ofEq _ _ hex.linearMap_ker_eq.symm)
  exact pdLE_of_ker g hg (hK.of_equiv e) (pdLE_of_projective _)

/-- Flat base change does not increase projective dimension. -/
lemma pdLE_baseChange (d : ℕ) :
    ∀ (M : Type u) [AddCommGroup M] [Module A M], PdLE A M d → PdLE B (B ⊗[A] M) d := by
  induction d with
  | zero =>
    intro M _ _ hM
    have := hM.projective
    exact pdLE_zero_of_projective
  | succ d ih =>
    intro M _ _ hM
    let f : (M →₀ A) →ₗ[A] M := Finsupp.linearCombination A id
    have hf : Function.Surjective f :=
      Finsupp.linearCombination_surjective _ Function.surjective_id
    exact pdLE_baseChange_of_ker B f hf (ih _ (pdLE_ker f hf (pdLE_of_projective _) hM))

end BaseChange


section Polynomial

open Polynomial TensorProduct PolynomialModule

variable (A : Type u) [CommRing A] (N : Type u) [AddCommGroup N]

omit [CommRing A] in
lemma PolynomialModule.coeff_sub' [CommRing A] [Module A N] (x y : PolynomialModule A N) :
    (x - y).coeff = x.coeff - y.coeff := rfl

lemma X_pow_smul_single [Module A N] (k : ℕ) (n : N) :
    (X : A[X]) ^ k • single A 0 n = single A k n := by
  rw [← Polynomial.monomial_one_right_eq_X_pow, monomial_smul_single, add_zero, one_smul]

lemma X_smul_single [Module A N] (k : ℕ) (n : N) :
    (X : A[X]) • single A k n = single A (k + 1) n := by
  rw [← pow_one (X : A[X]), ← Polynomial.monomial_one_right_eq_X_pow, monomial_smul_single,
    one_smul, add_comm]

lemma coeff_X_smul_succ [Module A N] (x : PolynomialModule A N) (j : ℕ) :
    ((X : A[X]) • x).coeff (j + 1) = x.coeff j := by
  rw [← pow_one (X : A[X]), ← Polynomial.monomial_one_right_eq_X_pow, monomial_smul_apply]
  simp

variable [Module A[X] N] [Module A N] [IsScalarTower A A[X] N]

/-- The coefficientwise action of `X`, `(n_k) ↦ (X • n_k)`, on `N[X] = PolynomialModule A N`. -/
noncomputable def coeffX : PolynomialModule A N →ₗ[A[X]] PolynomialModule A N where
  toFun := PolynomialModule.map A ((LinearMap.lsmul A[X] N X).restrictScalars A)
  map_add' := map_add _
  map_smul' p q := by
    rw [PolynomialModule.map_smul, Algebra.algebraMap_self, Polynomial.map_id]
    rfl

lemma coeffX_single (k : ℕ) (n : N) :
    coeffX A N (single A k n) = single A k ((X : A[X]) • n) := by
  simp [coeffX]

lemma coeff_coeffX (x : PolynomialModule A N) (j : ℕ) :
    (coeffX A N x).coeff j = (X : A[X]) • x.coeff j :=
  rfl

/-- The first map `(n_k) ↦ (n_{k-1} - X • n_k)` of the canonical sequence
`0 → N[X] → N[X] → N → 0`. -/
noncomputable def canD : PolynomialModule A N →ₗ[A[X]] PolynomialModule A N :=
  (X : A[X]) • LinearMap.id - coeffX A N

/-- The second map `(n_k) ↦ ∑ X^k • n_k` of the canonical sequence. -/
noncomputable def canE : PolynomialModule A N →ₗ[A[X]] N :=
  (LinearMap.liftBaseChange A[X] (LinearMap.id : N →ₗ[A] N)) ∘ₗ
    (polynomialTensorProductLEquivPolynomialModule A N).symm.toLinearMap

lemma canE_single (k : ℕ) (n : N) : canE A N (single A k n) = (X : A[X]) ^ k • n := by
  have h : (polynomialTensorProductLEquivPolynomialModule A N).symm (single A k n) =
      ((X : A[X]) ^ k) ⊗ₜ[A] n := by
    rw [LinearEquiv.symm_apply_eq]
    symm
    change LinearMap.liftBaseChange A[X] (lsingle A 0 (M := N)) (((X : A[X]) ^ k) ⊗ₜ[A] n) = _
    rw [LinearMap.liftBaseChange_tmul]
    exact X_pow_smul_single A N k n
  simp [canE, h]

lemma canD_single (k : ℕ) (n : N) :
    canD A N (single A k n) = single A (k + 1) n - single A k ((X : A[X]) • n) := by
  simp only [canD, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply, coeffX_single,
    X_smul_single]

lemma canD_coeff_succ (x : PolynomialModule A N) (j : ℕ) :
    (canD A N x).coeff (j + 1) = x.coeff j - (X : A[X]) • x.coeff (j + 1) := by
  simp only [canD, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply]
  rw [PolynomialModule.coeff_sub', Finsupp.sub_apply, coeff_X_smul_succ, coeff_coeffX]

lemma canE_canD (x : PolynomialModule A N) : canE A N (canD A N x) = 0 := by
  induction x using PolynomialModule.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | single k n =>
    rw [canD_single, map_sub, canE_single, canE_single, pow_succ, mul_smul, sub_self]

lemma sub_single_canE_mem (x : PolynomialModule A N) :
    x - single A 0 (canE A N x) ∈ LinearMap.range (canD A N) := by
  induction x using PolynomialModule.induction_linear with
  | zero => simp
  | add x y hx hy =>
    rw [map_add, single_add, add_sub_add_comm]
    exact Submodule.add_mem _ hx hy
  | single k n =>
    induction k generalizing n with
    | zero => simp [canE_single]
    | succ k ih =>
      have h := Submodule.add_mem _ (LinearMap.mem_range_self (canD A N) (single A k n))
        (ih ((X : A[X]) • n))
      rw [canD_single, canE_single, ← mul_smul, ← pow_succ] at h
      rw [canE_single]
      convert h using 1
      abel

lemma canD_injective : Function.Injective (canD A N) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro x hx
  have hrec : ∀ j, x.coeff j = (X : A[X]) • x.coeff (j + 1) := fun j ↦ by
    have := canD_coeff_succ A N x j
    rw [hx, PolynomialModule.coeff_zero, Finsupp.zero_apply] at this
    exact sub_eq_zero.mp this.symm
  have hpow : ∀ m j, x.coeff j = (X : A[X]) ^ m • x.coeff (j + m) := by
    intro m
    induction m with
    | zero => intro j; simp
    | succ m ih =>
      intro j
      rw [ih j, hrec (j + m), ← mul_smul, ← pow_succ, add_assoc]
  rw [← coeff_eq_zero]
  ext j
  rw [hpow (x.coeff.support.sup id + 1) j, Finsupp.zero_apply]
  have : x.coeff (j + (x.coeff.support.sup id + 1)) = 0 := by
    rw [← Finsupp.notMem_support_iff]
    intro hmem
    have := Finset.le_sup (f := id) hmem
    simp only [id] at this
    omega
  rw [this, smul_zero]

lemma range_canD : LinearMap.range (canD A N) = LinearMap.ker (canE A N) := by
  refine le_antisymm ?_ fun x hx ↦ ?_
  · rintro _ ⟨x, rfl⟩
    exact canE_canD A N x
  · have := sub_single_canE_mem A N x
    rwa [LinearMap.mem_ker.mp hx, single_zero, sub_zero] at this

lemma canE_surjective : Function.Surjective (canE A N) := fun n ↦
  ⟨single A 0 n, by rw [canE_single, pow_zero, one_smul]⟩

/-- **The polynomial step**: `pd_{A[X]} N ≤ pd_A N + 1`, by the canonical sequence
`0 → N[X] → N[X] → N → 0` and flat base change `pd_{A[X]} N[X] ≤ pd_A N`. -/
lemma pdLE_polynomial {d : ℕ} (hN : PdLE A N d) : PdLE A[X] N (d + 1) := by
  have h₂ : PdLE A[X] (PolynomialModule A N) d :=
    (pdLE_baseChange A[X] d N hN).of_equiv (polynomialTensorProductLEquivPolynomialModule A N)
  let e : PolynomialModule A N ≃ₗ[A[X]] LinearMap.ker (canE A N) :=
    (LinearEquiv.ofInjective (canD A N) (canD_injective A N)).trans
      (LinearEquiv.ofEq _ _ (range_canD A N))
  exact pdLE_of_ker (canE A N) (canE_surjective A N) (h₂.of_equiv e) (h₂.mono (Nat.le_succ d))

variable {A} in
omit N in
/-- `gldim A[X] ≤ gldim A + 1`. -/
lemma GlobalDimLE.polynomial {d : ℕ} (h : GlobalDimLE A d) : GlobalDimLE A[X] (d + 1) := by
  intro N _ _
  let : Module A N := Module.compHom N (algebraMap A A[X])
  have : IsScalarTower A A[X] N :=
    ⟨fun r s m ↦ by
      change (r • s) • m = algebraMap A A[X] r • (s • m)
      rw [Algebra.smul_def, mul_smul]⟩
  exact pdLE_polynomial A N (h N)

end Polynomial


section Localization

variable {A : Type u} [CommRing A]

/-- Localization does not increase global dimension. -/
lemma GlobalDimLE.localization {d : ℕ} (h : GlobalDimLE A d) (S : Submonoid A) :
    GlobalDimLE (Localization S) d := by
  intro N _ _
  let : Module A N := Module.compHom N (algebraMap A (Localization S))
  have : IsScalarTower A (Localization S) N :=
    ⟨fun r s m ↦ by
      change (r • s) • m = algebraMap A (Localization S) r • (s • m)
      rw [Algebra.smul_def, mul_smul]⟩
  have := h N
  have h1 := ModuleCat.localizedModule_hasProjectiveDimensionLE d S (ModuleCat.of A N)
  have hl : IsLocalizedModule S (LinearMap.id : N →ₗ[A] N) :=
    isLocalizedModule_id S N (Localization S)
  have := ModuleCat.localizedModule_isLocalizedModule (ModuleCat.of A N) S
  let e : N ≃ₗ[Localization S] ((ModuleCat.of A N).localizedModule S) :=
    LinearEquiv.extendScalarsOfIsLocalization S (Localization S)
      (IsLocalizedModule.linearEquiv S LinearMap.id
        ((ModuleCat.of A N).localizedModuleMkLinearMap S))
  exact PdLE.of_equiv e.symm h1

/-- `gldim A[T;T⁻¹] ≤ gldim A + 1`. -/
lemma GlobalDimLE.laurent {d : ℕ} (h : GlobalDimLE A d) :
    GlobalDimLE (LaurentPolynomial A) (d + 1) :=
  (h.polynomial.localization (Submonoid.powers (Polynomial.X : Polynomial A))).of_ringEquiv
    (IsLocalization.algEquiv (Submonoid.powers (Polynomial.X : Polynomial A))
      (Localization.Away (Polynomial.X : Polynomial A)) (LaurentPolynomial A)).toRingEquiv

end Localization


section Iterate

/-- The `n`-fold Laurent extension of a commutative ring, with the **newest variable
innermost**: `lpComm 0 A = A`, `lpComm (n + 1) A = lpComm n (A[T;T⁻¹])` (the recursion of
`Lpow`). -/
noncomputable def lpComm : ℕ → CommRingCat.{u} → CommRingCat.{u}
  | 0, A => A
  | n + 1, A => lpComm n (CommRingCat.of (LaurentPolynomial A))

lemma lpComm_zero (A : CommRingCat.{u}) : lpComm 0 A = A := rfl

lemma lpComm_succ (n : ℕ) (A : CommRingCat.{u}) :
    lpComm (n + 1) A = lpComm n (CommRingCat.of (LaurentPolynomial A)) := rfl

/-- The constants `A →+* lpComm n A`. -/
noncomputable def lpCommC : ∀ (n : ℕ) (A : CommRingCat.{u}), A →+* lpComm n A
  | 0, _ => RingHom.id _
  | n + 1, A => (lpCommC n (CommRingCat.of (LaurentPolynomial A))).comp LaurentPolynomial.C

/-- `gldim (lpComm n A) ≤ gldim A + n`. -/
lemma GlobalDimLE.lpComm : ∀ (n : ℕ) {A : CommRingCat.{u}} {d : ℕ}, GlobalDimLE A d →
    GlobalDimLE (lpComm n A) (d + n)
  | 0, _, _, h => h
  | n + 1, _, d, h => by
    have := GlobalDimLE.lpComm n (A := CommRingCat.of (LaurentPolynomial _)) h.laurent
    rwa [Nat.add_right_comm, add_assoc] at this

/-- **(R1)** `C = lpComm n (K[X])` has global dimension `≤ n + 1`, for a field `K`. -/
lemma globalDimLE_lpComm_polynomial (K : Type u) [Field K] (n : ℕ) :
    GlobalDimLE (lpComm n (CommRingCat.of (Polynomial K))) (n + 1) := by
  have := GlobalDimLE.lpComm n (A := CommRingCat.of (Polynomial K))
    (globalDimLE_zero_of_divisionRing K).polynomial
  rwa [zero_add, add_comm] at this

/-- **(R1) + (R2)** `S = C[G]`, `C = lpComm n (K[X])`, has global dimension `≤ n + 1` when
`|G|` is invertible in the field `K`. -/
lemma globalDimLE_lpComm_polynomial_monoidAlgebra (K : Type u) [Field K] (G : Type u) [Group G]
    [Fintype G] [NeZero (Nat.card G : K)] (n : ℕ) :
    GlobalDimLE (MonoidAlgebra (lpComm n (CommRingCat.of (Polynomial K))) G) (n + 1) := by
  refine (globalDimLE_lpComm_polynomial K n).monoidAlgebra ?_
  have : IsUnit (Nat.card G : K) := (NeZero.ne _).isUnit
  simpa using (this.map (Polynomial.C : K →+* Polynomial K)).map
    (lpCommC n (CommRingCat.of (Polynomial K)))

end Iterate

end HSFormal.LTheory.Reg

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.NegK.High.RegNoeth
section _Consolidated_002

@[expose] public section

/-!
# Theorem R, part 2: noetherianity and finite resolutions (NegKHigh module N10, `RegNoeth`)

`blueprint/negK-high.md` §4, steps (R3) and (R4), and the splitting used by (R7).

* **(R3)** `isNoetherianRing_monoidAlgebra`: `k[G]` is (left) noetherian for `k` noetherian and
  `G` finite (`k[G]` is a finite `k`-module, so left ideals are finitely generated already over
  `k`); `isNoetherianRing_laurent`, `isNoetherianRing_lpComm`.
* **(R4)** `exists_resolution_step`: over a left noetherian ring, a finitely generated module of
  `pd ≤ d + 1` is a quotient of some `S^k` by a finitely generated kernel of `pd ≤ d`.  Iterating
  this gives a finite resolution by finitely generated free modules ending in a projective; the
  iteration itself is done (with localization) in `RegLocal`.
* `exists_prodEquiv_of_surjective`: a surjection onto a projective splits, `F ≃ ker f × M`
  (the splitting step of the Euler characteristic argument (R7)).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open CategoryTheory

namespace HSFormal.LTheory.Reg

universe u

section Noetherian

/-- **(R3)** The group ring of a finite group over a noetherian commutative ring is (left)
noetherian. -/
lemma isNoetherianRing_monoidAlgebra (k : Type u) [CommRing k] [IsNoetherianRing k] (G : Type u)
    [Group G] [Finite G] : IsNoetherianRing (MonoidAlgebra k G) := by
  have : IsNoetherian k (MonoidAlgebra k G) := isNoetherian_of_isNoetherianRing_of_finite k _
  exact isNoetherian_of_tower k this

/-- Laurent extensions of noetherian commutative rings are noetherian. -/
instance isNoetherianRing_laurent (A : Type u) [CommRing A] [IsNoetherianRing A] :
    IsNoetherianRing (LaurentPolynomial A) :=
  IsLocalization.isNoetherianRing (Submonoid.powers (Polynomial.X : Polynomial A)) _
    inferInstance

/-- Iterated Laurent extensions of noetherian commutative rings are noetherian. -/
lemma isNoetherianRing_lpComm : ∀ (n : ℕ) (A : CommRingCat.{u}) [IsNoetherianRing A],
    IsNoetherianRing (lpComm n A)
  | 0, _, _ => ‹_›
  | n + 1, A, _ => isNoetherianRing_lpComm n (CommRingCat.of (LaurentPolynomial A))

/-- **(R3)** for `S = C[G]`, `C = lpComm n (K[X])`. -/
lemma isNoetherianRing_lpComm_polynomial_monoidAlgebra (K : Type u) [Field K] (G : Type u)
    [Group G] [Finite G] (n : ℕ) :
    IsNoetherianRing (MonoidAlgebra (lpComm n (CommRingCat.of (Polynomial K))) G) := by
  have := isNoetherianRing_lpComm n (CommRingCat.of (Polynomial K))
  exact isNoetherianRing_monoidAlgebra _ G

end Noetherian

section Resolution

variable {S : Type u} [Ring S]

/-- **(R4), one step.** Over a left noetherian ring, a finitely generated module of `pd ≤ d + 1`
is a quotient of a finite free module by a finitely generated submodule of `pd ≤ d`. -/
lemma exists_resolution_step [IsNoetherianRing S] (M : Type u) [AddCommGroup M] [Module S M]
    [Module.Finite S M] {d : ℕ} (hM : PdLE S M (d + 1)) :
    ∃ (k : ℕ) (f : (Fin k → S) →ₗ[S] M), Function.Surjective f ∧
      Module.Finite S (LinearMap.ker f) ∧ PdLE S (LinearMap.ker f) d := by
  obtain ⟨k, f, hf⟩ := Module.Finite.exists_fin' S M
  exact ⟨k, f, hf, inferInstance, pdLE_ker f hf (pdLE_of_projective _) hM⟩

variable {F M : Type*} [AddCommGroup F] [Module S F] [AddCommGroup M] [Module S M]

/-- A surjection onto a projective module splits: `F ≃ ker f × M`. -/
lemma exists_prodEquiv_of_surjective [Module.Projective S M] (f : F →ₗ[S] M)
    (hf : Function.Surjective f) : Nonempty ((LinearMap.ker f × M) ≃ₗ[S] F) := by
  obtain ⟨σ, hσ⟩ := Module.projective_lifting_property f LinearMap.id hf
  have hσ' : ∀ m, f (σ m) = m := fun m ↦ congrArg (fun g : M →ₗ[S] M ↦ g m) hσ
  refine ⟨LinearEquiv.ofBijective ((LinearMap.ker f).subtype.coprod σ) ⟨?_, ?_⟩⟩
  · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    rintro ⟨x, m⟩ h
    simp only [LinearMap.coprod_apply, Submodule.coe_subtype] at h
    have hm : m = 0 := by
      have := congrArg f h
      rwa [map_add, LinearMap.mem_ker.mp x.2, hσ', zero_add, map_zero] at this
    subst hm
    rw [map_zero, add_zero] at h
    ext <;> simp [h]
  · intro y
    refine ⟨(⟨y - σ (f y), ?_⟩, f y), ?_⟩
    · rw [LinearMap.mem_ker, map_sub, hσ', sub_self]
    · simp

end Resolution

end HSFormal.LTheory.Reg

end

end _Consolidated_002

-- Source: HSFormal.LTheory.Model.NegK.High.RegLocal
section _Consolidated_003

@[expose] public section

/-!
# Theorem R, part 3: localization at a central element and Theorem R (N11, `RegLocal`)

`blueprint/negK-high.md` §4, steps (R5)–(R7), and Theorem R in module form.

**Deviation from the blueprint (and from the review's fix G3).**  We never build a module
structure over `S′ = C′[G]` on `LocalizedModule`.  Instead we axiomatize the localization of a
(noncommutative) ring at a central element, `IsCentralLoc ι w` for `ι : S →+* S′`, and the
localization of modules as a property of a `ι`-semilinear map, `IsLocMap ι w ℓ` for
`ℓ : M →ₛₗ[ι] M′` (surjective up to powers of `ι w`, kernel = `w`-torsion).  Every localized
module that occurs is concrete: `S′^k` (`isLocMap_piMap`), kernels (`IsLocMap.kerRestrict`:
localization is left exact; `surjective_of_isLocMap`: right exact), products
(`IsLocMap.prod`), and the lattice quotient `S^k/N → P` (`exists_lattice`, (R6)).  Localizations
are unique up to `S′`-linear isomorphism (`locEquiv`).  Projectivity of the localized terms is
never needed separately: it follows from the splitting `F′ ≅ K′ × M′`.

* `stable_of_isLocMap`: the induction (R4)+(R7) (resolution, localize, split from the left).
* **`theoremR_abstract`**: for `S` left noetherian of finite global dimension and `ι : S → S′`
  the localization at a central `w`, every finitely generated projective `S′`-module `P`
  satisfies `P ⊕ Q₁[w⁻¹] ≅ Q₀[w⁻¹]` with `Q₀, Q₁` finitely generated projective over `S`
  (bundled with their localizations as `LocProj ι w`).
* `lpRing n R` (iterated Laurent extension, newest variable innermost), `faceMap n R :
  lpRing n (R[X]) →+* lpRing (n + 1) R` and `isCentralLoc_faceMap`: the face map is the
  localization at the central innermost variable (`isCentralLoc_toLaurent`,
  `IsCentralLoc.laurent`: Laurent extensions preserve central localizations).

The concrete instance (noetherianity and global dimension of `lpRing n (K[G][X])` through the
ring isomorphism with `C[G]`) and the matrix form are in `RegMatrix`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open CategoryTheory

namespace HSFormal.LTheory.Reg

universe u

section CentralLoc

variable {S S' : Type u} [Ring S] [Ring S']

/-- `ι : S → S'` is the localization of the (noncommutative) ring `S` at the powers of a
central element `w`: `ι w` is a unit, every element of `S'` is `ι(w)⁻ⁿ ι(s)`, and
`ι s = 0` iff `wⁿ s = 0` for some `n`. -/
structure IsCentralLoc (ι : S →+* S') (w : S) : Prop where
  comm : ∀ s, w * s = s * w
  isUnit : IsUnit (ι w)
  surj : ∀ s' : S', ∃ (s : S) (n : ℕ), ι w ^ n * s' = ι s
  ker : ∀ s, ι s = 0 → ∃ n : ℕ, w ^ n * s = 0

variable {ι : S →+* S'} {w : S}

namespace IsCentralLoc

variable (hι : IsCentralLoc ι w)
include hι

lemma comm' (s' : S') : ι w * s' = s' * ι w := by
  obtain ⟨s, n, hs⟩ := hι.surj s'
  have h1 : ι w * ι s = ι s * ι w := by rw [← map_mul, ← map_mul, hι.comm]
  have h2 : ι w ^ n * (ι w * s') = ι w ^ n * (s' * ι w) := by
    rw [← mul_assoc, ← pow_succ, pow_succ', mul_assoc, hs, h1, ← hs, mul_assoc]
  exact (hι.isUnit.pow n).mul_left_cancel h2

lemma commute_pow (n : ℕ) (s' : S') : Commute (ι w ^ n) s' :=
  Commute.pow_left (hι.comm' s') n

/-- `ι w ^ n • (s' • x) = s' • (ι w ^ n • x)`. -/
lemma pow_smul_comm {M : Type*} [AddCommGroup M] [Module S' M] (n : ℕ) (s' : S') (x : M) :
    ι w ^ n • s' • x = s' • ι w ^ n • x := by
  rw [← mul_smul, ← mul_smul, (hι.commute_pow n s').eq]

lemma pow_smul_eq_zero {M : Type*} [AddCommGroup M] [Module S' M] {n : ℕ} {x : M}
    (h : ι w ^ n • x = 0) : x = 0 :=
  ((hι.isUnit.pow n).smul_eq_zero).mp h

end IsCentralLoc

end CentralLoc

section LocMap

variable {S S' : Type u} [Ring S] [Ring S'] {ι : S →+* S'} {w : S}
variable {M M' : Type*} [AddCommGroup M] [Module S M] [AddCommGroup M'] [Module S' M']

variable (ι w) in
/-- `ℓ : M → M'` (`ι`-semilinear, `M'` an `S'`-module) exhibits `M'` as the localization
`M[w⁻¹]`: every element of `M'` is `ι(w)⁻ⁿ ℓ(m)`, and the kernel of `ℓ` is the `w`-torsion. -/
structure IsLocMap (ℓ : M →ₛₗ[ι] M') : Prop where
  surj : ∀ m' : M', ∃ (m : M) (n : ℕ), ι w ^ n • m' = ℓ m
  ker : ∀ m : M, ℓ m = 0 → ∃ n : ℕ, w ^ n • m = 0

lemma map_pow_smul (ℓ : M →ₛₗ[ι] M') (n : ℕ) (m : M) : ℓ (w ^ n • m) = ι w ^ n • ℓ m := by
  rw [LinearMap.map_smulₛₗ, map_pow]

namespace IsLocMap

/-- Precomposition with an `S`-linear equivalence. -/
lemma comp_equiv {N : Type*} [AddCommGroup N] [Module S N] {ℓ : M →ₛₗ[ι] M'}
    (h : IsLocMap ι w ℓ) (e : N ≃ₗ[S] M) : IsLocMap ι w (ℓ.comp e.toLinearMap) := by
  refine ⟨fun m' ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨m, k, hm⟩ := h.surj m'
    exact ⟨e.symm m, k, by simp [hm]⟩
  · obtain ⟨k, hk⟩ := h.ker (e n) hn
    exact ⟨k, by rw [← map_smul, LinearEquiv.map_eq_zero_iff] at hk; exact hk⟩

/-- Postcomposition with an `S'`-linear equivalence. -/
lemma equiv_comp {N' : Type*} [AddCommGroup N'] [Module S' N'] {ℓ : M →ₛₗ[ι] M'}
    (h : IsLocMap ι w ℓ) (e : M' ≃ₗ[S'] N') : IsLocMap ι w (e.toLinearMap.comp ℓ) := by
  refine ⟨fun n' ↦ ?_, fun m hm ↦ h.ker m ?_⟩
  · obtain ⟨m, k, hm⟩ := h.surj (e.symm n')
    exact ⟨m, k, by rw [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, ← hm, map_smul,
      LinearEquiv.apply_symm_apply]⟩
  · simpa using hm

end IsLocMap

/-! ### Constructions of localizations -/

variable (ι) in
/-- Coefficientwise `ι` on a finite free module, `S^α → S'^α`. -/
def piMap (α : Type*) : (α → S) →ₛₗ[ι] (α → S') where
  toFun x i := ι (x i)
  map_add' _ _ := funext fun _ ↦ map_add ι _ _
  map_smul' _ _ := funext fun _ ↦ map_mul ι _ _

@[simp] lemma piMap_apply (α : Type*) (x : α → S) (i : α) : piMap ι α x i = ι (x i) := rfl

/-- The product of two semilinear maps. -/
def prodMapₛₗ {N N' : Type*} [AddCommGroup N] [Module S N] [AddCommGroup N'] [Module S' N']
    (ℓ₁ : M →ₛₗ[ι] M') (ℓ₂ : N →ₛₗ[ι] N') : M × N →ₛₗ[ι] M' × N' where
  toFun x := (ℓ₁ x.1, ℓ₂ x.2)
  map_add' _ _ := by simp
  map_smul' _ _ := by simp

@[simp] lemma prodMapₛₗ_apply {N N' : Type*} [AddCommGroup N] [Module S N] [AddCommGroup N']
    [Module S' N'] (ℓ₁ : M →ₛₗ[ι] M') (ℓ₂ : N →ₛₗ[ι] N') (x : M × N) :
    prodMapₛₗ ℓ₁ ℓ₂ x = (ℓ₁ x.1, ℓ₂ x.2) := rfl

variable (hι : IsCentralLoc ι w)
include hι

/-- `S^α → S'^α` is a localization. -/
lemma isLocMap_piMap (α : Type*) [Fintype α] : IsLocMap ι w (piMap ι α) := by
  classical
  refine ⟨fun x' ↦ ?_, fun x hx ↦ ?_⟩
  · choose s n hs using fun i ↦ hι.surj (x' i)
    refine ⟨fun i ↦ w ^ (∑ j, n j - n i) * s i, ∑ j, n j, funext fun i ↦ ?_⟩
    have hle : n i ≤ ∑ j, n j := Finset.single_le_sum (fun _ _ ↦ Nat.zero_le _)
      (Finset.mem_univ i)
    simp only [Pi.smul_apply, smul_eq_mul, piMap_apply, map_mul, map_pow]
    rw [← hs i, ← mul_assoc, ← pow_add, Nat.sub_add_cancel hle]
  · choose n hn using fun i ↦ hι.ker (x i) (congrFun hx i)
    refine ⟨∑ j, n j, funext fun i ↦ ?_⟩
    have hle : n i ≤ ∑ j, n j := Finset.single_le_sum (fun _ _ ↦ Nat.zero_le _)
      (Finset.mem_univ i)
    simp only [Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
    rw [← Nat.sub_add_cancel hle, pow_add, mul_assoc, hn i, mul_zero]

omit hι in
/-- Products of localizations are localizations. -/
lemma IsLocMap.prod {N N' : Type*} [AddCommGroup N] [Module S N] [AddCommGroup N']
    [Module S' N'] {ℓ₁ : M →ₛₗ[ι] M'} {ℓ₂ : N →ₛₗ[ι] N'} (h₁ : IsLocMap ι w ℓ₁)
    (h₂ : IsLocMap ι w ℓ₂) : IsLocMap ι w (prodMapₛₗ ℓ₁ ℓ₂) := by
  refine ⟨fun ⟨m', n'⟩ ↦ ?_, fun ⟨m, n⟩ h ↦ ?_⟩
  · obtain ⟨m, a, hm⟩ := h₁.surj m'
    obtain ⟨n, b, hn⟩ := h₂.surj n'
    refine ⟨(w ^ b • m, w ^ a • n), a + b, ?_⟩
    simp only [prodMapₛₗ_apply, Prod.smul_mk, map_pow_smul, ← hm, ← hn, smul_smul, ← pow_add,
      add_comm b a]
  · simp only [prodMapₛₗ_apply, Prod.mk_eq_zero] at h
    obtain ⟨a, ha⟩ := h₁.ker m h.1
    obtain ⟨b, hb⟩ := h₂.ker n h.2
    refine ⟨a + b, ?_⟩
    simp only [Prod.smul_mk, Prod.mk_eq_zero]
    constructor
    · rw [add_comm, pow_add, mul_smul, ha, smul_zero]
    · rw [pow_add, mul_smul, hb, smul_zero]

omit hι in
/-- The zero module localizes to the zero module. -/
lemma isLocMap_zero : IsLocMap ι w (0 : PUnit.{u + 1} →ₛₗ[ι] PUnit.{u + 1}) :=
  ⟨fun _ ↦ ⟨0, 0, Subsingleton.elim _ _⟩, fun _ _ ↦ ⟨0, Subsingleton.elim _ _⟩⟩

section Kernel

variable {F F' : Type*} [AddCommGroup F] [Module S F] [AddCommGroup F'] [Module S' F']
  {ℓF : F →ₛₗ[ι] F'} {ℓM : M →ₛₗ[ι] M'} (f : F →ₗ[S] M) (f' : F' →ₗ[S'] M')
  (hcomm : ∀ x, f' (ℓF x) = ℓM (f x))

omit hι in
include hcomm in
lemma map_ker_mem (x : LinearMap.ker f) : ℓF x ∈ LinearMap.ker f' := by
  rw [LinearMap.mem_ker, hcomm, LinearMap.mem_ker.mp x.2, map_zero]

/-- The restriction of `ℓF` to the kernels. -/
def kerRestrict : LinearMap.ker f →ₛₗ[ι] LinearMap.ker f' :=
  LinearMap.codRestrict _ (ℓF.comp (LinearMap.ker f).subtype) (map_ker_mem f f' hcomm)

omit hι in
@[simp] lemma coe_kerRestrict (x : LinearMap.ker f) :
    (kerRestrict f f' hcomm x : F') = ℓF x := rfl

include hcomm

omit hι in
/-- Localization is left exact: the restriction to the kernels is a localization. -/
lemma IsLocMap.kerRestrict (hF : IsLocMap ι w ℓF) (hM : IsLocMap ι w ℓM) :
    IsLocMap ι w (kerRestrict f f' hcomm) := by
  refine ⟨fun k' ↦ ?_, fun k hk ↦ ?_⟩
  · obtain ⟨x, n, hx⟩ := hF.surj k'
    have h0 : ℓM (f x) = 0 := by
      rw [← hcomm, ← hx, map_smul, LinearMap.mem_ker.mp k'.2, smul_zero]
    obtain ⟨m, hm⟩ := hM.ker _ h0
    refine ⟨⟨w ^ m • x, by rw [LinearMap.mem_ker, map_smul, hm]⟩, m + n, ?_⟩
    ext
    simp only [SetLike.val_smul, coe_kerRestrict, map_pow_smul, ← hx, smul_smul, ← pow_add]
  · obtain ⟨n, hn⟩ := hF.ker k (by simpa using congrArg Subtype.val hk)
    exact ⟨n, Subtype.ext hn⟩

/-- Localization is right exact: `f` surjective implies `f'` surjective. -/
lemma surjective_of_isLocMap (hM : IsLocMap ι w ℓM)
    (hf : Function.Surjective f) : Function.Surjective f' := by
  intro m'
  obtain ⟨m, n, hm⟩ := hM.surj m'
  obtain ⟨x, rfl⟩ := hf m
  refine ⟨(((hι.isUnit.pow n).unit⁻¹ : S'ˣ) : S') • ℓF x, ?_⟩
  rw [map_smul, hcomm, ← hm, smul_smul, IsUnit.val_inv_mul, one_smul]

end Kernel

/-! ### Uniqueness of localizations -/

section Unique

variable {M₁ M₂ : Type*} [AddCommGroup M₁] [Module S' M₁] [AddCommGroup M₂] [Module S' M₂]

omit hι

variable (w) in
/-- The graph relation `x = ι(w)⁻ⁿ ℓ₁ m ↔ y = ι(w)⁻ⁿ ℓ₂ m` between two localizations. -/
def LocRel (ℓ₁ : M →ₛₗ[ι] M₁) (ℓ₂ : M →ₛₗ[ι] M₂) (x : M₁) (y : M₂) : Prop :=
  ∃ (m : M) (n : ℕ), ι w ^ n • x = ℓ₁ m ∧ ι w ^ n • y = ℓ₂ m

variable {ℓ₁ : M →ₛₗ[ι] M₁} {ℓ₂ : M →ₛₗ[ι] M₂}

lemma LocRel.symm {x : M₁} {y : M₂} (h : LocRel w ℓ₁ ℓ₂ x y) : LocRel w ℓ₂ ℓ₁ y x :=
  let ⟨m, n, hx, hy⟩ := h; ⟨m, n, hy, hx⟩

lemma locRel_apply (m : M) : LocRel w ℓ₁ ℓ₂ (ℓ₁ m) (ℓ₂ m) := ⟨m, 0, by simp, by simp⟩

lemma LocRel.add {x x' : M₁} {y y' : M₂} (h : LocRel w ℓ₁ ℓ₂ x y)
    (h' : LocRel w ℓ₁ ℓ₂ x' y') : LocRel w ℓ₁ ℓ₂ (x + x') (y + y') := by
  obtain ⟨m, a, hx, hy⟩ := h
  obtain ⟨m', b, hx', hy'⟩ := h'
  refine ⟨w ^ b • m + w ^ a • m', a + b, ?_, ?_⟩
  · rw [map_add, map_pow_smul, map_pow_smul, ← hx, ← hx', smul_smul, smul_smul, ← pow_add,
      ← pow_add, add_comm b a, smul_add]
  · rw [map_add, map_pow_smul, map_pow_smul, ← hy, ← hy', smul_smul, smul_smul, ← pow_add,
      ← pow_add, add_comm b a, smul_add]

include hι in
lemma LocRel.smul {x : M₁} {y : M₂} (h : LocRel w ℓ₁ ℓ₂ x y) (s' : S') :
    LocRel w ℓ₁ ℓ₂ (s' • x) (s' • y) := by
  obtain ⟨m, n, hx, hy⟩ := h
  obtain ⟨s, a, hs⟩ := hι.surj s'
  refine ⟨s • m, a + n, ?_, ?_⟩
  · rw [pow_add, mul_smul, hι.pow_smul_comm n s' x, hx, ← mul_smul, hs,
      LinearMap.map_smulₛₗ]
  · rw [pow_add, mul_smul, hι.pow_smul_comm n s' y, hy, ← mul_smul, hs,
      LinearMap.map_smulₛₗ]

lemma locRel_total (h₁ : IsLocMap ι w ℓ₁) (hu : IsUnit (ι w)) (x : M₁) :
    ∃ y, LocRel w ℓ₁ ℓ₂ x y := by
  obtain ⟨m, n, hm⟩ := h₁.surj x
  refine ⟨(((hu.pow n).unit⁻¹ : S'ˣ) : S') • ℓ₂ m, m, n, hm, ?_⟩
  rw [smul_smul, IsUnit.mul_val_inv, one_smul]

lemma LocRel.unique (h₁ : IsLocMap ι w ℓ₁) (hu : IsUnit (ι w)) {x : M₁} {y y' : M₂}
    (h : LocRel w ℓ₁ ℓ₂ x y) (h' : LocRel w ℓ₁ ℓ₂ x y') : y = y' := by
  obtain ⟨m, a, hx, hy⟩ := h
  obtain ⟨m', b, hx', hy'⟩ := h'
  have h0 : ℓ₁ (w ^ b • m - w ^ a • m') = 0 := by
    rw [map_sub, map_pow_smul, map_pow_smul, ← hx, ← hx', smul_smul, smul_smul, ← pow_add,
      ← pow_add, add_comm b a, sub_self]
  obtain ⟨j, hj⟩ := h₁.ker _ h0
  have h1 := congrArg ℓ₂ hj
  rw [map_zero, map_pow_smul, map_sub, map_pow_smul, map_pow_smul, ← hy, ← hy', smul_smul,
    smul_smul, ← pow_add, ← pow_add, add_comm b a, ← smul_sub] at h1
  have h2 := ((hu.pow j).smul_eq_zero).mp h1
  exact sub_eq_zero.mp (((hu.pow (a + b)).smul_eq_zero).mp h2)

include hι in
/-- **Uniqueness of localization**: two localizations of the same `S`-module are
`S'`-linearly isomorphic. -/
noncomputable def locEquiv (h₁ : IsLocMap ι w ℓ₁) (h₂ : IsLocMap ι w ℓ₂) : M₁ ≃ₗ[S'] M₂ where
  toFun x := (locRel_total (ℓ₂ := ℓ₂) h₁ hι.isUnit x).choose
  invFun y := (locRel_total (ℓ₂ := ℓ₁) h₂ hι.isUnit y).choose
  map_add' x x' := (locRel_total h₁ hι.isUnit (x + x')).choose_spec.unique h₁ hι.isUnit
    ((locRel_total h₁ hι.isUnit x).choose_spec.add (locRel_total h₁ hι.isUnit x').choose_spec)
  map_smul' s' x := (locRel_total h₁ hι.isUnit (s' • x)).choose_spec.unique h₁ hι.isUnit
    ((locRel_total h₁ hι.isUnit x).choose_spec.smul hι s')
  left_inv x := by
    have h := (locRel_total (ℓ₂ := ℓ₁) h₂ hι.isUnit
      (locRel_total (ℓ₂ := ℓ₂) h₁ hι.isUnit x).choose).choose_spec
    exact h.unique h₂ hι.isUnit (locRel_total (ℓ₂ := ℓ₂) h₁ hι.isUnit x).choose_spec.symm
  right_inv y := by
    have h := (locRel_total (ℓ₂ := ℓ₂) h₁ hι.isUnit
      (locRel_total (ℓ₂ := ℓ₁) h₂ hι.isUnit y).choose).choose_spec
    exact h.unique h₁ hι.isUnit (locRel_total (ℓ₂ := ℓ₁) h₂ hι.isUnit y).choose_spec.symm

include hι in
lemma locEquiv_apply (h₁ : IsLocMap ι w ℓ₁) (h₂ : IsLocMap ι w ℓ₂) (m : M) :
    locEquiv hι h₁ h₂ (ℓ₁ m) = ℓ₂ m :=
  (locRel_total h₁ hι.isUnit (ℓ₁ m)).choose_spec.unique h₁ hι.isUnit (locRel_apply m)

end Unique

/-! ### The lattice -/

include hι in
/-- **(R6) Lattice.** Every finitely generated `S'`-module is the localization of a finitely
generated `S`-module (a quotient of some `S^k`). -/
theorem exists_lattice (P : Type*) [AddCommGroup P] [Module S' P] [Module.Finite S' P] :
    ∃ (k : ℕ) (N : Submodule S (Fin k → S)) (ℓ : ((Fin k → S) ⧸ N) →ₛₗ[ι] P),
      IsLocMap ι w ℓ := by
  obtain ⟨k, π, hπ⟩ := Module.Finite.exists_fin' S' P
  let φ : (Fin k → S) →ₛₗ[ι] P := π.comp (piMap ι (Fin k))
  refine ⟨k, LinearMap.ker φ, (LinearMap.ker φ).liftQ φ le_rfl, fun p ↦ ?_, fun q hq ↦ ?_⟩
  · obtain ⟨x', rfl⟩ := hπ p
    obtain ⟨x, n, hx⟩ := (isLocMap_piMap hι (Fin k)).surj x'
    exact ⟨Submodule.Quotient.mk x, n, by
      rw [Submodule.liftQ_apply, ← map_smul, hx]; rfl⟩
  · refine ⟨0, ?_⟩
    induction q using Submodule.Quotient.induction_on with
    | H x =>
      rw [Submodule.liftQ_apply] at hq
      rw [pow_zero, one_smul, Submodule.Quotient.mk_eq_zero]
      exact hq

end LocMap


/-! ### Theorem R (abstract central-localization form) -/

section TheoremR

variable {S S' : Type u} [Ring S] [Ring S'] {ι : S →+* S'} {w : S}

variable (ι w) in
/-- A finitely generated projective `S`-module `Q` together with a localization `Q → Q'`
(so `Q' ≅ Q[w⁻¹]` as `S'`-modules, uniquely by `locEquiv`). -/
structure LocProj where
  /-- The finitely generated projective `S`-module. -/
  Q : Type u
  [instAddCommGroup : AddCommGroup Q]
  [instModule : Module S Q]
  [instFinite : Module.Finite S Q]
  [instProjective : Module.Projective S Q]
  /-- Its localization `Q[w⁻¹]`. -/
  Q' : Type u
  [instAddCommGroup' : AddCommGroup Q']
  [instModule' : Module S' Q']
  /-- The localization map. -/
  ℓ : Q →ₛₗ[ι] Q'
  isLocMap : IsLocMap ι w ℓ

attribute [instance] LocProj.instAddCommGroup LocProj.instModule LocProj.instFinite
  LocProj.instProjective LocProj.instAddCommGroup' LocProj.instModule'

namespace LocProj

/-- The free module `S^k` and its localization `S'^k`. -/
def free (hι : IsCentralLoc ι w) (k : ℕ) : LocProj ι w :=
  ⟨Fin k → S, Fin k → S', piMap ι (Fin k), isLocMap_piMap hι (Fin k)⟩

/-- The product of two localized projectives. -/
def prod (E₁ E₂ : LocProj ι w) : LocProj ι w :=
  ⟨E₁.Q × E₂.Q, E₁.Q' × E₂.Q', prodMapₛₗ E₁.ℓ E₂.ℓ, E₁.isLocMap.prod E₂.isLocMap⟩

/-- The zero module. -/
def zero : LocProj ι w :=
  ⟨PUnit.{u + 1}, PUnit.{u + 1}, 0, isLocMap_zero⟩

end LocProj

variable (hι : IsCentralLoc ι w)
include hι

/-- The map `S'^k → M'`, `x ↦ ∑ xᵢ • ℓ (f eᵢ)`, localizing `f : S^k → M`. -/
def locLift {M M' : Type*} [AddCommGroup M] [Module S M] [AddCommGroup M'] [Module S' M']
    (ℓ : M →ₛₗ[ι] M') {k : ℕ} (f : (Fin k → S) →ₗ[S] M) : (Fin k → S') →ₗ[S'] M' where
  toFun x := ∑ i, x i • ℓ (f (Pi.single i 1))
  map_add' x y := by simp [add_smul, Finset.sum_add_distrib]
  map_smul' c x := by simp [Finset.smul_sum, mul_smul]

omit hι in
lemma locLift_piMap {M M' : Type*} [AddCommGroup M] [Module S M] [AddCommGroup M']
    [Module S' M'] (ℓ : M →ₛₗ[ι] M') {k : ℕ} (f : (Fin k → S) →ₗ[S] M) (x : Fin k → S) :
    locLift ℓ f (piMap ι (Fin k) x) = ℓ (f x) := by
  conv_rhs => rw [← Finset.univ_sum_single x]
  simp only [locLift, LinearMap.coe_mk, AddHom.coe_mk, piMap_apply, map_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [← LinearMap.map_smulₛₗ, ← map_smul]
  congr 2
  ext j
  by_cases h : j = i
  · subst h; simp
  · simp [h]

/-- **(R4)–(R7), the induction.** Let `M` be a finitely generated `S`-module of `pd ≤ d`
whose localization `M'` is `S'`-projective. Then `M' ⊕ Q₁[w⁻¹] ≅ Q₀[w⁻¹]` for some finitely
generated projective `S`-modules `Q₀, Q₁` (Euler characteristic of a resolution, split from
the left). -/
theorem stable_of_isLocMap [IsNoetherianRing S] (d : ℕ) :
    ∀ (M : Type u) [AddCommGroup M] [Module S M] [Module.Finite S M] (M' : Type u)
      [AddCommGroup M'] [Module S' M'] [Module.Projective S' M'] (ℓ : M →ₛₗ[ι] M'),
      IsLocMap ι w ℓ → PdLE S M d →
      ∃ E₀ E₁ : LocProj ι w, Nonempty ((M' × E₁.Q') ≃ₗ[S'] E₀.Q') := by
  induction d with
  | zero =>
    intro M _ _ _ M' _ _ _ ℓ hℓ hM
    have := hM.projective
    exact ⟨⟨M, M', ℓ, hℓ⟩, LocProj.zero,
      ⟨(LinearEquiv.prodUnique : (M' × PUnit.{u + 1}) ≃ₗ[S'] M')⟩⟩
  | succ d ih =>
    intro M _ _ _ M' _ _ _ ℓ hℓ hM
    obtain ⟨k, f, hf, hfin, hK⟩ := exists_resolution_step M hM
    let f' := locLift ℓ f
    have hcomm : ∀ x, f' (piMap ι (Fin k) x) = ℓ (f x) := locLift_piMap ℓ f
    have hf' : Function.Surjective f' := surjective_of_isLocMap hι f f' hcomm hℓ hf
    obtain ⟨e⟩ := exists_prodEquiv_of_surjective f' hf'
    have : Module.Projective S' (LinearMap.ker f' × M') := Module.Projective.of_equiv e.symm
    have : Module.Projective S' (LinearMap.ker f') :=
      Module.Projective.of_split (LinearMap.inl S' _ M') (LinearMap.fst S' _ M')
        (LinearMap.fst_comp_inl S' _ M')
    obtain ⟨E₀', E₁', ⟨e'⟩⟩ := ih (LinearMap.ker f) (LinearMap.ker f')
      (kerRestrict f f' hcomm) ((isLocMap_piMap hι (Fin k)).kerRestrict f f' hcomm hℓ) hK
    refine ⟨(LocProj.free hι k).prod E₁', E₀', ⟨?_⟩⟩
    show (M' × E₀'.Q') ≃ₗ[S'] ((Fin k → S') × E₁'.Q')
    exact ((LinearEquiv.refl S' M').prodCongr e'.symm).trans
      ((LinearEquiv.prodAssoc S' M' (LinearMap.ker f') E₁'.Q').symm.trans
        (((LinearEquiv.prodComm S' M' (LinearMap.ker f')).trans e).prodCongr
          (LinearEquiv.refl S' E₁'.Q')))

/-- **Theorem R (abstract form).** Let `ι : S → S'` be the localization of a left noetherian
ring `S` of finite global dimension at a central element `w`. Then for every finitely
generated projective `S'`-module `P` there are finitely generated projective `S`-modules
`Q₀, Q₁` with `P ⊕ Q₁[w⁻¹] ≅ Q₀[w⁻¹]`. -/
theorem theoremR_abstract [IsNoetherianRing S] {d : ℕ} (hgl : GlobalDimLE S d) (P : Type u)
    [AddCommGroup P] [Module S' P] [Module.Finite S' P] [Module.Projective S' P] :
    ∃ E₀ E₁ : LocProj ι w, Nonempty ((P × E₁.Q') ≃ₗ[S'] E₀.Q') := by
  obtain ⟨k, N, ℓ, hℓ⟩ := exists_lattice hι P
  exact stable_of_isLocMap hι d _ P ℓ hℓ (hgl _)

end TheoremR


/-! ### Laurent extensions and central localizations -/

section Laurent

open LaurentPolynomial

variable {S S' : Type u} [Ring S] [Ring S']

/-- `ι` applied to the coefficients of a Laurent polynomial. -/
noncomputable abbrev laurentMap (ι : S →+* S') : S[T;T⁻¹] →+* S'[T;T⁻¹] :=
  AddMonoidAlgebra.mapRingHom ℤ ι

lemma laurentMap_C_mul_T (ι : S →+* S') (a : S) (n : ℤ) :
    laurentMap ι (C a * T n) = C (ι a) * T n := by
  rw [← single_eq_C_mul_T, ← single_eq_C_mul_T, AddMonoidAlgebra.mapRingHom_single]

lemma coeff_laurentMap (ι : S →+* S') (f : S[T;T⁻¹]) (i : ℤ) :
    (laurentMap ι f).coeff i = ι (f.coeff i) :=
  AddMonoidAlgebra.coeff_mapRingHom ι f i

lemma coeff_C_mul (a : S) (f : S[T;T⁻¹]) (i : ℤ) : (C a * f).coeff i = a * f.coeff i := by
  rw [← single_eq_C]
  exact AddMonoidAlgebra.coeff_single_zero_mul f a i

lemma coeff_mul_C (a : S) (f : S[T;T⁻¹]) (i : ℤ) : (f * C a).coeff i = f.coeff i * a := by
  rw [← single_eq_C]
  exact AddMonoidAlgebra.coeff_mul_single_zero f a i

/-- **Base case.** `R[X] → R[T;T⁻¹]` is the localization at the central element `X`, for any
(noncommutative) ring `R`. -/
lemma isCentralLoc_toLaurent (R : Type u) [Ring R] :
    IsCentralLoc (Polynomial.toLaurent : Polynomial R →+* R[T;T⁻¹]) Polynomial.X := by
  refine ⟨fun p ↦ (Polynomial.commute_X p).eq, ?_, fun f ↦ ?_, fun p hp ↦ ⟨0, ?_⟩⟩
  · rw [Polynomial.toLaurent_X]
    exact isUnit_T 1
  · obtain ⟨n, f', hf'⟩ := exists_T_pow f
    refine ⟨f', n, ?_⟩
    rw [hf', Polynomial.toLaurent_X, T_pow, mul_one, T_mul]
  · rw [Polynomial.toLaurent_eq_zero.mp hp, mul_zero]

/-- **Laurent extension preserves central localizations**: if `ι : S → S'` is the localization
at the central `w`, then `S[T;T⁻¹] → S'[T;T⁻¹]` is the localization at `C w`. -/
lemma IsCentralLoc.laurent {ι : S →+* S'} {w : S} (hι : IsCentralLoc ι w) :
    IsCentralLoc (laurentMap ι) (C w) := by
  refine ⟨fun f ↦ ?_, ?_, fun f ↦ ?_, fun f hf ↦ ?_⟩
  · ext i
    rw [coeff_C_mul, coeff_mul_C, hι.comm]
  · rw [← single_eq_C, AddMonoidAlgebra.mapRingHom_single, single_eq_C]
    exact hι.isUnit.map C
  · induction f using LaurentPolynomial.induction_on' with
    | add f g hf hg =>
      obtain ⟨p, a, hp⟩ := hf
      obtain ⟨q, b, hq⟩ := hg
      refine ⟨C w ^ b * p + C w ^ a * q, a + b, ?_⟩
      rw [map_add, map_mul, map_mul, map_pow, map_pow, ← hp, ← hq, ← mul_assoc, ← mul_assoc,
        ← pow_add, ← pow_add, add_comm b a, mul_add]
    | C_mul_T n c =>
      obtain ⟨s, a, hs⟩ := hι.surj c
      refine ⟨C s * T n, a, ?_⟩
      rw [laurentMap_C_mul_T, ← hs, ← single_eq_C, AddMonoidAlgebra.mapRingHom_single,
        single_eq_C, ← map_pow, ← mul_assoc, ← map_mul]
  · have h0 : ∀ i, ι (f.coeff i) = 0 := fun i ↦ by
      rw [← coeff_laurentMap, hf]; rfl
    choose n hn using fun i ↦ hι.ker _ (h0 i)
    refine ⟨∑ i ∈ f.coeff.support, n i, ?_⟩
    ext i
    rw [← map_pow, coeff_C_mul]
    change w ^ _ * f.coeff i = 0
    by_cases hi : i ∈ f.coeff.support
    · have hle : n i ≤ ∑ j ∈ f.coeff.support, n j := Finset.single_le_sum
        (fun _ _ ↦ Nat.zero_le _) hi
      rw [← Nat.sub_add_cancel hle, pow_add, mul_assoc, hn i, mul_zero]
    · rw [Finsupp.notMem_support_iff.mp hi, mul_zero]

end Laurent


section Iterate

/-- `lpRing n R = R[t₁^±]…[tₙ^±]`: the `n`-fold Laurent extension of a (noncommutative) ring,
with the **newest variable innermost**: `lpRing (n + 1) R = lpRing n (R[T;T⁻¹])`. This is the
recursion of `Lpow`, so `Hom` in `Lpow n` of a matrix category is matrices over `lpRing n`. -/
noncomputable def lpRing : ℕ → RingCat.{u} → RingCat.{u}
  | 0, R => R
  | n + 1, R => lpRing n (RingCat.of (LaurentPolynomial R))

lemma lpRing_zero (R : RingCat.{u}) : lpRing 0 R = R := rfl

lemma lpRing_succ (n : ℕ) (R : RingCat.{u}) :
    lpRing (n + 1) R = lpRing n (RingCat.of (LaurentPolynomial R)) := rfl

/-- Functoriality of `lpRing` (coefficientwise). -/
noncomputable def lpRingMap : ∀ (n : ℕ) {R R' : RingCat.{u}}, (R →+* R') →
    (lpRing n R →+* lpRing n R')
  | 0, _, _, f => f
  | n + 1, _, _, f => lpRingMap n (R := RingCat.of (LaurentPolynomial _))
      (R' := RingCat.of (LaurentPolynomial _)) (laurentMap f)

/-- The constants `R →+* lpRing n R`. -/
noncomputable def lpRingC : ∀ (n : ℕ) (R : RingCat.{u}), R →+* lpRing n R
  | 0, _ => RingHom.id _
  | n + 1, R => (lpRingC n (RingCat.of (LaurentPolynomial R))).comp LaurentPolynomial.C

/-- Iterated Laurent extensions preserve central localizations. -/
lemma IsCentralLoc.lpRing : ∀ (n : ℕ) {R R' : RingCat.{u}} {ι : R →+* R'} {w : R},
    IsCentralLoc ι w → IsCentralLoc (lpRingMap n ι) (lpRingC n R w)
  | 0, _, _, _, _, h => h
  | n + 1, _, _, _, _, h => IsCentralLoc.lpRing n h.laurent

/-- The **face map** `lpRing n (R[X]) → lpRing n (R[T;T⁻¹]) = lpRing (n + 1) R`, induced by
`R[X] → R[T;T⁻¹]` in the innermost variable. -/
noncomputable def faceMap (n : ℕ) (R : RingCat.{u}) :
    lpRing n (RingCat.of (Polynomial R)) →+* lpRing (n + 1) R :=
  lpRingMap n (R := RingCat.of (Polynomial R)) (R' := RingCat.of (LaurentPolynomial R))
    Polynomial.toLaurent

/-- The innermost variable `X ∈ lpRing n (R[X])`. -/
noncomputable def faceVar (n : ℕ) (R : RingCat.{u}) : lpRing n (RingCat.of (Polynomial R)) :=
  lpRingC n (RingCat.of (Polynomial R)) Polynomial.X

/-- The face map is the localization at the central element `X` (blueprint: "`C → C'` is
`IsLocalization.Away w`; Laurent preserves `Away` localizations"). -/
lemma isCentralLoc_faceMap (n : ℕ) (R : RingCat.{u}) :
    IsCentralLoc (faceMap n R) (faceVar n R) :=
  IsCentralLoc.lpRing n (isCentralLoc_toLaurent R)

end Iterate

end HSFormal.LTheory.Reg

end

end _Consolidated_003

-- Source: HSFormal.LTheory.Model.NegK.High.RegMatrix
section _Consolidated_004

@[expose] public section

/-!
# Theorem R, part 4: matrices and the concrete rings (NegKHigh module N12, `RegMatrix`)

`blueprint/negK-high.md` §4 ("Kar form (dictionary)") and §7 (N12).

* **Ring isomorphisms.** `laurentGroupEquiv : (A[G])[T;T⁻¹] ≃+* (A[T;T⁻¹])[G]`,
  `polynomialGroupEquiv : (A[G])[X] ≃+* (A[X])[G]`, `lpRingEquiv` (functoriality of `lpRing` in
  ring isomorphisms), `lpRingGroupEquiv : lpRing n (A[G]) ≃+* (lpComm n A)[G]`, and
  `faceRingEquiv : lpRing n (K[G][X]) ≃+* C[G]` with `C = lpComm n (K[X])`.
* **The concrete rings.** `FullRing K G n = lpRing (n + 1) (K[G])` and
  `FaceRing K G n = lpRing n (K[G][X])` with `faceMap n : FaceRing → FullRing` the localization at
  the central innermost variable (`isCentralLoc_faceMap`); `FaceRing` is noetherian of global
  dimension `≤ n + 1` (transported along `faceRingEquiv` from `RegPd`/`RegNoeth`).
  **`theoremR_module`** is Theorem R in the blueprint's module form.
* **Dictionary** for a (noncommutative) ring `R`, with maps acting by `x ↦ x ᵥ* A` (the
  convention of `FreeQGMat.linOf`, composition `A ≫ B = A * B`): `imMod e` (image of an
  idempotent matrix: finitely generated projective), `exists_idempotent_of_projective` (every
  finitely generated projective is some `imMod e`), `matKarIso_of_linearEquiv` (a module
  isomorphism `imMod e ≃ imMod f` gives a Karoubi isomorphism `MatKarIso e f`),
  `imModFromBlocksEquiv` (block sums), `isLocMap_imModLoc` (`imMod (e.map ι)` is the localization
  of `imMod e`); `MatKarIso.refl/symm/trans/map/fromBlocks` for assembling fibres in N13.
* **`theoremR_matrix`** (the interface for N13): for an idempotent matrix `e` over
  `FullRing K G n` there are idempotent matrices `e₀, e₁` over `FaceRing K G n` with
  `MatKarIso (fromBlocks e 0 0 (e₁.map faceMap)) (e₀.map faceMap)`, i.e.
  `E ⊞ ι⁺Q₁ ≅ ι⁺Q₀` (an isomorphism, not just a stable one).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open CategoryTheory

namespace HSFormal.LTheory.Reg

universe u

section RingIso

open LaurentPolynomial

variable {A : Type u} [CommRing A] {G : Type u} [Group G]

/-- `(A[G])[Γ] ≃ (A[Γ])[G]` for an additive monoid `Γ` (exponents of the Laurent/polynomial
variable). -/
noncomputable def swapEquiv (Γ : Type*) [AddMonoid Γ] :
    AddMonoidAlgebra (MonoidAlgebra A G) Γ ≃+* MonoidAlgebra (AddMonoidAlgebra A Γ) G :=
  (AddMonoidAlgebra.toMultiplicative (MonoidAlgebra A G) Γ).trans <|
    MonoidAlgebra.commRingEquiv.trans <|
      MonoidAlgebra.mapRingEquiv G (AddMonoidAlgebra.toMultiplicative A Γ).symm

variable (A G) in
/-- `(A[G])[T;T⁻¹] ≃ (A[T;T⁻¹])[G]`. -/
noncomputable def laurentGroupEquiv :
    LaurentPolynomial (MonoidAlgebra A G) ≃+* MonoidAlgebra (LaurentPolynomial A) G :=
  swapEquiv ℤ

variable (A G) in
/-- `(A[G])[X] ≃ (A[X])[G]`. -/
noncomputable def polynomialGroupEquiv :
    Polynomial (MonoidAlgebra A G) ≃+* MonoidAlgebra (Polynomial A) G :=
  swapEquiv ℕ

/-- `lpRing n` respects ring isomorphisms. -/
noncomputable def lpRingEquiv : ∀ (n : ℕ) {R R' : RingCat.{u}}, (R ≃+* R') →
    (lpRing n R ≃+* lpRing n R')
  | 0, _, _, e => e
  | n + 1, _, _, e => lpRingEquiv n (R := RingCat.of (LaurentPolynomial _))
      (R' := RingCat.of (LaurentPolynomial _)) (AddMonoidAlgebra.mapRingEquiv ℤ e)

variable (G) in
/-- `lpRing n (A[G]) ≃ (lpComm n A)[G]`. -/
noncomputable def lpRingGroupEquiv : ∀ (n : ℕ) (A : CommRingCat.{u}),
    lpRing n (RingCat.of (MonoidAlgebra A G)) ≃+* MonoidAlgebra (lpComm n A) G
  | 0, _ => RingEquiv.refl _
  | n + 1, A => (lpRingEquiv n (R := RingCat.of (LaurentPolynomial (MonoidAlgebra A G)))
      (R' := RingCat.of (MonoidAlgebra (LaurentPolynomial A) G)) (laurentGroupEquiv A G)).trans
      (lpRingGroupEquiv n (CommRingCat.of (LaurentPolynomial A)))

variable (G) in
/-- The faces ring `lpRing n (K[G][X])` is the group ring `C[G]` of `C = lpComm n (K[X])`. -/
noncomputable def faceRingEquiv (K : Type u) [Field K] (n : ℕ) :
    lpRing n (RingCat.of (Polynomial (MonoidAlgebra K G))) ≃+*
      MonoidAlgebra (lpComm n (CommRingCat.of (Polynomial K))) G :=
  (lpRingEquiv n (R := RingCat.of (Polynomial (MonoidAlgebra K G)))
    (R' := RingCat.of (MonoidAlgebra (Polynomial K) G)) (polynomialGroupEquiv K G)).trans
    (lpRingGroupEquiv G n (CommRingCat.of (Polynomial K)))

end RingIso


section Faces

variable (K : Type u) [Field K] (G : Type u) [Group G] [Fintype G]

/-- The faces ring `S = lpRing n (K[G][X])` (Laurent in `n` outer variables, polynomial in the
innermost one). -/
noncomputable abbrev FaceRing (n : ℕ) : RingCat.{u} := lpRing n (RingCat.of (Polynomial (MonoidAlgebra K G)))

/-- The full ring `S' = lpRing (n + 1) (K[G])`. -/
noncomputable abbrev FullRing (n : ℕ) : RingCat.{u} := lpRing (n + 1) (RingCat.of (MonoidAlgebra K G))

/-- **(R3)** for the faces ring. -/
instance isNoetherianRing_faceRing (n : ℕ) : IsNoetherianRing (FaceRing K G n) := by
  have := isNoetherianRing_lpComm_polynomial_monoidAlgebra K G n
  exact isNoetherianRing_of_ringEquiv _ (faceRingEquiv G K n).symm

/-- **(R1) + (R2)** for the faces ring: global dimension `≤ n + 1`. -/
lemma globalDimLE_faceRing [NeZero (Nat.card G : K)] (n : ℕ) :
    GlobalDimLE (FaceRing K G n) (n + 1) :=
  (globalDimLE_lpComm_polynomial_monoidAlgebra K G n).of_ringEquiv (faceRingEquiv G K n).symm

/-- **Theorem R (module form).** For every finitely generated projective module `P` over
`S' = lpRing (n + 1) (K[G])` there are finitely generated projective modules `Q₀, Q₁` over the
faces ring `S = lpRing n (K[G][X])` with `P ⊕ Q₁[w⁻¹] ≅ Q₀[w⁻¹]`, `w` the innermost
variable (`Q_j[w⁻¹]` is `E_j.Q'`, the localization along `faceMap`). -/
theorem theoremR_module [NeZero (Nat.card G : K)] (n : ℕ) (P : Type u) [AddCommGroup P]
    [Module (FullRing K G n) P] [Module.Finite (FullRing K G n) P]
    [Module.Projective (FullRing K G n) P] :
    ∃ E₀ E₁ : LocProj (faceMap n (RingCat.of (MonoidAlgebra K G)))
        (faceVar n (RingCat.of (MonoidAlgebra K G))),
      Nonempty ((P × E₁.Q') ≃ₗ[FullRing K G n] E₀.Q') :=
  theoremR_abstract (isCentralLoc_faceMap n _) (globalDimLE_faceRing K G n) P

end Faces


/-! ### Idempotent matrices and finitely generated projective modules -/

section Dictionary

open Matrix

variable {R : Type u} [Ring R] {α β : Type*} [Fintype α]

/-- `x ↦ x ᵥ* A`, a left `R`-linear map `R^α → R^β` (the convention of `FreeQGMat.linOf`:
morphisms compose as `A ≫ B = A * B`). -/
def vecMulLin (A : Matrix α β R) : (α → R) →ₗ[R] (β → R) where
  toFun x := x ᵥ* A
  map_add' x y := add_vecMul A x y
  map_smul' c x := smul_vecMul c x A

@[simp] lemma vecMulLin_apply (A : Matrix α β R) (x : α → R) : vecMulLin A x = x ᵥ* A := rfl

/-- The matrix of a left `R`-linear map `R^α → R^β` in the `vecMul` convention. -/
def repMat [DecidableEq α] (L : (α → R) →ₗ[R] (β → R)) : Matrix α β R :=
  fun i j ↦ L (Pi.single i 1) j

lemma linearMap_eq_vecMul [DecidableEq α] (L : (α → R) →ₗ[R] (β → R)) (x : α → R) :
    L x = x ᵥ* repMat L := by
  have hx : x = ∑ i, x i • (Pi.single i (1 : R) : α → R) := by
    funext j
    simp [Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [hx]
  funext k
  simp [map_sum, map_smul, vecMul, dotProduct, Finset.sum_apply, repMat]

lemma eq_of_vecMul_eq [DecidableEq α] {A B : Matrix α β R} (h : ∀ x, x ᵥ* A = x ᵥ* B) :
    A = B := by
  ext i j
  simpa [single_one_vecMul] using congrFun (h (Pi.single i 1)) j

variable [Fintype β]

/-- The image `{x ᵥ* e}` of a square matrix: for idempotent `e`, the finitely generated
projective module of the Karoubi object `(R^α, e)`. -/
abbrev imMod (e : Matrix α α R) : Submodule R (α → R) := LinearMap.range (vecMulLin e)

lemma mem_imMod {e : Matrix α α R} {y : α → R} : y ∈ imMod e ↔ ∃ x, x ᵥ* e = y := Iff.rfl

lemma vecMul_eq_self_of_mem {e : Matrix α α R} (he : e * e = e) {y : α → R}
    (hy : y ∈ imMod e) : y ᵥ* e = y := by
  obtain ⟨x, rfl⟩ := hy
  simp [vecMul_vecMul, he]

instance (e : Matrix α α R) : Module.Finite R (imMod e) := Module.Finite.range _

lemma projective_imMod {e : Matrix α α R} (he : e * e = e) : Module.Projective R (imMod e) :=
  Module.Projective.of_split (imMod e).subtype (vecMulLin e).rangeRestrict
    (LinearMap.ext fun y ↦ Subtype.ext (vecMul_eq_self_of_mem he y.2))

/-- Isomorphism of Karoubi objects `(R^α, e) ≅ (R^β, f)` in the matrix category
(composition `A ≫ B = A * B`). -/
def MatKarIso (e : Matrix α α R) (f : Matrix β β R) : Prop :=
  ∃ (u : Matrix α β R) (v : Matrix β α R), e * u * f = u ∧ f * v * e = v ∧ u * v = e ∧ v * u = f

namespace MatKarIso

variable {γ : Type*} [Fintype γ] {e : Matrix α α R} {f : Matrix β β R} {g : Matrix γ γ R}

lemma refl (he : e * e = e) : MatKarIso e e := ⟨e, e, by simp [he], by simp [he], he, he⟩

lemma symm (h : MatKarIso e f) : MatKarIso f e :=
  let ⟨u, v, h1, h2, h3, h4⟩ := h; ⟨v, u, h2, h1, h4, h3⟩

/-- Transitivity (for idempotent `e`, `f`). -/
lemma trans (he : e * e = e) (hf : f * f = f) (h : MatKarIso e f) (h' : MatKarIso f g) :
    MatKarIso e g := by
  obtain ⟨u, v, h1, h2, h3, h4⟩ := h
  obtain ⟨u', v', h1', h2', h3', h4'⟩ := h'
  have heu : e * u = u := by
    conv_lhs => rw [← h1]
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, he, h1]
  have hvu' : f * u' = u' := by
    conv_lhs => rw [← h1']
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, hf, h1']
  have huf : u * f = u := by
    conv_lhs => rw [← h1]
    rw [Matrix.mul_assoc, hf, h1]
  have hve : v * e = v := by
    conv_lhs => rw [← h2]
    rw [Matrix.mul_assoc, he, h2]
  have hg : g * g = g := by
    rw [← h4', Matrix.mul_assoc, ← Matrix.mul_assoc u' v' u', h3', hvu']
  have hu'g : u' * g = u' := by
    conv_lhs => rw [← h1']
    rw [Matrix.mul_assoc, hg, h1']
  have hgv' : g * v' = v' := by
    conv_lhs => rw [← h2']
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, hg, h2']
  refine ⟨u * u', v' * v, ?_, ?_, ?_, ?_⟩
  · rw [← Matrix.mul_assoc, heu, Matrix.mul_assoc, hu'g]
  · rw [← Matrix.mul_assoc, hgv', Matrix.mul_assoc, hve]
  · rw [Matrix.mul_assoc, ← Matrix.mul_assoc u' v' v, h3', ← Matrix.mul_assoc, huf, h3]
  · rw [Matrix.mul_assoc, ← Matrix.mul_assoc v u u', h4, ← Matrix.mul_assoc, ← h4', Matrix.mul_assoc, hvu']

/-- Ring homomorphisms preserve Karoubi isomorphisms. -/
lemma map {R' : Type*} [Ring R'] (φ : R →+* R') (h : MatKarIso e f) :
    MatKarIso (e.map φ) (f.map φ) := by
  obtain ⟨u, v, h1, h2, h3, h4⟩ := h
  refine ⟨u.map φ, v.map φ, ?_, ?_, ?_, ?_⟩ <;>
    simp only [← Matrix.map_mul, h1, h2, h3, h4]

/-- Block sums of Karoubi isomorphisms. -/
lemma fromBlocks {δ : Type*} [Fintype δ] {e' : Matrix γ γ R} {f' : Matrix δ δ R}
    (h : MatKarIso e f) (h' : MatKarIso e' f') :
    MatKarIso (Matrix.fromBlocks e 0 0 e') (Matrix.fromBlocks f 0 0 f') := by
  obtain ⟨u, v, h1, h2, h3, h4⟩ := h
  obtain ⟨u', v', h1', h2', h3', h4'⟩ := h'
  refine ⟨Matrix.fromBlocks u 0 0 u', Matrix.fromBlocks v 0 0 v', ?_, ?_, ?_, ?_⟩ <;>
    simp [Matrix.fromBlocks_multiply, h1, h2, h3, h4, h1', h2', h3', h4']

end MatKarIso

/-- The matrix of a linear map `imMod e → imMod f`, extended by `x ↦ x ᵥ* e`. -/
def matOf [DecidableEq α] {e : Matrix α α R} {f : Matrix β β R} (φ : imMod e →ₗ[R] imMod f) :
    Matrix α β R :=
  repMat ((imMod f).subtype ∘ₗ φ ∘ₗ (vecMulLin e).rangeRestrict)

lemma vecMul_matOf [DecidableEq α] {e : Matrix α α R} {f : Matrix β β R}
    (φ : imMod e →ₗ[R] imMod f) (x : α → R) :
    x ᵥ* matOf φ = φ ((vecMulLin e).rangeRestrict x) := by
  rw [matOf, ← linearMap_eq_vecMul]
  rfl

lemma vecMul_matOf_of_mem [DecidableEq α] {e : Matrix α α R} {f : Matrix β β R} (he : e * e = e)
    (φ : imMod e →ₗ[R] imMod f) {y : α → R} (hy : y ∈ imMod e) :
    y ᵥ* matOf φ = φ ⟨y, hy⟩ := by
  have : (vecMulLin e).rangeRestrict y = ⟨y, hy⟩ := Subtype.ext (vecMul_eq_self_of_mem he hy)
  rw [vecMul_matOf, this]

lemma vecMul_mem_imMod (e : Matrix α α R) (x : α → R) : x ᵥ* e ∈ imMod e := ⟨x, rfl⟩

lemma rangeRestrict_vecMulLin (e : Matrix α α R) (x : α → R) :
    (vecMulLin e).rangeRestrict x = ⟨x ᵥ* e, vecMul_mem_imMod e x⟩ := rfl

lemma vecMul_matOf_mem [DecidableEq α] {e : Matrix α α R} {f : Matrix β β R}
    (φ : imMod e →ₗ[R] imMod f) (x : α → R) : x ᵥ* matOf φ ∈ imMod f := by
  rw [vecMul_matOf]
  exact Subtype.prop _

/-- One half of `matKarIso_of_linearEquiv`. -/
lemma matKarIso_aux [DecidableEq α] [DecidableEq β] {e : Matrix α α R}
    {f : Matrix β β R} (he : e * e = e) (hf : f * f = f) (φ : imMod e ≃ₗ[R] imMod f) :
    e * matOf φ.toLinearMap * f = matOf φ.toLinearMap ∧
      matOf φ.toLinearMap * matOf φ.symm.toLinearMap = e := by
  refine ⟨eq_of_vecMul_eq fun x ↦ ?_, eq_of_vecMul_eq fun x ↦ ?_⟩
  · rw [← vecMul_vecMul, ← vecMul_vecMul, vecMul_eq_self_of_mem hf (vecMul_matOf_mem _ _),
      vecMul_matOf_of_mem he _ (vecMul_mem_imMod e x), vecMul_matOf, rangeRestrict_vecMulLin]
  · have h1 : (⟨x ᵥ* matOf φ.toLinearMap, vecMul_matOf_mem _ x⟩ : imMod f) =
        φ ((vecMulLin e).rangeRestrict x) := Subtype.ext (vecMul_matOf _ x)
    rw [← vecMul_vecMul, vecMul_matOf_of_mem hf _ (vecMul_matOf_mem _ x), h1]
    simp [rangeRestrict_vecMulLin]

/-- **Module isomorphism ⇒ Karoubi isomorphism.** -/
theorem matKarIso_of_linearEquiv [DecidableEq α] [DecidableEq β] {e : Matrix α α R}
    {f : Matrix β β R} (he : e * e = e) (hf : f * f = f) (φ : imMod e ≃ₗ[R] imMod f) :
    MatKarIso e f := by
  obtain ⟨h1, h3⟩ := matKarIso_aux he hf φ
  obtain ⟨h2, h4⟩ := matKarIso_aux hf he φ.symm
  exact ⟨_, _, h1, h2, h3, h4⟩

/-- The image of a block-diagonal matrix is the product of the images. -/
def imModFromBlocksEquiv (e : Matrix α α R) (f : Matrix β β R) :
    imMod (fromBlocks e 0 0 f) ≃ₗ[R] imMod e × imMod f where
  toFun y := (⟨y.1 ∘ Sum.inl, by
      obtain ⟨x, hx⟩ := y.2
      exact ⟨x ∘ Sum.inl, by rw [← hx]; simp [vecMul_fromBlocks]⟩⟩,
    ⟨y.1 ∘ Sum.inr, by
      obtain ⟨x, hx⟩ := y.2
      exact ⟨x ∘ Sum.inr, by rw [← hx]; simp [vecMul_fromBlocks]⟩⟩)
  invFun p := ⟨Sum.elim p.1.1 p.2.1, by
      obtain ⟨x₁, hx₁⟩ := p.1.2
      obtain ⟨x₂, hx₂⟩ := p.2.2
      rw [vecMulLin_apply] at hx₁ hx₂
      exact ⟨Sum.elim x₁ x₂, by simp [vecMul_fromBlocks, hx₁, hx₂]⟩⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv y := Subtype.ext (by simp)
  right_inv p := by simp

/-- Every finitely generated projective module is the image of an idempotent matrix. -/
theorem exists_idempotent_of_projective (Q : Type*) [AddCommGroup Q] [Module R Q]
    [Module.Finite R Q] [Module.Projective R Q] :
    ∃ (r : ℕ) (e : Matrix (Fin r) (Fin r) R), e * e = e ∧ Nonempty (Q ≃ₗ[R] imMod e) := by
  obtain ⟨r, π, hπ⟩ := Module.Finite.exists_fin' R Q
  obtain ⟨σ, hσ⟩ := Module.projective_lifting_property π LinearMap.id hπ
  have hσ' : ∀ q, π (σ q) = q := fun q ↦ congrArg (fun g : Q →ₗ[R] Q ↦ g q) hσ
  have hσinj : Function.Injective σ := fun a b h ↦ by rw [← hσ' a, ← hσ' b, h]
  have hP : ∀ x, x ᵥ* repMat (σ ∘ₗ π) = σ (π x) := fun x ↦
    (linearMap_eq_vecMul (σ ∘ₗ π) x).symm
  refine ⟨r, repMat (σ ∘ₗ π), eq_of_vecMul_eq fun x ↦ ?_, ⟨?_⟩⟩
  · rw [← vecMul_vecMul, hP, hP, hσ']
  · refine (LinearEquiv.ofInjective σ hσinj).trans (LinearEquiv.ofEq _ _ ?_)
    ext y
    constructor
    · rintro ⟨q, rfl⟩
      obtain ⟨x, rfl⟩ := hπ q
      exact ⟨x, hP x⟩
    · rintro ⟨x, rfl⟩
      exact ⟨π x, (hP x).symm⟩

end Dictionary


/-! ### Localization of images and Theorem R in matrix form -/

section MatrixForm

open Matrix

variable {S S' : Type u} [Ring S] [Ring S'] {ι : S →+* S'} {w : S}

lemma piMap_vecMul {α β : Type*} [Fintype α] (e : Matrix α β S) (x : α → S) :
    piMap ι β (x ᵥ* e) = piMap ι α x ᵥ* e.map ι :=
  funext fun j ↦ RingHom.map_vecMul ι e x j

variable (ι) in
/-- The localization `imMod e → imMod (e.map ι)`, coefficientwise `ι`. -/
def imModLoc {α : Type*} [Fintype α] (e : Matrix α α S) : imMod e →ₛₗ[ι] imMod (e.map ι) :=
  LinearMap.codRestrict _ ((piMap ι α).comp (imMod e).subtype) fun y ↦ by
    obtain ⟨x, hx⟩ := y.2
    exact ⟨piMap ι α x, by
      simp only [vecMulLin_apply, LinearMap.coe_comp, Function.comp_apply,
        Submodule.coe_subtype, ← hx, piMap_vecMul]⟩

lemma isLocMap_imModLoc (hι : IsCentralLoc ι w) {α : Type*} [Fintype α] (e : Matrix α α S) :
    IsLocMap ι w (imModLoc ι e) := by
  refine ⟨fun y' ↦ ?_, fun y hy ↦ ?_⟩
  · obtain ⟨x', hx'⟩ := y'.2
    obtain ⟨x, n, hx⟩ := (isLocMap_piMap hι α).surj x'
    refine ⟨⟨x ᵥ* e, vecMul_mem_imMod e x⟩, n, Subtype.ext ?_⟩
    change ι w ^ n • (y' : α → S') = piMap ι α (x ᵥ* e)
    rw [piMap_vecMul, ← hx, ← hx', vecMulLin_apply, smul_vecMul]
  · obtain ⟨n, hn⟩ := (isLocMap_piMap hι α).ker y (congrArg Subtype.val hy)
    exact ⟨n, Subtype.ext hn⟩

lemma map_idempotent {α : Type*} [Fintype α] {e : Matrix α α S} (he : e * e = e) :
    e.map ι * e.map ι = e.map ι := by
  rw [← Matrix.map_mul, he]

lemma fromBlocks_idempotent {α β : Type*} [Fintype α] [Fintype β] {e : Matrix α α S'}
    {f : Matrix β β S'} (he : e * e = e) (hf : f * f = f) :
    fromBlocks e 0 0 f * fromBlocks e 0 0 f = fromBlocks e 0 0 f := by
  rw [fromBlocks_multiply]
  simp [he, hf]

/-- An abstract localized projective is the localization of an idempotent matrix. -/
lemma LocProj.exists_idempotent (hι : IsCentralLoc ι w) (E : LocProj ι w) :
    ∃ (r : ℕ) (e : Matrix (Fin r) (Fin r) S), e * e = e ∧
      Nonempty (E.Q' ≃ₗ[S'] imMod (e.map ι)) := by
  obtain ⟨r, e, he, ⟨ψ⟩⟩ := exists_idempotent_of_projective (R := S) E.Q
  exact ⟨r, e, he, ⟨locEquiv hι (E.isLocMap.comp_equiv ψ.symm) (isLocMap_imModLoc hι e)⟩⟩

/-- **Theorem R (abstract matrix form).** Under the hypotheses of `theoremR_abstract`, for every
idempotent matrix `e` over `S'` there are idempotent matrices `e₀, e₁` over `S` with
`(S'^α, e) ⊕ ι(S^{r₁}, e₁) ≅ ι(S^{r₀}, e₀)` as Karoubi objects. -/
theorem theoremR_matrix_abstract [IsNoetherianRing S] (hι : IsCentralLoc ι w) {d : ℕ}
    (hgl : GlobalDimLE S d) {α : Type u} [Fintype α] [DecidableEq α] (e : Matrix α α S')
    (he : e * e = e) :
    ∃ (r₀ r₁ : ℕ) (e₀ : Matrix (Fin r₀) (Fin r₀) S) (e₁ : Matrix (Fin r₁) (Fin r₁) S),
      e₀ * e₀ = e₀ ∧ e₁ * e₁ = e₁ ∧
        MatKarIso (fromBlocks e 0 0 (e₁.map ι)) (e₀.map ι) := by
  have := projective_imMod he
  obtain ⟨E₀, E₁, ⟨φ⟩⟩ := theoremR_abstract hι hgl (imMod e)
  obtain ⟨r₀, e₀, he₀, ⟨ψ₀⟩⟩ := E₀.exists_idempotent hι
  obtain ⟨r₁, e₁, he₁, ⟨ψ₁⟩⟩ := E₁.exists_idempotent hι
  refine ⟨r₀, r₁, e₀, e₁, he₀, he₁, matKarIso_of_linearEquiv
    (fromBlocks_idempotent he (map_idempotent he₁)) (map_idempotent he₀) ?_⟩
  exact (imModFromBlocksEquiv e (e₁.map ι)).trans
    ((((LinearEquiv.refl S' _).prodCongr ψ₁.symm).trans φ).trans ψ₀)

end MatrixForm

/-- `|G| ≠ 0` in a field of characteristic zero. -/
instance instNeZeroNatCard (K : Type*) [Field K] [CharZero K] (G : Type*) [Finite G]
    [Nonempty G] :
    NeZero (Nat.card G : K) :=
  ⟨Nat.cast_ne_zero.mpr Nat.card_pos.ne'⟩

section Final

variable (K : Type u) [Field K] (G : Type u) [Group G] [Fintype G] [NeZero (Nat.card G : K)]

open Matrix in
/-- **Theorem R (matrix form)**, the interface for the Karoubi-level form (N13).

Let `S' = lpRing (n + 1) (K[G])` (`K[G][t₁^±,…,t_{n+1}^±]`, innermost variable `w = t_{n+1}`),
`S = lpRing n (K[G][X])` its faces ring and `faceMap n : S → S'` (`X ↦ w`).  For every idempotent
matrix `e` over `S'` there are idempotent matrices `e₀, e₁` over `S` with
`(S'^α, e) ⊕ (S'^{r₁}, faceMap e₁) ≅ (S'^{r₀}, faceMap e₀)` as Karoubi objects of the matrix
category over `S'` (composition `A ≫ B = A * B`, i.e. maps act by `x ↦ x ᵥ* A`). -/
theorem theoremR_matrix (n : ℕ) {α : Type u} [Fintype α] [DecidableEq α]
    (e : Matrix α α (FullRing K G n)) (he : e * e = e) :
    ∃ (r₀ r₁ : ℕ) (e₀ : Matrix (Fin r₀) (Fin r₀) (FaceRing K G n))
      (e₁ : Matrix (Fin r₁) (Fin r₁) (FaceRing K G n)),
      e₀ * e₀ = e₀ ∧ e₁ * e₁ = e₁ ∧
        MatKarIso (fromBlocks e 0 0 (e₁.map (faceMap n (RingCat.of (MonoidAlgebra K G)))))
          (e₀.map (faceMap n (RingCat.of (MonoidAlgebra K G)))) :=
  theoremR_matrix_abstract (isCentralLoc_faceMap n _) (globalDimLE_faceRing K G n) e he

end Final


/-- Usage at a fibre of `finSuppFreeQG G T` (`K = ℚ`, `Λᵢ = ℚ[G i]`). -/
example (G : ℕ → Type) [∀ i, Group (G i)] [∀ i, Fintype (G i)] (i n m : ℕ)
    (e : Matrix (Fin m) (Fin m) (FullRing ℚ (G i) n)) (he : e * e = e) :
    ∃ (r₀ r₁ : ℕ) (e₀ : Matrix (Fin r₀) (Fin r₀) (FaceRing ℚ (G i) n))
      (e₁ : Matrix (Fin r₁) (Fin r₁) (FaceRing ℚ (G i) n)),
      e₀ * e₀ = e₀ ∧ e₁ * e₁ = e₁ ∧
        MatKarIso (Matrix.fromBlocks e 0 0 (e₁.map (faceMap n (RingCat.of (MonoidAlgebra ℚ (G i))))))
          (e₀.map (faceMap n (RingCat.of (MonoidAlgebra ℚ (G i))))) :=
  theoremR_matrix ℚ (G i) n e he

end HSFormal.LTheory.Reg

end

end _Consolidated_004

-- Source: HSFormal.LTheory.Model.NegK.IntervalDecomp
section _Consolidated_005

@[expose] public section

/-!
# The interval decomposition lemma (NegK level 1, module 2)

`blueprint/negK-proof.md` §2.3, Lemmas 2 and 3.  Pure lattice theory.

**Setting.**  `P : ℤ → ℤ → α` is an *interval family* in a complete modular lattice: `P u v = ⊥`
for `v < u` (`hP₀`) and the intersection rule (H) `P u v ⊓ P u' v' = P (max u u') (min v v')`
(`hP`).  `S P u v = P u (v - 1) ⊔ P (u + 1) v` is the "boundary" of `[u, v]`, and `C` is a family
of relative complements: `Disjoint (C u v) (S P u v)` and `C u v ⊔ S P u v = P u v`
(`exists_compl` provides one in a complemented lattice).

**Lemma 2** (`supIndep_box`, `sup_box`): for all `u, v`, the family `(C J)_{J ⊆ [u, v]}` over the
intervals `J = [a, c]`, `u ≤ a ≤ c ≤ v` (`box u v`) is independent with supremum `P u v`.  No
dimension count is used.  `C_eq_bot`: `C u v = ⊥` whenever `P u v ≤ S P u v`.

**Lemma 3** (window form).  If `P u v ≤ S P u v` whenever `v - u > L` (locality, Lemma 1 with
`L = 2b`), then `D v := ⨆_{u ∈ [v - L, v]} C u v` satisfies `D v ≤ P (v - L) v` (`D_le`),
`P c a ≤ ⨆_{v ∈ [c, a]} D v` (`P_le_sup_D`), and `(D v)_v` is independent on every finite
window (`supIndep_D`), hence (for submodules) independent (`iSupIndep_of_supIndep_Icc`).

**Projections** (`proj`): for an independent family `D : ℤ → Submodule R M` in a semisimple
module, `proj hD v` is a linear projection onto `D v` with (F3) `proj_of_mem`
(`y ∈ D v → proj v' y = if v' = v then y else 0`) and (F1)/(F2) `proj_eq_zero_of_mem_iSup`,
`sum_proj_of_mem_iSup` (for `x ∈ ⨆_{v ∈ s} D v`: `proj v x = 0` off `s`, `x = ∑_{v ∈ s} proj v x`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory.IntervalDecomp

open Finset

/-! ### Two-block independence -/

lemma supIndep_union {ι α : Type*} [Lattice α] [OrderBot α] [IsModularLattice α]
    [DecidableEq ι] {s t : Finset ι} {f : ι → α} (hs : s.SupIndep f) (ht : t.SupIndep f)
    (hst : Disjoint (s.sup f) (t.sup f)) : (s ∪ t).SupIndep f := by
  have h : (univ : Finset Bool).biUnion (fun b ↦ if b then s else t) = s ∪ t := by
    ext x; simp
  rw [← h]
  refine SupIndep.biUnion ?_ fun b _ ↦ ?_
  · rw [supIndep_univ_bool]; simpa using hst.symm
  · cases b <;> simpa

/-! ### Lemma 2 -/

section Lattice

variable {α : Type*} [CompleteLattice α] [IsModularLattice α]

/-- The boundary `S[u,v] = P[u, v-1] ⊔ P[u+1, v]` of the interval `[u, v]`. -/
def S (P : ℤ → ℤ → α) (u v : ℤ) : α := P u (v - 1) ⊔ P (u + 1) v

/-- The intervals `[a, c]` with `u ≤ a ≤ c ≤ v`, as pairs `(a, c)`. -/
def box (u v : ℤ) : Finset (ℤ × ℤ) := (Icc u v ×ˢ Icc u v).filter fun j ↦ j.1 ≤ j.2

lemma mem_box {u v : ℤ} {j : ℤ × ℤ} : j ∈ box u v ↔ u ≤ j.1 ∧ j.1 ≤ j.2 ∧ j.2 ≤ v := by
  simp only [box, mem_filter, mem_product, mem_Icc]; omega

variable {P : ℤ → ℤ → α} (hP₀ : ∀ u v, v < u → P u v = ⊥)
  (hP : ∀ u v u' v', P u v ⊓ P u' v' = P (max u u') (min v v'))

omit [IsModularLattice α] in
include hP in
lemma P_mono {u v u' v' : ℤ} (hu : u' ≤ u) (hv : v ≤ v') : P u v ≤ P u' v' := by
  rw [← inf_eq_left, hP, max_eq_left hu, min_eq_left hv]

omit [IsModularLattice α] in
include hP in
lemma S_le (u v : ℤ) : S P u v ≤ P u v :=
  sup_le (P_mono hP le_rfl (by omega)) (P_mono hP (by omega) le_rfl)

include hP in
/-- Relative complements of the boundaries exist in a complemented modular lattice. -/
lemma exists_compl [ComplementedLattice α] :
    ∃ C : ℤ → ℤ → α, ∀ u v, Disjoint (C u v) (S P u v) ∧ C u v ⊔ S P u v = P u v := by
  choose T hT using fun j : ℤ × ℤ ↦ exists_isCompl (S P j.1 j.2)
  refine ⟨fun u v ↦ P u v ⊓ T (u, v), fun u v ↦ ⟨?_, ?_⟩⟩
  · exact (hT (u, v)).disjoint.symm.mono_left inf_le_right
  · show P u v ⊓ T (u, v) ⊔ S P u v = P u v
    rw [sup_comm, inf_comm, ← sup_inf_assoc_of_le _ (S_le hP u v), (hT (u, v)).sup_eq_top,
      top_inf_eq]

variable {C : ℤ → ℤ → α} (hC₁ : ∀ u v, Disjoint (C u v) (S P u v))
  (hC₂ : ∀ u v, C u v ⊔ S P u v = P u v)

omit [IsModularLattice α] in
include hC₂ in
lemma C_le (u v : ℤ) : C u v ≤ P u v := hC₂ u v ▸ le_sup_left

omit [IsModularLattice α] in
include hC₁ hC₂ in
/-- **Lemma 2(b)**: `C u v = ⊥` when `P u v = S u v`. -/
lemma C_eq_bot {u v : ℤ} (h : P u v ≤ S P u v) : C u v = ⊥ :=
  (hC₁ u v).eq_bot_of_le ((C_le hC₂ u v).trans h)

omit [IsModularLattice α] in
include hP₀ in
lemma box_spec_empty {u v : ℤ} (h : v < u) :
    (box u v).SupIndep (fun j ↦ C j.1 j.2) ∧ (box u v).sup (fun j ↦ C j.1 j.2) = P u v := by
  have : box u v = ∅ := eq_empty_of_forall_notMem fun j hj ↦ by
    have := mem_box.1 hj; omega
  rw [this, hP₀ u v h]
  exact ⟨supIndep_empty _, sup_empty⟩

include hP₀ hP hC₁ hC₂ in
/-- **Lemma 2(a)**, by induction on the length of `[u, v]`. -/
theorem box_spec (n : ℕ) : ∀ u v : ℤ, v + 1 - u ≤ n →
    (box u v).SupIndep (fun j ↦ C j.1 j.2) ∧ (box u v).sup (fun j ↦ C j.1 j.2) = P u v := by
  classical
  induction n with
  | zero => intro u v h; exact box_spec_empty hP₀ (by omega)
  | succ n ih =>
    intro u v h
    rcases lt_trichotomy u v with huv | rfl | huv
    · set f : ℤ × ℤ → α := fun j ↦ C j.1 j.2
      set A := box u (v - 1)
      set A' := box (u + 1) (v - 1)
      set Bv := (Icc (u + 1) v).image fun a ↦ (a, v)
      obtain ⟨hAi, hAs⟩ := ih u (v - 1) (by omega)
      obtain ⟨hA'i, hA's⟩ := ih (u + 1) (v - 1) (by omega)
      obtain ⟨hBi, hBs⟩ := ih (u + 1) v (by omega)
      have h1 : box (u + 1) v = A' ∪ Bv := by
        ext j; simp only [mem_union, mem_box, A', Bv, mem_image, mem_Icc]
        constructor
        · intro hj
          by_cases hjv : j.2 = v
          · exact Or.inr ⟨j.1, ⟨hj.1, by omega⟩, by rw [← hjv]⟩
          · exact Or.inl ⟨hj.1, hj.2.1, by omega⟩
        · rintro (hj | ⟨a, ha, rfl⟩)
          · exact ⟨hj.1, hj.2.1, by omega⟩
          · exact ⟨ha.1, ha.2, le_rfl⟩
      have h2 : box u v = {(u, v)} ∪ (A ∪ Bv) := by
        ext j; simp only [mem_union, mem_singleton, mem_box, A, Bv, mem_image, mem_Icc]
        constructor
        · intro hj
          by_cases hjv : j.2 = v
          · by_cases hju : j.1 = u
            · exact Or.inl (Prod.ext hju hjv)
            · exact Or.inr (Or.inr ⟨j.1, ⟨by omega, by omega⟩, by rw [← hjv]⟩)
          · exact Or.inr (Or.inl ⟨hj.1, hj.2.1, by omega⟩)
        · rintro (rfl | hj | ⟨a, ha, rfl⟩)
          · exact ⟨le_rfl, huv.le, le_rfl⟩
          · exact ⟨hj.1, hj.2.1, by omega⟩
          · exact ⟨by omega, ha.2, le_rfl⟩
      have hd : Disjoint A' Bv := by
        rw [disjoint_left]
        intro j hjA hjB
        obtain ⟨a, -, rfl⟩ := mem_image.1 hjB
        have := mem_box.1 hjA; dsimp only at this; omega
      have hBsub : Bv ⊆ box (u + 1) v := h1 ▸ subset_union_right
      have hA'sub : A' ⊆ box (u + 1) v := h1 ▸ subset_union_left
      have hBind : Bv.SupIndep f := hBi.subset hBsub
      have hdisj1 : Disjoint (A'.sup f) (Bv.sup f) := hBi.disjoint_sup_sup hA'sub hBsub hd
      have hBle : Bv.sup f ≤ P (u + 1) v := hBs ▸ sup_mono hBsub
      have hPsplit : P (u + 1) v = A'.sup f ⊔ Bv.sup f := by rw [← hBs, h1, sup_union]
      have hdisj2 : Disjoint (A.sup f) (Bv.sup f) := by
        rw [hAs, disjoint_iff, ← inf_eq_right.mpr hBle, ← inf_assoc, hP,
          max_eq_right (by omega : u ≤ u + 1), min_eq_left (by omega : v - 1 ≤ v), ← hA's]
        exact disjoint_iff.mp hdisj1
      have hAB : (A ∪ Bv).SupIndep f := supIndep_union hAi hBind hdisj2
      have hABs : (A ∪ Bv).sup f = S P u v := by
        rw [sup_union, hAs, S, hPsplit, ← sup_assoc, hA's,
          sup_eq_left.mpr (P_mono hP (by omega : u ≤ u + 1) le_rfl)]
      rw [h2]
      refine ⟨supIndep_union (supIndep_singleton _ _) hAB ?_, ?_⟩
      · rw [sup_singleton, hABs]; exact hC₁ u v
      · rw [sup_union, sup_singleton, hABs, hC₂]
    · have hb : box u u = {(u, u)} := by
        ext j; simp only [mem_box, mem_singleton]
        constructor
        · intro hj; exact Prod.ext (by omega) (by omega)
        · rintro rfl; exact ⟨le_rfl, le_rfl, le_rfl⟩
      rw [hb, sup_singleton]
      refine ⟨supIndep_singleton _ _, ?_⟩
      have := hC₂ u u
      rwa [S, hP₀ u (u - 1) (by omega), hP₀ (u + 1) u (by omega), sup_bot_eq, sup_bot_eq] at this
    · exact box_spec_empty hP₀ huv

include hP₀ hP hC₁ hC₂ in
theorem supIndep_box (u v : ℤ) : (box u v).SupIndep (fun j ↦ C j.1 j.2) :=
  (box_spec hP₀ hP hC₁ hC₂ (v + 1 - u).toNat u v (by omega)).1

include hP₀ hP hC₁ hC₂ in
theorem sup_box (u v : ℤ) : (box u v).sup (fun j ↦ C j.1 j.2) = P u v :=
  (box_spec hP₀ hP hC₁ hC₂ (v + 1 - u).toNat u v (by omega)).2

/-! ### Lemma 3: the window sums `D v` -/

/-- `D v = ⨆_{u ∈ [v - L, v]} C u v`. -/
def D (C : ℤ → ℤ → α) (L : ℕ) (v : ℤ) : α := (Icc (v - L) v).sup fun u ↦ C u v

omit [IsModularLattice α] in
include hP hC₂ in
lemma D_le (L : ℕ) (v : ℤ) : D C L v ≤ P (v - L) v :=
  Finset.sup_le fun u hu ↦ (C_le hC₂ u v).trans (P_mono hP (mem_Icc.1 hu).1 le_rfl)

variable {L : ℕ} (hloc : ∀ u v, (L : ℤ) < v - u → P u v ≤ S P u v)

include hP₀ hP hC₁ hC₂ hloc in
lemma P_le_sup_D (c a : ℤ) : P c a ≤ (Icc c a).sup (D C L) := by
  rw [← sup_box hP₀ hP hC₁ hC₂]
  refine Finset.sup_le fun j hj ↦ ?_
  obtain ⟨h1, h2, h3⟩ := mem_box.1 hj
  by_cases hj' : (L : ℤ) < j.2 - j.1
  · rw [C_eq_bot hC₁ hC₂ (hloc _ _ hj')]; exact bot_le
  · exact le_trans (Finset.le_sup (f := fun u ↦ C u j.2) (mem_Icc.2 ⟨by omega, h2⟩))
      (Finset.le_sup (f := D C L) (mem_Icc.2 ⟨by omega, h3⟩))

include hP₀ hP hC₁ hC₂ in
lemma supIndep_D (m M : ℤ) : (Icc m M).SupIndep (D C L) := by
  classical
  intro t ht v hv hvt
  set Bl : ℤ → Finset (ℤ × ℤ) := fun v ↦ (Icc (v - L) v).image fun u ↦ (u, v)
  have hD : ∀ v, D C L v = (Bl v).sup fun j ↦ C j.1 j.2 := fun v ↦ by
    simp only [D, Bl, sup_image]; rfl
  have hsub : ∀ v ∈ Icc m M, Bl v ⊆ box (m - L) M := fun v hv j hj ↦ by
    obtain ⟨u, hu, rfl⟩ := mem_image.1 hj
    rw [mem_Icc] at hu hv
    exact mem_box.2 ⟨by omega, hu.2, hv.2⟩
  rw [hD, show t.sup (D C L) = (t.biUnion Bl).sup fun j ↦ C j.1 j.2 by
    rw [sup_biUnion]; exact sup_congr rfl fun v _ ↦ hD v]
  refine (supIndep_box hP₀ hP hC₁ hC₂ _ _).disjoint_sup_sup (hsub v hv) ?_ ?_
  · intro j hj
    obtain ⟨v', hv', hj⟩ := mem_biUnion.1 hj
    exact hsub v' (ht hv') hj
  · rw [disjoint_left]
    intro j hj hj'
    obtain ⟨v', hv', hj'⟩ := mem_biUnion.1 hj'
    obtain ⟨u, -, rfl⟩ := mem_image.1 hj
    obtain ⟨u', -, h⟩ := mem_image.1 hj'
    rw [Prod.ext_iff] at h
    dsimp only at h
    exact hvt (h.2 ▸ hv')

end Lattice

/-! ### Independence and projections for submodules -/

section Module

variable {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]

lemma exists_subset_Icc (s : Finset ℤ) : ∃ N : ℤ, s ⊆ Icc (-N) N := by
  refine ⟨∑ j ∈ s, |j|, fun j hj ↦ ?_⟩
  have := Finset.single_le_sum (f := fun j : ℤ ↦ |j|) (fun j _ ↦ abs_nonneg j) hj
  rw [mem_Icc]
  exact ⟨by linarith [neg_abs_le j], by linarith [le_abs_self j]⟩

lemma iSupIndep_of_supIndep_Icc {D : ℤ → Submodule R M}
    (h : ∀ m M' : ℤ, (Icc m M').SupIndep D) : iSupIndep D := by
  classical
  rw [iSupIndep_iff_finsetSum_eq_zero_imp_eq_zero]
  intro s x hx hsum i hi
  obtain ⟨N, hs⟩ := exists_subset_Icc s
  have hdisj := h (-N) N ((erase_subset i s).trans hs) (hs hi) (notMem_erase i s)
  have hmem : x i ∈ (s.erase i).sup D := by
    have : x i = -∑ j ∈ s.erase i, x j := by
      rw [← add_sum_erase s x hi] at hsum; exact eq_neg_of_add_eq_zero_left hsum
    rw [this, Finset.sup_eq_iSup]
    exact neg_mem (Submodule.sum_mem_biSup fun j hj ↦ hx j (mem_of_mem_erase hj))
  exact (Submodule.disjoint_def.mp hdisj) _ (hx i hi) hmem

variable [IsSemisimpleModule R M] {D : ℤ → Submodule R M} (hD : iSupIndep D)

/-- A chosen complement of `⨆ v, D v`. -/
noncomputable def compl (D : ℤ → Submodule R M) : Submodule R M :=
  (exists_isCompl (⨆ v, D v)).choose

lemma isCompl_compl (D : ℤ → Submodule R M) : IsCompl (⨆ v, D v) (compl D) :=
  (exists_isCompl (⨆ v, D v)).choose_spec

include hD in
lemma isCompl_D (v : ℤ) : IsCompl (D v) ((⨆ (j) (_ : j ≠ v), D j) ⊔ compl D) := by
  refine Disjoint.isCompl_sup_right_of_isCompl_sup_left (hD v) ?_
  rw [← iSup_split_single]
  exact isCompl_compl D

/-- The projection onto `D v` along all other `D v'` and the complement of `⨆ D`. -/
noncomputable def proj (v : ℤ) : M →ₗ[R] M :=
  (D v).subtype ∘ₗ Submodule.projectionOnto _ _ (isCompl_D hD v)

lemma proj_mem (v : ℤ) (x : M) : proj hD v x ∈ D v := by
  simp [proj]

/-- (F3) -/
lemma proj_of_mem {v : ℤ} {y : M} (hy : y ∈ D v) (v' : ℤ) :
    proj hD v' y = if v' = v then y else 0 := by
  split_ifs with h
  · subst h
    exact congrArg Subtype.val (Submodule.projectionOnto_apply_left (isCompl_D hD v') ⟨y, hy⟩)
  · have : y ∈ (⨆ (j) (_ : j ≠ v'), D j) ⊔ compl D :=
      Submodule.mem_sup_left (Submodule.mem_iSup_of_mem v (Submodule.mem_iSup_of_mem (Ne.symm h) hy))
    simp [proj, Submodule.projectionOnto_apply_of_mem_right _ this]

/-- (F1) and (F2) for `x ∈ ⨆_{v ∈ s} D v`. -/
lemma proj_of_mem_iSup {s : Finset ℤ} {x : M} (hx : x ∈ ⨆ v ∈ s, D v) :
    (∀ v ∉ s, proj hD v x = 0) ∧ x = ∑ v ∈ s, proj hD v x := by
  classical
  obtain ⟨μ, rfl⟩ := (Submodule.mem_iSup_finset_iff_exists_sum D x).1 hx
  have key : ∀ v', proj hD v' (∑ v ∈ s, (μ v : M)) = if v' ∈ s then (μ v' : M) else 0 := by
    intro v'
    rw [map_sum]
    simp_rw [proj_of_mem hD (μ _).2 v']
    rw [Finset.sum_ite_eq]
  refine ⟨fun v hv ↦ by rw [key, ite_eq_right hv], ?_⟩
  exact (Finset.sum_congr rfl fun v hv ↦ by rw [key, ite_eq_left hv]).symm

lemma proj_eq_zero_of_mem_iSup {s : Finset ℤ} {x : M} (hx : x ∈ ⨆ v ∈ s, D v) {v : ℤ}
    (hv : v ∉ s) : proj hD v x = 0 :=
  (proj_of_mem_iSup hD hx).1 v hv

lemma sum_proj_of_mem_iSup {s : Finset ℤ} {x : M} (hx : x ∈ ⨆ v ∈ s, D v) :
    ∑ v ∈ s, proj hD v x = x :=
  (proj_of_mem_iSup hD hx).2.symm

end Module

end HSFormal.LTheory.IntervalDecomp

end

end _Consolidated_005

-- Source: HSFormal.LTheory.Model.NegK.LineModule
section _Consolidated_006

@[expose] public section

/-!
# The line module of a bounded matrix (NegK level 1, module 3)

`blueprint/negK-proof.md` §2.1 and §6 steps 1–2, in an abstract form independent of the
category `C_ℤ(B)` (the dictionary to `C_ℤ(finSuppFreeQG G T)` is `FreeQGMat`/`KarDiag`).

For a ring `R` and `R`-modules `V w` (`w : ℤ`), `𝕍 = Π_w V w` is the **full** product (no
finiteness).  A *bounded matrix* is a family `p w' w : V w →ₗ V w'` (target index first, as in
`CZ.Mat`) with `p w' w = 0` for `|w' - w| > b` (`IsBounded p b`).  It acts on `𝕍` by the window
sums `(act p b x) w' = ∑_{w ∈ [w' - b, w' + b]} p w' w (x w)` (`act`), a well-defined `R`-linear
map.  If `p` is idempotent as a matrix (`IsIdem p b`, the entrywise form of `p ≫ p = p`), then
`act p b` is idempotent (`act_act`).

Supports: `suppIcc u v` is the submodule of vectors supported in `[u, v]`; `act` widens supports by
`b` (`act_mem_suppIcc`); `act_single` computes `act` on `Pi.single w x`; `sum_single_of_mem`
reconstructs a vector supported in `[u, v]` from its coordinates.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory.LineModule

open Finset

/-- The window `[w - b, w + b]` (equal to `CZ.window w b`). -/
def win (w : ℤ) (b : ℕ) : Finset ℤ := Icc (w - b) (w + b)

lemma mem_win {w w' : ℤ} {b : ℕ} : w' ∈ win w b ↔ w - b ≤ w' ∧ w' ≤ w + b := mem_Icc

/-- Two finite sums agree when the summand vanishes off the intersection of the ranges. -/
lemma sum_congr_of_zero {M : Type*} [AddCommMonoid M] {s t : Finset ℤ} {f : ℤ → M}
    (h : ∀ w, w ∉ s ∨ w ∉ t → f w = 0) : ∑ w ∈ s, f w = ∑ w ∈ t, f w := by
  rw [← sum_subset (inter_subset_left (s₁ := s) (s₂ := t)) fun w hws hw ↦
      h w (Or.inr fun hwt ↦ hw (mem_inter.2 ⟨hws, hwt⟩)),
    ← sum_subset (inter_subset_right (s₁ := s) (s₂ := t)) fun w hwt hw ↦
      h w (Or.inl fun hws ↦ hw (mem_inter.2 ⟨hws, hwt⟩))]

variable {R : Type*} [Ring R] {V : ℤ → Type*} [∀ w, AddCommGroup (V w)] [∀ w, Module R (V w)]

/-! ### Supports -/

variable (R V) in
/-- Vectors of `𝕍 = Π_w V w` supported in `[u, v]`. -/
def suppIcc (u v : ℤ) : Submodule R (∀ w, V w) where
  carrier := {x | ∀ w, w < u ∨ v < w → x w = 0}
  zero_mem' _ _ := rfl
  add_mem' hx hy w hw := by simp [hx w hw, hy w hw]
  smul_mem' c x hx w hw := by simp [hx w hw]

lemma mem_suppIcc {u v : ℤ} {x : ∀ w, V w} :
    x ∈ suppIcc R V u v ↔ ∀ w, w < u ∨ v < w → x w = 0 := Iff.rfl

lemma suppIcc_mono {u v u' v' : ℤ} (hu : u' ≤ u) (hv : v ≤ v') :
    suppIcc R V u v ≤ suppIcc R V u' v' := fun _ hx w hw ↦ hx w (by omega)

lemma suppIcc_inf (u v u' v' : ℤ) :
    suppIcc R V u v ⊓ suppIcc R V u' v' = suppIcc R V (max u u') (min v v') := by
  ext x
  simp only [Submodule.mem_inf, mem_suppIcc]
  constructor
  · rintro ⟨h, h'⟩ w hw
    rcases hw with hw | hw
    · rcases lt_max_iff.1 hw with hw | hw
      · exact h w (Or.inl hw)
      · exact h' w (Or.inl hw)
    · rcases min_lt_iff.1 hw with hw | hw
      · exact h w (Or.inr hw)
      · exact h' w (Or.inr hw)
  · intro h
    exact ⟨fun w hw ↦ h w (by omega), fun w hw ↦ h w (by omega)⟩

lemma suppIcc_eq_bot {u v : ℤ} (h : v < u) : suppIcc R V u v = ⊥ := by
  rw [eq_bot_iff]
  intro x hx
  exact (Submodule.mem_bot R).2 (funext fun w ↦ hx w (by omega))

lemma single_mem_suppIcc (w : ℤ) (x : V w) : Pi.single w x ∈ suppIcc R V w w := fun w' hw' ↦
  Pi.single_eq_of_ne (by omega) x

/-- A vector supported in `[u, v]` is the sum of its coordinates over any `s ⊇ [u, v]`. -/
lemma sum_single_of_mem {u v : ℤ} {x : ∀ w, V w} (hx : x ∈ suppIcc R V u v) {s : Finset ℤ}
    (hs : Icc u v ⊆ s) : ∑ w ∈ s, Pi.single w (x w) = x := by
  funext w'
  rw [Finset.sum_apply]
  rw [Finset.sum_eq_single w' (fun w _ hw ↦ Pi.single_eq_of_ne' hw _) ?_]
  · exact Pi.single_eq_same w' _
  · intro hw'
    rw [Pi.single_eq_same]
    exact hx w' (by
      by_contra h
      exact hw' (hs (mem_Icc.2 ⟨by omega, by omega⟩)))

/-! ### Bounded matrices and their action -/

/-- `p` has propagation `≤ b`. -/
def IsBounded (p : ∀ w' w, V w →ₗ[R] V w') (b : ℕ) : Prop :=
  ∀ w' w, (b : ℤ) < |w' - w| → p w' w = 0

/-- `p` is idempotent as a matrix: `∑_{w'} p w'' w' ∘ p w' w = p w'' w` (window of `w`). -/
def IsIdem (p : ∀ w' w, V w →ₗ[R] V w') (b : ℕ) : Prop :=
  ∀ w'' w, ∑ w' ∈ win w b, (p w'' w').comp (p w' w) = p w'' w

variable {p : ∀ w' w, V w →ₗ[R] V w'} {b : ℕ}

lemma IsBounded.eq_zero (hb : IsBounded p b) {w' w : ℤ} (h : w ∉ win w' b) : p w' w = 0 :=
  hb w' w (by rw [mem_win] at h; rw [lt_abs]; omega)

lemma IsBounded.eq_zero' (hb : IsBounded p b) {w' w : ℤ} (h : w' ∉ win w b) : p w' w = 0 :=
  hb w' w (by rw [mem_win] at h; rw [lt_abs]; omega)

variable (p b) in
/-- The action `(act p b x) w' = ∑_{w ∈ [w' - b, w' + b]} p w' w (x w)` on the full product. -/
def act : (∀ w, V w) →ₗ[R] (∀ w, V w) :=
  LinearMap.pi fun w' ↦ ∑ w ∈ win w' b, (p w' w).comp (LinearMap.proj w)

lemma act_apply (x : ∀ w, V w) (w' : ℤ) : act p b x w' = ∑ w ∈ win w' b, p w' w (x w) := by
  simp [act]

lemma act_single (hb : IsBounded p b) (w : ℤ) (x : V w) (w' : ℤ) :
    act p b (Pi.single w x) w' = p w' w x := by
  rw [act_apply, Finset.sum_eq_single w (fun w'' _ h ↦ by rw [Pi.single_eq_of_ne h, map_zero])]
  · rw [Pi.single_eq_same]
  · intro hw; rw [hb.eq_zero hw, LinearMap.zero_apply]

lemma act_mem_suppIcc {u v : ℤ} {x : ∀ w, V w} (hx : x ∈ suppIcc R V u v) :
    act p b x ∈ suppIcc R V (u - b) (v + b) := by
  intro w' hw'
  rw [act_apply]
  refine Finset.sum_eq_zero fun w hw ↦ ?_
  rw [mem_win] at hw
  rw [hx w (by omega), map_zero]

lemma act_act (hb : IsBounded p b) (hp : IsIdem p b) (x : ∀ w, V w) :
    act p b (act p b x) = act p b x := by
  funext w''
  simp only [act_apply, map_sum]
  have h1 : ∀ w' ∈ win w'' b, ∑ w ∈ win w' b, p w'' w' (p w' w (x w)) =
      ∑ w ∈ win w'' (2 * b), p w'' w' (p w' w (x w)) := fun w' hw' ↦
    sum_congr_of_zero fun w hw ↦ by
      have : w ∉ win w' b := by
        rcases hw with hw | hw
        · exact hw
        · rw [mem_win] at hw hw' ⊢; push_cast at hw; omega
      rw [hb.eq_zero this, LinearMap.zero_apply, map_zero]
  rw [Finset.sum_congr rfl h1, Finset.sum_comm]
  have h2 : ∀ w ∈ win w'' (2 * b), ∑ w' ∈ win w'' b, p w'' w' (p w' w (x w)) =
      p w'' w (x w) := fun w _ ↦ by
    rw [← hp w'' w, LinearMap.coe_sum, Finset.sum_apply]
    refine sum_congr_of_zero fun w' hw' ↦ ?_
    rcases hw' with hw' | hw'
    · rw [hb.eq_zero hw', LinearMap.zero_apply]
    · rw [hb.eq_zero' hw', LinearMap.zero_apply, map_zero]
  rw [Finset.sum_congr rfl h2]
  refine sum_congr_of_zero fun w hw ↦ ?_
  have : w ∉ win w'' b := by
    rcases hw with hw | hw
    · rw [mem_win] at hw ⊢; push_cast at hw; omega
    · exact hw
  rw [hb.eq_zero this, LinearMap.zero_apply]

end HSFormal.LTheory.LineModule

end

end _Consolidated_006

-- Source: HSFormal.LTheory.Model.NegK.TwoFlag
section _Consolidated_007

@[expose] public section

/-!
# The two-flag splitting of a bounded idempotent (NegK level 1, module 4)

`blueprint/negK-proof.md` §2.1–2.4 and §6, for one fibre, in the abstract setting of
`LineModule`: a ring `R`, modules `V w` (`w : ℤ`) with `𝕍 = Π_w V w` semisimple, and a bounded
(`IsBounded p b`) idempotent (`IsIdem p b`) matrix `p w' w : V w →ₗ V w'` with action
`p̂ = act p b` on `𝕍`.

* `P u v = 𝕍_{[u,v]} ∩ ker (p̂ - 1)` is an interval family (`P_empty`, `P_inf`, rule (H)).
* **Lemma 1** (`P_local`): `P u v ≤ P u (v-1) ⊔ P (u+1) v` when `v - u > 2b`.
* `C` (two-flag complements, `IntervalDecomp.exists_compl`), `Dw v = ⨆_{u ∈ [v-2b, v]} C u v`
  (independent: `iSupIndep_D`; `P c a ≤ ⨆_{v ∈ [c,a]} Dw v`: `P_le_iSup_D`), the projections
  `π v` onto `Dw v` (`IntervalDecomp.proj`) and an idempotent `eproj v` of `𝕍` with image `Dw v`
  (a projection along a complement; semisimplicity).
* The blocks `A v u w x = (π_v (p̂ δ_w x))_u` (`α`) and `Bm w v u y = (e_v δ_u y)_w` (`β`, and
  also the diagonal idempotent `d_v`).
* `exists_blocks`: the bounds (`A v u w = 0` for `|v - w| > b`, `Bm w v u = 0` for
  `w ∉ [v - 2b, v]`) and the three identities `∑ β α = p` (I1), `∑ α β = δ_{v v'} d_v` (I2),
  `d_v² = d_v` (I3), stated blockwise.

**Deviation from blueprint §6.**  `e v` is a projection of all of `𝕍` onto `Dw v` (not of the
finite product `𝕎 v`); only `e v|_{Dw v} = id` and `range (e v) ⊆ Dw v` are used, so no
restriction to `𝕎 v` is needed.  `π v` is a projection of all of `𝕍` (along the other `Dw v'`
and a complement of `⨆ Dw`), so `P_fin` never appears.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory.TwoFlag

open Finset LineModule

variable {R : Type*} [Ring R] {V : ℤ → Type*} [∀ w, AddCommGroup (V w)] [∀ w, Module R (V w)]
  {p : ∀ w' w, V w →ₗ[R] V w'} {b : ℕ}

variable (p b) in
/-- The `p̂`-fixed vectors. -/
def fixed : Submodule R (∀ w, V w) := LinearMap.ker (act p b - LinearMap.id)

lemma mem_fixed {x : ∀ w, V w} : x ∈ fixed p b ↔ act p b x = x := by
  simp [fixed, sub_eq_zero]

variable (p b) in
/-- The interval family `P[u, v] = 𝕍_{[u,v]} ∩ ker (p̂ - 1)`. -/
def P (u v : ℤ) : Submodule R (∀ w, V w) := suppIcc R V u v ⊓ fixed p b

lemma P_empty (u v : ℤ) (h : v < u) : P p b u v = ⊥ := by
  rw [P, suppIcc_eq_bot h, bot_inf_eq]

lemma P_inf (u v u' v' : ℤ) : P p b u v ⊓ P p b u' v' = P p b (max u u') (min v v') := by
  rw [P, P, P, ← suppIcc_inf, inf_inf_inf_comm, inf_idem]

lemma act_mem_P (hb : IsBounded p b) (hp : IsIdem p b) {u v : ℤ} {x : ∀ w, V w}
    (hx : x ∈ suppIcc R V u v) : act p b x ∈ P p b (u - b) (v + b) :=
  ⟨act_mem_suppIcc hx, mem_fixed.2 (act_act hb hp x)⟩

/-- **Lemma 1 (locality).** -/
lemma P_local (hb : IsBounded p b) (hp : IsIdem p b) (u v : ℤ) (h : ((2 * b : ℕ) : ℤ) < v - u) :
    P p b u v ≤ IntervalDecomp.S (P p b) u v := by
  intro y ⟨hys, hyf⟩
  rw [SetLike.mem_coe, mem_fixed] at hyf
  push_cast at h
  set m : ℤ := u + b
  set y' : ∀ w, V w := fun w ↦ if w ≤ m then y w else 0
  have hy's : y' ∈ suppIcc R V u m := fun w hw ↦ by
    simp only [y']
    split_ifs with h'
    · exact hys w (by omega)
    · rfl
  have hy''s : y - y' ∈ suppIcc R V (m + 1) v := fun w hw ↦ by
    simp only [y', Pi.sub_apply]
    split_ifs with h'
    · exact sub_self _
    · rw [hys w (by omega), sub_zero]
  have hsum : act p b y' + act p b (y - y') = y := by
    rw [← map_add, add_sub_cancel, hyf]
  have h₁s := act_mem_suppIcc (p := p) (b := b) hy's
  have h₂s := act_mem_suppIcc (p := p) (b := b) hy''s
  have h₁ : act p b y' ∈ P p b u (v - 1) := by
    refine ⟨fun w hw ↦ ?_, mem_fixed.2 (act_act hb hp _)⟩
    rcases hw with hw | hw
    · rw [eq_sub_of_add_eq hsum, Pi.sub_apply, hys w (Or.inl hw), h₂s w (Or.inl (by omega)),
        sub_zero]
    · exact h₁s w (Or.inr (by omega))
  have h₂ : act p b (y - y') ∈ P p b (u + 1) v := by
    refine ⟨fun w hw ↦ ?_, mem_fixed.2 (act_act hb hp _)⟩
    rcases hw with hw | hw
    · exact h₂s w (Or.inl (by omega))
    · rw [eq_sub_of_add_eq' hsum, Pi.sub_apply, hys w (Or.inr hw), h₁s w (Or.inr (by omega)),
        sub_zero]
  rw [← hsum]
  exact Submodule.add_mem_sup h₁ h₂

/-! ### The two-flag decomposition (semisimple case) -/

section Semisimple

variable [IsSemisimpleModule R (∀ w, V w)]

variable (p b) in
/-- Chosen two-flag complements: `C u v ⊕ (P[u, v-1] + P[u+1, v]) = P[u, v]`. -/
noncomputable def C : ℤ → ℤ → Submodule R (∀ w, V w) :=
  (IntervalDecomp.exists_compl (P_inf (p := p) (b := b))).choose

lemma C_spec₁ (u v : ℤ) : Disjoint (C p b u v) (IntervalDecomp.S (P p b) u v) :=
  ((IntervalDecomp.exists_compl (P_inf (p := p) (b := b))).choose_spec u v).1

lemma C_spec₂ (u v : ℤ) : C p b u v ⊔ IntervalDecomp.S (P p b) u v = P p b u v :=
  ((IntervalDecomp.exists_compl (P_inf (p := p) (b := b))).choose_spec u v).2

variable (p b) in
/-- `Dw v = ⨆_{u ∈ [v - 2b, v]} C u v`. -/
noncomputable def Dw (v : ℤ) : Submodule R (∀ w, V w) := IntervalDecomp.D (C p b) (2 * b) v

lemma Dw_le_P (v : ℤ) : Dw p b v ≤ P p b (v - ((2 * b : ℕ) : ℤ)) v :=
  IntervalDecomp.D_le P_inf C_spec₂ (2 * b) v

lemma Dw_le_supp (v : ℤ) : Dw p b v ≤ suppIcc R V (v - 2 * b) v := by
  have := (Dw_le_P (p := p) (b := b) v).trans inf_le_left
  push_cast at this
  exact this

lemma Dw_le_fixed (v : ℤ) : Dw p b v ≤ fixed p b :=
  (Dw_le_P v).trans inf_le_right

lemma iSupIndep_D : iSupIndep (Dw p b) :=
  IntervalDecomp.iSupIndep_of_supIndep_Icc fun m M ↦
    IntervalDecomp.supIndep_D P_empty P_inf C_spec₁ C_spec₂ m M

lemma P_le_iSup_D (hb : IsBounded p b) (hp : IsIdem p b) (c a : ℤ) :
    P p b c a ≤ ⨆ v ∈ Icc c a, Dw p b v := by
  rw [← Finset.sup_eq_iSup]
  exact IntervalDecomp.P_le_sup_D P_empty P_inf C_spec₁ C_spec₂ (P_local hb hp) c a

variable (p b) in
/-- The projection `π v` onto `Dw v` (along the other `Dw v'`). -/
noncomputable def π (v : ℤ) : (∀ w, V w) →ₗ[R] (∀ w, V w) :=
  IntervalDecomp.proj (iSupIndep_D (p := p) (b := b)) v

lemma π_mem (v : ℤ) (x : ∀ w, V w) : π p b v x ∈ Dw p b v := IntervalDecomp.proj_mem _ v x

variable (p b) in
/-- An idempotent of `𝕍` with image `Dw v`. -/
noncomputable def eproj (v : ℤ) : (∀ w, V w) →ₗ[R] (∀ w, V w) :=
  (Dw p b v).subtype ∘ₗ
    Submodule.projectionOnto _ _ (exists_isCompl (Dw p b v)).choose_spec

lemma eproj_mem (v : ℤ) (x : ∀ w, V w) : eproj p b v x ∈ Dw p b v := by
  simp [eproj]

lemma eproj_of_mem {v : ℤ} {y : ∀ w, V w} (hy : y ∈ Dw p b v) : eproj p b v y = y := by
  exact congrArg Subtype.val
    (Submodule.projectionOnto_apply_left (exists_isCompl (Dw p b v)).choose_spec ⟨y, hy⟩)

variable (p b) in
/-- The blocks of `α`: `A v u w x = (π_v (p̂ δ_w x))_u`. -/
noncomputable def A (v u w : ℤ) : V w →ₗ[R] V u :=
  LinearMap.proj u ∘ₗ π p b v ∘ₗ act p b ∘ₗ LinearMap.single R V w

variable (p b) in
/-- The blocks of `β` (and of the diagonal idempotent): `Bm w v u y = (e_v δ_u y)_w`. -/
noncomputable def Bm (w v u : ℤ) : V u →ₗ[R] V w :=
  LinearMap.proj w ∘ₗ eproj p b v ∘ₗ LinearMap.single R V u

lemma A_apply (v u w : ℤ) (x : V w) : A p b v u w x = π p b v (act p b (Pi.single w x)) u := rfl

lemma Bm_apply (w v u : ℤ) (y : V u) : Bm p b w v u y = eproj p b v (Pi.single u y) w := rfl

/-- (F5): `α` has propagation `≤ b`. -/
lemma A_eq_zero (hb : IsBounded p b) (hp : IsIdem p b) {v u w : ℤ} (h : (b : ℤ) < |v - w|) :
    A p b v u w = 0 := by
  ext x
  rw [A_apply, LinearMap.zero_apply]
  have hmem := P_le_iSup_D hb hp (w - b) (w + b) (act_mem_P hb hp (single_mem_suppIcc w x))
  rw [π, IntervalDecomp.proj_eq_zero_of_mem_iSup _ hmem (by rw [mem_Icc]; rw [lt_abs] at h; omega)]
  rfl

/-- (F4): `β` has propagation `≤ 2b`. -/
lemma Bm_eq_zero {w v u : ℤ} (h : w < v - 2 * b ∨ v < w) : Bm p b w v u = 0 := by
  ext y
  rw [Bm_apply, LinearMap.zero_apply]
  exact Dw_le_supp v (eproj_mem v _) w h

/-- (I1): `∑_v β_{w', v} α_{v, w} = p_{w', w}`. -/
lemma sum_Bm_A (hb : IsBounded p b) (hp : IsIdem p b) (w' w : ℤ) {s : Finset ℤ}
    (hs : win w b ⊆ s) :
    ∑ v ∈ s, ∑ u ∈ Icc (v - 2 * b) v, (Bm p b w' v u).comp (A p b v u w) = p w' w := by
  ext x
  set y := act p b (Pi.single w x) with hy_def
  have hy : y ∈ ⨆ v ∈ Icc (w - b) (w + b), Dw p b v :=
    P_le_iSup_D hb hp (w - b) (w + b) (act_mem_P hb hp (single_mem_suppIcc w x))
  have key : ∀ v : ℤ,
      ∑ u ∈ Icc (v - 2 * b) v, Bm p b w' v u (A p b v u w x) = π p b v y w' := by
    intro v
    simp only [Bm_apply, A_apply, ← hy_def]
    rw [← Finset.sum_apply, ← map_sum,
      sum_single_of_mem (Dw_le_supp v (π_mem v y)) subset_rfl, eproj_of_mem (π_mem v y)]
  have hsum : ∑ v ∈ s, π p b v y = y := by
    rw [sum_congr_of_zero (t := Icc (w - b) (w + b)) fun v hv ↦ ?_]
    · exact IntervalDecomp.sum_proj_of_mem_iSup _ hy
    · refine IntervalDecomp.proj_eq_zero_of_mem_iSup _ hy ?_
      rcases hv with hv | hv
      · exact fun h ↦ hv (hs h)
      · exact hv
  simp only [LinearMap.coe_sum, Finset.sum_apply, LinearMap.comp_apply, key]
  rw [← Finset.sum_apply, hsum, hy_def, act_single hb w x w']

/-- (I2): `∑_w α_{v', w} β_{w, v} = δ_{v v'} d_v`. -/
lemma sum_A_Bm (v' v u' u : ℤ) {s : Finset ℤ} (hs : Icc (v - 2 * b) v ⊆ s) :
    ∑ w ∈ s, (A p b v' u' w).comp (Bm p b w v u) = if v' = v then Bm p b u' v u else 0 := by
  ext x
  have hzD : eproj p b v (Pi.single u x) ∈ Dw p b v := eproj_mem v _
  have key : ∑ w ∈ s, A p b v' u' w (Bm p b w v u x) = π p b v' (eproj p b v (Pi.single u x)) u' := by
    simp only [A_apply, Bm_apply]
    rw [← Finset.sum_apply, ← map_sum, ← map_sum, sum_single_of_mem (Dw_le_supp v hzD) hs,
      mem_fixed.1 (Dw_le_fixed v hzD)]
  simp only [LinearMap.coe_sum, Finset.sum_apply, LinearMap.comp_apply]
  rw [key, π, IntervalDecomp.proj_of_mem _ hzD v']
  split_ifs <;> rfl

/-- (I3): `d_v² = d_v`. -/
lemma sum_Bm_Bm (v u'' u : ℤ) :
    ∑ u' ∈ Icc (v - 2 * b) v, (Bm p b u'' v u').comp (Bm p b u' v u) = Bm p b u'' v u := by
  ext x
  have hzD : eproj p b v (Pi.single u x) ∈ Dw p b v := eproj_mem v _
  simp only [LinearMap.coe_sum, Finset.sum_apply, LinearMap.comp_apply, Bm_apply]
  rw [← Finset.sum_apply, ← map_sum, sum_single_of_mem (Dw_le_supp v hzD) subset_rfl,
    eproj_of_mem hzD]

/-- **The two-flag blocks** (one fibre of Theorem A): blocks `A` of `α` (propagation `≤ b`) and
`B` of `β` / of the diagonal idempotent (supported in `w ∈ [v - 2b, v]`) with
(I1) `∑_v ∑_u B w' v u ∘ A v u w = p w' w`, (I2) `∑_w A v' u' w ∘ B w v u = δ_{v' v} B u' v u`,
(I3) `∑_{u'} B u'' v u' ∘ B u' v u = B u'' v u`. -/
theorem exists_blocks (hb : IsBounded p b) (hp : IsIdem p b) :
    ∃ (A : ℤ → ∀ u w : ℤ, V w →ₗ[R] V u) (B : ∀ w : ℤ, ℤ → ∀ u : ℤ, V u →ₗ[R] V w),
      (∀ v u w : ℤ, (b : ℤ) < |v - w| → A v u w = 0) ∧
      (∀ w v u : ℤ, w < v - 2 * b ∨ v < w → B w v u = 0) ∧
      (∀ (w' w : ℤ) (s : Finset ℤ), win w b ⊆ s →
        ∑ v ∈ s, ∑ u ∈ Icc (v - 2 * b) v, (B w' v u).comp (A v u w) = p w' w) ∧
      (∀ (v' v u' u : ℤ) (s : Finset ℤ), Icc (v - 2 * b) v ⊆ s →
        ∑ w ∈ s, (A v' u' w).comp (B w v u) = if v' = v then B u' v u else 0) ∧
      (∀ v u'' u : ℤ, ∑ u' ∈ Icc (v - 2 * b) v, (B u'' v u').comp (B u' v u) = B u'' v u) :=
  ⟨A p b, Bm p b, fun _ _ _ h ↦ A_eq_zero hb hp h, fun _ _ _ h ↦ Bm_eq_zero h,
    fun w' w _ hs ↦ sum_Bm_A hb hp w' w hs, fun v' v u' u _ hs ↦ sum_A_Bm v' v u' u hs,
    fun v u'' u ↦ sum_Bm_Bm v u'' u⟩

end Semisimple

end HSFormal.LTheory.TwoFlag

end

end _Consolidated_007

-- Source: HSFormal.LTheory.SymmetricComplex
section _Consolidated_008

@[expose] public section

/-!
# Strictly symmetric Poincaré complexes (L-theory module M1)

Ranicki's transposition `(Tφ)_r = (-1)^{r(N-r)} φ_{N-r}^*` (manuscript l. 245–253) on chain maps
`φ : C^{N-*} ⟶ D`, with the sign conventions of `Compression.lean`
(`δ_r = (-1)^r d^*_{N-r+1}`).  Strictly symmetric `N`-dimensional Poincaré complexes are encoded in
the Karoubi model of `blueprint/L-theory-design.md` §2.2: a complex `C` in `V` with a chain
idempotent `p` (an object of `Kar (ChainComplex V ℤ) ≌ ChainComplex (Kar V) ℤ`), a Kar-morphism
`φ : (C^{N-*}, p^*) ⟶ (C, p)` with `Tφ = φ`, which is a chain homotopy equivalence in `Kar V`.
Over `ℚ`, strict symmetry loses nothing (design §2.1, manuscript l. 266–275): symmetric
homotopies are obtained by averaging with the transpose (`symmHomotopy`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] (J : StrictInvolution V) (N : ℤ)

section Lemmas

lemma negOnePow_eq_of_eq {a b : ℤ} (k : ℤ) (h : a = b + 2 * k) : a.negOnePow = b.negOnePow := by
  rw [h, Int.negOnePow_add, Int.negOnePow_two_mul, mul_one]

omit [Preadditive V] in
lemma eqToHom_naturality₂ {X Y : ℤ → V} (F : ∀ i j, X i ⟶ Y j) {a a' b b' : ℤ} (ha : a = a')
    (hb : b = b') : F a b ≫ eqToHom (congrArg Y hb) = eqToHom (congrArg X ha) ≫ F a' b' := by
  subst ha hb; simp

lemma f_comp_eqToHom {C D : ChainComplex V ℤ} (f : C ⟶ D) {a b : ℤ} (h : a = b) :
    f.f a ≫ eqToHom (congrArg D.X h) = eqToHom (congrArg C.X h) ≫ f.f b := by
  subst h; simp

lemma star_eqToHom {X Y : V} (h : X = Y) : J.star (eqToHom h) = eqToHom h.symm := by
  subst h; simp

lemma star_rat_smul [Linear ℚ V] {X Y : V} (q : ℚ) (f : X ⟶ Y) : J.star (q • f) = q • J.star f :=
  map_rat_smul (J.starHom X Y) q f

lemma units_smul_rat_smul [Linear ℚ V] {X Y : V} (u : ℤˣ) (q : ℚ) (f : X ⟶ Y) :
    u • q • f = q • u • f := by
  rcases Int.units_eq_one_or u with rfl | rfl <;> simp

/-- Transport a homotopy along equalities of its endpoints, keeping `hom`. -/
@[simps]
def homotopyCongr {ι : Type*} {c : ComplexShape ι} {C D : HomologicalComplex V c}
    {f g f' g' : C ⟶ D} (H : Homotopy f g) (hf : f = f') (hg : g = g') : Homotopy f' g' where
  hom := H.hom
  zero := H.zero
  comm i := by subst hf hg; exact H.comm i

variable {C D : ChainComplex V ℤ}

@[simp]
lemma dualHom_add (f g : C ⟶ D) : dualHom J N (f + g) = dualHom J N f + dualHom J N g := by
  ext; simp [J.star_add]

@[simp]
lemma dualHom_zero : dualHom J N (0 : C ⟶ D) = 0 := by ext; simp

@[simp]
lemma dualHom_neg (f : C ⟶ D) : dualHom J N (-f) = -dualHom J N f := by ext; simp

@[simp]
lemma dualHom_smul [Linear ℚ V] (q : ℚ) (f : C ⟶ D) : dualHom J N (q • f) = q • dualHom J N f := by
  ext; simp [star_rat_smul]

end Lemmas

section Transpose

/-- The bidual chain isomorphism `C^{N-(N-*)} ≅ C`, multiplication by `ε_r = (-1)^{r(N-r)}` in
degree `r` (l. 251–253). -/
def bidual (C : ChainComplex V ℤ) : dualComplex J N (dualComplex J N C) ≅ C :=
  Hom.isoOfComponents
    (fun r ↦
      { hom := (r * (N - r)).negOnePow • eqToHom (congrArg C.X (sub_sub_cancel N r))
        inv := (r * (N - r)).negOnePow • eqToHom (congrArg C.X (sub_sub_cancel N r)).symm
        hom_inv_id := by simp [smul_smul]
        inv_hom_id := by simp [smul_smul] })
    (fun r r' h ↦ by
      obtain rfl : r = r' + 1 := by simp at h; omega
      simp only [J.star_units_smul, J.star_star, Linear.units_smul_comp,
        Linear.comp_units_smul, smul_smul]
      rw [eqToHom_naturality₂ C.d (sub_sub_cancel N (r' + 1)) (sub_sub_cancel N r')]
      congr 1
      rw [← Int.negOnePow_add, ← Int.negOnePow_add]
      exact negOnePow_eq_of_eq (-(r' + 1)) (by ring))

@[simp]
lemma bidual_hom_f (C : ChainComplex V ℤ) (r : ℤ) :
    (bidual J N C).hom.f r =
      (r * (N - r)).negOnePow • eqToHom (congrArg C.X (sub_sub_cancel N r)) := rfl

@[simp]
lemma bidual_inv_f (C : ChainComplex V ℤ) (r : ℤ) :
    (bidual J N C).inv.f r =
      (r * (N - r)).negOnePow • eqToHom (congrArg C.X (sub_sub_cancel N r)).symm := rfl

/-- Naturality of the bidual isomorphism. -/
@[reassoc]
lemma dualHom_dualHom_comp_bidual_hom {C D : ChainComplex V ℤ} (f : C ⟶ D) :
    dualHom J N (dualHom J N f) ≫ (bidual J N D).hom = (bidual J N C).hom ≫ f := by
  ext r
  simp only [comp_f, dualHom_f, J.star_star, bidual_hom_f, Linear.comp_units_smul,
    Linear.units_smul_comp]
  rw [f_comp_eqToHom f (sub_sub_cancel N r)]

/-- The triangle identity `ε_r ε_{N-r} = 1` of the bidual isomorphism. -/
@[reassoc (attr := simp)]
lemma dualHom_bidual_hom_comp_bidual_hom (C : ChainComplex V ℤ) :
    dualHom J N (bidual J N C).hom ≫ (bidual J N (dualComplex J N C)).hom = 𝟙 _ := by
  ext r
  simp only [comp_f, dualHom_f, bidual_hom_f, J.star_units_smul, star_eqToHom,
    Linear.units_smul_comp, Linear.comp_units_smul, eqToHom_trans, smul_smul, id_f]
  rw [← Int.negOnePow_add, show r * (N - r) + (N - r) * (N - (N - r)) = 2 * (r * (N - r)) by ring,
    Int.negOnePow_two_mul, one_smul, eqToHom_refl]

@[reassoc]
lemma dualHom_bidual_hom_f_comp_bidual_hom_f (C : ChainComplex V ℤ) (r : ℤ) :
    (dualHom J N (bidual J N C).hom).f r ≫ (bidual J N (dualComplex J N C)).hom.f r = 𝟙 _ := by
  rw [← comp_f, dualHom_bidual_hom_comp_bidual_hom, id_f]

/-- Ranicki's transposition of `φ : C^{N-*} ⟶ D`: `Tφ = φ^{N-*} ≫ ε : D^{N-*} ⟶ C`, i.e.
`(Tφ)_r = (-1)^{r(N-r)} φ_{N-r}^*` (l. 247). -/
def transposeHom {C D : ChainComplex V ℤ} (φ : dualComplex J N C ⟶ D) : dualComplex J N D ⟶ C :=
  dualHom J N φ ≫ (bidual J N C).hom

variable {J N} {C D : ChainComplex V ℤ}

lemma transposeHom_f (φ : dualComplex J N C ⟶ D) (r : ℤ) :
    (transposeHom J N φ).f r = (r * (N - r)).negOnePow •
      (J.star (φ.f (N - r)) ≫ eqToHom (congrArg C.X (sub_sub_cancel N r))) := by
  simp [transposeHom]

lemma transposeHom_f_eq_transposeFamily (φ : dualComplex J N C ⟶ C) (r : ℤ) :
    (transposeHom J N φ).f r = transposeFamily J N C.X (fun s ↦ φ.f s) r :=
  transposeHom_f φ r

/-- `T² = 1` (l. 253). -/
@[simp]
lemma transposeHom_transposeHom (φ : dualComplex J N C ⟶ D) :
    transposeHom J N (transposeHom J N φ) = φ := by
  simp only [transposeHom, dualHom_comp, assoc, dualHom_dualHom_comp_bidual_hom,
    dualHom_bidual_hom_comp_bidual_hom_assoc]

lemma transposeHom_injective : Function.Injective (transposeHom J N : (dualComplex J N C ⟶ D) → _) :=
  fun φ φ' h ↦ by rw [← transposeHom_transposeHom φ, h, transposeHom_transposeHom]

/-- `T(a^* φ g) = g^* (Tφ) a`. -/
lemma transposeHom_comp {C' D' : ChainComplex V ℤ} (a : C ⟶ C') (φ : dualComplex J N C ⟶ D)
    (g : D ⟶ D') :
    transposeHom J N (dualHom J N a ≫ φ ≫ g) = dualHom J N g ≫ transposeHom J N φ ≫ a := by
  simp only [transposeHom, dualHom_comp, assoc, dualHom_dualHom_comp_bidual_hom]

/-- `T(f φ f^*) = f (Tφ) f^*` (l. 253), diagrammatically. -/
lemma transposeHom_conj {C' : ChainComplex V ℤ} (f : C ⟶ C') (φ : dualComplex J N C ⟶ C) :
    transposeHom J N (dualHom J N f ≫ φ ≫ f) = dualHom J N f ≫ transposeHom J N φ ≫ f :=
  transposeHom_comp f φ f

@[simp]
lemma transposeHom_add (φ φ' : dualComplex J N C ⟶ D) :
    transposeHom J N (φ + φ') = transposeHom J N φ + transposeHom J N φ' := by
  simp [transposeHom]

@[simp]
lemma transposeHom_neg (φ : dualComplex J N C ⟶ D) :
    transposeHom J N (-φ) = -transposeHom J N φ := by
  simp [transposeHom]

@[simp]
lemma transposeHom_zero : transposeHom J N (0 : dualComplex J N C ⟶ D) = 0 := by
  simp [transposeHom]

@[simp]
lemma transposeHom_smul [Linear ℚ V] (q : ℚ) (φ : dualComplex J N C ⟶ D) :
    transposeHom J N (q • φ) = q • transposeHom J N φ := by
  simp [transposeHom]

variable (J N) in
/-- Strict symmetry `Tφ = φ` (l. 253). -/
def IsStrictSymm (φ : dualComplex J N C ⟶ C) : Prop :=
  transposeHom J N φ = φ

lemma IsStrictSymm.conj {C' : ChainComplex V ℤ} {φ : dualComplex J N C ⟶ C}
    (h : IsStrictSymm J N φ) (f : C ⟶ C') : IsStrictSymm J N (dualHom J N f ≫ φ ≫ f) := by
  rw [IsStrictSymm, transposeHom_conj, h]

lemma IsStrictSymm.add {φ φ' : dualComplex J N C ⟶ C} (h : IsStrictSymm J N φ)
    (h' : IsStrictSymm J N φ') : IsStrictSymm J N (φ + φ') := by
  rw [IsStrictSymm, transposeHom_add, h, h']

lemma IsStrictSymm.neg {φ : dualComplex J N C ⟶ C} (h : IsStrictSymm J N φ) :
    IsStrictSymm J N (-φ) := by
  rw [IsStrictSymm, transposeHom_neg, h]

variable (J N) in
/-- The symmetrization `(φ + Tφ)/2` (l. 271). -/
def symmetrize [Linear ℚ V] (φ : dualComplex J N C ⟶ C) : dualComplex J N C ⟶ C :=
  (1 / 2 : ℚ) • (φ + transposeHom J N φ)

lemma isStrictSymm_symmetrize [Linear ℚ V] (φ : dualComplex J N C ⟶ C) :
    IsStrictSymm J N (symmetrize J N φ) := by
  simp [IsStrictSymm, symmetrize, add_comm]

lemma IsStrictSymm.symmetrize_eq [Linear ℚ V] {φ : dualComplex J N C ⟶ C}
    (h : IsStrictSymm J N φ) : symmetrize J N φ = φ := by
  rw [symmetrize, show transposeHom J N φ = φ from h, ← two_smul ℚ φ, smul_smul]; norm_num

end Transpose

section HomotopyTranspose

variable {J N} {C D : ChainComplex V ℤ}

variable (J N) in
/-- Ranicki's `T` on degree-`(N+1)` elements of the Hom complex `M(C)` (l. 262–266):
`(Th)_{r,r'} = (-1)^{r+1} ε_{r'} h_{N-r',N-r}^*`; for `r' = r+1` the sign is `(-1)^{r'(N+1-r')}`. -/
def transposeHomFamily (h : ∀ i j, (dualComplex J N C).X i ⟶ D.X j) :
    ∀ i j, (dualComplex J N D).X i ⟶ C.X j :=
  fun r r' ↦ (r + 1).negOnePow • J.star (h (N - r') (N - r)) ≫ (bidual J N C).hom.f r'

variable (J N) in
/-- The transpose of a homotopy `φ ≃ φ'` is a homotopy `Tφ ≃ Tφ'`. -/
def transposeHomotopy {φ φ' : dualComplex J N C ⟶ D} (H : Homotopy φ φ') :
    Homotopy (transposeHom J N φ) (transposeHom J N φ') :=
  (dualHomotopy J N H).compRight (bidual J N C).hom

lemma transposeHomotopy_hom {φ φ' : dualComplex J N C ⟶ D} (H : Homotopy φ φ') :
    (transposeHomotopy J N H).hom = transposeHomFamily J N H.hom := by
  funext r r'
  simp [transposeHomotopy, transposeHomFamily, smul_smul, mul_comm]

lemma dualHomotopy_compRight_hom {E : ChainComplex V ℤ} {f g : C ⟶ D} (H : Homotopy f g)
    (e : D ⟶ E) (r r' : ℤ) :
    (dualHomotopy J N (H.compRight e)).hom r r' =
      (dualHom J N e).f r ≫ (dualHomotopy J N H).hom r r' := by
  simp [J.star_comp]

/-- Naturality of the bidual isomorphism for homotopies. -/
lemma dualHomotopy_dualHomotopy_hom_comp {f g : C ⟶ D} (H : Homotopy f g) (r r' : ℤ) :
    (dualHomotopy J N (dualHomotopy J N H)).hom r r' ≫ (bidual J N D).hom.f r' =
      (bidual J N C).hom.f r ≫ H.hom r r' := by
  simp only [dualHomotopy_hom, J.star_units_smul, J.star_star, bidual_hom_f,
    Linear.units_smul_comp, Linear.comp_units_smul, smul_smul]
  rw [eqToHom_naturality₂ H.hom (sub_sub_cancel N r) (sub_sub_cancel N r')]
  by_cases h : r' = r + 1
  · subst h
    congr 1
    rw [← Int.negOnePow_add, ← Int.negOnePow_add]
    exact negOnePow_eq_of_eq (N - r) (by ring)
  · rw [H.zero r r' (by simp; omega), comp_zero, smul_zero, smul_zero]

/-- `T² = 1` on homotopies. -/
@[simp]
lemma transposeHomotopy_transposeHomotopy_hom {φ φ' : dualComplex J N C ⟶ D}
    (H : Homotopy φ φ') : (transposeHomotopy J N (transposeHomotopy J N H)).hom = H.hom := by
  funext r r'
  simp only [transposeHomotopy, Homotopy.compRight_hom]
  erw [dualHomotopy_compRight_hom]
  simp only [assoc, dualHomotopy_dualHomotopy_hom_comp,
    dualHom_bidual_hom_f_comp_bidual_hom_f_assoc]

lemma transposeHomFamily_transposeHomFamily {φ φ' : dualComplex J N C ⟶ D} (H : Homotopy φ φ') :
    transposeHomFamily J N (transposeHomFamily J N H.hom) = H.hom := by
  rw [← transposeHomotopy_hom, ← transposeHomotopy_hom, transposeHomotopy_transposeHomotopy_hom]

lemma transposeHomFamily_add (h h' : ∀ i j, (dualComplex J N C).X i ⟶ D.X j) :
    transposeHomFamily J N (h + h') = transposeHomFamily J N h + transposeHomFamily J N h' := by
  funext r r'
  simp [transposeHomFamily, J.star_add]

lemma transposeHomFamily_smul [Linear ℚ V] (q : ℚ) (h : ∀ i j, (dualComplex J N C).X i ⟶ D.X j) :
    transposeHomFamily J N (q • h) = q • transposeHomFamily J N h := by
  funext r r'
  simp [transposeHomFamily, star_rat_smul, units_smul_rat_smul]

variable (J N) in
/-- A homotopy between maps `C^{N-*} ⟶ C` is symmetric if it is `T`-invariant, i.e. an element
of `M(C)^{ℤ/2}_{N+1}`. -/
def IsSymmHomotopy {φ φ' : dualComplex J N C ⟶ C} (H : Homotopy φ φ') : Prop :=
  (transposeHomotopy J N H).hom = H.hom

variable [Linear ℚ V]

/-- Averaging a homotopy between strict structures with its transpose (design §2.1 (iii); l. 272:
"an invariant boundary has an invariant primitive obtained by averaging any primitive"). -/
def symmHomotopy {φ φ' : dualComplex J N C ⟶ C} (hφ : IsStrictSymm J N φ)
    (hφ' : IsStrictSymm J N φ') (H : Homotopy φ φ') : Homotopy φ φ' :=
  homotopyCongr ((H.add (transposeHomotopy J N H)).smul (1 / 2 : ℚ))
    (by rw [show transposeHom J N φ = φ from hφ, ← two_smul ℚ φ, smul_smul]; norm_num)
    (by rw [show transposeHom J N φ' = φ' from hφ', ← two_smul ℚ φ', smul_smul]; norm_num)

lemma symmHomotopy_hom {φ φ' : dualComplex J N C ⟶ C} (hφ : IsStrictSymm J N φ)
    (hφ' : IsStrictSymm J N φ') (H : Homotopy φ φ') :
    (symmHomotopy hφ hφ' H).hom = (1 / 2 : ℚ) • (H.hom + transposeHomFamily J N H.hom) := by
  funext r r'
  simp [symmHomotopy, transposeHomotopy_hom]

lemma isSymmHomotopy_symmHomotopy {φ φ' : dualComplex J N C ⟶ C} (hφ : IsStrictSymm J N φ)
    (hφ' : IsStrictSymm J N φ') (H : Homotopy φ φ') :
    IsSymmHomotopy J N (symmHomotopy hφ hφ' H) := by
  rw [IsSymmHomotopy, transposeHomotopy_hom, symmHomotopy_hom, transposeHomFamily_smul,
    transposeHomFamily_add, transposeHomFamily_transposeHomFamily, add_comm]

/-- Over `ℚ`, homotopic strict structures are homotopic through a symmetric homotopy
([Ran80I, Prop. 3.3]; design §2.1). -/
theorem exists_symm_homotopy {φ φ' : dualComplex J N C ⟶ C} (hφ : IsStrictSymm J N φ)
    (hφ' : IsStrictSymm J N φ') (H : Homotopy φ φ') :
    ∃ H' : Homotopy φ φ', IsSymmHomotopy J N H' :=
  ⟨_, isSymmHomotopy_symmHomotopy hφ hφ' H⟩

/-- If `φ ≃ Tφ` (a symmetric structure with `φ_1 = H`), then `φ ≃ (φ + Tφ)/2`
(design §2.1 (i)). -/
def homotopySymmetrize {φ : dualComplex J N C ⟶ C} (H : Homotopy φ (transposeHom J N φ)) :
    Homotopy φ (symmetrize J N φ) :=
  homotopyCongr (((Homotopy.refl φ).add H).smul (1 / 2 : ℚ))
    (by rw [← two_smul ℚ φ, smul_smul]; norm_num) rfl

end HomotopyTranspose

section Kar

variable {J N} {C D : ChainComplex V ℤ}

/-- The Kar complex `(C, p)` is concentrated in degrees `[lo, hi]`. -/
def SupportedIn (p : C ⟶ C) (lo hi : ℤ) : Prop :=
  ∀ r, r < lo ∨ hi < r → p.f r = 0

lemma SupportedIn.mono {p : C ⟶ C} {lo hi lo' hi' : ℤ} (h : SupportedIn p lo hi) (hlo : lo' ≤ lo)
    (hhi : hi ≤ hi') : SupportedIn p lo' hi' :=
  fun r hr ↦ h r (by omega)

lemma SupportedIn.dualHom {p : C ⟶ C} {lo hi : ℤ} (h : SupportedIn p lo hi) :
    SupportedIn (dualHom J N p) (N - hi) (N - lo) :=
  fun r hr ↦ by rw [dualHom_f, h (N - r) (by omega), J.star_zero]

/-- A Kar-morphism out of a complex supported in `[lo, hi]` vanishes outside `[lo, hi]`. -/
lemma SupportedIn.f_eq_zero {p : C ⟶ C} {lo hi : ℤ} (h : SupportedIn p lo hi) {f : C ⟶ D}
    (hf : p ≫ f = f) (r : ℤ) (hr : r < lo ∨ hi < r) : f.f r = 0 := by
  rw [← hf, comp_f, h r hr, zero_comp]

/-- A Kar-morphism into a complex supported in `[lo, hi]` vanishes outside `[lo, hi]`. -/
lemma SupportedIn.f_eq_zero' {q : D ⟶ D} {lo hi : ℤ} (h : SupportedIn q lo hi) {f : C ⟶ D}
    (hf : f ≫ q = f) (r : ℤ) (hr : r < lo ∨ hi < r) : f.f r = 0 := by
  rw [← hf, comp_f, h r hr, comp_zero]

/-- A homotopy between Kar-morphisms `(C, p) ⟶ (D, q)` compresses to the Kar-homotopy `pHq`
(design §2.2: no compression defect, since `p` and `q` commute with `d`). -/
@[simps!]
def karHomotopy {p : C ⟶ C} {q : D ⟶ D} {f g : C ⟶ D} (H : Homotopy f g)
    (hf : p ≫ f ≫ q = f) (hg : p ≫ g ≫ q = g) : Homotopy f g :=
  homotopyCongr ((H.compRight q).compLeft p) hf hg

variable (J N) in
/-- `φ : (C^{N-*}, p^*) ⟶ (C, p)` is a chain homotopy equivalence in `Kar V`.  Homotopies are
taken in `V`: since `p` commutes with `d`, `pHp` is then a homotopy in `Kar V` (design §2.2). -/
def IsPoincare (p : C ⟶ C) (φ : dualComplex J N C ⟶ C) : Prop :=
  ∃ ψ : C ⟶ dualComplex J N C, p ≫ ψ ≫ dualHom J N p = ψ ∧
    Nonempty (Homotopy (ψ ≫ φ) p) ∧ Nonempty (Homotopy (φ ≫ ψ) (dualHom J N p))

lemma IsPoincare.of_homotopy {p : C ⟶ C} {φ φ' : dualComplex J N C ⟶ C}
    (h : IsPoincare J N p φ) (H : Homotopy φ φ') : IsPoincare J N p φ' := by
  obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := h
  exact ⟨ψ, hψ, ⟨((Homotopy.refl ψ).comp H).symm.trans H₁⟩,
    ⟨(H.comp (Homotopy.refl ψ)).symm.trans H₂⟩⟩

lemma IsPoincare.neg {p : C ⟶ C} {φ : dualComplex J N C ⟶ C} (h : IsPoincare J N p φ) :
    IsPoincare J N p (-φ) := by
  obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := h
  exact ⟨-ψ, by simp [hψ], ⟨homotopyCongr H₁ (by simp) rfl⟩, ⟨homotopyCongr H₂ (by simp) rfl⟩⟩

variable (J N) in
/-- An `N`-dimensional strictly symmetric Poincaré complex in `Kar V` (design §2.2, M1): the Kar
complex `(C, p)` is concentrated in `[0, N]`, `φ : (C^{N-*}, p^*) ⟶ (C, p)` is a Kar chain map
with `Tφ = φ` (the symmetric structure `(φ, 0, 0, …)`), and `φ` is a homotopy equivalence. -/
structure SymPoincare where
  C : ChainComplex V ℤ
  p : C ⟶ C
  p_idem : p ≫ p = p
  support : SupportedIn p 0 N
  φ : dualComplex J N C ⟶ C
  φ_kar : dualHom J N p ≫ φ ≫ p = φ
  symm : IsStrictSymm J N φ
  poincare : IsPoincare J N p φ

namespace SymPoincare

attribute [reassoc (attr := simp)] p_idem

variable (P Q : SymPoincare J N)

@[reassoc (attr := simp)]
lemma φ_comp_p : P.φ ≫ P.p = P.φ := by
  rw [← P.φ_kar]; simp

@[reassoc (attr := simp)]
lemma dualHom_p_comp_φ : dualHom J N P.p ≫ P.φ = P.φ := by
  conv_lhs => rw [← P.φ_kar]
  rw [← assoc, ← dualHom_comp, P.p_idem, P.φ_kar]

@[simp]
lemma transposeHom_φ : transposeHom J N P.φ = P.φ := P.symm

/-- `-(C, φ) = (C, -φ)`. -/
@[simps, reducible]
def neg : SymPoincare J N where
  C := P.C
  p := P.p
  p_idem := P.p_idem
  support := P.support
  φ := -P.φ
  φ_kar := by simp
  symm := P.symm.neg
  poincare := P.poincare.neg

@[simp]
lemma neg_neg : P.neg.neg = P := by
  cases P; simp only [neg]; congr 1; exact _root_.neg_neg _

/-- Replace a Kar-compatible Poincaré map `φ` with `φ ≃ Tφ` by its symmetrization
`(φ + Tφ)/2` (design §2.1 (i)). -/
@[simps]
def ofHomotopySymm [Linear ℚ V] (C : ChainComplex V ℤ) (p : C ⟶ C) (p_idem : p ≫ p = p)
    (support : SupportedIn p 0 N) (φ : dualComplex J N C ⟶ C) (φ_kar : dualHom J N p ≫ φ ≫ p = φ)
    (H : Homotopy φ (transposeHom J N φ)) (poincare : IsPoincare J N p φ) : SymPoincare J N where
  C := C
  p := p
  p_idem := p_idem
  support := support
  φ := symmetrize J N φ
  φ_kar := by
    have := transposeHom_comp p φ p
    rw [φ_kar] at this
    simp only [symmetrize, Linear.comp_smul, Linear.smul_comp, comp_add, add_comp, φ_kar,
      ← this]
  symm := isStrictSymm_symmetrize φ
  poincare := poincare.of_homotopy (homotopySymmetrize H)

end SymPoincare

end Kar

section Sum

variable {C D : ChainComplex V ℤ} (b : ∀ r, BinaryBicone (C.X r) (D.X r))

/-- The degreewise direct sum of two complexes along chosen binary bicones. -/
@[simps, reducible]
def sumComplex : ChainComplex V ℤ where
  X r := (b r).pt
  d r r' := (b r).fst ≫ C.d r r' ≫ (b r').inl + (b r).snd ≫ D.d r r' ≫ (b r').inr
  shape r r' h := by simp [C.shape r r' h, D.shape r r' h]
  d_comp_d' r r' r'' _ _ := by simp

/-- The inclusion of the first summand. -/
@[simps]
def sumInl : C ⟶ sumComplex b where
  f r := (b r).inl

/-- The inclusion of the second summand. -/
@[simps]
def sumInr : D ⟶ sumComplex b where
  f r := (b r).inr

/-- The projection to the first summand. -/
@[simps]
def sumFst : sumComplex b ⟶ C where
  f r := (b r).fst

/-- The projection to the second summand. -/
@[simps]
def sumSnd : sumComplex b ⟶ D where
  f r := (b r).snd

@[reassoc (attr := simp)]
lemma sumInl_sumFst : sumInl b ≫ sumFst b = 𝟙 C := by ext; simp

@[reassoc (attr := simp)]
lemma sumInl_sumSnd : sumInl b ≫ sumSnd b = 0 := by ext; simp

@[reassoc (attr := simp)]
lemma sumInr_sumFst : sumInr b ≫ sumFst b = 0 := by ext; simp

@[reassoc (attr := simp)]
lemma sumInr_sumSnd : sumInr b ≫ sumSnd b = 𝟙 D := by ext; simp

@[reassoc (attr := simp)]
lemma dualHom_sumFst_dualHom_sumInl : dualHom J N (sumFst b) ≫ dualHom J N (sumInl b) = 𝟙 _ := by
  rw [← dualHom_comp, sumInl_sumFst, dualHom_id]

@[reassoc (attr := simp)]
lemma dualHom_sumSnd_dualHom_sumInl : dualHom J N (sumSnd b) ≫ dualHom J N (sumInl b) = 0 := by
  rw [← dualHom_comp, sumInl_sumSnd, dualHom_zero]

@[reassoc (attr := simp)]
lemma dualHom_sumFst_dualHom_sumInr : dualHom J N (sumFst b) ≫ dualHom J N (sumInr b) = 0 := by
  rw [← dualHom_comp, sumInr_sumFst, dualHom_zero]

@[reassoc (attr := simp)]
lemma dualHom_sumSnd_dualHom_sumInr : dualHom J N (sumSnd b) ≫ dualHom J N (sumInr b) = 𝟙 _ := by
  rw [← dualHom_comp, sumInr_sumSnd, dualHom_id]

end Sum

/-- A bilimit binary bicone whose inclusions are the duals of its projections. -/
structure UnitaryBicone (X Y : V) extends BinaryBicone X Y where
  isBilimit : toBinaryBicone.IsBilimit
  star_inl : J.star inl = fst
  star_inr : J.star inr = snd

namespace SymPoincare

variable {J N}

/-- The direct sum `(C ⊕ C', φ ⊕ φ')` along degreewise bicones `b`; its structure is
`inl^* φ inl + inr^* φ' inr`, which for unitary bicones is the block matrix
`fst φ inl + snd φ' inr` (`sum_φ_f_of_unitary`). -/
@[simps, reducible]
def sum (P Q : SymPoincare J N) (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r)) :
    SymPoincare J N where
  C := sumComplex b
  p := sumFst b ≫ P.p ≫ sumInl b + sumSnd b ≫ Q.p ≫ sumInr b
  p_idem := by simp
  support r hr := by simp [P.support r hr, Q.support r hr]
  φ := dualHom J N (sumInl b) ≫ P.φ ≫ sumInl b + dualHom J N (sumInr b) ≫ Q.φ ≫ sumInr b
  φ_kar := by simp
  symm := (P.symm.conj _).add (Q.symm.conj _)
  poincare := by
    obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := P.poincare
    obtain ⟨ψ', hψ', ⟨H₁'⟩, ⟨H₂'⟩⟩ := Q.poincare
    refine ⟨sumFst b ≫ ψ ≫ dualHom J N (sumFst b) + sumSnd b ≫ ψ' ≫ dualHom J N (sumSnd b),
      by simp [reassoc_of% hψ, reassoc_of% hψ'], ⟨homotopyCongr
        (((H₁.compLeft (sumFst b)).compRight (sumInl b)).add
          ((H₁'.compLeft (sumSnd b)).compRight (sumInr b))) (by simp) (by simp)⟩,
      ⟨homotopyCongr
        (((H₂.compLeft (dualHom J N (sumInl b))).compRight (dualHom J N (sumFst b))).add
          ((H₂'.compLeft (dualHom J N (sumInr b))).compRight (dualHom J N (sumSnd b))))
        (by simp) (by simp)⟩⟩

lemma sum_φ_f_of_unitary (P Q : SymPoincare J N) (b : ∀ r, UnitaryBicone J (P.C.X r) (Q.C.X r))
    (r : ℤ) :
    (sum P Q fun r ↦ (b r).toBinaryBicone).φ.f r =
      (b (N - r)).fst ≫ P.φ.f r ≫ (b r).inl + (b (N - r)).snd ≫ Q.φ.f r ≫ (b r).inr := by
  simp [sum, (b _).star_inl, (b _).star_inr]

end SymPoincare

end

end HSFormal.LTheory

end

end _Consolidated_008

-- Source: HSFormal.LTheory.Isometry
section _Consolidated_009

@[expose] public section

/-!
# Functoriality and homotopy isometries of symmetric Poincaré complexes (L-theory module M1)

Duality-preserving functors `InvFunctor` and the image `SymPoincare.map` of a Poincaré complex,
and homotopy isometries `(C, φ) ≃ (C', φ')` (the hypothesis of [Ran89, 3.10]): Kar-homotopy
equivalences `f` with `f φ f^* ≃ φ'`.  Homotopy isometry is an equivalence relation, compatible
with negation and functors; direct sums commute with functors up to isometry.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

universe v v' v'' u u' u''

variable {V : Type u} [Category.{v} V] [Preadditive V] (J : StrictInvolution V) (N : ℤ)

section InvFunctor

variable {W : Type u'} [Category.{v'} W] [Preadditive W] {W' : Type u''} [Category.{v''} W']
  [Preadditive W']

/-- A strictly duality-preserving additive functor between categories with object-fixing strict
involutions. -/
structure InvFunctor (J' : StrictInvolution W) where
  F : V ⥤ W
  [additive : F.Additive]
  map_star : ∀ {X Y : V} (f : X ⟶ Y), F.map (J.star f) = J'.star (F.map f)

attribute [instance] InvFunctor.additive

namespace InvFunctor

variable {J N} {J' : StrictInvolution W} {J'' : StrictInvolution W'}

variable (J) in
/-- The identity functor. -/
@[simps]
def id : InvFunctor J J where
  F := 𝟭 V
  map_star _ := rfl

/-- Composition of duality-preserving functors. -/
@[simps]
def comp (Φ : InvFunctor J J') (Ψ : InvFunctor J' J'') : InvFunctor J J'' where
  F := Φ.F ⋙ Ψ.F
  map_star f := by simp [Φ.map_star, Ψ.map_star]

variable (Φ : InvFunctor J J')

/-- The image of a complex. -/
abbrev mapC (C : ChainComplex V ℤ) : ChainComplex W ℤ :=
  (Φ.F.mapHomologicalComplex _).obj C

/-- The image of a chain map. -/
abbrev mapH {C D : ChainComplex V ℤ} (f : C ⟶ D) : Φ.mapC C ⟶ Φ.mapC D :=
  (Φ.F.mapHomologicalComplex _).map f

variable (N)

/-- `F(C^{N-*}) = (FC)^{N-*}`, with identity components. -/
def mapDualIso (C : ChainComplex V ℤ) : Φ.mapC (dualComplex J N C) ≅ dualComplex J' N (Φ.mapC C) :=
  Hom.isoOfComponents (fun _ ↦ Iso.refl _) (fun r r' _ ↦ by simp [Φ.map_star])

@[simp]
lemma mapDualIso_hom_f (C : ChainComplex V ℤ) (r : ℤ) : (Φ.mapDualIso N C).hom.f r = 𝟙 _ := rfl

@[simp]
lemma mapDualIso_inv_f (C : ChainComplex V ℤ) (r : ℤ) : (Φ.mapDualIso N C).inv.f r = 𝟙 _ := rfl

variable {N}

/-- `F φ : (FC)^{N-*} ⟶ FD` for `φ : C^{N-*} ⟶ D`, componentwise `F φ_r`. -/
@[simps]
def mapDual {C D : ChainComplex V ℤ} (φ : dualComplex J N C ⟶ D) :
    dualComplex J' N (Φ.mapC C) ⟶ Φ.mapC D where
  f r := Φ.F.map (φ.f r)
  comm' r r' h := by simpa using ((Φ.mapDualIso N C).inv ≫ Φ.mapH φ).comm r r'

/-- `F ψ : FC ⟶ (FD)^{N-*}` for `ψ : C ⟶ D^{N-*}`, componentwise `F ψ_r`. -/
@[simps]
def mapToDual {C D : ChainComplex V ℤ} (ψ : C ⟶ dualComplex J N D) :
    Φ.mapC C ⟶ dualComplex J' N (Φ.mapC D) where
  f r := Φ.F.map (ψ.f r)
  comm' r r' h := by simpa using (Φ.mapH ψ ≫ (Φ.mapDualIso N D).hom).comm r r'

variable {C D : ChainComplex V ℤ}

lemma mapDual_eq (φ : dualComplex J N C ⟶ D) :
    Φ.mapDual φ = (Φ.mapDualIso N C).inv ≫ Φ.mapH φ := by
  ext; simp

lemma mapToDual_eq (ψ : C ⟶ dualComplex J N D) :
    Φ.mapToDual ψ = Φ.mapH ψ ≫ (Φ.mapDualIso N D).hom := by
  ext; simp

lemma dualHom_mapH (f : C ⟶ D) :
    dualHom J' N (Φ.mapH f) = (Φ.mapDualIso N D).inv ≫ Φ.mapH (dualHom J N f) ≫
      (Φ.mapDualIso N C).hom := by
  ext; simp [Φ.map_star]

lemma transposeHom_mapDual (φ : dualComplex J N C ⟶ D) :
    transposeHom J' N (Φ.mapDual φ) = Φ.mapDual (transposeHom J N φ) := by
  ext r; simp [transposeHom_f, Φ.map_star, eqToHom_map]

end InvFunctor

namespace SymPoincare

variable {J N} {J' : StrictInvolution W} (Φ : InvFunctor J J')

/-- The image `F(C, φ) = (FC, Fφ)` of a Poincaré complex under a duality-preserving functor. -/
@[simps, reducible]
def map (P : SymPoincare J N) : SymPoincare J' N where
  C := Φ.mapC P.C
  p := Φ.mapH P.p
  p_idem := by rw [← Functor.map_comp, P.p_idem]
  support r hr := by simp [P.support r hr]
  φ := Φ.mapDual P.φ
  φ_kar := by
    rw [Φ.mapDual_eq, Φ.dualHom_mapH]
    simp only [assoc, Iso.hom_inv_id_assoc, ← Functor.map_comp, P.φ_kar]
  symm := by rw [IsStrictSymm, Φ.transposeHom_mapDual, P.symm]
  poincare := by
    obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := P.poincare
    refine ⟨Φ.mapToDual ψ, ?_, ⟨homotopyCongr (Φ.F.mapHomotopy H₁) ?_ rfl⟩,
      ⟨homotopyCongr (((Φ.F.mapHomotopy H₂).compLeft (Φ.mapDualIso N P.C).inv).compRight
        (Φ.mapDualIso N P.C).hom) ?_ ?_⟩⟩
    · rw [Φ.mapToDual_eq, Φ.dualHom_mapH]
      simp only [assoc, Iso.hom_inv_id_assoc]
      rw [← Functor.map_comp_assoc, ← Functor.map_comp_assoc, assoc, hψ]
    · rw [Φ.mapToDual_eq, Φ.mapDual_eq]
      simp only [assoc, Iso.hom_inv_id_assoc, ← Functor.map_comp]
    · rw [Φ.mapToDual_eq, Φ.mapDual_eq]
      simp only [assoc, ← Functor.map_comp_assoc]
    · rw [Φ.dualHom_mapH, assoc]

@[simp]
lemma map_id (P : SymPoincare J N) : P.map (InvFunctor.id J) = P := rfl

lemma map_comp {J'' : StrictInvolution W'}
    (Ψ : InvFunctor J' J'') (P : SymPoincare J N) : P.map (Φ.comp Ψ) = (P.map Φ).map Ψ := rfl

@[simp]
lemma map_neg (P : SymPoincare J N) : P.neg.map Φ = (P.map Φ).neg := by
  cases P
  simp only [map, neg]
  congr 1
  ext; simp

end SymPoincare

end InvFunctor

section Isometry

variable {J N} {W : Type u'} [Category.{v'} W] [Preadditive W] {J' : StrictInvolution W}

/-- Conjugation `f φ f^*` respects homotopies in both arguments. -/
def conjHomotopy {C C' : ChainComplex V ℤ} {f f' : C ⟶ C'} {φ φ' : dualComplex J N C ⟶ C}
    (Hf : Homotopy f f') (Hφ : Homotopy φ φ') :
    Homotopy (dualHom J N f ≫ φ ≫ f) (dualHom J N f' ≫ φ' ≫ f') :=
  (dualHomotopy J N Hf).comp (Hφ.comp Hf)

namespace SymPoincare

/-- A homotopy isometry `(C, p, φ) ≃ (C', p', φ')`, the hypothesis of [Ran89, 3.10]: a homotopy
equivalence `f : (C, p) ⟶ (C', p')` in `Kar V` with `f φ f^* ≃ φ'`.  By `exists_symm_homotopy`
the last homotopy may be taken symmetric over `ℚ`, so this is Ranicki's `f^%(φ) = φ' ∈ Q^N(C')`. -/
structure HomotopyIsometry (P Q : SymPoincare J N) where
  f : P.C ⟶ Q.C
  g : Q.C ⟶ P.C
  f_kar : P.p ≫ f ≫ Q.p = f
  g_kar : Q.p ≫ g ≫ P.p = g
  fg : Homotopy (f ≫ g) P.p
  gf : Homotopy (g ≫ f) Q.p
  conj : Homotopy (dualHom J N f ≫ P.φ ≫ f) Q.φ

namespace HomotopyIsometry

variable {P Q R : SymPoincare J N} (e : HomotopyIsometry P Q)

@[reassoc (attr := simp)]
lemma p_comp_f : P.p ≫ e.f = e.f := by rw [← e.f_kar]; simp

@[reassoc (attr := simp)]
lemma f_comp_p : e.f ≫ Q.p = e.f := by rw [← e.f_kar]; simp

@[reassoc (attr := simp)]
lemma p_comp_g : Q.p ≫ e.g = e.g := by rw [← e.g_kar]; simp

@[reassoc (attr := simp)]
lemma g_comp_p : e.g ≫ P.p = e.g := by rw [← e.g_kar]; simp

/-- The identity isometry. -/
@[simps]
def refl (P : SymPoincare J N) : HomotopyIsometry P P where
  f := P.p
  g := P.p
  f_kar := by simp
  g_kar := by simp
  fg := Homotopy.ofEq P.p_idem
  gf := Homotopy.ofEq P.p_idem
  conj := Homotopy.ofEq P.φ_kar

/-- The inverse isometry: `g φ' g^* ≃ (gf) φ (gf)^* ≃ φ`. -/
@[simps]
def symm : HomotopyIsometry Q P where
  f := e.g
  g := e.f
  f_kar := e.g_kar
  g_kar := e.f_kar
  fg := e.gf
  gf := e.fg
  conj := (conjHomotopy (Homotopy.refl e.g) e.conj.symm).trans
    (homotopyCongr (conjHomotopy e.fg (Homotopy.refl P.φ)) (by simp) P.φ_kar)

/-- Composition of isometries. -/
@[simps]
def trans (e' : HomotopyIsometry Q R) : HomotopyIsometry P R where
  f := e.f ≫ e'.f
  g := e'.g ≫ e.g
  f_kar := by simp
  g_kar := by simp
  fg := (homotopyCongr ((Homotopy.refl e.f).comp (e'.fg.comp (Homotopy.refl e.g))) (by simp)
    (by simp)).trans e.fg
  gf := (homotopyCongr ((Homotopy.refl e'.g).comp (e.gf.comp (Homotopy.refl e'.f))) (by simp)
    (by simp)).trans e'.gf
  conj := (homotopyCongr (conjHomotopy (Homotopy.refl e'.f) e.conj) (by simp) rfl).trans e'.conj

/-- A strict isomorphism `e : C ≅ C'` with `e p = p' e` and `e φ e^* = φ'`. -/
def ofIso (e : P.C ≅ Q.C) (hp : e.hom ≫ Q.p = P.p ≫ e.hom)
    (hφ : dualHom J N e.hom ≫ P.φ ≫ e.hom = Q.φ) : HomotopyIsometry P Q :=
  have hinv : e.inv ≫ P.p = Q.p ≫ e.inv := by
    rw [← cancel_epi e.hom, e.hom_inv_id_assoc, reassoc_of% hp, e.hom_inv_id, comp_id]
  { f := P.p ≫ e.hom
    g := Q.p ≫ e.inv
    f_kar := by simp [hp]
    g_kar := by simp [hinv]
    fg := Homotopy.ofEq (by simp [reassoc_of% hp])
    gf := Homotopy.ofEq (by simp [reassoc_of% hinv])
    conj := Homotopy.ofEq (by simp [hφ]) }

/-- An isometry `P ≃ Q` gives `-P ≃ -Q`. -/
@[simps]
def neg : HomotopyIsometry P.neg Q.neg where
  f := e.f
  g := e.g
  f_kar := e.f_kar
  g_kar := e.g_kar
  fg := e.fg
  gf := e.gf
  conj := homotopyCongr (e.conj.smul (-1 : ℤ)) (by simp) (by simp)

/-- The image of an isometry under a duality-preserving functor. -/
@[simps]
def map (Φ : InvFunctor J J') : HomotopyIsometry (P.map Φ) (Q.map Φ) where
  f := Φ.mapH e.f
  g := Φ.mapH e.g
  f_kar := by simp only [← Functor.map_comp, e.f_kar]
  g_kar := by simp only [← Functor.map_comp, e.g_kar]
  fg := homotopyCongr (Φ.F.mapHomotopy e.fg) (Functor.map_comp _ _ _) rfl
  gf := homotopyCongr (Φ.F.mapHomotopy e.gf) (Functor.map_comp _ _ _) rfl
  conj := homotopyCongr ((Φ.F.mapHomotopy e.conj).compLeft (Φ.mapDualIso N Q.C).inv)
    (by rw [Φ.dualHom_mapH, map_φ, Φ.mapDual_eq]; simp) (by rw [map_φ, Φ.mapDual_eq])

end HomotopyIsometry

/-- `P` and `Q` are homotopy isometric. -/
def Isometric (P Q : SymPoincare J N) : Prop :=
  Nonempty (HomotopyIsometry P Q)

theorem isometric_equivalence : Equivalence (Isometric (J := J) (N := N)) :=
  ⟨fun P ↦ ⟨.refl P⟩, fun ⟨e⟩ ↦ ⟨e.symm⟩, fun ⟨e⟩ ⟨e'⟩ ↦ ⟨e.trans e'⟩⟩

/-- Functors commute with direct sums up to a strict isometry. -/
def mapSum (Φ : InvFunctor J J') (P Q : SymPoincare J N)
    (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r)) :
    HomotopyIsometry ((P.sum Q b).map Φ)
      ((P.map Φ).sum (Q.map Φ) fun r ↦ Φ.F.mapBinaryBicone (b r)) :=
  .ofIso (Hom.isoOfComponents (fun _ ↦ Iso.refl _) (fun r r' _ ↦ by
      simp [sum]))
    (by ext; simp [sum])
    (by ext; simp [sum, Φ.map_star])

end SymPoincare

/-- The image of a unitary bicone under a duality-preserving functor. -/
@[simps toBinaryBicone]
def UnitaryBicone.map (Φ : InvFunctor J J') {X Y : V} (b : UnitaryBicone J X Y) :
    UnitaryBicone J' (Φ.F.obj X) (Φ.F.obj Y) where
  toBinaryBicone := Φ.F.mapBinaryBicone b.toBinaryBicone
  isBilimit := isBinaryBilimitOfTotal _ (by
    have : Φ.F.map b.fst ≫ Φ.F.map b.inl + Φ.F.map b.snd ≫ Φ.F.map b.inr = 𝟙 (Φ.F.obj b.pt) := by
      rw [← Φ.F.map_comp, ← Φ.F.map_comp, ← Φ.F.map_add, IsBilimit.binary_total b.isBilimit,
        Φ.F.map_id]
    exact this)
  star_inl := (Φ.map_star b.inl).symm.trans (congrArg Φ.F.map b.star_inl)
  star_inr := (Φ.map_star b.inr).symm.trans (congrArg Φ.F.map b.star_inr)

end Isometry

end

end HSFormal.LTheory

end

end _Consolidated_009

-- Source: HSFormal.LTheory.KaroubiFiltration
section _Consolidated_010

@[expose] public section

/-!
# Additive categories with involution and Karoubi filtrations (L-theory module M4)

`InvCat`: small `ℚ`-linear additive categories with an object-fixing strict involution in which
every pair of objects has a unitary biproduct; morphisms are strictly duality-preserving additive
functors (`InvFunctor`).  `UnitaryIso` and `IsFinSum` are the unitary natural isomorphisms and
finite unitary sums of functors.

`KaroubiFiltration A` is [CP95, Definition 1.27] (`HSFormal.KaroubiFiltration`, axioms (i)–(iv))
for an additive, replete subcategory `U` invariant under the involution, with self-dual
splittings.  The factorization ideal `FactorsThrough U` defines the quotient `F.quot = A/U`
([CP95, p. 738]); `F.sub` is the full subcategory.  Both are `InvCat`s with the induced
involutions.  `FiltrationHom` are functors of pairs, with induced functors on `sub` and `quot`.

`F.restrict V` restricts a filtration to a retract-closed additive subcategory `V`.

Instances: `asymptoticInvCat π X` (`𝒜_G(X)`), its support filtrations
`supportKaroubiFiltration π S` (Lemma 2.1), `𝒜_Y ⊂ 𝒜_A` (`supportRestrictFiltration`) with the
map of filtrations to `𝒜_B ⊂ 𝒜` for `Y ⊆ B`, and the exterior quotient `exteriorInvCat π Z`,
whose carrier is `ExteriorCategory π Z = ℬ_Z(X)`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HSFormal.Compression

noncomputable section

universe v u

section Ideal

variable {V : Type u} [Category.{v} V] [Preadditive V] (U : ObjectProperty V)

lemma hasFiniteBiproducts_of_binary [HasBinaryBiproducts V] [HasZeroObject V] :
    HasFiniteBiproducts V := by
  have : HasFiniteProducts V := hasFiniteProducts_of_has_binary_and_terminal
  exact HasFiniteBiproducts.of_hasFiniteProducts

/-- `f` lies in the factorization ideal `I_U`: it factors through an object of `U`. -/
def FactorsThrough {X Y : V} (f : X ⟶ Y) : Prop :=
  ∃ (W : V) (_ : U W) (u : X ⟶ W) (v : W ⟶ Y), f = u ≫ v

/-- `U` is a full additive replete subcategory. -/
class IsAdditiveSub : Prop extends U.IsClosedUnderIsomorphisms, U.ContainsZero where
  biprod_mem : ∀ {X Y : V} (b : BinaryBicone X Y), b.IsBilimit → U X → U Y → U b.pt

variable {U}

namespace FactorsThrough

variable {X Y Z : V} {f g : X ⟶ Y}

omit [Preadditive V] in
lemma comp_left (h : X ⟶ Y) {g : Y ⟶ Z} (hg : FactorsThrough U g) : FactorsThrough U (h ≫ g) := by
  obtain ⟨W, hW, u, v, rfl⟩ := hg
  exact ⟨W, hW, h ≫ u, v, by simp⟩

omit [Preadditive V] in
lemma comp_right (hf : FactorsThrough U f) (h : Y ⟶ Z) : FactorsThrough U (f ≫ h) := by
  obtain ⟨W, hW, u, v, rfl⟩ := hf
  exact ⟨W, hW, u, v ≫ h, by simp⟩

omit [Preadditive V] in
lemma of_mem {W : V} (hW : U W) (u : X ⟶ W) (v : W ⟶ Y) : FactorsThrough U (u ≫ v) :=
  ⟨W, hW, u, v, rfl⟩

lemma zero [U.ContainsZero] : FactorsThrough U (0 : X ⟶ Y) := by
  obtain ⟨W, -, hW⟩ := U.exists_prop_of_containsZero
  exact ⟨W, hW, 0, 0, by simp⟩

lemma neg (hf : FactorsThrough U f) : FactorsThrough U (-f) := by
  obtain ⟨W, hW, u, v, rfl⟩ := hf
  exact ⟨W, hW, u, -v, by simp⟩

lemma smul {R : Type*} [Semiring R] [Linear R V] (r : R) (hf : FactorsThrough U f) :
    FactorsThrough U (r • f) := by
  obtain ⟨W, hW, u, v, rfl⟩ := hf
  exact ⟨W, hW, u, r • v, by simp⟩

lemma add [IsAdditiveSub U] [HasBinaryBiproducts V] (hf : FactorsThrough U f)
    (hg : FactorsThrough U g) : FactorsThrough U (f + g) := by
  obtain ⟨W, hW, u, v, rfl⟩ := hf
  obtain ⟨W', hW', u', v', rfl⟩ := hg
  exact ⟨_, IsAdditiveSub.biprod_mem _ (BinaryBiproduct.isBilimit W W') hW hW',
    u ≫ biprod.inl + u' ≫ biprod.inr, biprod.fst ≫ v + biprod.snd ≫ v', by simp⟩

lemma sub [IsAdditiveSub U] [HasBinaryBiproducts V] (hf : FactorsThrough U f)
    (hg : FactorsThrough U g) : FactorsThrough U (f - g) := by
  simpa [sub_eq_add_neg] using hf.add hg.neg

lemma star (J : StrictInvolution V) (hf : FactorsThrough U f) : FactorsThrough U (J.star f) := by
  obtain ⟨W, hW, u, v, rfl⟩ := hf
  exact ⟨W, hW, J.star v, J.star u, J.star_comp u v⟩

omit [Preadditive V] in
lemma map {W : Type*} [Category W] [Preadditive W] {U' : ObjectProperty W} (Φ : V ⥤ W)
    (hΦ : ∀ X, U X → U' (Φ.obj X)) (hf : FactorsThrough U f) :
    FactorsThrough U' (Φ.map f) := by
  obtain ⟨W, hW, u, v, rfl⟩ := hf
  exact ⟨_, hΦ W hW, Φ.map u, Φ.map v, Φ.map_comp u v⟩

end FactorsThrough

variable (U)

/-- `f ~ g` iff `f - g ∈ I_U`. -/
def factorRel : HomRel V :=
  fun _ _ f g ↦ FactorsThrough U (f - g)

variable [IsAdditiveSub U] [HasBinaryBiproducts V]

instance factorRel_congruence : Congruence (factorRel U) where
  equivalence := ⟨fun _ ↦ by simpa [factorRel] using FactorsThrough.zero,
    fun h ↦ by simpa [factorRel] using h.neg, fun h h' ↦ by simpa [factorRel] using h.add h'⟩
  comp_left f _ _ h := by simpa [factorRel, comp_sub] using h.comp_left f
  comp_right g h := by simpa [factorRel, sub_comp] using h.comp_right g

/-- The quotient `V/U` of [CP95, p. 738]. -/
abbrev QuotCat := CategoryTheory.Quotient (factorRel U)

instance : Preadditive (QuotCat U) :=
  Quotient.preadditive _ fun _ _ _ _ _ _ h h' ↦ by
    simpa [factorRel, add_sub_add_comm] using h.add h'

instance : (Quotient.functor (factorRel U)).Additive :=
  Quotient.functor_additive _ _

instance [Linear ℚ V] : Linear ℚ (QuotCat U) :=
  Quotient.linear ℚ _ fun c _ _ _ _ h ↦ by simpa [factorRel, ← smul_sub] using h.smul c

instance [Linear ℚ V] : (Quotient.functor (factorRel U)).Linear ℚ :=
  Quotient.linear_functor ℚ _ fun c _ _ _ _ h ↦ by simpa [factorRel, ← smul_sub] using h.smul c

variable {U} in
theorem quot_map_eq_iff {X Y : V} (f g : X ⟶ Y) :
    (Quotient.functor (factorRel U)).map f = (Quotient.functor (factorRel U)).map g ↔
      FactorsThrough U (f - g) :=
  Quotient.functor_map_eq_iff _ f g

/-- An additive functor sends bilimit binary bicones to bilimit binary bicones. -/
def isBilimitMap {W : Type*} [Category W] [Preadditive W] (Φ : V ⥤ W) [Φ.Additive] {X Y : V}
    {b : BinaryBicone X Y} (hb : b.IsBilimit) : (Φ.mapBinaryBicone b).IsBilimit :=
  isBinaryBilimitOfTotal _ <| by
    have := congrArg Φ.map (IsBilimit.binary_total hb)
    rw [Φ.map_add, Φ.map_comp, Φ.map_comp, Φ.map_id] at this
    exact this

instance : HasZeroObject (QuotCat U) := by
  obtain ⟨Z, hZ, -⟩ := U.exists_prop_of_containsZero
  exact ⟨⟨_, (Quotient.functor (factorRel U)).map_isZero hZ⟩⟩

instance : HasBinaryBiproducts (QuotCat U) :=
  ⟨fun X Y ↦ HasBinaryBiproduct.mk ⟨(Quotient.functor (factorRel U)).mapBinaryBicone
    (BinaryBiproduct.bicone X.as Y.as), isBilimitMap _ (BinaryBiproduct.isBilimit _ _)⟩⟩

instance : HasFiniteBiproducts (QuotCat U) := hasFiniteBiproducts_of_binary

/-- The full subcategory of an additive subcategory is additive. -/
instance : HasZeroObject U.FullSubcategory := by
  obtain ⟨Z, hZ, hU⟩ := U.exists_prop_of_containsZero
  refine ⟨⟨⟨Z, hU⟩, (IsZero.iff_id_eq_zero _).mpr (ObjectProperty.hom_ext _ ?_)⟩⟩
  exact hZ.eq_of_src _ _

/-- A bicone in `V` on objects of `U` with vertex in `U`, as a bicone in `U`. -/
@[simps]
def subBicone {X Y : U.FullSubcategory} (b : BinaryBicone X.obj Y.obj) (h : U b.pt) :
    BinaryBicone X Y where
  pt := ⟨b.pt, h⟩
  fst := ObjectProperty.homMk b.fst
  snd := ObjectProperty.homMk b.snd
  inl := ObjectProperty.homMk b.inl
  inr := ObjectProperty.homMk b.inr
  inl_fst := ObjectProperty.hom_ext _ b.inl_fst
  inl_snd := ObjectProperty.hom_ext _ b.inl_snd
  inr_fst := ObjectProperty.hom_ext _ b.inr_fst
  inr_snd := ObjectProperty.hom_ext _ b.inr_snd

/-- A lifted bilimit bicone is a bilimit bicone. -/
def subBicone_isBilimit {X Y : U.FullSubcategory} {b : BinaryBicone X.obj Y.obj} (hb : b.IsBilimit)
    (h : U b.pt) : (subBicone U b h).IsBilimit :=
  isBinaryBilimitOfTotal _ (ObjectProperty.hom_ext _ (IsBilimit.binary_total hb))

instance : HasBinaryBiproducts U.FullSubcategory :=
  ⟨fun X Y ↦ HasBinaryBiproduct.mk ⟨_, subBicone_isBilimit U (BinaryBiproduct.isBilimit X.obj Y.obj)
    (IsAdditiveSub.biprod_mem _ (BinaryBiproduct.isBilimit _ _) X.2 Y.2)⟩⟩

instance : HasFiniteBiproducts U.FullSubcategory := hasFiniteBiproducts_of_binary

end Ideal

section Involution

variable {V : Type u} [Category.{v} V] [Preadditive V] (J : StrictInvolution V)
  (U : ObjectProperty V)

/-- The restricted involution on `U`. -/
@[simps]
def subInvolution : StrictInvolution U.FullSubcategory where
  star f := ObjectProperty.homMk (J.star f.hom)
  star_comp f g := ObjectProperty.hom_ext _ (J.star_comp f.hom g.hom)
  star_id X := ObjectProperty.hom_ext _ (J.star_id X.obj)
  star_add f g := ObjectProperty.hom_ext _ (J.star_add f.hom g.hom)
  star_star f := ObjectProperty.hom_ext _ (J.star_star f.hom)

variable [IsAdditiveSub U] [HasBinaryBiproducts V]

/-- The induced involution on `V/U`; well defined since `I_U` is `*`-invariant. -/
def quotInvolution : StrictInvolution (QuotCat U) where
  star f := Quot.liftOn f (fun f ↦ (Quotient.functor (factorRel U)).map (J.star f))
    fun f g h ↦ by
      rw [HomRel.compClosure_eq_self] at h
      exact CategoryTheory.Quotient.sound _ (by simpa [factorRel] using h.star J)
  star_comp := by
    rintro _ _ _ ⟨f⟩ ⟨g⟩
    exact congrArg (Quotient.functor _).map (J.star_comp f g)
  star_id X := congrArg (Quotient.functor _).map (J.star_id X.as)
  star_add := by
    rintro _ _ ⟨f⟩ ⟨g⟩
    exact congrArg (Quotient.functor _).map (J.star_add f g)
  star_star := by
    rintro _ _ ⟨f⟩
    exact congrArg (Quotient.functor _).map (J.star_star f)

@[simp]
lemma quotInvolution_star_map {X Y : V} (f : X ⟶ Y) :
    (quotInvolution J U).star ((Quotient.functor (factorRel U)).map f) =
      (Quotient.functor (factorRel U)).map (J.star f) := rfl

end Involution

lemma InvFunctor.ext {V : Type u} [Category.{v} V] [Preadditive V] {W : Type*} [Category W]
    [Preadditive W] {J : StrictInvolution V} {J' : StrictInvolution W} {Φ Ψ : InvFunctor J J'}
    (h : Φ.F = Ψ.F) : Φ = Ψ := by
  cases Φ; cases Ψ; subst h; rfl

/-- A small `ℚ`-linear additive category with an object-fixing strict involution in which every
pair of objects has a unitary biproduct. -/
structure InvCat : Type 1 where
  carrier : Type
  [cat : SmallCategory carrier]
  [preadd : Preadditive carrier]
  [lin : Linear ℚ carrier]
  [biprod : HasFiniteBiproducts carrier]
  inv : StrictInvolution carrier
  unitary : ∀ X Y : carrier, Nonempty (UnitaryBicone inv X Y)

namespace InvCat

attribute [instance] cat preadd lin biprod

instance : CoeSort InvCat Type := ⟨carrier⟩

instance (A : InvCat) : HasBinaryBiproducts A := hasBinaryBiproducts_of_finite_biproducts _

/-- Morphisms are strictly duality-preserving additive functors. -/
instance : LargeCategory InvCat where
  Hom A B := InvFunctor A.inv B.inv
  id A := InvFunctor.id A.inv
  comp Φ Ψ := Φ.comp Ψ
  id_comp _ := InvFunctor.ext (Functor.id_comp _)
  comp_id _ := InvFunctor.ext (Functor.comp_id _)
  assoc _ _ _ := InvFunctor.ext (Functor.assoc _ _ _)

variable {A B C : InvCat}

@[simp] lemma id_F (A : InvCat) : (𝟙 A : InvFunctor A.inv A.inv).F = 𝟭 A := rfl

@[simp] lemma comp_F (Φ : A ⟶ B) (Ψ : B ⟶ C) :
    (Φ ≫ Ψ : InvFunctor A.inv C.inv).F = (Φ : InvFunctor A.inv B.inv).F ⋙ Ψ.F := rfl

lemma hom_ext {Φ Ψ : A ⟶ B} (h : Φ.F = Ψ.F) : Φ = Ψ := InvFunctor.ext h

/-- A unitary natural isomorphism: `η^* = η⁻¹`. -/
structure UnitaryIso (Φ Ψ : A ⟶ B) where
  iso : Φ.F ≅ Ψ.F
  star_hom : ∀ X, B.inv.star (iso.hom.app X) = iso.inv.app X

namespace UnitaryIso

variable {Φ Ψ Θ : A ⟶ B}

lemma star_inv (e : UnitaryIso Φ Ψ) (X : A) : B.inv.star (e.iso.inv.app X) = e.iso.hom.app X := by
  rw [← e.star_hom, B.inv.star_star]

/-- The identity. -/
@[simps]
def refl (Φ : A ⟶ B) : UnitaryIso Φ Φ := ⟨Iso.refl _, fun _ ↦ B.inv.star_id _⟩

/-- The inverse. -/
@[simps]
def symm (e : UnitaryIso Φ Ψ) : UnitaryIso Ψ Φ := ⟨e.iso.symm, e.star_inv⟩

/-- The composite. -/
@[simps]
def trans (e : UnitaryIso Φ Ψ) (e' : UnitaryIso Ψ Θ) : UnitaryIso Φ Θ :=
  ⟨e.iso ≪≫ e'.iso, fun X ↦ by simp [B.inv.star_comp, e.star_hom, e'.star_hom]⟩

end UnitaryIso

/-- `S` is the finite unitary sum of the functors `Φ i`: pointwise, the `inc i` and their duals
form a biproduct. -/
structure IsFinSum {ι : Type*} [Fintype ι] (Φ : ι → (A ⟶ B)) (S : A ⟶ B) where
  inc : ∀ i, (Φ i).F ⟶ S.F
  inc_star_self : ∀ i X, (inc i).app X ≫ B.inv.star ((inc i).app X) = 𝟙 _
  inc_star_ne : ∀ i j, i ≠ j → ∀ X, (inc i).app X ≫ B.inv.star ((inc j).app X) = 0
  total : ∀ X, ∑ i, B.inv.star ((inc i).app X) ≫ (inc i).app X = 𝟙 _

namespace IsFinSum

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {Φ : ι → (A ⟶ B)} {S : A ⟶ B}

/-- The pointwise biproduct bicone. -/
@[simps]
def bicone (h : IsFinSum Φ S) (X : A) : Bicone fun i ↦ ((Φ i).F).obj X where
  pt := (S.F).obj X
  π i := B.inv.star ((h.inc i).app X)
  ι i := (h.inc i).app X
  ι_π i j := by
    split_ifs with hij
    · subst hij; simpa using h.inc_star_self i X
    · exact h.inc_star_ne i j hij X

/-- Each pointwise bicone is a biproduct. -/
def isBilimit (h : IsFinSum Φ S) (X : A) : (h.bicone X).IsBilimit :=
  isBilimitOfTotal _ (h.total X)

end IsFinSum

section SubQuot

variable (A) (U : ObjectProperty A) [IsAdditiveSub U]

/-- The full subcategory `U` with the restricted involution. -/
@[implicit_reducible] def sub : InvCat where
  carrier := U.FullSubcategory
  inv := subInvolution A.inv U
  unitary X Y := by
    obtain ⟨b⟩ := A.unitary X.obj Y.obj
    have h := IsAdditiveSub.biprod_mem _ b.isBilimit X.2 Y.2
    exact ⟨{ toBinaryBicone := subBicone U b.toBinaryBicone h
             isBilimit := subBicone_isBilimit U b.isBilimit h
             star_inl := ObjectProperty.hom_ext _ b.star_inl
             star_inr := ObjectProperty.hom_ext _ b.star_inr }⟩

/-- The quotient `A/U` by the factorization ideal, with the induced involution. -/
@[implicit_reducible] def quotient : InvCat where
  carrier := QuotCat U
  inv := quotInvolution A.inv U
  unitary X Y := by
    obtain ⟨b⟩ := A.unitary X.as Y.as
    exact ⟨{ toBinaryBicone := (Quotient.functor _).mapBinaryBicone b.toBinaryBicone
             isBilimit := isBilimitMap _ b.isBilimit
             star_inl := congrArg (Quotient.functor _).map b.star_inl
             star_inr := congrArg (Quotient.functor _).map b.star_inr }⟩

/-- The inclusion `U ⊂ A`. -/
@[simps!, implicit_reducible]
def subIncl : A.sub U ⟶ A where
  F := U.ι
  additive := inferInstanceAs U.ι.Additive
  map_star _ := rfl

/-- The projection `A → A/U`. -/
@[simps!, implicit_reducible]
def quotProj : A ⟶ A.quotient U where
  F := Quotient.functor (factorRel U)
  additive := inferInstanceAs (Quotient.functor (factorRel U)).Additive
  map_star _ := rfl

end SubQuot

end InvCat

/-- [CP95, Definition 1.27] on an `InvCat`, compatible with the involution.  `U` is a full
additive replete subcategory; `filt` gives the families of splittings `X = E_α ⊕ X_α` with
`E_α ∈ U` and axioms (i) filtered poset, (ii)–(iii) factorization, (iv) sum
(`HSFormal.KaroubiFiltration`); every splitting is self-dual.  The object-fixing involution
preserves `U`, the hypothesis of [CP95, Theorem 4.2]. -/
structure KaroubiFiltration (A : InvCat) where
  U : ObjectProperty A
  [additive : IsAdditiveSub U]
  filt : HSFormal.KaroubiFiltration U
  star_ιE : ∀ X, ∀ σ ∈ filt.splittings X, A.inv.star σ.ιE = σ.πE
  star_ιU : ∀ X, ∀ σ ∈ filt.splittings X, A.inv.star σ.ιU = σ.πU

namespace KaroubiFiltration

attribute [instance] additive

variable {A B C : InvCat} (F : KaroubiFiltration A)

/-- The subcategory `U`. -/
abbrev sub : InvCat := A.sub F.U

/-- The quotient `A/U`. -/
abbrev quot : InvCat := A.quotient F.U

/-- The inclusion `U → A`. -/
abbrev incl : F.sub ⟶ A := A.subIncl F.U

/-- The projection `A → A/U`. -/
abbrev proj : A ⟶ F.quot := A.quotProj F.U

variable {F} {X Y : A} {σ : Splitting X}

lemma star_πE (hσ : σ ∈ F.filt.splittings X) : A.inv.star σ.πE = σ.ιE := by
  rw [← F.star_ιE X σ hσ, A.inv.star_star]

lemma star_πU (hσ : σ ∈ F.filt.splittings X) : A.inv.star σ.πU = σ.ιU := by
  rw [← F.star_ιU X σ hσ, A.inv.star_star]

lemma star_idem (hσ : σ ∈ F.filt.splittings X) : A.inv.star σ.idem = σ.idem := by
  rw [Splitting.idem, A.inv.star_comp, F.star_ιE X σ hσ, star_πE hσ]

variable (F)

/-- Axiom (iii): `I_U` is the set of maps factoring through some `X → E_α`. -/
theorem factorsThrough_iff_source (f : X ⟶ Y) :
    FactorsThrough F.U f ↔ ∃ σ ∈ F.filt.splittings X, ∃ g : σ.E ⟶ Y, f = σ.πE ≫ g := by
  constructor
  · rintro ⟨W, hW, u, v, rfl⟩
    obtain ⟨σ, hσ, g, rfl⟩ := F.filt.factor_from hW u
    exact ⟨σ, hσ, g ≫ v, by simp⟩
  · rintro ⟨σ, hσ, g, rfl⟩
    exact FactorsThrough.of_mem (F.filt.mem X σ hσ) _ _

/-- Axiom (ii): `I_U` is the set of maps factoring through some `E_α → Y`. -/
theorem factorsThrough_iff_target (f : X ⟶ Y) :
    FactorsThrough F.U f ↔ ∃ σ ∈ F.filt.splittings Y, ∃ g : X ⟶ σ.E, f = g ≫ σ.ιE := by
  constructor
  · rintro ⟨W, hW, u, v, rfl⟩
    obtain ⟨σ, hσ, g, rfl⟩ := F.filt.factor_to hW v
    exact ⟨σ, hσ, u ≫ g, by simp⟩
  · rintro ⟨σ, hσ, g, rfl⟩
    exact FactorsThrough.of_mem (F.filt.mem Y σ hσ) _ _

theorem proj_map_eq_iff (f g : X ⟶ Y) :
    F.proj.F.map f = F.proj.F.map g ↔ FactorsThrough F.U (f - g) :=
  quot_map_eq_iff f g

end KaroubiFiltration

/-- A morphism of filtered `InvCat`s: a duality-preserving functor with `Φ(U) ⊆ U'`. -/
structure FiltrationHom {A B : InvCat} (F : KaroubiFiltration A) (F' : KaroubiFiltration B) where
  toHom : A ⟶ B
  map_mem : ∀ X, F.U X → F'.U (toHom.F.obj X)

namespace FiltrationHom

variable {A B C : InvCat} {F : KaroubiFiltration A} {F' : KaroubiFiltration B}
  {F'' : KaroubiFiltration C} (Φ : FiltrationHom F F')

/-- The restriction `U → U'`. -/
def sub : F.sub ⟶ F'.sub where
  F := F'.U.lift (F.U.ι ⋙ Φ.toHom.F) fun X ↦ Φ.map_mem _ X.2
  additive := { map_add := ObjectProperty.hom_ext _ (Φ.toHom.F).map_add }
  map_star f := ObjectProperty.hom_ext _ (Φ.toHom.map_star f.hom)

/-- The induced functor `A/U → B/U'`. -/
def quot : F.quot ⟶ F'.quot where
  F := CategoryTheory.Quotient.lift (factorRel F.U) (Φ.toHom.F ⋙ Quotient.functor _)
    fun _ _ f g (h : FactorsThrough F.U (f - g)) ↦
      (quot_map_eq_iff _ _).mpr (by simpa using h.map (Φ.toHom.F) Φ.map_mem)
  additive := ⟨by
    rintro _ _ ⟨f⟩ ⟨g⟩
    exact congrArg (Quotient.functor _).map (Φ.toHom.F).map_add⟩
  map_star := by
    rintro _ _ ⟨f⟩
    exact congrArg (Quotient.functor _).map (Φ.toHom.map_star f)

theorem incl_comp : F.incl ≫ Φ.toHom = Φ.sub ≫ F'.incl := rfl

theorem comp_proj : Φ.toHom ≫ F'.proj = F.proj ≫ Φ.quot := rfl

variable (F) in
/-- The identity. -/
@[simps]
def id : FiltrationHom F F := ⟨𝟙 A, fun _ h ↦ h⟩

/-- The composite. -/
@[simps]
def comp (Ψ : FiltrationHom F' F'') : FiltrationHom F F'' :=
  ⟨Φ.toHom ≫ Ψ.toHom, fun X h ↦ Ψ.map_mem _ (Φ.map_mem X h)⟩

@[simp] theorem id_sub : (id F).sub = 𝟙 F.sub := rfl

@[simp] theorem comp_sub (Ψ : FiltrationHom F' F'') : (Φ.comp Ψ).sub = Φ.sub ≫ Ψ.sub := rfl

@[simp] theorem id_quot : (id F).quot = 𝟙 F.quot :=
  InvCat.hom_ext (CategoryTheory.Quotient.lift_unique' _ _ _ rfl)

@[simp] theorem comp_quot (Ψ : FiltrationHom F' F'') : (Φ.comp Ψ).quot = Φ.quot ≫ Ψ.quot :=
  InvCat.hom_ext (CategoryTheory.Quotient.lift_unique' _ _ _ rfl)

end FiltrationHom

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A) (V : ObjectProperty A) [IsAdditiveSub V]
  [V.IsStableUnderRetracts]

/-- A splitting of an object of a retract-closed `V` is a splitting in `V`. -/
@[simps]
def liftSplitting {X : V.FullSubcategory} (σ : Splitting X.obj) : Splitting X where
  E := ⟨σ.E, V.prop_of_retract ⟨σ.ιE, σ.πE, σ.ιE_πE⟩ X.2⟩
  U := ⟨σ.U, V.prop_of_retract ⟨σ.ιU, σ.πU, σ.ιU_πU⟩ X.2⟩
  ιE := ObjectProperty.homMk σ.ιE
  πE := ObjectProperty.homMk σ.πE
  ιU := ObjectProperty.homMk σ.ιU
  πU := ObjectProperty.homMk σ.πU
  ιE_πE := ObjectProperty.hom_ext _ σ.ιE_πE
  ιU_πU := ObjectProperty.hom_ext _ σ.ιU_πU
  ιE_πU := ObjectProperty.hom_ext _ σ.ιE_πU
  ιU_πE := ObjectProperty.hom_ext _ σ.ιU_πE
  total := ObjectProperty.hom_ext _ σ.total

omit [IsAdditiveSub V] [V.IsStableUnderRetracts] in
lemma idemLE_iff {X : V.FullSubcategory} {e e' : X ⟶ X} : IdemLE e e' ↔ IdemLE e.hom e'.hom :=
  ⟨fun h ↦ ⟨congrArg (·.hom) h.1, congrArg (·.hom) h.2⟩,
    fun h ↦ ⟨ObjectProperty.hom_ext _ h.1, ObjectProperty.hom_ext _ h.2⟩⟩

/-- The restriction of `F` to a retract-closed additive subcategory `V`: `U ∩ V ⊂ V`. -/
def restrict : KaroubiFiltration (A.sub V) where
  U X := F.U X.obj
  additive :=
    { of_iso := fun e h ↦ F.U.prop_of_iso (V.ι.mapIso e) h
      exists_zero := by
        obtain ⟨Z, hZ, hU⟩ := F.U.exists_prop_of_containsZero
        refine ⟨⟨Z, V.prop_of_isZero hZ⟩, (IsZero.iff_id_eq_zero _).mpr
          (ObjectProperty.hom_ext _ (hZ.eq_of_src _ _)), hU⟩
      biprod_mem := fun b hb hX hY ↦ IsAdditiveSub.biprod_mem _ (isBilimitMap V.ι hb) hX hY }
  filt :=
    { splittings X := liftSplitting V '' F.filt.splittings X.obj
      mem := by
        rintro X _ ⟨σ, hσ, rfl⟩
        exact F.filt.mem _ σ hσ
      nonempty X := (F.filt.nonempty X.obj).image _
      directed := by
        rintro X _ ⟨σ, hσ, rfl⟩ _ ⟨τ, hτ, rfl⟩
        obtain ⟨ρ, hρ, h₁, h₂⟩ := F.filt.directed _ σ hσ τ hτ
        exact ⟨_, ⟨ρ, hρ, rfl⟩, (idemLE_iff V).mpr h₁, (idemLE_iff V).mpr h₂⟩
      factor_to := by
        intro W X hW f
        obtain ⟨σ, hσ, g, hg⟩ := F.filt.factor_to hW f.hom
        exact ⟨_, ⟨σ, hσ, rfl⟩, ObjectProperty.homMk g, ObjectProperty.hom_ext _ hg⟩
      factor_from := by
        intro X W hW f
        obtain ⟨σ, hσ, g, hg⟩ := F.filt.factor_from hW f.hom
        exact ⟨_, ⟨σ, hσ, rfl⟩, ObjectProperty.homMk g, ObjectProperty.hom_ext _ hg⟩
      sum := by
        intro X Y b hb
        obtain ⟨h₁, h₂⟩ := F.filt.sum _ (isBilimitMap V.ι hb)
        constructor
        · rintro _ ⟨σ, hσ, rfl⟩
          obtain ⟨α, hα, β, hβ, h⟩ := h₁ σ hσ
          exact ⟨_, ⟨α, hα, rfl⟩, _, ⟨β, hβ, rfl⟩, (idemLE_iff V).mpr h⟩
        · rintro _ ⟨α, hα, rfl⟩ _ ⟨β, hβ, rfl⟩
          obtain ⟨σ, hσ, h⟩ := h₂ α hα β hβ
          exact ⟨_, ⟨σ, hσ, rfl⟩, (idemLE_iff V).mpr h⟩ }
  star_ιE := by
    rintro X _ ⟨σ, hσ, rfl⟩
    exact ObjectProperty.hom_ext _ (F.star_ιE _ σ hσ)
  star_ιU := by
    rintro X _ ⟨σ, hσ, rfl⟩
    exact ObjectProperty.hom_ext _ (F.star_ιU _ σ hσ)

/-- The inclusion `(V ∩ U ⊂ V) → (U ⊂ A)`. -/
@[simps]
def restrictHom : FiltrationHom (F.restrict V) F := ⟨A.subIncl V, fun _ h ↦ h⟩

/-- For `U ⊆ V`, the subcategory of the restriction is strictly isomorphic to `U`. -/
def restrictSubIso (h : ∀ X, F.U X → V X) : (F.restrict V).sub ≅ F.sub where
  hom :=
    { F := F.U.lift ((F.restrict V).U.ι ⋙ V.ι) fun Z ↦ Z.2
      additive := ⟨ObjectProperty.hom_ext _ rfl⟩
      map_star _ := ObjectProperty.hom_ext _ rfl }
  inv :=
    { F := (F.restrict V).U.lift (V.lift F.U.ι fun Z ↦ h _ Z.2) fun Z ↦ Z.2
      additive := ⟨ObjectProperty.hom_ext _ (ObjectProperty.hom_ext _ rfl)⟩
      map_star _ := ObjectProperty.hom_ext _ (ObjectProperty.hom_ext _ rfl) }
  hom_inv_id := rfl
  inv_hom_id := rfl

end KaroubiFiltration

section Asymptotic

open Filter Topology AsymptoticCategory AsymptoticObject

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X]

variable (π X) in
/-- Transpose duality on `𝒜_G(X)`. -/
@[simps, implicit_reducible]
def asymptoticInvolution : StrictInvolution (AsymptoticCategory π X) where
  star := transpose
  star_comp := transpose_comp
  star_id := transpose_id
  star_add := transpose_add
  star_star := transpose_transpose

variable (π X) in
/-- `𝒜_G(X)` as an `InvCat`: based direct sums are unitary. -/
@[implicit_reducible] def asymptoticInvCat : InvCat where
  carrier := AsymptoticCategory π X
  inv := asymptoticInvolution π X
  unitary A B := ⟨{ toBinaryBicone := biprodBicone A B
                    isBilimit := isBinaryBilimitOfTotal _ (biprodBicone_total A B)
                    star_inl := rfl
                    star_inr := rfl }⟩

variable {S : Set X}

open scoped Classical in
/-- `A ∈ 𝒜_S(X)` iff `𝟙_A ∈ I_S`. -/
theorem supportProperty_iff_inIdeal_id {A : AsymptoticCategory π X} :
    supportProperty S A ↔ InIdeal S (𝟙 A) := by
  refine ⟨fun h ↦ ⟨A, h, 𝟙 A, 𝟙 A, by simp⟩, fun h ↦ ?_⟩
  have h₁ : InIdeal S (functor.map (𝟙 A.as)) := by
    rw [CategoryTheory.Functor.map_id]
    exact h
  have h' := (inIdeal_map_iff (𝟙 A.as)).mp h₁
  refine tendsto_zero_of_le h' fun i ↦ iSup_le fun b ↦ ?_
  have hb : (𝟙 A.as : A.as ⟶ A.as).1 i b b ≠ 0 := by
    change (1 : Matrix (Fin (A.as.rank i) × G i) (Fin (A.as.rank i) × G i) ℚ) b b ≠ 0
    simp
  exact ((endpointDist_le_iff.mp le_rfl) b b hb).1

instance (S : Set X) : IsAdditiveSub (supportProperty (π := π) S) where
  of_iso e hA := supportProperty_iff_inIdeal_id.mpr ⟨_, hA, e.inv, e.hom, e.inv_hom_id.symm⟩
  exists_zero := ⟨functor.obj zeroObj, functor.map_isZero isZero_zeroObj, isSupported_zeroObj⟩
  biprod_mem b hb hA hB := supportProperty_iff_inIdeal_id.mpr <| by
    rw [← IsBilimit.binary_total hb]
    exact InIdeal.add ⟨_, hA, _, _, rfl⟩ ⟨_, hB, _, _, rfl⟩

variable (π) in
/-- **Lemma 2.1** as a duality-compatible [CP95, 1.27] filtration: `𝒜_S(X) ⊂ 𝒜_G(X)`. -/
def supportKaroubiFiltration (S : Set X) : KaroubiFiltration (asymptoticInvCat π X) where
  U := supportProperty S
  additive := inferInstanceAs (IsAdditiveSub (supportProperty (π := π) S))
  filt := supportFiltration S
  star_ιE A σ hσ := (supportFiltration_transpose A σ hσ).1
  star_ιU A σ hσ := (supportFiltration_transpose A σ hσ).2

theorem supportKaroubiFiltration_sub_carrier :
    (supportKaroubiFiltration π S).sub.carrier = SupportCategory π S := rfl

/-- Smaller supports: `𝒜_S ⊂ 𝒜_T` for `S ⊆ T`. -/
def supportFiltrationHom {S T : Set X} (h : S ⊆ T) :
    FiltrationHom (supportKaroubiFiltration π S) (supportKaroubiFiltration π T) :=
  ⟨𝟙 _, fun _ hA ↦ IsSupported.mono h hA⟩

instance (S : Set X) : (supportKaroubiFiltration π S).U.IsStableUnderRetracts :=
  ⟨fun e h ↦ supportProperty_iff_inIdeal_id.mpr ⟨_, h, e.i, e.r, e.retract.symm⟩⟩

variable (π) in
/-- The support filtration `𝒜_Y ⊂ 𝒜_A` of the support category `𝒜_A`. -/
def supportRestrictFiltration (Y A : Set X) :
    KaroubiFiltration (supportKaroubiFiltration π A).sub :=
  (supportKaroubiFiltration π Y).restrict (supportKaroubiFiltration π A).U

/-- The map of filtrations `(𝒜_Y ⊂ 𝒜_A) → (𝒜_B ⊂ 𝒜)` for `Y ⊆ B`. -/
def supportRestrictHom {Y A B : Set X} (h : Y ⊆ B) :
    FiltrationHom (supportRestrictFiltration π Y A) (supportKaroubiFiltration π B) :=
  (KaroubiFiltration.restrictHom _ _).comp (supportFiltrationHom h)

/-- For `Y ⊆ A`, the subcategory `𝒜_Y` of `𝒜_A` is strictly isomorphic to `𝒜_Y`. -/
def supportRestrictSubIso {Y A : Set X} (h : Y ⊆ A) :
    (supportRestrictFiltration π Y A).sub ≅ (supportKaroubiFiltration π Y).sub :=
  KaroubiFiltration.restrictSubIso _ _ fun _ hZ ↦ IsSupported.mono h hZ

variable (π) in
/-- The exterior quotient `ℬ_Z(X) = 𝒜_G(X)/𝒜_Z(X)` as an `InvCat`. -/
abbrev exteriorInvCat (Z : Set X) : InvCat := (supportKaroubiFiltration π Z).quot

theorem exteriorInvCat_carrier (Z : Set X) : (exteriorInvCat π Z).carrier = ExteriorCategory π Z :=
  rfl

theorem exteriorInvCat_proj (Z : Set X) :
    (supportKaroubiFiltration π Z).proj.F = ExteriorCategory.functor := rfl

theorem exteriorInvCat_star {Z : Set X} {A B : AsymptoticCategory π X} (φ : A ⟶ B) :
    (exteriorInvCat π Z).inv.star (ExteriorCategory.functor.map φ) =
      ExteriorCategory.functor.map (transpose φ) := rfl

end Asymptotic

end

end HSFormal.LTheory

end

end _Consolidated_010

-- Source: HSFormal.LTheory.MiddleForm
section _Consolidated_011

@[expose] public section

/-!
# The middle form and `Sign_G` of a symmetric Poincaré complex (L-theory module M9a)

`PermRep G S`: the based permutation modules `ℚ^{Fin n × S}` of a group `G` acting on `S`, with
`G`-equivariant matrices as morphisms and transpose as strict involution `PermRep.inv G S`.  For
`S = G` this is `Free(ℚ[G])` with the duality of manuscript (3.2): in the free basis, rational
transpose is the group-ring adjoint (`regMatrix_transpose`), with no factor `1 / |G|`.

For `P = (C, p, φ) : SymPoincare (PermRep.inv G S) N` and `m = N - m`, the middle form lives on the
Kar cohomology `H^m(C, p) = H_m(C^{N-*}, p^*)` (`SymPoincare.middle`, cycles modulo boundaries and
`ker p^*`): `b([x], [y]) = ⟨x, φ y⟩` (`pairing`).  It is `G`-invariant, `(-1)^m`-symmetric
(`pairing_swap`) and nondegenerate by Poincaré duality (`mem_karBoundaries_of_pairing`).
`SymPoincare.sign` is `Sign_G` of this form (manuscript (3.1)); it is invariant under homotopy
isometries (`sign_eq_of_isometry`), additive (`sign_sum`), odd (`sign_neg`), and its value at `1`
is the ordinary signature (`sign_one`).  Isometry invariance and additivity use that an isometric
map out of a nondegenerate space is injective, so isometric maps both ways are isomorphisms
(`ratEquivariantSignature_eq_of_isometries`); no inverse on homology has to be constructed.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
open LinearMap (BilinForm)
open scoped Matrix

noncomputable section

section RatSign

variable {G V₁ V₂ : Type*} [Group G] [AddCommGroup V₁] [Module ℚ V₁] [FiniteDimensional ℚ V₁]
  [AddCommGroup V₂] [Module ℚ V₂] [FiniteDimensional ℚ V₂] {ρ₁ : Representation ℚ G V₁}
  {ρ₂ : Representation ℚ G V₂} {b₁ : BilinForm ℚ V₁} {b₂ : BilinForm ℚ V₂}

/-- The rational `Sign_G` is an isometry invariant. -/
theorem ratEquivariantSignature_congr [Finite G] (hb₁ : IsInvariantForm ρ₁ b₁) (e : V₁ ≃ₗ[ℚ] V₂)
    (he : ∀ g v, e (ρ₁ g v) = ρ₂ g (e v)) (hbe : ∀ v w, b₂ (e v) (e w) = b₁ v w) :
    ratEquivariantSignature ρ₂ b₂ = ratEquivariantSignature ρ₁ b₁ := by
  refine equivariantSignature_congr hb₁.baseChange (e.baseChange ℚ ℝ V₁ V₂) (fun g x ↦ ?_)
    fun x y ↦ ?_
  · induction x using TensorProduct.inductionOn with
    | add x x' hx hx' => simp only [map_add, hx, hx']
    | tmul a v => simp [LinearEquiv.baseChange_tmul, he]
  · have h : (BilinForm.baseChange ℝ b₂).compl₁₂ (e.baseChange ℚ ℝ V₁ V₂).toLinearMap
        (e.baseChange ℚ ℝ V₁ V₂).toLinearMap = BilinForm.baseChange ℝ b₁ :=
      bilin_baseChange_ext fun v w ↦ by simp [hbe]
    exact LinearMap.congr_fun₂ h x y

omit [FiniteDimensional ℚ V₁] [FiniteDimensional ℚ V₂] in
/-- An isometric map out of a nondegenerate space is injective. -/
lemma injective_of_isometry {f : V₁ →ₗ[ℚ] V₂} (hb₁ : LinearMap.SeparatingLeft b₁)
    (hf : ∀ x y, b₂ (f x) (f y) = b₁ x y) : Function.Injective f :=
  (injective_iff_map_eq_zero f).mpr fun x hx ↦ hb₁ x fun y ↦ by rw [← hf, hx, map_zero,
    LinearMap.zero_apply]

/-- Isometric maps in both directions between nondegenerate invariant forms, one of them
equivariant, force equal signatures. -/
theorem ratEquivariantSignature_eq_of_isometries [Finite G] (hb₁ : IsInvariantForm ρ₁ b₁)
    (hb₂ : IsInvariantForm ρ₂ b₂) (f : V₁ →ₗ[ℚ] V₂) (g : V₂ →ₗ[ℚ] V₁)
    (hf : ∀ x y, b₂ (f x) (f y) = b₁ x y) (hg : ∀ x y, b₁ (g x) (g y) = b₂ x y)
    (hfρ : ∀ σ v, f (ρ₁ σ v) = ρ₂ σ (f v)) :
    ratEquivariantSignature ρ₂ b₂ = ratEquivariantSignature ρ₁ b₁ := by
  have hfi := injective_of_isometry hb₁.nondegenerate.1 hf
  have hd := le_antisymm (LinearMap.finrank_le_finrank_of_injective hfi)
    (LinearMap.finrank_le_finrank_of_injective (injective_of_isometry hb₂.nondegenerate.1 hg))
  exact ratEquivariantSignature_congr hb₁ (.ofBijective f
    ⟨hfi, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hd).mp hfi⟩) hfρ hf

end RatSign

/-- A bilinear form vanishing on `W` in each argument descends to `V ⧸ W`. -/
def liftQ₂ {V : Type*} [AddCommGroup V] [Module ℚ V] (B : BilinForm ℚ V) (W : Submodule ℚ V)
    (h₁ : ∀ x ∈ W, ∀ y, B x y = 0) (h₂ : ∀ x, ∀ y ∈ W, B x y = 0) : BilinForm ℚ (V ⧸ W) :=
  W.liftQ (W.liftQ B.flip fun y hy ↦ LinearMap.ext fun x ↦ h₂ x y hy).flip fun x hx ↦
    Submodule.linearMap_qext _ (LinearMap.ext fun y ↦ h₁ x hx y)

@[simp]
lemma liftQ₂_mk {V : Type*} [AddCommGroup V] [Module ℚ V] (B : BilinForm ℚ V) (W : Submodule ℚ V)
    (h₁ h₂) (x y : V) :
    liftQ₂ B W h₁ h₂ (Submodule.Quotient.mk x) (Submodule.Quotient.mk y) = B x y := rfl

/-- `(ker M)^⊥ = range Mᵀ` for the dot product. -/
lemma exists_transpose_mulVec_eq {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι]
    [DecidableEq κ] (M : Matrix κ ι ℚ) {v : ι → ℚ} (h : ∀ u, M *ᵥ u = 0 → v ⬝ᵥ u = 0) :
    ∃ w, Mᵀ *ᵥ w = v := by
  have hv : dotProductEquiv ℚ ι v ∈ (LinearMap.ker M.mulVecLin).dualAnnihilator :=
    (Submodule.mem_dualAnnihilator _).mpr fun u hu ↦ h u hu
  rw [← LinearMap.range_dualMap_eq_dualAnnihilator_ker] at hv
  obtain ⟨χ, hχ⟩ := hv
  obtain ⟨w, rfl⟩ := (dotProductEquiv ℚ κ).surjective χ
  refine ⟨w, (dotProductEquiv ℚ ι).injective (LinearMap.ext fun u ↦ ?_)⟩
  rw [← hχ]
  simp [Matrix.mulVec_transpose, Matrix.dotProduct_mulVec]

lemma units_smul_mem {V : Type*} [AddCommGroup V] [Module ℚ V] {W : Submodule ℚ V} (u : ℤˣ)
    {x : V} (hx : x ∈ W) : u • x ∈ W := by
  rcases Int.units_eq_one_or u with rfl | rfl <;> simp [hx]

/-- The based permutation modules `ℚ^{Fin n × S}` of a group `G` acting on `S`; for `S = G` these
are the free modules `ℚ[G]^n`. -/
@[ext]
structure PermRep (G S : Type) where
  /-- The number of copies of `ℚ^S`. -/
  rank : ℕ

namespace PermRep

variable {G S : Type} [Group G] [MulAction G S]

/-- The basis `Fin n × S`. -/
abbrev Idx (X : PermRep G S) : Type := Fin X.rank × S

/-- The underlying rational vector space. -/
abbrev Sp (X : PermRep G S) : Type := X.Idx → ℚ

/-- `G` permutes the basis. -/
def act (X : PermRep G S) : Representation ℚ G X.Sp where
  toFun g := LinearMap.funLeft ℚ ℚ fun x : X.Idx ↦ (x.1, g⁻¹ • x.2)
  map_one' := LinearMap.ext fun _ ↦ funext fun _ ↦ by simp
  map_mul' g h := LinearMap.ext fun _ ↦ funext fun _ ↦ by simp [mul_smul]

@[simp]
lemma act_apply (X : PermRep G S) (g : G) (v : X.Sp) (x : X.Idx) :
    X.act g v x = v (x.1, g⁻¹ • x.2) := rfl

variable [Fintype S]

lemma dotProduct_act (X : PermRep G S) (g : G) (v w : X.Sp) :
    X.act g v ⬝ᵥ X.act g w = v ⬝ᵥ w :=
  Fintype.sum_equiv ((Equiv.refl _).prodCongr (MulAction.toPerm g⁻¹)) _ _ fun _ ↦ rfl

/-- The `G`-equivariant matrices `ℚ^X → ℚ^Y`. -/
def homSubmodule (X Y : PermRep G S) : Submodule ℚ (Matrix Y.Idx X.Idx ℚ) where
  carrier := {M | ∀ (g : G) i s j t, M (i, g • s) (j, g • t) = M (i, s) (j, t)}
  add_mem' ha hb g i s j t := by simp [ha g i s j t, hb g i s j t]
  zero_mem' := by simp
  smul_mem' c M h g i s j t := by simp [h g i s j t]

lemma mul_mem_homSubmodule {X Y Z : PermRep G S} {A : Matrix Z.Idx Y.Idx ℚ}
    {B : Matrix Y.Idx X.Idx ℚ} (hA : A ∈ homSubmodule Y Z) (hB : B ∈ homSubmodule X Y) :
    A * B ∈ homSubmodule X Z := fun g i s k u ↦
  (Fintype.sum_equiv ((Equiv.refl _).prodCongr (MulAction.toPerm g)) _ _ fun ⟨j, t⟩ ↦ by
    simp [hA g i s j t, hB g j t k u]).symm

variable [DecidableEq S]

instance : Category (PermRep G S) where
  Hom X Y := homSubmodule X Y
  id X := ⟨1, fun g i s j t ↦ by simp [Matrix.one_apply, Prod.ext_iff]⟩
  comp f g := ⟨g.1 * f.1, mul_mem_homSubmodule g.2 f.2⟩
  id_comp f := Subtype.ext (Matrix.mul_one _)
  comp_id f := Subtype.ext (Matrix.one_mul _)
  assoc f g h := Subtype.ext (Matrix.mul_assoc _ _ _).symm

variable {X Y Z : PermRep G S}

@[ext]
lemma hom_ext {f g : X ⟶ Y} (h : f.1 = g.1) : f = g := Subtype.ext h

@[simp] lemma comp_val (f : X ⟶ Y) (g : Y ⟶ Z) : (f ≫ g).1 = g.1 * f.1 := rfl

@[simp] lemma id_val (X : PermRep G S) : (𝟙 X : X ⟶ X).1 = 1 := rfl

instance : Preadditive (PermRep G S) where
  homGroup X Y := inferInstanceAs (AddCommGroup (homSubmodule X Y))
  add_comp _ _ _ _ _ _ := Subtype.ext (Matrix.mul_add _ _ _)
  comp_add _ _ _ _ _ _ := Subtype.ext (Matrix.add_mul _ _ _)

instance : Linear ℚ (PermRep G S) where
  homModule X Y := inferInstanceAs (Module ℚ (homSubmodule X Y))
  smul_comp _ _ _ _ _ _ := Subtype.ext (Matrix.mul_smul _ _ _)
  comp_smul _ _ _ _ _ _ := Subtype.ext (Matrix.smul_mul _ _ _)

variable (G S) in
/-- Transpose: the duality of `Free(ℚ[G])` in a free basis (manuscript (3.2)). -/
def inv : StrictInvolution (PermRep G S) where
  star f := ⟨f.1ᵀ, fun g i s j t ↦ f.2 g j t i s⟩
  star_comp _ _ := Subtype.ext (Matrix.transpose_mul _ _)
  star_id _ := Subtype.ext Matrix.transpose_one
  star_add _ _ := Subtype.ext (Matrix.transpose_add _ _)
  star_star _ := Subtype.ext (Matrix.transpose_transpose _)

@[simp] lemma star_val (f : X ⟶ Y) : ((inv G S).star f).1 = f.1ᵀ := rfl

/-- The `ℚ[G]`-matrix `A_ij = ∑_g f_{(i,1),(j,g)} g` of an endomorphism of `ℚ[G]^n`. -/
def groupMatrix [Fintype G] [DecidableEq G] {X : PermRep G G} (f : X ⟶ X) :
    Matrix (Fin X.rank) (Fin X.rank) (MonoidAlgebra ℚ G) :=
  Matrix.of fun i j ↦ MonoidAlgebra.ofCoeff (Finsupp.equivFunOnFinite.symm fun g ↦ f.1 (i, 1) (j, g))

/-- Manuscript (3.2): in the free basis `(i, g)` of `ℚ[G]^n` a morphism is the regular matrix of
its `ℚ[G]`-matrix, and the involution (transpose) is the group-ring adjoint `g ↦ g⁻¹`. -/
lemma val_eq_regMatrix [Fintype G] [DecidableEq G] {X : PermRep G G} (f : X ⟶ X) :
    f.1 = (regMatrix (groupMatrix f)).submatrix Prod.swap Prod.swap ∧
      ((inv G G).star f).1 = (regMatrix (groupAdjoint (groupMatrix f))).submatrix Prod.swap
        Prod.swap := by
  have h : f.1 = (regMatrix (groupMatrix f)).submatrix Prod.swap Prod.swap := by
    ext ⟨i, s⟩ ⟨j, t⟩
    simpa [regMatrix, groupMatrix] using (f.2 s⁻¹ i s j t).symm
  refine ⟨h, ?_⟩
  rw [star_val, h, Matrix.transpose_submatrix, regMatrix_transpose]

/-- The underlying linear map. -/
def toLin (f : X ⟶ Y) : X.Sp →ₗ[ℚ] Y.Sp := Matrix.mulVecLin f.1

lemma toLin_apply (f : X ⟶ Y) (v : X.Sp) : toLin f v = f.1 *ᵥ v := rfl

@[simp]
lemma toLin_comp (f : X ⟶ Y) (g : Y ⟶ Z) (v : X.Sp) : toLin (f ≫ g) v = toLin g (toLin f v) :=
  (Matrix.mulVec_mulVec _ _ _).symm

@[simp] lemma toLin_id (v : X.Sp) : toLin (𝟙 X) v = v := Matrix.one_mulVec v

@[simp]
lemma toLin_add (f g : X ⟶ Y) (v : X.Sp) : toLin (f + g) v = toLin f v + toLin g v :=
  Matrix.add_mulVec _ _ _

@[simp] lemma toLin_zero (v : X.Sp) : toLin (0 : X ⟶ Y) v = 0 := Matrix.zero_mulVec v

@[simp]
lemma toLin_neg (f : X ⟶ Y) (v : X.Sp) : toLin (-f) v = -toLin f v := Matrix.neg_mulVec _ _

@[simp]
lemma toLin_units_smul (u : ℤˣ) (f : X ⟶ Y) (v : X.Sp) : toLin (u • f) v = u • toLin f v := by
  rcases Int.units_eq_one_or u with rfl | rfl <;> simp

lemma toLin_eqToHom_trans {X' : PermRep G S} (h : X = Y) (h' : Y = X') (v : X.Sp) :
    toLin (eqToHom h') (toLin (eqToHom h) v) = toLin (eqToHom (h.trans h')) v := by
  rw [← toLin_comp, eqToHom_trans]

lemma toLin_comp_eq {Y' : PermRep G S} {f : X ⟶ Y} {g : Y ⟶ Z} {f' : X ⟶ Y'} {g' : Y' ⟶ Z}
    (h : f ≫ g = f' ≫ g') (v : X.Sp) : toLin g (toLin f v) = toLin g' (toLin f' v) := by
  rw [← toLin_comp, h, toLin_comp]

/-- `⟨f^* x, y⟩ = ⟨x, f y⟩`. -/
lemma toLin_star_dotProduct (f : X ⟶ Y) (x : Y.Sp) (y : X.Sp) :
    toLin ((inv G S).star f) x ⬝ᵥ y = x ⬝ᵥ toLin f y := by
  simp [toLin_apply, Matrix.mulVec_transpose, Matrix.dotProduct_mulVec]

lemma dotProduct_toLin_star (f : X ⟶ Y) (x : X.Sp) (y : Y.Sp) :
    x ⬝ᵥ toLin ((inv G S).star f) y = toLin f x ⬝ᵥ y := by
  rw [dotProduct_comm, toLin_star_dotProduct, dotProduct_comm]

/-- Morphisms are equivariant. -/
lemma toLin_act (f : X ⟶ Y) (g : G) (v : X.Sp) : toLin f (X.act g v) = Y.act g (toLin f v) := by
  funext ⟨i, s⟩
  simp only [toLin_apply, act_apply, Matrix.mulVec, dotProduct]
  exact Fintype.sum_equiv ((Equiv.refl _).prodCongr (MulAction.toPerm g⁻¹)) _ _ fun ⟨j, t⟩ ↦ by
    simp [f.2 g⁻¹ i s j t]

section KarHomology

variable (E : ChainComplex (PermRep G S) ℤ) (e : E ⟶ E) (r : ℤ)

/-- The cycles `ker d_r`. -/
def cycles : Submodule ℚ (E.X r).Sp :=
  LinearMap.ker (toLin (E.d r (r - 1)))

/-- Boundaries plus `ker e`: the cycles vanishing in the homology of the Kar complex `(E, e)`. -/
def karBoundaries : Submodule ℚ (E.X r).Sp :=
  LinearMap.range (toLin (E.d (r + 1) r)) ⊔ LinearMap.ker (toLin (e.f r))

/-- The homology `H_r(E, e)` of the Kar complex `(E, e)`: cycles modulo `karBoundaries`.  For a
chain idempotent `e` this is the homology of the subcomplex `im e` (`z ↦ e z`). -/
abbrev karHomology : Type :=
  cycles E r ⧸ (karBoundaries E e r).comap (cycles E r).subtype

lemma act_mem_cycles (g : G) {x : (E.X r).Sp} (hx : x ∈ cycles E r) :
    (E.X r).act g x ∈ cycles E r := by
  rw [cycles, LinearMap.mem_ker] at hx ⊢
  rw [toLin_act, hx, map_zero]

lemma act_mem_karBoundaries (g : G) {x : (E.X r).Sp} (hx : x ∈ karBoundaries E e r) :
    (E.X r).act g x ∈ karBoundaries E e r := by
  obtain ⟨_, ⟨w, rfl⟩, z, hz, rfl⟩ := Submodule.mem_sup.mp hx
  rw [map_add, ← toLin_act]
  refine Submodule.add_mem_sup ⟨_, rfl⟩ ?_
  rw [LinearMap.mem_ker] at hz ⊢
  rw [toLin_act, hz, map_zero]

/-- The representation of `G` on `H_r(E, e)`. -/
def karRep : Representation ℚ G (karHomology E e r) :=
  ((E.X r).act.subrepresentation _ fun g _ ↦ act_mem_cycles E r g).quotient _
    fun g _ hx ↦ act_mem_karBoundaries E e r g hx

variable {E e} {E' : ChainComplex (PermRep G S) ℤ} {e' : E' ⟶ E'}

lemma toLin_mem_cycles (h : E ⟶ E') {x : (E.X r).Sp} (hx : x ∈ cycles E r) :
    toLin (h.f r) x ∈ cycles E' r := by
  rw [cycles, LinearMap.mem_ker] at hx ⊢
  rw [← toLin_comp, h.comm, toLin_comp, hx, map_zero]

lemma toLin_mem_karBoundaries (h : E ⟶ E') (hh : e ≫ h = h ≫ e') {x : (E.X r).Sp}
    (hx : x ∈ karBoundaries E e r) : toLin (h.f r) x ∈ karBoundaries E' e' r := by
  obtain ⟨_, ⟨w, rfl⟩, z, hz, rfl⟩ := Submodule.mem_sup.mp hx
  rw [map_add, ← toLin_comp, ← h.comm, toLin_comp]
  refine Submodule.add_mem_sup ⟨_, rfl⟩ ?_
  rw [LinearMap.mem_ker] at hz ⊢
  rw [← toLin_comp, ← comp_f, ← hh, comp_f, toLin_comp, hz, map_zero]

/-- The map on Kar homology induced by a chain map `h` with `e h = h e'`. -/
def karMap (h : E ⟶ E') (hh : e ≫ h = h ≫ e') : karHomology E e r →ₗ[ℚ] karHomology E' e' r :=
  Submodule.mapQ _ _ ((toLin (h.f r)).restrict fun _ ↦ toLin_mem_cycles r h)
    fun _ hx ↦ toLin_mem_karBoundaries r h hh hx

@[simp]
lemma karMap_mk (h : E ⟶ E') (hh : e ≫ h = h ≫ e') (x : cycles E r) :
    karMap r h hh (Submodule.Quotient.mk x) =
      Submodule.Quotient.mk ⟨toLin (h.f r) x, toLin_mem_cycles r h x.2⟩ := rfl

lemma karMap_karRep (h : E ⟶ E') (hh : e ≫ h = h ≫ e') (g : G) (x : karHomology E e r) :
    karMap r h hh (karRep E e r g x) = karRep E' e' r g (karMap r h hh x) := by
  obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ x
  exact congrArg Submodule.Quotient.mk (Subtype.ext (toLin_act (h.f r) g x.1))

end KarHomology

section Pairing

variable {N : ℤ} {C C' : ChainComplex (PermRep G S) ℤ} (m : ℤ) (hm : m = N - m)

/-- `d^*` is the dual differential up to the sign `(-1)^r`. -/
lemma star_d (r r' : ℤ) :
    (inv G S).star (C.d (N - r') (N - r)) = r.negOnePow • (dualComplex (inv G S) N C).d r r' := by
  rw [dualComplex_d, smul_smul, Int.units_mul_self, one_smul]

/-- The Kronecker pairing of a middle cocycle with a boundary vanishes. -/
lemma dotProduct_d_eq_zero {x : (C.X (N - m)).Sp} (hx : x ∈ cycles (dualComplex (inv G S) N C) m)
    (z : (C.X (N - (m - 1))).Sp) : x ⬝ᵥ toLin (C.d (N - (m - 1)) (N - m)) z = 0 := by
  have h : toLin ((inv G S).star (C.d (N - (m - 1)) (N - m))) x = 0 := by
    have h := LinearMap.mem_ker.mp hx
    rw [dualComplex_d] at h
    erw [toLin_units_smul, smul_eq_zero_iff_eq] at h
    exact h
  rw [← toLin_star_dotProduct, h, zero_dotProduct]

/-- The middle pairing `⟨x, φ y⟩` on `C^{N-*}_m = C_{N-m}`, using `m = N - m`. -/
def pairing (φ : dualComplex (inv G S) N C ⟶ C) : BilinForm ℚ (C.X (N - m)).Sp :=
  LinearMap.mk₂ ℚ
    (fun x y ↦ x ⬝ᵥ
      toLin (φ.f (N - m)) (toLin (eqToHom (congrArg (dualComplex (inv G S) N C).X hm)) y))
    (fun _ _ _ ↦ add_dotProduct _ _ _) (fun _ _ _ ↦ smul_dotProduct _ _ _)
    (fun _ _ _ ↦ by simp [dotProduct_add]) (fun _ _ _ ↦ by simp [dotProduct_smul])

lemma pairing_apply (φ : dualComplex (inv G S) N C ⟶ C) (x y : (C.X (N - m)).Sp) :
    pairing m hm φ x y =
      x ⬝ᵥ toLin (φ.f (N - m)) (toLin (eqToHom (congrArg (dualComplex (inv G S) N C).X hm)) y) :=
  rfl

lemma pairing_add (φ φ' : dualComplex (inv G S) N C ⟶ C) :
    pairing m hm (φ + φ') = pairing m hm φ + pairing m hm φ' :=
  LinearMap.ext₂ fun x y ↦ by
    rw [LinearMap.add_apply, LinearMap.add_apply, pairing_apply, pairing_apply, pairing_apply,
      add_f_apply, toLin_add, dotProduct_add]

lemma pairing_neg (φ : dualComplex (inv G S) N C ⟶ C) : pairing m hm (-φ) = -pairing m hm φ :=
  LinearMap.ext₂ fun x y ↦ by
    rw [LinearMap.neg_apply, LinearMap.neg_apply, pairing_apply, pairing_apply, neg_f_apply,
      toLin_neg, dotProduct_neg]

lemma pairing_act (φ : dualComplex (inv G S) N C ⟶ C) (g : G) (x y : (C.X (N - m)).Sp) :
    pairing m hm φ ((C.X (N - m)).act g x) ((C.X (N - m)).act g y) = pairing m hm φ x y := by
  rw [pairing_apply, pairing_apply]
  erw [toLin_act, toLin_act]
  exact dotProduct_act _ g _ _

lemma pairing_d (φ : dualComplex (inv G S) N C ⟶ C) {x}
    (hx : x ∈ cycles (dualComplex (inv G S) N C) m) (z) :
    pairing m hm φ x (toLin ((dualComplex (inv G S) N C).d (m + 1) m) z) = 0 := by
  rw [pairing_apply, toLin_comp_eq (eqToHom_naturality₂ (dualComplex (inv G S) N C).d
    (show m + 1 = N - (m - 1) by omega) hm), toLin_comp_eq (φ.comm _ _).symm]
  exact dotProduct_d_eq_zero m hx _

lemma pairing_kar {p : C ⟶ C} (φ : dualComplex (inv G S) N C ⟶ C)
    (hφ : dualHom (inv G S) N p ≫ φ = φ) (x) {y}
    (hy : y ∈ LinearMap.ker (toLin ((dualHom (inv G S) N p).f m))) : pairing m hm φ x y = 0 := by
  have h : ∀ w, toLin (φ.f (N - m)) w =
      toLin (φ.f (N - m)) (toLin ((dualHom (inv G S) N p).f (N - m)) w) := fun w ↦ by
    rw [← toLin_comp, ← comp_f, hφ]
  rw [pairing_apply, h, ← toLin_comp_eq (f_comp_eqToHom (dualHom (inv G S) N p) hm),
    LinearMap.mem_ker.mp hy, map_zero, map_zero, dotProduct_zero]

/-- `T φ = φ` makes the middle pairing `(-1)^{m(N-m)}`-symmetric. -/
lemma pairing_swap (φ : dualComplex (inv G S) N C ⟶ C) (hφ : IsStrictSymm (inv G S) N φ)
    (x y : (C.X (N - m)).Sp) :
    pairing m hm φ x y = (m * (N - m)).negOnePow • pairing m hm φ y x := by
  have hT : φ.f m = (m * (N - m)).negOnePow • ((inv G S).star (φ.f (N - m)) ≫
      eqToHom (congrArg C.X (sub_sub_cancel N m))) := by
    conv_lhs => rw [← hφ]
    exact transposeHom_f φ m
  rw [pairing_apply, ← toLin_comp_eq (f_comp_eqToHom φ hm), ← toLin_star_dotProduct,
    star_eqToHom, hT, toLin_units_smul, dotProduct_smul, toLin_comp, ← toLin_star_dotProduct]
  erw [star_eqToHom, toLin_eqToHom_trans, dotProduct_toLin_star, dotProduct_comm]
  rfl

/-- `⟨x, f φ f^* y⟩ = ⟨f^* x, φ f^* y⟩`. -/
lemma pairing_conj (f : C' ⟶ C) (φ : dualComplex (inv G S) N C' ⟶ C') (x y : (C.X (N - m)).Sp) :
    pairing m hm (dualHom (inv G S) N f ≫ φ ≫ f) x y =
      pairing m hm φ (toLin ((dualHom (inv G S) N f).f m) x)
        (toLin ((dualHom (inv G S) N f).f m) y) := by
  rw [pairing_apply, comp_f, comp_f, toLin_comp, toLin_comp,
    ← toLin_comp_eq (f_comp_eqToHom (dualHom (inv G S) N f) hm), ← toLin_star_dotProduct]
  rfl

/-- Homotopic structures give the same pairing on middle cocycles. -/
lemma pairing_homotopy {φ φ' : dualComplex (inv G S) N C ⟶ C} (H : Homotopy φ φ') {x y}
    (hx : x ∈ cycles (dualComplex (inv G S) N C) m)
    (hy : y ∈ cycles (dualComplex (inv G S) N C) m) :
    pairing m hm φ x y = pairing m hm φ' x y := by
  have hc := H.comm (N - m)
  rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel (N - m) (N - (m + 1)) by simp; omega),
    prevD_eq _ (show (ComplexShape.down ℤ).Rel (N - (m - 1)) (N - m) by simp; omega)] at hc
  rw [pairing_apply, pairing_apply, hc, toLin_add, toLin_add, dotProduct_add, dotProduct_add,
    toLin_comp, toLin_comp, ← toLin_comp_eq (eqToHom_naturality₂ (dualComplex (inv G S) N C).d hm
      (show m - 1 = N - (m + 1) by omega)), LinearMap.mem_ker.mp hy, map_zero, map_zero,
    dotProduct_zero, zero_add, dotProduct_d_eq_zero m hx, zero_add]

end Pairing

end PermRep

open PermRep

namespace SymPoincare

variable {G S : Type} [Group G] [MulAction G S] [Fintype S] [DecidableEq S] {N : ℤ}
  (P Q : SymPoincare (inv G S) N) (m : ℤ) (hm : m = N - m)

/-- Poincaré duality: a middle cocycle orthogonal to all middle cocycles vanishes in
`H^m(C, p)`.  With `ψ φ ≃ p`, `⟨p^* x, z⟩ = ⟨x, φ ψ z⟩ = 0` for every cycle `z` of `C_{N-m}`,
so `p^* x ∈ (ker d)^⊥ = im d^*`. -/
theorem mem_karBoundaries_of_pairing {x : ((dualComplex (inv G S) N P.C).X m).Sp}
    (hx : x ∈ PermRep.cycles (dualComplex (inv G S) N P.C) m)
    (h : ∀ y ∈ PermRep.cycles (dualComplex (inv G S) N P.C) m, pairing m hm P.φ x y = 0) :
    x ∈ karBoundaries (dualComplex (inv G S) N P.C) (dualHom (inv G S) N P.p) m := by
  obtain ⟨ψ, -, ⟨H⟩, -⟩ := P.poincare
  have hc := H.comm (N - m)
  rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel (N - m) (N - (m + 1)) by simp; omega),
    prevD_eq _ (show (ComplexShape.down ℤ).Rel (N - (m - 1)) (N - m) by simp; omega)] at hc
  have key : ∀ z, (P.C.d (N - m) (N - (m + 1))).1 *ᵥ z = 0 →
      toLin ((dualHom (inv G S) N P.p).f m) x ⬝ᵥ z = 0 := by
    intro z hz
    replace hz : toLin (P.C.d (N - m) (N - (m + 1))) z = 0 := hz
    have hy : toLin (eqToHom (congrArg (dualComplex (inv G S) N P.C).X hm.symm))
        (toLin (ψ.f (N - m)) z) ∈ PermRep.cycles (dualComplex (inv G S) N P.C) m := by
      rw [PermRep.cycles, LinearMap.mem_ker, toLin_comp_eq (eqToHom_naturality₂
        (dualComplex (inv G S) N P.C).d hm.symm (show N - (m + 1) = m - 1 by omega)).symm,
        toLin_comp_eq (ψ.comm _ _), hz, map_zero, map_zero]
    have := h _ hy
    rw [pairing_apply, toLin_eqToHom_trans, eqToHom_refl, toLin_id, ← toLin_comp, ← comp_f, hc,
      toLin_add, toLin_add, dotProduct_add, dotProduct_add, toLin_comp, hz, map_zero,
      dotProduct_zero, zero_add, toLin_comp, dotProduct_d_eq_zero m hx, zero_add] at this
    rw [dualHom_f]
    erw [toLin_star_dotProduct]
    exact this
  obtain ⟨w, hw⟩ := exists_transpose_mulVec_eq _ key
  have hq : toLin ((dualHom (inv G S) N P.p).f m) x ∈
      LinearMap.range (toLin ((dualComplex (inv G S) N P.C).d (m + 1) m)) := by
    rw [← hw, ← star_val, ← toLin_apply, star_d]
    erw [toLin_units_smul]
    exact units_smul_mem _ ⟨w, rfl⟩
  have hqq : toLin ((dualHom (inv G S) N P.p).f m) (toLin ((dualHom (inv G S) N P.p).f m) x) =
      toLin ((dualHom (inv G S) N P.p).f m) x := by
    rw [← toLin_comp, ← comp_f, ← dualHom_comp, P.p_idem]
  have := Submodule.add_mem_sup hq (show x - toLin ((dualHom (inv G S) N P.p).f m) x ∈
    LinearMap.ker (toLin ((dualHom (inv G S) N P.p).f m)) by
      rw [LinearMap.mem_ker, map_sub, hqq, sub_self])
  rwa [add_sub_cancel] at this

/-- The Kar cohomology `H^m(C, p) = H_m(C^{N-*}, p^*)`, which carries the middle form. -/
abbrev middle : Type :=
  karHomology (dualComplex (inv G S) N P.C) (dualHom (inv G S) N P.p) m

/-- The `G`-action on `H^m(C, p)`. -/
abbrev middleRep : Representation ℚ G (P.middle m) :=
  karRep _ _ m

lemma pairing_karBoundaries {x y : (P.C.X (N - m)).Sp}
    (hx : x ∈ PermRep.cycles (dualComplex (inv G S) N P.C) m)
    (hy : y ∈ karBoundaries (dualComplex (inv G S) N P.C) (dualHom (inv G S) N P.p) m) :
    pairing m hm P.φ x y = 0 := by
  obtain ⟨_, ⟨w, rfl⟩, z, hz, rfl⟩ := Submodule.mem_sup.mp hy
  rw [map_add, pairing_d m hm _ hx, pairing_kar m hm _ P.dualHom_p_comp_φ _ hz, add_zero]

/-- The middle form `b([x], [y]) = ⟨x, φ y⟩` on `H^m(C, p)`. -/
def middleForm : BilinForm ℚ (P.middle m) :=
  liftQ₂ ((pairing m hm P.φ).compl₁₂ (PermRep.cycles (dualComplex (inv G S) N P.C) m).subtype
    (PermRep.cycles (dualComplex (inv G S) N P.C) m).subtype) _
    (fun x hx y ↦ by
      change pairing m hm P.φ x.1 y.1 = 0
      rw [pairing_swap m hm _ P.symm, show pairing m hm P.φ y.1 x.1 = 0 from
        P.pairing_karBoundaries m hm y.2 hx, smul_zero])
    (fun x y hy ↦ P.pairing_karBoundaries m hm x.2 hy)

lemma middleForm_mk (x y : PermRep.cycles (dualComplex (inv G S) N P.C) m) :
    P.middleForm m hm (Submodule.Quotient.mk x) (Submodule.Quotient.mk y) =
      pairing m hm P.φ x.1 y.1 := rfl

/-- The middle form is `(-1)^m`-symmetric. -/
theorem middleForm_swap (u v : P.middle m) :
    P.middleForm m hm u v = m.negOnePow • P.middleForm m hm v u := by
  obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ u
  obtain ⟨y, rfl⟩ := Submodule.Quotient.mk_surjective _ v
  have hε : (m * (N - m)).negOnePow = m.negOnePow := by rw [← hm, Int.negOnePow_mul_self]
  rw [middleForm_mk, middleForm_mk, pairing_swap m hm _ P.symm, hε]

/-- The middle form is nondegenerate (Poincaré duality). -/
theorem middleForm_nondegenerate : (P.middleForm m hm).Nondegenerate := by
  have hl : LinearMap.SeparatingLeft (P.middleForm m hm) := fun u hu ↦ by
    obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ u
    exact (Submodule.Quotient.mk_eq_zero _).mpr (P.mem_karBoundaries_of_pairing m hm x.2
      fun y hy ↦ hu (Submodule.Quotient.mk ⟨y, hy⟩))
  refine ⟨hl, fun v hv ↦ hl v fun u ↦ ?_⟩
  rw [P.middleForm_swap m hm, hv, smul_zero]

/-- For even `m` the middle form is a nondegenerate invariant symmetric form. -/
theorem isInvariantForm_middleForm (he : Even m) :
    IsInvariantForm (P.middleRep m) (P.middleForm m hm) where
  isSymm := ⟨fun u v ↦ by
    rw [P.middleForm_swap m hm, Int.negOnePow_even _ he, one_smul]⟩
  nondegenerate := P.middleForm_nondegenerate m hm
  map_map g u v := by
    obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ u
    obtain ⟨y, rfl⟩ := Submodule.Quotient.mk_surjective _ v
    exact pairing_act m hm P.φ g x.1 y.1

/-- `Sign_G(C, p, φ)` (manuscript (3.1)): the equivariant signature of the middle form on
`H^m(C, p)`, `N = 2m`. -/
def sign : G → ℂ :=
  ratEquivariantSignature (P.middleRep m) (P.middleForm m hm)

lemma neg_middleForm : P.neg.middleForm m hm = -P.middleForm m hm :=
  LinearMap.ext₂ fun u v ↦ by
    obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ u
    obtain ⟨y, rfl⟩ := Submodule.Quotient.mk_surjective _ v
    exact LinearMap.congr_fun₂ (pairing_neg m hm P.φ) x.1 y.1

variable {P Q} in
/-- The map `f^* : H^m(Q) → H^m(P)` of a homotopy isometry `f : P ≃ Q`. -/
def HomotopyIsometry.middleMap (e : HomotopyIsometry P Q) : Q.middle m →ₗ[ℚ] P.middle m :=
  karMap m (dualHom (inv G S) N e.f) (by
    rw [← dualHom_comp, ← dualHom_comp, e.f_comp_p, e.p_comp_f])

variable {P Q} in
/-- `f^*` is an isometry: `⟨f^* x, φ f^* y⟩ = ⟨x, f φ f^* y⟩ = ⟨x, φ' y⟩` on cocycles. -/
lemma HomotopyIsometry.middleForm_middleMap (e : HomotopyIsometry P Q) (u v : Q.middle m) :
    P.middleForm m hm (e.middleMap m u) (e.middleMap m v) = Q.middleForm m hm u v := by
  obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ u
  obtain ⟨y, rfl⟩ := Submodule.Quotient.mk_surjective _ v
  exact (pairing_conj m hm e.f P.φ x.1 y.1).symm.trans (pairing_homotopy m hm e.conj x.2 y.2)

variable (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r))

lemma sumInl_comp_p : sumInl b ≫ (P.sum Q b).p = P.p ≫ sumInl b := by simp
lemma sumInr_comp_p : sumInr b ≫ (P.sum Q b).p = Q.p ≫ sumInr b := by simp
lemma p_comp_sumFst : (P.sum Q b).p ≫ sumFst b = sumFst b ≫ P.p := by simp
lemma p_comp_sumSnd : (P.sum Q b).p ≫ sumSnd b = sumSnd b ≫ Q.p := by simp

/-- `(inl^*, inr^*) : H^m(P ⊕ Q) → H^m(P) × H^m(Q)`. -/
def sumToProd : (P.sum Q b).middle m →ₗ[ℚ] P.middle m × Q.middle m :=
  (karMap m (dualHom (inv G S) N (sumInl b))
      (by rw [← dualHom_comp, ← dualHom_comp, sumInl_comp_p])).prod
    (karMap m (dualHom (inv G S) N (sumInr b))
      (by rw [← dualHom_comp, ← dualHom_comp, sumInr_comp_p]))

/-- `fst^* + snd^* : H^m(P) × H^m(Q) → H^m(P ⊕ Q)`. -/
def prodToSum : P.middle m × Q.middle m →ₗ[ℚ] (P.sum Q b).middle m :=
  (karMap m (dualHom (inv G S) N (sumFst b))
      (by rw [← dualHom_comp, ← dualHom_comp, p_comp_sumFst])).coprod
    (karMap m (dualHom (inv G S) N (sumSnd b))
      (by rw [← dualHom_comp, ← dualHom_comp, p_comp_sumSnd]))

lemma pairing_sum (x y : ((P.sum Q b).C.X (N - m)).Sp) :
    pairing m hm (P.sum Q b).φ x y =
      pairing m hm P.φ (toLin ((dualHom (inv G S) N (sumInl b)).f m) x)
          (toLin ((dualHom (inv G S) N (sumInl b)).f m) y) +
        pairing m hm Q.φ (toLin ((dualHom (inv G S) N (sumInr b)).f m) x)
          (toLin ((dualHom (inv G S) N (sumInr b)).f m) y) := by
  rw [sum_φ, pairing_add, LinearMap.add_apply, LinearMap.add_apply, pairing_conj, pairing_conj]

lemma middleForm_sumToProd (u v : (P.sum Q b).middle m) :
    orthSum (P.middleForm m hm) (Q.middleForm m hm) (P.sumToProd Q m b u) (P.sumToProd Q m b v) =
      (P.sum Q b).middleForm m hm u v := by
  obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ u
  obtain ⟨y, rfl⟩ := Submodule.Quotient.mk_surjective _ v
  exact (P.pairing_sum Q m hm b x.1 y.1).symm

lemma middleForm_prodToSum (u v : P.middle m × Q.middle m) :
    (P.sum Q b).middleForm m hm (P.prodToSum Q m b u) (P.prodToSum Q m b v) =
      orthSum (P.middleForm m hm) (Q.middleForm m hm) u v := by
  obtain ⟨u₁, u₂⟩ := u
  obtain ⟨v₁, v₂⟩ := v
  obtain ⟨x₁, rfl⟩ := Submodule.Quotient.mk_surjective _ u₁
  obtain ⟨x₂, rfl⟩ := Submodule.Quotient.mk_surjective _ u₂
  obtain ⟨y₁, rfl⟩ := Submodule.Quotient.mk_surjective _ v₁
  obtain ⟨y₂, rfl⟩ := Submodule.Quotient.mk_surjective _ v₂
  have h₁₁ (w : (P.C.X (N - m)).Sp) : toLin ((dualHom (inv G S) N (sumInl b)).f m)
      (toLin ((dualHom (inv G S) N (sumFst b)).f m) w) = w := by
    rw [← toLin_comp, ← comp_f, dualHom_sumFst_dualHom_sumInl, id_f, toLin_id]
  have h₁₂ (w : (Q.C.X (N - m)).Sp) : toLin ((dualHom (inv G S) N (sumInl b)).f m)
      (toLin ((dualHom (inv G S) N (sumSnd b)).f m) w) = 0 := by
    rw [← toLin_comp, ← comp_f, dualHom_sumSnd_dualHom_sumInl, zero_f, toLin_zero]
  have h₂₁ (w : (P.C.X (N - m)).Sp) : toLin ((dualHom (inv G S) N (sumInr b)).f m)
      (toLin ((dualHom (inv G S) N (sumFst b)).f m) w) = 0 := by
    rw [← toLin_comp, ← comp_f, dualHom_sumFst_dualHom_sumInr, zero_f, toLin_zero]
  have h₂₂ (w : (Q.C.X (N - m)).Sp) : toLin ((dualHom (inv G S) N (sumInr b)).f m)
      (toLin ((dualHom (inv G S) N (sumSnd b)).f m) w) = w := by
    rw [← toLin_comp, ← comp_f, dualHom_sumSnd_dualHom_sumInr, id_f, toLin_id]
  change pairing m hm (P.sum Q b).φ
      (toLin ((dualHom (inv G S) N (sumFst b)).f m) x₁.1 +
        toLin ((dualHom (inv G S) N (sumSnd b)).f m) x₂.1)
      (toLin ((dualHom (inv G S) N (sumFst b)).f m) y₁.1 +
        toLin ((dualHom (inv G S) N (sumSnd b)).f m) y₂.1) =
    pairing m hm P.φ x₁.1 y₁.1 + pairing m hm Q.φ x₂.1 y₂.1
  rw [pairing_sum]
  simp only [map_add, h₁₁, h₁₂, h₂₁, h₂₂, add_zero, zero_add]

lemma prodToSum_middleRep (g : G) (u : P.middle m × Q.middle m) :
    P.prodToSum Q m b (((P.middleRep m).prod (Q.middleRep m)) g u) =
      (P.sum Q b).middleRep m g (P.prodToSum Q m b u) := by
  obtain ⟨u₁, u₂⟩ := u
  rw [Representation.prod_apply_apply, prodToSum]
  erw [LinearMap.coprod_apply, LinearMap.coprod_apply]
  rw [map_add, karMap_karRep, karMap_karRep]

variable [Finite G]

/-- `Sign_G` is invariant under homotopy isometries ([Ran89, 3.10] ⇒ well defined on classes). -/
theorem sign_eq_of_isometry {P Q : SymPoincare (inv G S) N} (he : Even m)
    (e : HomotopyIsometry P Q) : P.sign m hm = Q.sign m hm :=
  ratEquivariantSignature_eq_of_isometries (Q.isInvariantForm_middleForm m hm he)
    (P.isInvariantForm_middleForm m hm he) (e.middleMap m) (e.symm.middleMap m)
    (e.middleForm_middleMap m hm) (e.symm.middleForm_middleMap m hm) (karMap_karRep m _ _)

/-- `Sign_G` is additive. -/
theorem sign_sum (he : Even m) : (P.sum Q b).sign m hm = P.sign m hm + Q.sign m hm := by
  have hP := P.isInvariantForm_middleForm m hm he
  have hQ := Q.isInvariantForm_middleForm m hm he
  rw [sign, sign, sign, ← ratEquivariantSignature_orthSum hP hQ]
  exact ratEquivariantSignature_eq_of_isometries (hP.orthSum hQ)
    ((P.sum Q b).isInvariantForm_middleForm m hm he) (P.prodToSum Q m b) (P.sumToProd Q m b)
    (P.middleForm_prodToSum Q m hm b) (P.middleForm_sumToProd Q m hm b)
    (P.prodToSum_middleRep Q m b)

/-- `Sign_G(-P) = -Sign_G(P)`. -/
theorem sign_neg (he : Even m) : P.neg.sign m hm = -P.sign m hm := by
  rw [sign, sign, neg_middleForm]
  exact ratEquivariantSignature_neg (P.isInvariantForm_middleForm m hm he)

/-- The value of `Sign_G` at `1` is the ordinary signature of the middle form. -/
theorem sign_one (he : Even m) : P.sign m hm 1 = ratSignature (P.middleForm m hm) :=
  let hb := P.isInvariantForm_middleForm m hm he
  ratEquivariantSignature_one hb.isSymm hb.nondegenerate hb.map_map

section Four

variable (P Q : SymPoincare (inv G S) 4)

/-- `Sign_G` of a 4-dimensional complex, read off `H^2(C, p)` (manuscript (3.1)). -/
abbrev sign₄ : G → ℂ := P.sign 2 (by norm_num)

theorem sign₄_eq_of_isometry {P Q : SymPoincare (inv G S) 4} (e : HomotopyIsometry P Q) :
    P.sign₄ = Q.sign₄ :=
  sign_eq_of_isometry 2 _ even_two e

theorem sign₄_sum (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r)) :
    (P.sum Q b).sign₄ = P.sign₄ + Q.sign₄ :=
  P.sign_sum Q 2 _ b even_two

theorem sign₄_neg : P.neg.sign₄ = -P.sign₄ := P.sign_neg 2 _ even_two

theorem sign₄_one : P.sign₄ 1 = ratSignature (P.middleForm 2 (by norm_num)) :=
  P.sign_one 2 _ even_two

end Four

end SymPoincare

end

end HSFormal.LTheory

end

end _Consolidated_011

-- Source: HSFormal.LTheory.Model.CZ
section _Consolidated_012

@[expose] public section

/-!
# The bounded category `C_ℤ(A)` (lower L-theory model, module 1)

For an `InvCat` `A`, the bounded category `C_ℤ(A)` of [PW85] ([Ran92, §§4, 15]):

* objects `X = (X_v)_{v ∈ ℤ}` are arbitrary `ℤ`-indexed families of objects of `A` (every point of
  `ℤ` carries one object, so local finiteness is automatic);
* morphisms `f : X ⟶ Y` are matrices `f w v : X_v ⟶ Y_w` (target index first) of bounded
  propagation: `∃ b, |w - v| > b → f w v = 0` (`PropLE`);
* composition is the matrix product `(f ≫ g) u v = ∑ᶠ w, f w v ≫ g u w`, a finite sum since `f`
  is bounded; `matComp_eq_sum_left`/`matComp_eq_sum_right` evaluate it over explicit windows;
* biproducts and unitary bicones are pointwise (`biconeOf`, `unitaryBicone`); the involution is
  the entrywise transpose `(f^*) v w = (f w v)^*`.

`InvCat.cz A` packages this as an `InvCat`.  The functoriality `CZ.map`, its laws, the iterates
`InvCat.czIter` and `CZ.mapIter` are in `Model/CZFunctor.lean`.

The API is stated for `CZ.Obj A`; `InvCat.cz` is reducible, so it applies verbatim to `A.cz`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HSFormal.Compression

noncomputable section

namespace CZ

variable (A : InvCat)

/-- An object of `C_ℤ(A)`: an object of `A` at every `v : ℤ`. -/
@[ext]
structure Obj where
  /-- The object at position `v`. -/
  obj : ℤ → A

variable {A}

/-- Raw matrices `f w v : X v ⟶ Y w` (target index first). -/
abbrev Mat (X Y : Obj A) : Type := ∀ w v : ℤ, X.obj v ⟶ Y.obj w

/-- `f` has propagation at most `b`. -/
def PropLE {X Y : Obj A} (f : Mat X Y) (b : ℕ) : Prop :=
  ∀ w v, (b : ℤ) < |w - v| → f w v = 0

/-! ### Windows and propagation bounds -/

/-- The window `[v - b, v + b]`. -/
def window (v : ℤ) (b : ℕ) : Finset ℤ := Finset.Icc (v - b) (v + b)

lemma lt_abs_of_notMem_window {v w : ℤ} {b : ℕ} (h : w ∉ window v b) : (b : ℤ) < |w - v| := by
  simp only [window, Finset.mem_Icc, not_and_or, not_le] at h
  rw [lt_abs]; omega

lemma lt_abs_of_notMem_window' {v w : ℤ} {b : ℕ} (h : w ∉ window v b) : (b : ℤ) < |v - w| := by
  rw [abs_sub_comm]; exact lt_abs_of_notMem_window h

variable {X Y Z T : Obj A}

namespace PropLE

variable {f g : Mat X Y} {b c : ℕ}

lemma mono (hf : PropLE f b) (h : b ≤ c) : PropLE f c := fun w v hwv ↦
  hf w v (lt_of_le_of_lt (by exact_mod_cast h) hwv)

lemma zero (b : ℕ) : PropLE (0 : Mat X Y) b := fun _ _ _ ↦ rfl

lemma add (hf : PropLE f b) (hg : PropLE g c) : PropLE (f + g) (max b c) := fun w v h ↦ by
  change f w v + g w v = 0
  rw [(hf.mono (le_max_left b c)) w v h, (hg.mono (le_max_right b c)) w v h, add_zero]

lemma smul (r : ℚ) (hf : PropLE f b) : PropLE (r • f) b := fun w v h ↦ by
  change r • f w v = 0
  rw [hf w v h, smul_zero]

/-- Entries outside the window of a column vanish. -/
lemma eq_zero_col (hf : PropLE f b) {w v : ℤ} (h : w ∉ window v b) : f w v = 0 :=
  hf w v (lt_abs_of_notMem_window h)

/-- Entries outside the window of a row vanish. -/
lemma eq_zero_row (hf : PropLE f b) {w v : ℤ} (h : v ∉ window w b) : f w v = 0 :=
  hf w v (lt_abs_of_notMem_window' h)

end PropLE

/-- Bounded matrices form a `ℚ`-submodule. -/
def boundedSubmodule (X Y : Obj A) : Submodule ℚ (Mat X Y) where
  carrier := {f | ∃ b, PropLE f b}
  zero_mem' := ⟨0, PropLE.zero 0⟩
  add_mem' := fun ⟨_, hf⟩ ⟨_, hg⟩ ↦ ⟨_, hf.add hg⟩
  smul_mem' r _ := fun ⟨_, hf⟩ ↦ ⟨_, hf.smul r⟩

lemma mem_boundedSubmodule {f : Mat X Y} : f ∈ boundedSubmodule X Y ↔ ∃ b, PropLE f b :=
  Iff.rfl

/-! ### Matrix product -/

/-- Matrix product `(f ≫ g) u v = ∑ᶠ w, f w v ≫ g u w`. -/
def matComp (f : Mat X Y) (g : Mat Y Z) : Mat X Z :=
  fun u v ↦ ∑ᶠ w, f w v ≫ g u w

/-- The product over any window containing all nonzero terms. -/
lemma matComp_eq_sum {f : Mat X Y} {g : Mat Y Z} {u v : ℤ} (s : Finset ℤ)
    (h : ∀ w ∉ s, f w v ≫ g u w = 0) : matComp f g u v = ∑ w ∈ s, f w v ≫ g u w :=
  finsum_eq_sum_of_support_subset _ fun w hw ↦ by
    by_contra hs
    exact (Function.mem_support.mp hw) (h w hs)

/-- The product, using the bound of the left factor (window around the column). -/
lemma matComp_eq_sum_left {f : Mat X Y} {b : ℕ} (hf : PropLE f b) (g : Mat Y Z) (u v : ℤ) :
    matComp f g u v = ∑ w ∈ window v b, f w v ≫ g u w :=
  matComp_eq_sum _ fun _ hw ↦ by rw [hf.eq_zero_col hw, zero_comp]

/-- The product, using the bound of the right factor (window around the row). -/
lemma matComp_eq_sum_right (f : Mat X Y) {g : Mat Y Z} {b : ℕ} (hg : PropLE g b) (u v : ℤ) :
    matComp f g u v = ∑ w ∈ window u b, f w v ≫ g u w :=
  matComp_eq_sum _ fun _ hw ↦ by rw [hg.eq_zero_row hw, comp_zero]

/-- The rows of a bounded matrix meeting a column are finite. -/
lemma finite_support_comp (f : boundedSubmodule X Y) (g : Mat Y Z) (u v : ℤ) :
    (Function.support fun w ↦ f.1 w v ≫ g u w).Finite := by
  obtain ⟨b, hb⟩ := f.2
  refine (window v b).finite_toSet.subset fun w hw ↦ ?_
  by_contra h
  exact (Function.mem_support.mp hw) (by rw [hb.eq_zero_col h, zero_comp])

lemma PropLE.matComp {f : Mat X Y} {g : Mat Y Z} {b c : ℕ} (hf : PropLE f b) (hg : PropLE g c) :
    PropLE (matComp f g) (b + c) := fun u v h ↦ by
  rw [matComp_eq_sum_left hf]
  refine Finset.sum_eq_zero fun w hw ↦ ?_
  refine (hg u w ?_).symm ▸ comp_zero
  simp only [window, Finset.mem_Icc] at hw
  push_cast at h
  rw [lt_abs] at h ⊢
  omega

lemma matComp_mem (f : boundedSubmodule X Y) (g : boundedSubmodule Y Z) :
    matComp f.1 g.1 ∈ boundedSubmodule X Z := by
  obtain ⟨b, hb⟩ := f.2
  obtain ⟨c, hc⟩ := g.2
  exact ⟨_, hb.matComp hc⟩

/-- Associativity; only the outer factors need to be bounded. -/
lemma matComp_assoc {f : Mat X Y} {h : Mat Z T} {b c : ℕ} (hf : PropLE f b) (g : Mat Y Z)
    (hh : PropLE h c) : matComp (matComp f g) h = matComp f (matComp g h) := by
  funext u v
  rw [matComp_eq_sum_right _ hh, matComp_eq_sum_left hf]
  simp_rw [matComp_eq_sum_left hf, matComp_eq_sum_right _ hh, Preadditive.sum_comp, Preadditive.comp_sum,
    Category.assoc]
  exact Finset.sum_comm

lemma matComp_add_left (f f' : Mat X Y) {g : Mat Y Z} {b : ℕ} (hg : PropLE g b) :
    matComp (f + f') g = matComp f g + matComp f' g := by
  funext u v
  simp only [matComp_eq_sum_right _ hg, Pi.add_apply, add_comp, Finset.sum_add_distrib]

lemma matComp_add_right {f : Mat X Y} {b : ℕ} (hf : PropLE f b) (g g' : Mat Y Z) :
    matComp f (g + g') = matComp f g + matComp f g' := by
  funext u v
  simp only [matComp_eq_sum_left hf, Pi.add_apply, comp_add, Finset.sum_add_distrib]

lemma matComp_smul_left (r : ℚ) (f : Mat X Y) {g : Mat Y Z} {b : ℕ} (hg : PropLE g b) :
    matComp (r • f) g = r • matComp f g := by
  funext u v
  simp only [matComp_eq_sum_right _ hg, Pi.smul_apply, Linear.smul_comp, Finset.smul_sum]

lemma matComp_smul_right {f : Mat X Y} {b : ℕ} (hf : PropLE f b) (r : ℚ) (g : Mat Y Z) :
    matComp f (r • g) = r • matComp f g := by
  funext u v
  simp only [matComp_eq_sum_left hf, Pi.smul_apply, Linear.comp_smul, Finset.smul_sum]

/-! ### Diagonal matrices -/

/-- The diagonal matrix with entries `d v`. -/
def diagMat (d : ∀ v, X.obj v ⟶ Y.obj v) : Mat X Y :=
  fun w v ↦ if h : v = w then d v ≫ eqToHom (congrArg Y.obj h) else 0

lemma diagMat_self (d : ∀ v, X.obj v ⟶ Y.obj v) (v : ℤ) : diagMat d v v = d v := by
  rw [diagMat, dite_eq_left rfl, eqToHom_refl, comp_id]

lemma diagMat_ne (d : ∀ v, X.obj v ⟶ Y.obj v) {w v : ℤ} (h : v ≠ w) : diagMat d w v = 0 :=
  dite_eq_right h

lemma propLE_diagMat (d : ∀ v, X.obj v ⟶ Y.obj v) : PropLE (diagMat d) 0 := fun w v h ↦
  diagMat_ne d fun hvw ↦ by subst hvw; simp at h

lemma diagMat_matComp (d : ∀ v, X.obj v ⟶ Y.obj v) (g : Mat Y Z) :
    matComp (diagMat d) g = fun u v ↦ d v ≫ g u v := by
  funext u v
  rw [matComp_eq_sum {v} fun w hw ↦ by
    rw [diagMat_ne d (Ne.symm (Finset.notMem_singleton.mp hw)), zero_comp],
    Finset.sum_singleton, diagMat_self]

lemma matComp_diagMat (f : Mat X Y) (e : ∀ v, Y.obj v ⟶ Z.obj v) :
    matComp f (diagMat e) = fun u v ↦ f u v ≫ e u := by
  funext u v
  rw [matComp_eq_sum {u} fun w hw ↦ by
    rw [diagMat_ne e (Finset.notMem_singleton.mp hw), comp_zero],
    Finset.sum_singleton, diagMat_self]

/-- The identity matrix. -/
def matId (X : Obj A) : Mat X X := diagMat fun v ↦ 𝟙 (X.obj v)

lemma matId_matComp (f : Mat X Y) : matComp (matId X) f = f := by
  rw [matId, diagMat_matComp]; exact funext fun u ↦ funext fun v ↦ id_comp (f u v)

lemma matComp_matId (f : Mat X Y) : matComp f (matId Y) = f := by
  rw [matId, matComp_diagMat]; exact funext fun u ↦ funext fun v ↦ comp_id (f u v)

/-! ### The category -/

instance category : SmallCategory (Obj A) where
  Hom X Y := boundedSubmodule X Y
  id X := ⟨matId X, ⟨0, propLE_diagMat _⟩⟩
  comp f g := ⟨matComp f.1 g.1, matComp_mem f g⟩
  id_comp f := Subtype.ext (matId_matComp f.1)
  comp_id f := Subtype.ext (matComp_matId f.1)
  assoc f g h := Subtype.ext <| by
    obtain ⟨b, hb⟩ := f.2
    obtain ⟨c, hc⟩ := h.2
    exact matComp_assoc hb g.1 hc

lemma comp_mat (f : X ⟶ Y) (g : Y ⟶ Z) : (f ≫ g).1 = matComp f.1 g.1 := rfl

lemma id_mat (X : Obj A) : (𝟙 X : X ⟶ X).1 = matId X := rfl

/-- The entries of a composite, as a `finsum`. -/
lemma comp_apply (f : X ⟶ Y) (g : Y ⟶ Z) (u v : ℤ) :
    (f ≫ g).1 u v = ∑ᶠ w, f.1 w v ≫ g.1 u w := rfl

@[ext]
lemma hom_ext {f g : X ⟶ Y} (h : ∀ w v, f.1 w v = g.1 w v) : f = g :=
  Subtype.ext (funext fun w ↦ funext fun v ↦ h w v)

/-- A bounded matrix as a morphism. -/
def homMk (f : Mat X Y) (b : ℕ) (hf : PropLE f b) : X ⟶ Y := ⟨f, b, hf⟩

@[simp] lemma homMk_apply (f : Mat X Y) (b : ℕ) (hf : PropLE f b) (w v : ℤ) :
    (homMk f b hf).1 w v = f w v := rfl

lemma exists_propLE (f : X ⟶ Y) : ∃ b, PropLE f.1 b := f.2

/-- The entries of a composite over the window of the left factor's bound. -/
lemma comp_apply_left (f : X ⟶ Y) {b : ℕ} (hf : PropLE f.1 b) (g : Y ⟶ Z) (u v : ℤ) :
    (f ≫ g).1 u v = ∑ w ∈ window v b, f.1 w v ≫ g.1 u w :=
  matComp_eq_sum_left hf g.1 u v

/-- The entries of a composite over the window of the right factor's bound. -/
lemma comp_apply_right (f : X ⟶ Y) (g : Y ⟶ Z) {b : ℕ} (hg : PropLE g.1 b) (u v : ℤ) :
    (f ≫ g).1 u v = ∑ w ∈ window u b, f.1 w v ≫ g.1 u w :=
  matComp_eq_sum_right f.1 hg u v

instance preadditive : Preadditive (Obj A) where
  homGroup X Y := inferInstanceAs (AddCommGroup (boundedSubmodule X Y))
  add_comp _ _ _ f f' g := Subtype.ext <| by
    obtain ⟨b, hb⟩ := g.2
    exact matComp_add_left f.1 f'.1 hb
  comp_add _ _ _ f g g' := Subtype.ext <| by
    obtain ⟨b, hb⟩ := f.2
    exact matComp_add_right hb g.1 g'.1

instance linear : Linear ℚ (Obj A) where
  homModule X Y := inferInstanceAs (Module ℚ (boundedSubmodule X Y))
  smul_comp _ _ _ r f g := Subtype.ext <| by
    obtain ⟨b, hb⟩ := g.2
    exact matComp_smul_left r f.1 hb
  comp_smul _ _ _ f r g := Subtype.ext <| by
    obtain ⟨b, hb⟩ := f.2
    exact matComp_smul_right hb r g.1

/-- The entry `(w, v)` as an additive map. -/
def entry (X Y : Obj A) (w v : ℤ) : (X ⟶ Y) →+ (X.obj v ⟶ Y.obj w) where
  toFun f := f.1 w v
  map_zero' := rfl
  map_add' _ _ := rfl

@[simp] lemma entry_apply (f : X ⟶ Y) (w v : ℤ) : entry X Y w v f = f.1 w v := rfl

@[simp] lemma zero_apply (w v : ℤ) : (0 : X ⟶ Y).1 w v = 0 := rfl

@[simp] lemma add_apply (f g : X ⟶ Y) (w v : ℤ) : (f + g).1 w v = f.1 w v + g.1 w v := rfl

@[simp] lemma neg_apply (f : X ⟶ Y) (w v : ℤ) : (-f).1 w v = -f.1 w v := rfl

@[simp] lemma sub_apply (f g : X ⟶ Y) (w v : ℤ) : (f - g).1 w v = f.1 w v - g.1 w v := rfl

@[simp] lemma smul_apply (r : ℚ) (f : X ⟶ Y) (w v : ℤ) : (r • f).1 w v = r • f.1 w v := rfl

@[simp] lemma sum_apply {ι : Type*} (s : Finset ι) (f : ι → (X ⟶ Y)) (w v : ℤ) :
    (∑ i ∈ s, f i).1 w v = ∑ i ∈ s, (f i).1 w v :=
  map_sum (entry X Y w v) f s

/-! ### Diagonal morphisms -/

/-- The diagonal morphism with entries `d v`. -/
def diag (d : ∀ v, X.obj v ⟶ Y.obj v) : X ⟶ Y := ⟨diagMat d, 0, propLE_diagMat d⟩

lemma diag_mat (d : ∀ v, X.obj v ⟶ Y.obj v) : (diag d).1 = diagMat d := rfl

@[simp] lemma diag_apply_self (d : ∀ v, X.obj v ⟶ Y.obj v) (v : ℤ) : (diag d).1 v v = d v :=
  diagMat_self d v

lemma diag_apply_ne (d : ∀ v, X.obj v ⟶ Y.obj v) {w v : ℤ} (h : v ≠ w) : (diag d).1 w v = 0 :=
  diagMat_ne d h

@[simp] lemma diag_comp_apply (d : ∀ v, X.obj v ⟶ Y.obj v) (g : Y ⟶ Z) (u v : ℤ) :
    (diag d ≫ g).1 u v = d v ≫ g.1 u v :=
  congrFun (congrFun (diagMat_matComp d g.1) u) v

@[simp] lemma comp_diag_apply (f : X ⟶ Y) (e : ∀ v, Y.obj v ⟶ Z.obj v) (u v : ℤ) :
    (f ≫ diag e).1 u v = f.1 u v ≫ e u :=
  congrFun (congrFun (matComp_diagMat f.1 e) u) v

lemma diag_ext {d d' : ∀ v, X.obj v ⟶ Y.obj v} (h : ∀ v, d v = d' v) : diag d = diag d' :=
  congrArg diag (funext h)

lemma diag_id (X : Obj A) : diag (fun v ↦ 𝟙 (X.obj v)) = 𝟙 X := rfl

lemma diag_comp_diag (d : ∀ v, X.obj v ⟶ Y.obj v) (e : ∀ v, Y.obj v ⟶ Z.obj v) :
    diag d ≫ diag e = diag fun v ↦ d v ≫ e v := by
  ext w v
  rw [diag_comp_apply]
  by_cases h : v = w
  · subst h; rw [diag_apply_self, diag_apply_self]
  · rw [diag_apply_ne _ h, diag_apply_ne _ h, comp_zero]

lemma diag_entrywise {d : ∀ v, X.obj v ⟶ Y.obj v} {f : X ⟶ Y}
    (h : ∀ v, d v = f.1 v v) (h' : ∀ w v, v ≠ w → f.1 w v = 0) : diag d = f := by
  ext w v
  by_cases hvw : v = w
  · subst hvw; rw [diag_apply_self, h]
  · rw [diag_apply_ne _ hvw, h' w v hvw]

lemma diag_zero : diag (fun v ↦ (0 : X.obj v ⟶ Y.obj v)) = 0 :=
  diag_entrywise (fun _ ↦ rfl) fun _ _ _ ↦ rfl

lemma diag_add (d e : ∀ v, X.obj v ⟶ Y.obj v) : diag (fun v ↦ d v + e v) = diag d + diag e :=
  diag_entrywise (fun v ↦ by simp) fun w v h ↦ by simp [diag_apply_ne _ h]

lemma diag_neg (d : ∀ v, X.obj v ⟶ Y.obj v) : diag (fun v ↦ -d v) = -diag d :=
  diag_entrywise (fun v ↦ by simp) fun w v h ↦ by simp [diag_apply_ne _ h]

lemma diag_smul (r : ℚ) (d : ∀ v, X.obj v ⟶ Y.obj v) : diag (fun v ↦ r • d v) = r • diag d :=
  diag_entrywise (fun v ↦ by simp) fun w v h ↦ by simp [diag_apply_ne _ h]

lemma diag_sum {ι : Type*} (s : Finset ι) (d : ι → ∀ v, X.obj v ⟶ Y.obj v) :
    diag (fun v ↦ ∑ i ∈ s, d i v) = ∑ i ∈ s, diag (d i) :=
  diag_entrywise (fun v ↦ by simp) fun w v h ↦ by simp [diag_apply_ne _ h]

/-- The diagonal isomorphism with components `e v`. -/
@[simps]
def diagIso (e : ∀ v, X.obj v ≅ Y.obj v) : X ≅ Y where
  hom := diag fun v ↦ (e v).hom
  inv := diag fun v ↦ (e v).inv
  hom_inv_id := by rw [diag_comp_diag, ← diag_id]; exact diag_ext fun v ↦ (e v).hom_inv_id
  inv_hom_id := by rw [diag_comp_diag, ← diag_id]; exact diag_ext fun v ↦ (e v).inv_hom_id

/-! ### Zero object and biproducts -/

open ZeroObject in
/-- The zero object: `0` at every position. -/
def zeroObj : Obj A := ⟨fun _ ↦ 0⟩

lemma isZero_of_forall {X : Obj A} (h : ∀ v, IsZero (X.obj v)) : IsZero X :=
  (IsZero.iff_id_eq_zero _).mpr (hom_ext fun _ v ↦ (h v).eq_of_src _ _)

open ZeroObject in
instance hasZeroObject : HasZeroObject (Obj A) :=
  ⟨⟨zeroObj, isZero_of_forall fun _ ↦ isZero_zero _⟩⟩

/-- The pointwise bicone of bicones `b v`. -/
@[simps]
def biconeOf (b : ∀ v, BinaryBicone (X.obj v) (Y.obj v)) : BinaryBicone X Y where
  pt := ⟨fun v ↦ (b v).pt⟩
  fst := diag fun v ↦ (b v).fst
  snd := diag fun v ↦ (b v).snd
  inl := diag fun v ↦ (b v).inl
  inr := diag fun v ↦ (b v).inr
  inl_fst := by rw [diag_comp_diag, ← diag_id]; exact diag_ext fun v ↦ (b v).inl_fst
  inl_snd := by rw [diag_comp_diag, ← diag_zero]; exact diag_ext fun v ↦ (b v).inl_snd
  inr_fst := by rw [diag_comp_diag, ← diag_zero]; exact diag_ext fun v ↦ (b v).inr_fst
  inr_snd := by rw [diag_comp_diag, ← diag_id]; exact diag_ext fun v ↦ (b v).inr_snd

/-- Pointwise bilimit bicones form a bilimit bicone. -/
def biconeOfIsBilimit {b : ∀ v, BinaryBicone (X.obj v) (Y.obj v)} (hb : ∀ v, (b v).IsBilimit) :
    (biconeOf b).IsBilimit :=
  isBinaryBilimitOfTotal _ <| by
    simp only [biconeOf_fst, biconeOf_inl, biconeOf_snd, biconeOf_inr]
    erw [diag_comp_diag, diag_comp_diag, ← diag_add, ← diag_id]
    exact diag_ext fun v ↦ IsBilimit.binary_total (hb v)

instance hasBinaryBiproducts : HasBinaryBiproducts (Obj A) :=
  ⟨fun X Y ↦ HasBinaryBiproduct.mk
    ⟨_, biconeOfIsBilimit fun v ↦ (A.unitary (X.obj v) (Y.obj v)).some.isBilimit⟩⟩

instance hasFiniteBiproducts : HasFiniteBiproducts (Obj A) := hasFiniteBiproducts_of_binary

/-! ### The involution -/

/-- Entrywise transpose of matrices: `(starMat f) v w = (f w v)^*`. -/
def starMat (f : Mat X Y) : Mat Y X := fun v w ↦ A.inv.star (f w v)

lemma PropLE.starMat {f : Mat X Y} {b : ℕ} (hf : PropLE f b) : PropLE (starMat f) b :=
  fun v w h ↦ by
    change A.inv.star (f w v) = 0
    rw [hf w v (by rwa [abs_sub_comm]), A.inv.star_zero]

lemma star_finsetSum {P Q : A} {ι : Type*} (s : Finset ι) (f : ι → (P ⟶ Q)) :
    A.inv.star (∑ i ∈ s, f i) = ∑ i ∈ s, A.inv.star (f i) :=
  map_sum (A.inv.starHom P Q) f s

lemma starMat_matComp {f : Mat X Y} {b : ℕ} (hf : PropLE f b) (g : Mat Y Z) :
    starMat (matComp f g) = matComp (starMat g) (starMat f) := by
  funext w v
  change A.inv.star (matComp f g v w) = _
  rw [matComp_eq_sum_left hf, matComp_eq_sum_right _ hf.starMat, star_finsetSum]
  exact Finset.sum_congr rfl fun x _ ↦ A.inv.star_comp _ _

lemma starMat_diagMat (d : ∀ v, X.obj v ⟶ Y.obj v) :
    starMat (diagMat d) = diagMat fun v ↦ A.inv.star (d v) := by
  funext w v
  change A.inv.star (diagMat d v w) = _
  by_cases h : v = w
  · subst h; rw [diagMat_self, diagMat_self]
  · rw [diagMat_ne _ (Ne.symm h), diagMat_ne _ h, A.inv.star_zero]

lemma starMat_mem (f : X ⟶ Y) : starMat f.1 ∈ boundedSubmodule Y X :=
  f.2.elim fun _ hb ↦ ⟨_, hb.starMat⟩

/-- The entrywise transpose of a morphism. -/
def star (f : X ⟶ Y) : Y ⟶ X := ⟨starMat f.1, starMat_mem f⟩

/-- The induced object-fixing strict involution. -/
def involution : StrictInvolution (Obj A) where
  star := star
  star_comp f g := Subtype.ext <| f.2.elim fun _ hb ↦ starMat_matComp hb g.1
  star_id X := Subtype.ext (starMat_diagMat _ |>.trans <| congrArg diagMat <|
    funext fun v ↦ A.inv.star_id (X.obj v))
  star_add _ _ := Subtype.ext <| funext fun _ ↦ funext fun _ ↦ A.inv.star_add _ _
  star_star _ := Subtype.ext <| funext fun _ ↦ funext fun _ ↦ A.inv.star_star _

@[simp] lemma star_apply (f : X ⟶ Y) (w v : ℤ) :
    (involution.star f).1 w v = A.inv.star (f.1 v w) := rfl

lemma star_diag (d : ∀ v, X.obj v ⟶ Y.obj v) :
    involution.star (diag d) = diag fun v ↦ A.inv.star (d v) :=
  Subtype.ext (starMat_diagMat d)

/-- The pointwise unitary bicone. -/
@[simps! toBinaryBicone]
def unitaryBicone (b : ∀ v, UnitaryBicone A.inv (X.obj v) (Y.obj v)) :
    UnitaryBicone involution X Y where
  toBinaryBicone := biconeOf fun v ↦ (b v).toBinaryBicone
  isBilimit := biconeOfIsBilimit fun v ↦ (b v).isBilimit
  star_inl := by
    rw [biconeOf_inl, biconeOf_fst]; erw [star_diag]; exact diag_ext fun v ↦ (b v).star_inl
  star_inr := by
    rw [biconeOf_inr, biconeOf_snd]; erw [star_diag]; exact diag_ext fun v ↦ (b v).star_inr

/-- Pointwise unitary bicones are unitary. -/
lemma unitary (X Y : Obj A) : Nonempty (UnitaryBicone involution X Y) :=
  ⟨unitaryBicone fun v ↦ (A.unitary (X.obj v) (Y.obj v)).some⟩

end CZ

/-- **The bounded category** `C_ℤ(A)` [PW85; Ran92, §§4, 15] as an `InvCat`.  Reducible, so the
`CZ` API (stated for `CZ.Obj A`) applies to `A.cz`. -/
abbrev InvCat.cz (A : InvCat) : InvCat where
  carrier := CZ.Obj A
  inv := CZ.involution
  unitary := CZ.unitary

end

end HSFormal.LTheory

end

end _Consolidated_012

-- Source: HSFormal.LTheory.Model.CZFunctor
section _Consolidated_013

@[expose] public section

/-!
# Functoriality of the bounded category `C_ℤ(A)` (lower L-theory model, module 2)

`CZ.map Φ : A.cz ⟶ B.cz` applies a duality-preserving functor `Φ : A ⟶ B` entrywise; it is
strictly functorial (`map_id`, `map_comp`) and carries unitary natural isomorphisms
(`mapUnitaryIso`) and finite unitary sums (`mapIsFinSum`) to the same, componentwise diagonal.
The iterates `InvCat.czIter k A = C_ℤ(⋯ C_ℤ(A))` and `CZ.mapIter k Φ` inherit these laws.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HSFormal.Compression

noncomputable section

namespace CZ

variable {A B C : InvCat} {X Y Z : Obj A}

/-- The entrywise image of an object. -/
@[reducible]
def mapObj (Φ : A ⟶ B) (X : Obj A) : Obj B := ⟨fun v ↦ Φ.F.obj (X.obj v)⟩

/-- The entrywise image of a matrix. -/
def mapMat (Φ : A ⟶ B) (f : Mat X Y) : Mat (mapObj Φ X) (mapObj Φ Y) :=
  fun w v ↦ Φ.F.map (f w v)

lemma PropLE.mapMat (Φ : A ⟶ B) {f : Mat X Y} {b : ℕ} (hf : PropLE f b) :
    PropLE (CZ.mapMat Φ f) b := fun w v h ↦ by
  change Φ.F.map (f w v) = 0
  rw [hf w v h, Functor.map_zero]

lemma mapMat_diagMat (Φ : A ⟶ B) (d : ∀ v, X.obj v ⟶ Y.obj v) :
    mapMat Φ (diagMat d) = diagMat (Y := mapObj Φ Y) fun v ↦ Φ.F.map (d v) := by
  funext w v
  change Φ.F.map (diagMat d w v) = _
  by_cases h : v = w
  · subst h; rw [diagMat_self, diagMat_self]
  · rw [diagMat_ne _ h, diagMat_ne _ h, Functor.map_zero]

lemma mapMat_matComp (Φ : A ⟶ B) {f : Mat X Y} {b : ℕ} (hf : PropLE f b) (g : Mat Y Z) :
    mapMat Φ (matComp f g) = matComp (mapMat Φ f) (mapMat Φ g) := by
  funext u v
  change Φ.F.map (matComp f g u v) = _
  rw [matComp_eq_sum_left hf, matComp_eq_sum_left (hf.mapMat Φ), Functor.map_sum]
  exact Finset.sum_congr rfl fun w _ ↦ Φ.F.map_comp _ _

/-- The entrywise image of a morphism. -/
def mapHom (Φ : A ⟶ B) (f : X ⟶ Y) : mapObj Φ X ⟶ mapObj Φ Y :=
  ⟨mapMat Φ f.1, f.2.elim fun _ hb ↦ ⟨_, hb.mapMat Φ⟩⟩

/-- The entrywise functor `C_ℤ(A) ⥤ C_ℤ(B)`. -/
def mapFunctor (Φ : A ⟶ B) : Obj A ⥤ Obj B where
  obj := mapObj Φ
  map := mapHom Φ
  map_id X := Subtype.ext <| (mapMat_diagMat Φ _).trans <| congrArg diagMat <|
    funext fun v ↦ Φ.F.map_id (X.obj v)
  map_comp f g := Subtype.ext <| f.2.elim fun _ hb ↦ mapMat_matComp Φ hb g.1

/-- **Functoriality of `C_ℤ`**: entrywise application of `Φ`. -/
def map (Φ : A ⟶ B) : A.cz ⟶ B.cz where
  F := mapFunctor Φ
  additive := ⟨fun {_ _ _ _} ↦ Subtype.ext <| funext fun _ ↦ funext fun _ ↦ Φ.F.map_add⟩
  map_star _ := Subtype.ext <| funext fun _ ↦ funext fun _ ↦ Φ.map_star _

@[simp] lemma map_obj_obj (Φ : A ⟶ B) (X : A.cz) (v : ℤ) :
    ((map Φ).F.obj X).obj v = Φ.F.obj (X.obj v) := rfl

@[simp] lemma map_map_apply (Φ : A ⟶ B) {X Y : A.cz} (f : X ⟶ Y) (w v : ℤ) :
    ((map Φ).F.map f).1 w v = Φ.F.map (f.1 w v) := rfl

lemma map_diag (Φ : A ⟶ B) {X Y : A.cz} (d : ∀ v, X.obj v ⟶ Y.obj v) :
    (map Φ).F.map (diag d) = diag (Y := (map Φ).F.obj Y) fun v ↦ Φ.F.map (d v) :=
  Subtype.ext (mapMat_diagMat Φ d)

lemma map_id (A : InvCat) : map (𝟙 A) = 𝟙 A.cz := rfl

lemma map_comp (Φ : A ⟶ B) (Ψ : B ⟶ C) : map (Φ ≫ Ψ) = map Φ ≫ map Ψ := rfl

/-- Unitary natural isomorphisms are carried entrywise. -/
@[simps! iso_hom_app iso_inv_app]
def mapUnitaryIso {Φ Ψ : A ⟶ B} (e : InvCat.UnitaryIso Φ Ψ) :
    InvCat.UnitaryIso (map Φ) (map Ψ) where
  iso := NatIso.ofComponents
    (fun X ↦ diagIso (X := (map Φ).F.obj X) (Y := (map Ψ).F.obj X) fun v ↦ e.iso.app (X.obj v))
    fun {X Y} f ↦ by
      ext u v
      erw [diagIso_hom, diagIso_hom, comp_diag_apply, diag_comp_apply, map_map_apply,
        map_map_apply]
      exact e.iso.hom.naturality (f.1 u v)
  star_hom X := (star_diag _).trans (diag_ext fun v ↦ e.star_hom (X.obj v))

/-- The entrywise inclusion of a summand `Φ i` of `S`. -/
@[simps]
def mapInc {Φ S : A ⟶ B} (ι : Φ.F ⟶ S.F) : (map Φ).F ⟶ (map S).F where
  app X := diag (X := (map Φ).F.obj X) (Y := (map S).F.obj X) fun v ↦ ι.app (X.obj v)
  naturality X Y f := by
    ext u v
    erw [comp_diag_apply, diag_comp_apply, map_map_apply, map_map_apply]
    exact ι.naturality (f.1 u v)

/-- Finite unitary sums are carried entrywise. -/
@[simps inc]
def mapIsFinSum {ι : Type*} [Fintype ι] {Φ : ι → (A ⟶ B)} {S : A ⟶ B}
    (h : InvCat.IsFinSum Φ S) : InvCat.IsFinSum (fun i ↦ map (Φ i)) (map S) where
  inc i := mapInc (h.inc i)
  inc_star_self i X := by
    erw [mapInc_app, star_diag, diag_comp_diag, ← diag_id]
    exact diag_ext fun v ↦ h.inc_star_self i (X.obj v)
  inc_star_ne i j hij X := by
    erw [mapInc_app, mapInc_app, star_diag, diag_comp_diag, ← diag_zero]
    exact diag_ext fun v ↦ h.inc_star_ne i j hij (X.obj v)
  total X := by
    simp only [mapInc_app]
    calc _ = ∑ i, diag (X := (map S).F.obj X) (Y := (map S).F.obj X)
            (fun v ↦ B.inv.star ((h.inc i).app (X.obj v)) ≫ (h.inc i).app (X.obj v)) :=
          Finset.sum_congr rfl fun i _ ↦ by erw [star_diag, diag_comp_diag]; rfl
      _ = 𝟙 _ := by
          rw [← diag_sum, ← diag_id]
          exact diag_ext fun v ↦ h.total (X.obj v)

end CZ

/-- `C_ℤ^{∘k}(A)`: the iterated bounded categories of the colimit model. -/
def InvCat.czIter : ℕ → InvCat → InvCat
  | 0, A => A
  | k + 1, A => (InvCat.czIter k A).cz

@[simp] lemma InvCat.czIter_zero (A : InvCat) : A.czIter 0 = A := rfl

@[simp] lemma InvCat.czIter_succ (k : ℕ) (A : InvCat) : A.czIter (k + 1) = (A.czIter k).cz :=
  rfl

namespace CZ

variable {A B C : InvCat}

/-- Functoriality of the iterates. -/
def mapIter : ∀ (k : ℕ) {A B : InvCat}, (A ⟶ B) → (A.czIter k ⟶ B.czIter k)
  | 0, _, _, Φ => Φ
  | k + 1, _, _, Φ => map (mapIter k Φ)

lemma mapIter_zero (Φ : A ⟶ B) : mapIter 0 Φ = Φ := rfl

lemma mapIter_succ (k : ℕ) (Φ : A ⟶ B) : mapIter (k + 1) Φ = map (mapIter k Φ) := rfl

lemma mapIter_id : ∀ (k : ℕ) (A : InvCat), mapIter k (𝟙 A) = 𝟙 (A.czIter k)
  | 0, _ => rfl
  | k + 1, A => by rw [mapIter_succ, mapIter_id k A]; exact map_id _

lemma mapIter_comp : ∀ (k : ℕ) (Φ : A ⟶ B) (Ψ : B ⟶ C),
    mapIter k (Φ ≫ Ψ) = mapIter k Φ ≫ mapIter k Ψ
  | 0, _, _ => rfl
  | k + 1, Φ, Ψ => by rw [mapIter_succ, mapIter_comp k Φ Ψ]; exact map_comp _ _

/-- Unitary natural isomorphisms are carried to the iterates. -/
def mapIterUnitaryIso : ∀ (k : ℕ) {Φ Ψ : A ⟶ B}, InvCat.UnitaryIso Φ Ψ →
    InvCat.UnitaryIso (mapIter k Φ) (mapIter k Ψ)
  | 0, _, _, e => e
  | k + 1, _, _, e => mapUnitaryIso (mapIterUnitaryIso k e)

/-- Finite unitary sums are carried to the iterates. -/
def mapIterIsFinSum {ι : Type*} [Fintype ι] : ∀ (k : ℕ) {Φ : ι → (A ⟶ B)} {S : A ⟶ B},
    InvCat.IsFinSum Φ S → InvCat.IsFinSum (fun i ↦ mapIter k (Φ i)) (mapIter k S)
  | 0, _, _, h => h
  | k + 1, _, _, h => mapIsFinSum (mapIterIsFinSum k h)

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_013
