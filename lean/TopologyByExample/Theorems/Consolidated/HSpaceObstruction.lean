/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

import Mathlib.Data.Finsupp.Pointwise
import Mathlib.LinearAlgebra.Trace
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Theorems.CWCompactTheorems
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.HSpaceObstruction`

Consolidated from 20 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSpaceObstruction/Detect.lean
section _Consolidated_001

/-!
# Detection of integral singular homology over a field

A nonzero finitely generated integral homology group has a simple quotient.
Its annihilator defines a residue field in which the homology is nonzero.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open CategoryTheory Function

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {X : Type} [TopologicalSpace X]
variable {R S : Type} [CommRing R] [CommRing S]

/-- Apply a ring homomorphism separately to each coefficient of a singular chain. -/
private def changeCoeff (f : R →+* S) (X : Type) [TopologicalSpace X] (n : ℕ) :
    ConcreteChain R X n →+ ConcreteChain S X n :=
  Finsupp.mapRange.addMonoidHom f.toAddMonoidHom

private theorem changeCoeff_apply (f : R →+* S) (n : ℕ)
    (c : ConcreteChain R X n) (s : C(Convexity.StdSimplex ℝ (Fin (n + 1)), X)) :
    changeCoeff f X n c s = f (c s) :=
  rfl

private theorem changeCoeff_boundary (f : R →+* S) (n : ℕ)
    (c : ConcreteChain R X (n + 1)) :
    changeCoeff f X n (concreteBoundary R X n c) =
      concreteBoundary S X n (changeCoeff f X (n + 1) c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | single s r =>
    classical
    have hs : changeCoeff f X (n + 1) (Finsupp.single s r) = Finsupp.single s (f r) :=
      Finsupp.mapRange_single (hf := map_zero f.toAddMonoidHom)
    rw [hs, concreteBoundary_single, concreteBoundary_single]
    ext t
    simp only [changeCoeff_apply, Finsupp.finsetSum_apply, Finsupp.smul_apply, smul_eq_mul,
      map_sum, map_mul, map_pow, map_neg, map_one, Finsupp.single_apply, apply_ite f, map_zero]

private theorem changeCoeff_d (f : R →+* S) (i j : ℕ) (c : ConcreteChain R X i) :
    changeCoeff f X j (((concreteSingularChainComplex R X).d i j).hom c) =
      ((concreteSingularChainComplex S X).d i j).hom (changeCoeff f X i c) := by
  by_cases h : (ComplexShape.down ℕ).Rel i j
  · change j + 1 = i at h
    subst i
    rw [concreteSingularChainComplex_d_succ, concreteSingularChainComplex_d_succ]
    exact changeCoeff_boundary f j c
  · rw [(concreteSingularChainComplex R X).shape i j h,
      (concreteSingularChainComplex S X).shape i j h]
    simp only [ModuleCat.hom_zero, LinearMap.zero_apply, map_zero]

private theorem quotientCoeff_surjective (I : Ideal ℤ) (j : ℕ) :
    Surjective (changeCoeff (Ideal.Quotient.mk I) X j) :=
  Finsupp.mapRange_surjective _ (map_zero (Ideal.Quotient.mk I).toAddMonoidHom)
    Ideal.Quotient.mk_surjective

private theorem exists_smul_eq_of_quotientCoeff_eq_zero (I : Ideal ℤ) (j : ℕ)
    {c : ConcreteChain ℤ X j} (hc : changeCoeff (Ideal.Quotient.mk I) X j c = 0) :
    ∃ e : ConcreteChain ℤ X j, Submodule.IsPrincipal.generator I • e = c := by
  refine ⟨c.mapRange (fun z ↦ z / Submodule.IsPrincipal.generator I) (by simp), ?_⟩
  ext s
  simp only [Finsupp.smul_apply, Finsupp.mapRange_apply, smul_eq_mul]
  apply Int.mul_ediv_cancel'
  apply (Submodule.IsPrincipal.mem_iff_generator_dvd I).mp
  apply Ideal.Quotient.eq_zero_iff_mem.mp
  simpa only [changeCoeff_apply, Finsupp.zero_apply] using
    congrArg (fun b : ConcreteChain (ℤ ⧸ I) X j ↦ b s) hc

/-- If homology over an integral residue ring vanishes, multiplication by the generator
of the corresponding nonzero ideal is surjective on integral homology. -/
private theorem smul_surjective_of_homology_eq_zero (I : Ideal ℤ) (hI : I ≠ ⊥) (n : ℕ)
    [Subsingleton (SingularHomology (ℤ ⧸ I) X n)] :
    Surjective (fun x : SingularHomology ℤ X n ↦ Submodule.IsPrincipal.generator I • x) := by
  let C := concreteSingularChainComplex ℤ X
  let D := concreteSingularChainComplex (ℤ ⧸ I) X
  let Z := (C.sc n).g.hom.ker
  let B := (C.sc n).moduleCatToCycles.range
  let q : SingularHomology ℤ X n ≃ₗ[ℤ] Z ⧸ B :=
    (singularHomologyIsoConcrete ℤ X n ≪≫ (C.sc n).moduleCatHomologyIso).toLinearEquiv
  let q' := (singularHomologyIsoConcrete (ℤ ⧸ I) X n ≪≫
    (D.sc n).moduleCatHomologyIso).toLinearEquiv
  let : Subsingleton ((D.sc n).g.hom.ker ⧸ (D.sc n).moduleCatToCycles.range) :=
    q'.symm.toEquiv.subsingleton
  intro x
  obtain ⟨c, hc⟩ := B.mkQ_surjective (q x)
  let c' : (D.sc n).g.hom.ker :=
    ⟨changeCoeff (Ideal.Quotient.mk I) X n c.val, by
      change (D.d n ((ComplexShape.down ℕ).next n)).hom _ = 0
      rw [← changeCoeff_d]
      change changeCoeff (Ideal.Quotient.mk I) X _ ((C.sc n).g.hom c.val) = 0
      rw [show (C.sc n).g.hom c.val = 0 from c.property, map_zero]⟩
  have hc' : c' ∈ (D.sc n).moduleCatToCycles.range :=
    (Submodule.Quotient.mk_eq_zero _).mp (Subsingleton.elim _ _)
  obtain ⟨b', hb'⟩ := hc'
  obtain ⟨b, hb⟩ := quotientCoeff_surjective (X := X) I
    ((ComplexShape.down ℕ).prev n) b'
  have hb₀ : changeCoeff (Ideal.Quotient.mk I) X n (c.val - (C.sc n).f.hom b) = 0 := by
    rw [map_sub, show (C.sc n).f.hom b =
      (C.d ((ComplexShape.down ℕ).prev n) n).hom b from rfl,
      changeCoeff_d, hb, sub_eq_zero]
    exact (congrArg Subtype.val hb').symm
  obtain ⟨e, he⟩ := exists_smul_eq_of_quotientCoeff_eq_zero I n hb₀
  have he_cycle : (C.sc n).g.hom e = 0 := by
    have h := congrArg (fun c : ConcreteChain ℤ X n ↦ (C.sc n).g.hom c) he
    rw [map_smul, map_sub, show (C.sc n).g.hom c.val = 0 from c.property] at h
    change Submodule.IsPrincipal.generator I • (C.sc n).g.hom e =
      0 - (C.sc n).g ((C.sc n).f b) at h
    rw [ShortComplex.moduleCat_zero_apply, sub_zero] at h
    have hgen : Submodule.IsPrincipal.generator I ≠ 0 :=
      mt (Submodule.IsPrincipal.eq_bot_iff_generator_eq_zero I).mpr hI
    change Submodule.IsPrincipal.generator I •
      (show ConcreteChain ℤ X _ from (C.sc n).g.hom e) = 0 at h
    change (show ConcreteChain ℤ X _ from (C.sc n).g.hom e) = 0
    ext s
    have hs := congrArg (fun b : ConcreteChain ℤ X _ ↦ b s) h
    rw [Finsupp.smul_apply, smul_eq_mul, Finsupp.zero_apply] at hs
    exact (mul_eq_zero.mp hs).resolve_left hgen
  let e₀ : Z := ⟨e, he_cycle⟩
  refine ⟨q.symm (B.mkQ e₀), q.injective ?_⟩
  change q (Submodule.IsPrincipal.generator I • q.symm (B.mkQ e₀)) = q x
  rw [map_zsmul, LinearEquiv.apply_symm_apply, ← map_zsmul, ← hc]
  apply (Submodule.Quotient.eq B).mpr
  refine ⟨-b, Subtype.ext ?_⟩
  let c₀ : ConcreteChain ℤ X n := c.val
  let d : ConcreteChain ℤ X n := (C.sc n).f.hom b
  change Submodule.IsPrincipal.generator I • e = c₀ - d at he
  have hNeg : (show ConcreteChain ℤ X n from (C.sc n).f.hom (-b)) = -d :=
    (C.sc n).f.hom.map_neg b
  change (C.sc n).f.hom (-b) = Submodule.IsPrincipal.generator I • e - c₀
  exact hNeg.trans (by rw [he]; abel)

/-- A nontrivial finitely generated integral singular homology group is nontrivial over some
field in the same degree. -/
theorem detect_field (X : Type) [TopologicalSpace X] [FinitelyGeneratedHomologySpace X]
    (n : ℕ) (h : Nontrivial (SingularHomology ℤ X n)) :
    ∃ (K : Type) (_ : Field K), Nontrivial (SingularHomology K X n) := by
  let H := SingularHomology ℤ X n
  let : Module.Finite ℤ H := FinitelyGeneratedHomologySpace.fg n
  obtain ⟨N, hN, -⟩ := (eq_top_or_exists_le_coatom (⊥ : Submodule ℤ H)).resolve_left bot_ne_top
  let : Module ℤ (H ⧸ N) := Submodule.Quotient.module N
  let : IsSimpleModule ℤ (H ⧸ N) := isSimpleModule_iff_isCoatom.mpr hN
  let I := Module.annihilator ℤ (H ⧸ N)
  let : I.IsMaximal := IsSimpleModule.annihilator_isMaximal
  let : Field (ℤ ⧸ I) := Ideal.Quotient.field I
  refine ⟨ℤ ⧸ I, inferInstance, ?_⟩
  by_contra hzero
  let : Subsingleton (SingularHomology (ℤ ⧸ I) X n) :=
    not_nontrivial_iff_subsingleton.mp hzero
  have hI : I ≠ ⊥ := Ring.ne_bot_of_isMaximal_of_not_isField inferInstance Int.not_isField
  have hgen := Module.mem_annihilator.mp (Submodule.IsPrincipal.generator_mem I)
  have hzeroQ (v : H ⧸ N) : v = 0 := by
    obtain ⟨x, rfl⟩ := N.mkQ_surjective v
    obtain ⟨y, hy⟩ := smul_surjective_of_homology_eq_zero (X := X) I hI n x
    change Submodule.IsPrincipal.generator I • y = x at hy
    rw [← hy, map_zsmul]
    exact (int_smul_eq_zsmul (Submodule.Quotient.module N) _ _).symm.trans (hgen _)
  exact (not_nontrivial_iff_subsingleton.mpr ⟨fun a b ↦ (hzeroQ a).trans (hzeroQ b).symm⟩)
    (Submodule.Quotient.nontrivial_iff.mpr hN.ne_top)

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_001

-- Source: HSpaceObstruction/Fields.lean
section _Consolidated_002

/-!
# Euler characteristic of a compact CW-complex over any field

The Mayer–Vietoris sequence gives additivity of the Euler characteristic over an open cover.
For a cell attachment, the pieces are homotopy equivalent to the preceding subcomplex, a point,
and (for their intersection) either the empty space or a sphere. This gives the same increment
over every field.

The cell-peeling induction adapts the proof of finite generation of integral homology written by
Gemini (Google's AI model) under the direction of David R. MacIver, who reviews it and is
responsible for it.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Topology TopologyByExample.CWComplexes
open scoped BigOperators

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

private def eulerSum (K X : Type) [Field K] [TopologicalSpace X] (N : ℕ) : ℤ :=
  ∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (Module.finrank K (SingularHomology K X n) : ℤ)

private theorem eulerSum_succ (K X : Type) [Field K] [TopologicalSpace X] (n : ℕ) :
    eulerSum K X (n + 1) = eulerSum K X n +
      (-1 : ℤ) ^ n * (Module.finrank K (SingularHomology K X n) : ℤ) :=
  Finset.sum_range_succ _ _

private structure EulerData (K X : Type) [Field K] [TopologicalSpace X] (N : ℕ) (χ : ℤ) :
    Prop where
  vanish : ∀ n, N ≤ n → Subsingleton (SingularHomology K X n)
  finite : ∀ n, Module.Finite K (SingularHomology K X n)
  euler : eulerSum K X N = χ

private theorem EulerData.euler_eq_of_le {K X : Type} [Field K] [TopologicalSpace X]
    {N M : ℕ} {χ : ℤ} (h : EulerData K X N χ) (hNM : N ≤ M) : eulerSum K X M = χ := by
  induction M, hNM using Nat.le_induction with
  | base => exact h.euler
  | succ m hm ih =>
    have : Subsingleton (SingularHomology K X m) := h.vanish m hm
    rw [eulerSum_succ, Module.finrank_eq_zero_of_subsingleton, Nat.cast_zero, mul_zero, add_zero,
      ih]

private theorem EulerData.of_equiv {K X Y : Type} [Field K] [TopologicalSpace X]
    [TopologicalSpace Y] {N : ℕ} {χ : ℤ} (h : EulerData K X N χ)
    (e : ∀ n, SingularHomology K X n ≃ₗ[K] SingularHomology K Y n) :
    EulerData K Y N χ where
  vanish n hn := by
    have := h.vanish n hn
    exact (e n).symm.toEquiv.subsingleton
  finite n := by
    have := h.finite n
    exact Module.Finite.equiv (e n)
  euler := (Finset.sum_congr rfl fun n _ ↦ by rw [← (e n).finrank_eq]).trans h.euler

private theorem eulerData_empty (K X : Type) [Field K] [TopologicalSpace X] [IsEmpty X] :
    EulerData K X 0 0 where
  vanish n _ := isEmpty_singularHomology_subsingleton K n
  finite n := by
    have := isEmpty_singularHomology_subsingleton K (X := X) n
    exact module_finite_of_subsingleton
  euler := by simp only [eulerSum, Finset.range_zero, Int.reduceNeg, Finset.sum_empty]

private theorem eulerData_contractible (K X : Type) [Field K] [TopologicalSpace X]
    [ContractibleSpace X] : EulerData K X 1 1 := by
  let e : SingularHomology K X 0 ≃ₗ[K] K := pathConnectedSingularHomologyZeroEquiv K
  refine ⟨fun _ hn ↦ contractible_singularHomology_subsingleton K hn, ?_, ?_⟩
  · intro n
    cases n with
    | zero => exact Module.Finite.equiv e.symm
    | succ n =>
      have := contractible_singularHomology_subsingleton K (X := X) (Nat.succ_pos n)
      exact module_finite_of_subsingleton
  · simp only [eulerSum, Finset.range_one, Int.reduceNeg, Finset.sum_singleton, pow_zero,
      e.finrank_eq, Module.finrank_self, Nat.cast_one, mul_one]

private theorem eulerData_euclSphere (K : Type) [Field K] (k : ℕ) :
    EulerData K (EuclSphere k) (k + 1) (1 + (-1 : ℤ) ^ k) := by
  classical
  cases k with
  | zero =>
    suffices EulerData K Bool 1 (1 + (-1 : ℤ) ^ 0) from
      this.of_equiv (fun n ↦ Homeomorph.singularHomologyEquiv K euclSphereZeroHomeomorphBool.symm n)
    let e := singularHomologyBoolZeroEquiv K
    refine ⟨fun _ hn ↦ totallyDisconnected_singularHomology_subsingleton K hn, ?_, ?_⟩
    · intro n
      cases n with
      | zero => exact Module.Finite.equiv e
      | succ n =>
        have := totallyDisconnected_singularHomology_subsingleton K (X := Bool) (Nat.succ_pos n)
        exact module_finite_of_subsingleton
    · simp only [eulerSum, Finset.range_one, Int.reduceNeg, Finset.sum_singleton, pow_zero,
        ← e.finrank_eq, Module.finrank_prod, Module.finrank_self, Nat.reduceAdd, Nat.cast_ofNat,
        one_mul, Int.reduceAdd]
  | succ k =>
    let e₀ := singularHomologyEuclSphereZeroEquiv K (k + 1) (Nat.succ_pos k)
    let eₖ := singularHomologyEuclSphereTopEquiv K (k + 1) (Nat.succ_pos k)
    have hzero := singularHomology_euclSphere_subsingleton K (k + 1) (Nat.succ_pos k)
    refine ⟨fun n hn ↦ hzero n (by omega) (by omega), ?_, ?_⟩
    · intro n
      by_cases h₀ : n = 0
      · subst n
        exact Module.Finite.equiv e₀.symm
      by_cases hₖ : n = k + 1
      · subst n
        exact Module.Finite.equiv eₖ.symm
      have := hzero n h₀ hₖ
      exact module_finite_of_subsingleton
    · have hrank (n : ℕ) :
          Module.finrank K (SingularHomology K (EuclSphere (k + 1)) n) =
            (if n = 0 then 1 else 0) + (if n = k + 1 then 1 else 0) := by
        by_cases h₀ : n = 0
        · subst n
          simp [e₀.finrank_eq]
        by_cases hₖ : n = k + 1
        · subst n
          simp [eₖ.finrank_eq]
        have := hzero n h₀ hₖ
        simp only [Module.finrank_eq_zero_of_subsingleton, h₀, ↓reduceIte, hₖ, add_zero]
      simp only [eulerSum, hrank, Nat.cast_add, mul_add, Finset.sum_add_distrib]
      push_cast
      simp only [Int.reduceNeg, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_range,
          lt_add_iff_pos_left, add_pos_iff, Order.lt_two_iff, zero_le, or_true, ↓reduceIte,
          pow_zero, lt_add_iff_pos_right, Order.lt_one_iff]

private theorem eulerData_openCover (K : Type) [Field K] {X : Type} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    {NU NV NI M : ℕ} {χU χV χI : ℤ}
    (hUData : EulerData K U NU χU) (hVData : EulerData K V NV χV)
    (hIData : EulerData K (U ∩ V : Set X) NI χI)
    (hMU : NU ≤ M) (hMV : NV ≤ M) (hMI : NI < M) :
    EulerData K X M (χU + χV - χI) := by
  have hvanish (n : ℕ) (hn : M ≤ n) : Subsingleton (SingularHomology K X n) := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    have := hUData.vanish (m + 1) (by omega)
    have := hVData.vanish (m + 1) (by omega)
    have := hIData.vanish m (by omega)
    refine ⟨fun x y ↦ sub_eq_zero.mp ?_⟩
    have hδ : mayerVietorisBoundary K hU hV hUV m (x - y) = 0 := Subsingleton.elim _ _
    obtain ⟨p, hp⟩ := (mayerVietoris_exact_right K hU hV hUV m (x - y)).mp hδ
    rw [Subsingleton.elim p 0, map_zero] at hp
    exact hp.symm
  have hfinite (n : ℕ) : Module.Finite K (SingularHomology K X n) := by
    have := hUData.finite n
    have := hVData.finite n
    cases n with
    | zero =>
      exact module_finite_prod_surjective (mayerVietorisOut K U V 0)
        (mayerVietoris_surjective_zero K hU hV hUV)
    | succ m =>
      have := hIData.finite m
      exact module_finite_prod_exact (mayerVietorisOut K U V (m + 1))
        (mayerVietorisBoundary K hU hV hUV m) (mayerVietoris_exact_right K hU hV hUV m)
  refine ⟨hvanish, hfinite, ?_⟩
  let incoming (n : ℕ) : ℤ := Module.finrank K (LinearMap.range (mayerVietorisIn K U V n))
  let outgoing (n : ℕ) : ℤ := Module.finrank K (LinearMap.range (mayerVietorisOut K U V n))
  let boundary (n : ℕ) : ℤ :=
    Module.finrank K (LinearMap.range (mayerVietorisBoundary K hU hV hUV n))
  have hleft (n : ℕ) :
      incoming n + boundary n = Module.finrank K (SingularHomology K (U ∩ V : Set X) n) := by
    have := hIData.finite n
    have hrank := LinearMap.finrank_range_add_finrank_ker (mayerVietorisIn K U V n)
    rw [(mayerVietoris_exact_left K hU hV hUV n).linearMap_ker_eq] at hrank
    dsimp only [incoming, outgoing, boundary]
    exact_mod_cast hrank
  have hmid (n : ℕ) : outgoing n + incoming n =
      (Module.finrank K (SingularHomology K U n) : ℤ) +
        Module.finrank K (SingularHomology K V n) := by
    have := hUData.finite n
    have := hVData.finite n
    have hrank := LinearMap.finrank_range_add_finrank_ker (mayerVietorisOut K U V n)
    rw [(mayerVietoris_exact_mid K hU hV hUV n).linearMap_ker_eq, Module.finrank_prod] at hrank
    dsimp only [incoming, outgoing, boundary]
    exact_mod_cast hrank
  have hright (n : ℕ) :
      boundary n + outgoing (n + 1) = Module.finrank K (SingularHomology K X (n + 1)) := by
    have := hfinite (n + 1)
    have hrank := LinearMap.finrank_range_add_finrank_ker (mayerVietorisBoundary K hU hV hUV n)
    rw [(mayerVietoris_exact_right K hU hV hUV n).linearMap_ker_eq] at hrank
    dsimp only [incoming, outgoing, boundary]
    exact_mod_cast hrank
  have hright₀ : outgoing 0 = Module.finrank K (SingularHomology K X 0) := by
    dsimp only [outgoing]
    rw [LinearMap.range_eq_top.mpr (mayerVietoris_surjective_zero K hU hV hUV), finrank_top]
  have hsum (n : ℕ) : eulerSum K (U ∩ V : Set X) (n + 1) + eulerSum K X (n + 1) -
      eulerSum K U (n + 1) - eulerSum K V (n + 1) = (-1 : ℤ) ^ n * boundary n := by
    induction n with
    | zero =>
      simp only [eulerSum, Nat.zero_add, Finset.sum_range_one, pow_zero, one_mul]
      linear_combination hmid 0 - hleft 0 - hright₀
    | succ n ih =>
      simp only [eulerSum_succ, pow_succ] at ih ⊢
      linear_combination ih +
        (-1 : ℤ) ^ n * (hleft (n + 1) + hright n - hmid (n + 1))
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : M ≠ 0)
  have : Subsingleton (SingularHomology K (U ∩ V : Set X) m) := hIData.vanish m (by omega)
  have hb : boundary m = 0 := by
    unfold boundary
    rw [Module.finrank_eq_zero_of_subsingleton, Nat.cast_zero]
  have he := hsum m
  rw [hb, mul_zero, hIData.euler_eq_of_le (by omega : NI ≤ m + 1),
    hUData.euler_eq_of_le hMU, hVData.euler_eq_of_le hMV] at he
  change eulerSum K X (m + 1) = _
  omega

/-- Attaching a cell changes the Euler characteristic by a number independent of the field. -/
private theorem eulerData_cellAttach {Y : Type} [TopologicalSpace Y] [T2Space Y]
    {A : Set Y} {d N : ℕ} {χ : ℤ} (ca : CellAttach Y A d)
    (hA : ∀ (K : Type) [Field K], EulerData K A N χ) :
    ∃ (M : ℕ) (χ' : ℤ), ∀ (K : Type) [Field K], EulerData K Y M χ' := by
  have : ContractibleSpace (Aᶜ : Set Y) := ca.openCell_contractible
  cases d with
  | zero =>
    have hVclosed : IsClosed (Aᶜ : Set Y) :=
      ca.compl_eq_singleton_zero.symm ▸ isClosed_singleton
    have hU : IsOpen A := by simpa only [compl_compl] using hVclosed.isOpen_compl
    have : IsEmpty (A ∩ Aᶜ : Set Y) := ⟨fun ⟨_, ha, hc⟩ ↦ hc ha⟩
    refine ⟨max N 1, χ + 1, fun K _ ↦ ?_⟩
    simpa only [sub_zero] using eulerData_openCover K hU ca.isClosed_A.isOpen_compl
      (Set.union_compl_self A) (hA K) (eulerData_contractible K _) (eulerData_empty K _)
      (Nat.le_max_left _ _) (Nat.le_max_right _ _) (by omega)
  | succ k =>
    let U : Set Y := {ca.center}ᶜ
    let V : Set Y := Aᶜ
    have hU : IsOpen U := isClosed_singleton.isOpen_compl
    have hV : IsOpen V := ca.isClosed_A.isOpen_compl
    have hUV : U ∪ V = univ := by
      rw [eq_univ_iff_forall]
      intro y
      by_cases hy : y = ca.center
      · exact Or.inr (hy ▸ ca.center_mem_compl)
      · exact Or.inl hy
    refine ⟨max N (k + 2), χ + 1 - (1 + (-1 : ℤ) ^ k), fun K _ ↦ ?_⟩
    have hUData := (hA K).of_equiv fun n ↦
      homotopyEquivSingularHomologyEquiv K ca.puncturedHomotopyEquiv.symm n
    have hIData := (eulerData_euclSphere K k).of_equiv fun n ↦
      (Homeomorph.singularHomologyEquiv K (piSphereHomeomorphEuclSphere k).symm n).trans <|
        (homotopyEquivSingularHomologyEquiv K (puncturedBallHomotopyEquivSphere k).symm n).trans <|
          Homeomorph.singularHomologyEquiv K ca.interHomeomorphPuncturedBall.symm n
    exact eulerData_openCover K hU hV hUV hUData (eulerData_contractible K V) hIData
      (Nat.le_max_left _ _) (by omega) (by omega)

private theorem eulerData_compactCW {X : Type} [TopologicalSpace X]
    [h : CWComplexSpace X] [CompactSpace X] :
    ∃ (N : ℕ) (χ : ℤ), ∀ (K : Type) [Field K], EulerData K X N χ := by
  have : T2Space X := h.t2
  obtain ⟨hCW⟩ := h.cw
  let : CWComplex (univ : Set X) := hCW
  classical
  have hfin : Finite (Σ n, hCW.cell n) :=
    (CWComplex.finite_iff_finite_cells).mp cw_compact_finiteCells
  have : Fintype (Σ n, hCW.cell n) := Fintype.ofFinite _
  let carrier (S : Finset (Σ n, hCW.cell n)) : Set X := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have haux (S : Finset (Σ n, hCW.cell n)) : IsClosed (carrier S) →
      ∃ (N : ℕ) (χ : ℤ), ∀ (K : Type) [Field K], EulerData K (carrier S) N χ := by
    refine S.strongInductionOn ?_
    intro S ih hS
    by_cases hSne : S.Nonempty
    · obtain ⟨c, hcS, _, hSclosed, ⟨ca⟩⟩ := cw_peel_max_cell S hSne hS
      have hsub : carrier (S.erase c) ⊆ carrier S :=
        Set.iUnion₂_subset fun _ hc _ hx ↦ Set.mem_biUnion (Finset.mem_of_mem_erase hc) hx
      obtain ⟨N, χ, hprev⟩ := ih (S.erase c) (Finset.erase_ssubset hcS) hSclosed
      exact eulerData_cellAttach ca fun K _ ↦ (hprev K).of_equiv
        (Homeomorph.singularHomologyEquiv K (subcomplexSubtypeHomeomorph hsub).symm)
    · rw [Finset.not_nonempty_iff_eq_empty.mp hSne]
      have : IsEmpty (carrier ∅) := ⟨fun ⟨_, hx⟩ ↦ by simp [carrier] at hx⟩
      exact ⟨0, 0, fun K _ ↦ eulerData_empty K _⟩
  have hall : carrier Finset.univ = univ := by
    rw [show carrier Finset.univ = ⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i by
      simp only [iUnion_sigma, Finset.mem_univ, iUnion_true, carrier]]
    exact CWComplex.iUnion_openCell_eq_complex
  obtain ⟨N, χ, hdata⟩ := haux Finset.univ (hall.symm ▸ isClosed_univ)
  let e := (Homeomorph.setCongr hall).trans (Homeomorph.Set.univ X)
  exact ⟨N, χ, fun K _ ↦ (hdata K).of_equiv (Homeomorph.singularHomologyEquiv K e)⟩

/-- Singular homology of a compact CW-complex is bounded and finite-dimensional over any field,
and its integer Euler characteristic is independent of the coefficient field. -/
theorem field_euler (K : Type) [Field K] (X : Type) [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] :
    ∃ N : ℕ, (∀ n ≥ N, Subsingleton (SingularHomology K X n)) ∧
      (∀ n, Module.Finite K (SingularHomology K X n)) ∧
      (∀ n ≥ N, Subsingleton (SingularHomology ℚ X n)) ∧
      (∀ n, Module.Finite ℚ (SingularHomology ℚ X n)) ∧
      (∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (Module.finrank K (SingularHomology K X n) : ℤ)) =
        ∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ X n) : ℤ) := by
  obtain ⟨N, _, h⟩ := eulerData_compactCW (X := X)
  exact ⟨N, (h K).vanish, (h K).finite, (h ℚ).vanish, (h ℚ).finite,
    (h K).euler.trans (h ℚ).euler.symm⟩

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_002

-- Source: HSpaceObstruction/Total.lean
section _Consolidated_003

/-!
# Total singular chains over a field

We collect the singular chains of all degrees in one free module. The boundary and
the parity operator anticommute. This lets us write the cross product differential
without transporting along equalities of sums of degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]

/-- The domain of a singular simplex. -/
abbrev Delta (n : ℕ) := StdSimplex ℝ (Fin (n + 1))

/-- Singular simplices of all dimensions. -/
abbrev Simplex (X : Type) [TopologicalSpace X] := Σ n : ℕ, C(Delta n, X)

/-- The direct sum of the singular chain groups. -/
abbrev Total (K X : Type) [Field K] [TopologicalSpace X] := Simplex X →₀ K

/-- A generator of the total chains. -/
def gen {n : ℕ} (f : C(Delta n, X)) : Total K X := Finsupp.single ⟨n, f⟩ 1

/-- The inclusion of the chains in degree `n`. -/
def inc (n : ℕ) : ConcreteChain K X n →ₗ[K] Total K X :=
  Finsupp.lmapDomain K K (fun f ↦ ⟨n, f⟩)

/-- Projection onto the chains of degree `n`. -/
def proj (n : ℕ) : Total K X →ₗ[K] ConcreteChain K X n :=
  Finsupp.lift _ K _ fun a : Simplex X ↦
    if h : a.1 = n then Finsupp.single (h ▸ a.2 : C(Delta n, X)) 1 else 0

/-- The total differential. -/
def bd : Total K X →ₗ[K] Total K X :=
  Finsupp.lift _ K _ fun a : Simplex X ↦ match a with
    | ⟨0, _⟩ => 0
    | ⟨n + 1, f⟩ => inc n (concreteBoundary K X n (Finsupp.single f 1))

/-- The parity involution. -/
def parity : Total K X →ₗ[K] Total K X :=
  Finsupp.lift _ K _ fun a : Simplex X ↦ (-1 : K) ^ a.1 • gen a.2

/-- Pushforward of total singular chains. -/
def push (f : C(X, Y)) : Total K X →ₗ[K] Total K Y :=
  Finsupp.lmapDomain K K fun a ↦ ⟨a.1, f.comp a.2⟩

/-- The usual augmentation, extended by zero on higher chains. -/
def aug : Total K X →ₗ[K] K :=
  Finsupp.lift _ K _ fun a : Simplex X ↦ if a.1 = 0 then 1 else 0

@[simp] theorem inc_single {n : ℕ} (f : C(Delta n, X)) (a : K) :
    inc n (Finsupp.single f a) = a • (gen f : Total K X) := by
  simp only [inc, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, gen, Finsupp.smul_single,
      smul_eq_mul, mul_one]

@[simp] theorem proj_gen (m : ℕ) (f : C(Delta m, X)) :
    proj m (gen f : Total K X) = Finsupp.single f 1 := by
  simp only [proj, gen, Finsupp.lift_apply, smul_dite, Finsupp.smul_single, smul_eq_mul, mul_one,
      smul_zero, ↓reduceDIte, Finsupp.single_zero, Finsupp.sum_single_index]

theorem proj_gen_of_ne {m n : ℕ} (h : m ≠ n) (f : C(Delta m, X)) :
    proj n (gen f : Total K X) = 0 := by
  simp only [proj, gen, Finsupp.lift_apply, smul_dite, Finsupp.smul_single, smul_eq_mul, mul_one,
      smul_zero, h, ↓reduceDIte, Finsupp.sum_single_index]

@[simp] theorem bd_gen_zero (f : C(Delta 0, X)) : bd (gen f : Total K X) = 0 := by
  simp only [bd, concreteBoundary_single, Finsupp.smul_single, smul_eq_mul, mul_one, map_sum,
      inc_single, gen, Finsupp.lift_apply, smul_zero, Finsupp.sum_single_index]

@[simp] theorem bd_gen_succ {n : ℕ} (f : C(Delta (n + 1), X)) :
    bd (gen f : Total K X) = inc n (concreteBoundary K X n (Finsupp.single f 1)) := by
  simp only [bd, concreteBoundary_single, Finsupp.smul_single, smul_eq_mul, mul_one, map_sum,
      inc_single, gen, Finsupp.lift_apply, zero_smul, Finsupp.sum_single_index, one_smul]

@[simp] theorem parity_gen {n : ℕ} (f : C(Delta n, X)) :
    parity (gen f : Total K X) = (-1 : K) ^ n • gen f := by
  have hmul : ∀ (a : Simplex X) (c : K),
      Finsupp.single a (1 : K) * Finsupp.single a c = Finsupp.single a c := fun a c ↦ by
    classical
    ext b
    by_cases h : a = b <;> simp [h]
  simp only [parity, gen, Sigma.eta, Finsupp.smul_single, smul_eq_mul, mul_one, Finsupp.lift_apply,
      Finsupp.single_mul, Finsupp.single_zero, zero_mul, Finsupp.sum_single_index, hmul]

@[simp] theorem push_gen {n : ℕ} (f : C(Delta n, X)) (g : C(X, Y)) :
    push g (gen f : Total K X) = gen (g.comp f) := by
  simp only [push, gen, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]

@[simp] theorem aug_gen {n : ℕ} (f : C(Delta n, X)) :
    aug (gen f : Total K X) = if n = 0 then 1 else 0 := by
  simp only [aug, gen, Finsupp.lift_apply, smul_eq_mul, mul_ite, mul_one, mul_zero, ite_self,
      Finsupp.sum_single_index]

@[elab_as_elim]
theorem total_induction {P : Total K X → Prop} (x : Total K X)
    (zero : P 0) (add : ∀ a b, P a → P b → P (a + b))
    (smul : ∀ (r : K) a, P a → P (r • a))
    (single : ∀ n (f : C(Delta n, X)), P (gen f)) : P x := by
  induction x using Finsupp.induction_linear with
  | zero => exact zero
  | add a b ha hb => exact add a b ha hb
  | single a r =>
    simpa only [gen, Sigma.eta, Finsupp.smul_single, smul_eq_mul,
        mul_one] using smul r _ (single a.1 a.2)

@[simp] theorem proj_inc (n : ℕ) (x : ConcreteChain K X n) : proj n (inc n x) = x := by
  induction x using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | single a r => simp only [inc_single, map_smul, proj_gen, Finsupp.smul_single, smul_eq_mul,
      mul_one]

theorem proj_inc_of_ne {m n : ℕ} (h : m ≠ n) (x : ConcreteChain K X m) :
    proj n (inc m x) = 0 := by
  induction x using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb, add_zero]
  | single a r => simp only [inc_single, map_smul, proj_gen_of_ne h, smul_zero]

@[simp] theorem bd_inc (n : ℕ) (x : ConcreteChain K X (n + 1)) :
    bd (inc (n + 1) x) = inc n (concreteBoundary K X n x) := by
  induction x using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | single a r =>
    rw [inc_single, map_smul, bd_gen_succ, ← map_smul, ← map_smul, Finsupp.smul_single,
      smul_eq_mul, mul_one]

@[simp] theorem bd_inc_zero (x : ConcreteChain K X 0) : bd (inc 0 x) = 0 := by
  induction x using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [Nat.reduceAdd, map_add, ha, hb, add_zero]
  | single a r => simp only [Nat.reduceAdd, inc_single, map_smul, bd_gen_zero, smul_zero]

@[simp] theorem proj_bd (n : ℕ) (x : Total K X) :
    proj n (bd x) = concreteBoundary K X n (proj (n + 1) x) := by
  induction x using total_induction with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | smul r a ha => simp only [map_smul, ha]
  | single m f =>
    cases m with
    | zero => simp only [bd_gen_zero, map_zero, proj_gen_of_ne (Nat.zero_ne_add_one n)]
    | succ m =>
      by_cases h : m = n
      · subst m; simp only [bd_gen_succ, concreteBoundary_single, Finsupp.smul_single, smul_eq_mul,
          mul_one, map_sum, inc_single, map_smul, proj_gen]
      · rw [bd_gen_succ, proj_inc_of_ne h, proj_gen_of_ne (mt Nat.succ.inj h), map_zero]

@[simp] theorem proj_push (n : ℕ) (f : C(X, Y)) (x : Total K X) :
    proj n (push f x) = concreteMapChain K f n (proj n x) := by
  induction x using total_induction with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | smul r a ha => simp only [map_smul, ha]
  | single m g =>
    by_cases h : m = n
    · subst m; simp only [push_gen, proj_gen, concreteMapChain_single]
    · simp only [push_gen, proj_gen_of_ne h, map_zero]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_003

-- Source: HSpaceObstruction/Trace.lean
section _Consolidated_004

/-!
# The trace of a graded commutator on bounded singular homology

An identity operator expressed as the graded commutator of operators of degrees `k` and `-k`
has zero alternating trace. This argument works over any field.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

open scoped BigOperators

/-- A graded commutator that acts as the identity forces the alternating sum of the Betti
numbers to vanish in the coefficient field. -/
theorem euler_trace {K X : Type} [Field K] [TopologicalSpace X] (k N : ℕ)
    (hvan : ∀ n ≥ N, Subsingleton (SingularHomology K X n))
    (hfin : ∀ n, Module.Finite K (SingularHomology K X n))
    (L : ∀ n, SingularHomology K X n →ₗ[K] SingularHomology K X (k + n))
    (D : ∀ n, SingularHomology K X (k + n) →ₗ[K] SingularHomology K X n)
    (hlo : ∀ n, n < k → ∀ x, D n (L n x) = x)
    (hhi : ∀ n x, D (k + n) (L (k + n) x) - (-1 : K) ^ k • L n (D n x) = x) :
    (∑ n ∈ Finset.range N, (-1 : K) ^ n * (Module.finrank K (SingularHomology K X n) : K)) =
      0 := by
  let t (n : ℕ) : K := LinearMap.trace K (SingularHomology K X n) ((D n).comp (L n))
  let a (n : ℕ) : K := (-1 : K) ^ n * t n
  let b (n : ℕ) : K := (-1 : K) ^ n * (Module.finrank K (SingularHomology K X n) : K)
  have hlo' (n : ℕ) (hn : n < k) : b n = a n := by
    have := hfin n
    have heq : (D n).comp (L n) = LinearMap.id := LinearMap.ext (hlo n hn)
    dsimp only [b, a, t]
    rw [heq, LinearMap.trace_id]
  have hhi' (n : ℕ) : b (k + n) = a (k + n) - a n := by
    have := hfin n
    have := hfin (k + n)
    have heq : (D (k + n)).comp (L (k + n)) - (-1 : K) ^ k • (L n).comp (D n) =
        LinearMap.id := LinearMap.ext (hhi n)
    have htrace := congrArg (LinearMap.trace K (SingularHomology K X (k + n))) heq
    rw [map_sub, map_smul, LinearMap.trace_id, ← LinearMap.trace_comp_comm' (L n) (D n)] at htrace
    change t (k + n) - (-1 : K) ^ k * t n = _ at htrace
    have hsign : (-1 : K) ^ (k + n) * (-1 : K) ^ k = (-1 : K) ^ n := by
      rw [pow_add, mul_right_comm, ← mul_pow]
      simp only [mul_neg, mul_one, neg_neg, one_pow, one_mul]
    dsimp only [a, b]
    rw [← htrace, mul_sub, ← mul_assoc, hsign]
  have ha (n : ℕ) (hn : N ≤ n) : a n = 0 := by
    have := hvan n hn
    have heq : (D n).comp (L n) = 0 := LinearMap.ext fun _ ↦ Subsingleton.elim _ _
    simp only [heq, map_zero, mul_zero, a, t]
  have hb (n : ℕ) (hn : N ≤ n) : b n = 0 := by
    have := hvan n hn
    simp only [Module.finrank_eq_zero_of_subsingleton, Nat.cast_zero, mul_zero, b]
  have hextend (f : ℕ → K) (hf : ∀ n ≥ N, f n = 0) :
      ∑ n ∈ Finset.range N, f n = ∑ n ∈ Finset.range (k + N), f n :=
    Finset.sum_subset (Finset.range_mono (Nat.le_add_left N k)) fun n _ hn ↦
      hf n (Nat.le_of_not_lt (fun h ↦ hn (Finset.mem_range.mpr h)))
  change ∑ n ∈ Finset.range N, b n = 0
  calc
    ∑ n ∈ Finset.range N, b n = ∑ n ∈ Finset.range (k + N), b n := hextend b hb
    _ = (∑ n ∈ Finset.range k, a n) + (∑ n ∈ Finset.range N, (a (k + n) - a n)) := by
      rw [Finset.sum_range_add]
      congr 1
      · exact Finset.sum_congr rfl fun n hn ↦ hlo' n (Finset.mem_range.mp hn)
      · exact Finset.sum_congr rfl fun n _ ↦ hhi' n
    _ = (∑ n ∈ Finset.range (k + N), a n) - (∑ n ∈ Finset.range N, a n) := by
      rw [Finset.sum_sub_distrib, Finset.sum_range_add, add_sub_assoc]
    _ = 0 := by rw [← hextend a ha, sub_self]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_004

-- Source: HSpaceObstruction/Basic.lean
section _Consolidated_005

/-!
# Boundary and parity on total singular chains

Elementary identities for the total differential, degree projections and pushforwards.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]


theorem ext_proj {x y : Total K X} (h : ∀ n, proj n x = proj n y) : x = y := by
  have he (n : ℕ) (f : C(Delta n, X)) (a : Total K X) :
      proj n a f = a ⟨n, f⟩ := by
    induction a using total_induction with
    | zero => simp only [map_zero, Finsupp.coe_zero, Pi.zero_apply]
    | add a b ha hb => simp only [map_add, Finsupp.coe_add, Pi.add_apply, ha, hb]
    | smul r a ha => simp only [map_smul, Finsupp.coe_smul, Pi.smul_apply, ha, smul_eq_mul]
    | single m g =>
      by_cases hm : m = n
      · subst m
        classical
        by_cases e : f = g
        · subst g; simp only [proj, gen, Finsupp.lift_apply, smul_dite, Finsupp.smul_single,
            smul_eq_mul, mul_one, smul_zero, ↓reduceDIte, Finsupp.single_zero,
            Finsupp.sum_single_index, Finsupp.single_eq_same]
        · rw [proj_gen]
          simp only [Finsupp.single_eq_of_ne e, gen, ne_eq, Sigma.mk.injEq, heq_eq_eq, e,
              and_false, not_false_eq_true, Finsupp.single_eq_of_ne]
      · rw [proj_gen_of_ne hm]
        simp only [Finsupp.coe_zero, Pi.zero_apply, gen, ne_eq, Sigma.mk.injEq, hm, false_and,
            not_false_eq_true, Finsupp.single_eq_of_ne']
  ext ⟨n, f⟩
  rw [← he, ← he, h n]

@[simp] theorem bd_bd (x : Total K X) : bd (bd x) = 0 := by
  apply ext_proj
  intro n
  simpa only [proj_bd, map_zero] using
    (show concreteBoundary K X n (concreteBoundary K X (n + 1) (proj (n + 2) x)) = 0 from
      LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary K X n) _)

@[simp] theorem bd_push (f : C(X, Y)) (x : Total K X) : bd (push f x) = push f (bd x) := by
  apply ext_proj
  intro n
  simp only [proj_bd, proj_push]
  exact LinearMap.congr_fun (concreteBoundary_comp_mapChain K f n) _

@[simp] theorem parity_inc (n : ℕ) (x : ConcreteChain K X n) :
    parity (inc n x) = (-1 : K)^n • inc n x := by
  induction x using Finsupp.induction_linear with
  | zero => simp only [map_zero, smul_zero]
  | add a b ha hb => simp only [map_add, ha, hb, smul_add]
  | single a r => rw [inc_single, map_smul, parity_gen, smul_comm]

@[simp] theorem parity_bd (x : Total K X) : parity (bd x) = -bd (parity x) := by
  induction x using total_induction with
  | zero => simp only [map_zero, neg_zero]
  | add a b ha hb => simp only [map_add, ha, hb, neg_add_rev, add_comm]
  | smul r a ha => simp only [map_smul, ha, smul_neg]
  | single m g =>
    cases m with
    | zero => simp only [bd_gen_zero, map_zero, parity_gen, pow_zero, one_smul, neg_zero]
    | succ n =>
      rw [parity_gen, map_smul, bd_gen_succ, parity_inc, pow_succ, mul_neg_one, neg_smul,
        neg_neg]

@[simp] theorem parity_parity (x : Total K X) : parity (parity x) = x := by
  induction x using total_induction with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | smul r a ha => simp only [map_smul, ha]
  | single n f => simp only [parity_gen, map_smul, smul_smul, ← mul_pow, mul_neg, mul_one, neg_neg,
      one_pow, one_smul]

@[simp] theorem parity_push (f : C(X, Y)) (x : Total K X) :
    parity (push f x) = push f (parity x) := by
  induction x using total_induction with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | smul r a ha => simp only [map_smul, ha]
  | single n g => simp only [push_gen, parity_gen, map_smul]

@[simp] theorem aug_bd (x : Total K X) : aug (bd x) = 0 := by
  induction x using total_induction with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb, add_zero]
  | smul r a ha => simp only [map_smul, ha, smul_eq_mul, mul_zero]
  | single n g =>
    match n with
    | 0 => simp only [bd_gen_zero, map_zero]
    | 1 => simp only [bd_gen_succ, Nat.reduceAdd, concreteBoundary_single, Finsupp.smul_single,
        smul_eq_mul, mul_one, Fin.sum_univ_two, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.zero_mod,
        pow_zero, Nat.mod_succ, pow_one, Finsupp.single_neg, map_add, inc_single, one_smul,
        map_neg, aug_gen, ↓reduceIte, add_neg_cancel]
    | _ + 2 => simp only [bd_gen_succ, concreteBoundary_single, Finsupp.smul_single, smul_eq_mul,
        mul_one, map_sum, inc_single, map_smul, aug_gen, Nat.add_eq_zero_iff, one_ne_zero,
        and_false, ↓reduceIte, mul_zero, Finset.sum_const_zero]

@[simp] theorem aug_push (f : C(X, Y)) (x : Total K X) : aug (push f x) = aug x := by
  induction x using total_induction with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | smul r a ha => simp only [map_smul, ha, smul_eq_mul]
  | single n g => simp only [push_gen, aug_gen]

@[simp] theorem push_push (g : C(Y, Z)) (f : C(X, Y)) (x : Total K X) :
    push g (push f x) = push (g.comp f) x := by
  induction x using total_induction with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | smul r a ha => simp only [map_smul, ha]
  | single n a => simp only [push_gen, ContinuousMap.comp_assoc]

@[simp] theorem push_id (x : Total K X) : push (ContinuousMap.id X) x = x := by
  induction x using total_induction with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | smul r a ha => simp only [map_smul, ha]
  | single n a => simp only [push_gen, ContinuousMap.id_comp]

@[simp] theorem push_inc (n : ℕ) (f : C(X, Y)) (x : ConcreteChain K X n) :
    push f (inc n x) = inc n (concreteMapChain K f n x) := by
  induction x using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | single a r => simp only [inc_single, map_smul, push_gen, concreteMapChain_single]

/-- Augmentation only sees the even part in degree zero. -/
theorem aug_parity (x : Total K X) : aug (parity x) = aug x := by
  induction x using total_induction with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | smul r a ha => simp only [map_smul, ha, smul_eq_mul]
  | single n f => cases n <;> simp

/-- The degree-`n` part, as a total chain. -/
def part (n : ℕ) : Total K X →ₗ[K] Total K X := (inc n).comp (proj n)

@[simp] theorem part_gen (n : ℕ) (f : C(Delta n, X)) :
    part n (gen f : Total K X) = gen f := by simp only [part, LinearMap.coe_comp,
        Function.comp_apply, proj_gen, inc_single, one_smul]

theorem part_gen_of_ne {n m : ℕ} (h : n ≠ m) (f : C(Delta n, X)) :
    part m (gen f : Total K X) = 0 := by simp only [part, LinearMap.coe_comp, Function.comp_apply,
        proj_gen_of_ne h, map_zero]

@[simp] theorem part_push (n : ℕ) (f : C(X, Y)) (x : Total K X) :
    part n (push f x) = push f (part n x) := by simp only [part, LinearMap.coe_comp,
        Function.comp_apply, proj_push, push_inc]

theorem part_bd (n : ℕ) (x : Total K X) : part n (bd x) = bd (part (n + 1) x) := by
  simp only [part, LinearMap.coe_comp, Function.comp_apply, proj_bd, bd_inc]

@[simp] theorem aug_part_zero (x : Total K X) : aug (part 0 x) = aug x := by
  induction x using total_induction with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | smul r a ha => simp only [map_smul, ha, smul_eq_mul]
  | single n g => cases n <;> simp [part_gen_of_ne]

@[simp] theorem aug_part_succ (n : ℕ) (x : Total K X) : aug (part (n + 1) x) = 0 := by
  simp only [part, LinearMap.comp_apply]
  generalize proj (n + 1) x = y
  induction y using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb, add_zero]
  | single a r => simp only [inc_single, map_smul, aug_gen, Nat.add_eq_zero_iff, one_ne_zero,
      and_false, ↓reduceIte, smul_eq_mul, mul_zero]

theorem sum_parts (x : Total K X) :
    ∃ S : Finset ℕ, ∀ T : Finset ℕ, S ⊆ T → ∑ i ∈ T, part i x = x := by
  induction x using total_induction with
  | zero => exact ⟨∅, by simp⟩
  | add x y hx hy =>
    obtain ⟨s, hs⟩ := hx
    obtain ⟨t, ht⟩ := hy
    exact ⟨s ∪ t, fun u hu ↦ by
      rw [Finset.union_subset_iff] at hu
      simp only [map_add, Finset.sum_add_distrib, hs u hu.1, ht u hu.2]⟩
  | smul r a ha =>
    obtain ⟨s, hs⟩ := ha
    exact ⟨s, fun u hu ↦ by simp only [map_smul, ← Finset.smul_sum, hs u hu]⟩
  | single n f =>
    refine ⟨{n}, fun u hu ↦ ?_⟩
    rw [Finset.sum_eq_single_of_mem n (hu (by simp only [Finset.mem_singleton])), part_gen]
    exact fun m _ h ↦ part_gen_of_ne (Ne.symm h) f

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_005

-- Source: HSpaceObstruction/Bridge.lean
section _Consolidated_006

/-!
# Homology classes and cycle representatives in the total singular chains

Over a field, a linear projection onto cycles extends the canonical homology class map to all
chains of a fixed degree. A section of the quotient map gives a linear choice of representatives.
On cycles, the class map agrees with the usual natural map to singular homology.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open CategoryTheory

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]

private abbrev Chain (K X : Type) [Field K] [TopologicalSpace X] :=
  concreteSingularChainComplex K X

private abbrev Cycle (K X : Type) [Field K] [TopologicalSpace X] (n : ℕ) :=
  (Chain K X).cycles n

private def cyclePart (n : ℕ) : ConcreteChain K X n →ₗ[K] Cycle K X n :=
  ((Chain K X).iCycles n).hom.leftInverse

private theorem cyclePart_apply (n : ℕ) (z : Cycle K X n) :
    cyclePart n ((Chain K X).iCycles n z) = z :=
  LinearMap.leftInverse_apply_of_inj
    (LinearMap.ker_eq_bot.mpr ((ModuleCat.mono_iff_injective _).mp inferInstance)) z

private def cycleClass (n : ℕ) : Cycle K X n →ₗ[K] SingularHomology K X n :=
  ((Chain K X).homologyπ n ≫ (singularHomologyIsoConcrete K X n).inv).hom

private theorem cycleClass_surjective (n : ℕ) :
    Function.Surjective (cycleClass (K := K) (X := X) n) :=
  (ModuleCat.epi_iff_surjective (((Chain K X).homologyπ n) ≫
    (singularHomologyIsoConcrete K X n).inv)).mp inferInstance

private def cycleSection (n : ℕ) : SingularHomology K X n →ₗ[K] Cycle K X n :=
  ((cycleClass n).exists_rightInverse_of_surjective
    (LinearMap.range_eq_top.mpr (cycleClass_surjective (K := K) (X := X) n))).choose

private theorem cycleClass_cycleSection (n : ℕ) (x : SingularHomology K X n) :
    cycleClass n (cycleSection n x) = x :=
  LinearMap.congr_fun ((cycleClass n).exists_rightInverse_of_surjective
    (LinearMap.range_eq_top.mpr (cycleClass_surjective (K := K) (X := X) n))).choose_spec x

private theorem cycleClass_eq_zero_iff (n : ℕ) (z : Cycle K X n) :
    cycleClass n z = 0 ↔
      ∃ w : ConcreteChain K X (n + 1), (Chain K X).toCycles (n + 1) n w = z := by
  let S := ShortComplex.mk ((Chain K X).toCycles (n + 1) n) ((Chain K X).homologyπ n)
    ((Chain K X).toCycles_comp_homologyπ (n + 1) n)
  have hS : S.Exact := S.exact_of_g_is_cokernel
    ((Chain K X).homologyIsCokernel (n + 1) n (ChainComplex.prev ℕ n))
  have hexact := (ShortComplex.moduleCat_exact_iff_range_eq_ker S).mp hS
  have hπ : (Chain K X).homologyπ n z = 0 ↔
      z ∈ LinearMap.range ((Chain K X).toCycles (n + 1) n).hom := by
    change z ∈ LinearMap.ker S.g.hom ↔ z ∈ LinearMap.range S.f.hom
    rw [hexact]
  change (singularHomologyIsoConcrete K X n).symm.toLinearEquiv
      ((Chain K X).homologyπ n z) = 0 ↔ _
  rw [LinearEquiv.map_eq_zero_iff, hπ]
  rfl

private theorem d_succ_apply (n : ℕ) (x : ConcreteChain K X (n + 1)) :
    (Chain K X).d (n + 1) n x = concreteBoundary K X n x :=
  congrArg (fun f : (Chain K X).X (n + 1) ⟶ (Chain K X).X n ↦ f x)
    (concreteSingularChainComplex_d_succ K X n)

private theorem proj_lift_of_d (n j : ℕ) (hj : (ComplexShape.down ℕ).next n = j)
    (x : Total K X) (h : (Chain K X).d n j (proj n x) = 0) :
    ∃ z : Cycle K X n, (Chain K X).iCycles n z = proj n x := by
  let S := ShortComplex.mk ((Chain K X).iCycles n)
    ((Chain K X).d n j) ((Chain K X).iCycles_d n j)
  have hS : S.Exact := S.exact_of_f_is_kernel ((Chain K X).cyclesIsKernel n j hj)
  have hexact := (ShortComplex.moduleCat_exact_iff_range_eq_ker S).mp hS
  change proj n x ∈ LinearMap.range S.f.hom
  rw [hexact]
  exact h

private theorem proj_lift (n : ℕ) (x : Total K X) (h : bd x = 0) :
    ∃ z : Cycle K X n, (Chain K X).iCycles n z = proj n x := by
  cases n with
  | zero =>
    apply proj_lift_of_d 0 0 ChainComplex.next_nat_zero
    simp only [zero_add, one_ne_zero, ↓reduceDIte, ModuleCat.hom_zero, LinearMap.zero_apply]
  | succ n =>
    apply proj_lift_of_d (n + 1) n (ChainComplex.next_nat_succ n)
    rw [d_succ_apply, ← proj_bd, h, map_zero]

/-- Extend the homology class map in degree n from total cycles to all total chains. -/
def hc (n : ℕ) : Total K X →ₗ[K] SingularHomology K X n :=
  (cycleClass n).comp ((cyclePart n).comp (proj n))

/-- Choose a total cycle of degree n representing each homology class. -/
def rep (n : ℕ) : SingularHomology K X n →ₗ[K] Total K X :=
  (inc n).comp (((Chain K X).iCycles n).hom.comp (cycleSection n))

private theorem hc_lift (n : ℕ) (x : Total K X) (z : Cycle K X n)
    (hz : (Chain K X).iCycles n z = proj n x) : hc n x = cycleClass n z := by
  change cycleClass n (cyclePart n (proj n x)) = _
  rw [← hz, cyclePart_apply]

/-- Each chosen representative is a cycle. -/
@[simp] theorem bd_rep (n : ℕ) (x : SingularHomology K X n) : bd (rep n x) = 0 := by
  change bd (inc n ((Chain K X).iCycles n (cycleSection n x))) = 0
  cases n with
  | zero => exact bd_inc_zero _
  | succ n =>
    have hz := congrArg (fun f : Cycle K X (n + 1) ⟶ (Chain K X).X n ↦
      f (cycleSection (n + 1) x)) ((Chain K X).iCycles_d (n + 1) n)
    rw [bd_inc]
    change (Chain K X).d (n + 1) n ((Chain K X).iCycles (n + 1) (cycleSection (n + 1) x)) =
      (0 : (Chain K X).X n) at hz
    rw [d_succ_apply] at hz
    rw [hz, map_zero]

/-- Boundaries have zero class in all degrees. -/
@[simp] theorem hc_bd (n : ℕ) (x : Total K X) : hc n (bd x) = 0 := by
  let z := (Chain K X).toCycles (n + 1) n (proj (n + 1) x)
  have hz := congrArg (fun f : (Chain K X).X (n + 1) ⟶ (Chain K X).X n ↦ f (proj (n + 1) x))
    ((Chain K X).toCycles_i (n + 1) n)
  rw [hc_lift n (bd x) z, cycleClass_eq_zero_iff]
  · exact ⟨proj (n + 1) x, rfl⟩
  · change (Chain K X).iCycles n z = (Chain K X).d (n + 1) n (proj (n + 1) x) at hz
    rwa [d_succ_apply, ← proj_bd] at hz

/-- The chosen representative has the specified homology class. -/
@[simp] theorem hc_rep (n : ℕ) (x : SingularHomology K X n) : hc n (rep n x) = x := by
  rw [hc_lift n (rep n x) (cycleSection n x), cycleClass_cycleSection]
  change (Chain K X).iCycles n (cycleSection n x) =
    proj n (inc n ((Chain K X).iCycles n (cycleSection n x)))
  rw [proj_inc]

/-- A homogeneous cycle differs from its chosen representative by a boundary. -/
theorem rep_hc (n : ℕ) (x : Total K X) (h : bd x = 0) (hx : inc n (proj n x) = x) :
    ∃ y, x - rep n (hc n x) = bd y := by
  obtain ⟨z, hz⟩ := proj_lift n x h
  obtain ⟨w, hw⟩ := (cycleClass_eq_zero_iff n (z - cycleSection n (hc n x))).mp (by
    rw [map_sub, ← hc_lift n x z hz, cycleClass_cycleSection, sub_self])
  have hval := congrArg ((Chain K X).iCycles n) hw
  have hd := congrArg (fun f : (Chain K X).X (n + 1) ⟶ (Chain K X).X n ↦ f w)
    ((Chain K X).toCycles_i (n + 1) n)
  have he := hd.symm.trans hval
  change (Chain K X).d (n + 1) n w =
    (Chain K X).iCycles n (z - cycleSection n (hc n x)) at he
  rw [d_succ_apply, map_sub, hz] at he
  refine ⟨inc (n + 1) w, ?_⟩
  change x - inc n ((Chain K X).iCycles n (cycleSection n (hc n x))) = bd (inc (n + 1) w)
  rw [bd_inc, he, map_sub, hx]

/-- Taking degree n before computing the class has no effect. -/
theorem hc_inc_proj (n : ℕ) (x : Total K X) : hc n (inc n (proj n x)) = hc n x := by
  change cycleClass n (cyclePart n (proj n (inc n (proj n x)))) =
    cycleClass n (cyclePart n (proj n x))
  rw [proj_inc]

/-- Chosen representatives are supported in their own degree. -/
theorem inc_proj_rep (n : ℕ) (x : SingularHomology K X n) :
    inc n (proj n (rep n x)) = rep n x := by
  change inc n (proj n (inc n ((Chain K X).iCycles n (cycleSection n x)))) =
    inc n ((Chain K X).iCycles n (cycleSection n x))
  rw [proj_inc]

private theorem homologyIso_naturality (n : ℕ) (f : C(X, Y)) :
    (singularHomologyIsoConcrete K X n).inv ≫ singularHomologyMap K f n =
      HomologicalComplex.homologyMap (concreteSingularChainMap K f) n ≫
        (singularHomologyIsoConcrete K Y n).inv := by
  have he := congrArg (fun φ ↦ HomologicalComplex.homologyMap φ n)
    (singularChainComplexIsoConcrete_naturality K f)
  rw [HomologicalComplex.homologyMap_comp, HomologicalComplex.homologyMap_comp] at he
  have hh : singularHomologyMap K f n ≫ (singularHomologyIsoConcrete K Y n).hom =
      (singularHomologyIsoConcrete K X n).hom ≫
        HomologicalComplex.homologyMap (concreteSingularChainMap K f) n := he
  apply (cancel_epi (singularHomologyIsoConcrete K X n).hom).mp
  simp only [Iso.hom_inv_id_assoc]
  rw [← Category.assoc, ← hh, Category.assoc, Iso.hom_inv_id, Category.comp_id]

/-- The homology class of a total cycle is natural under continuous maps. -/
theorem hc_push (n : ℕ) (f : C(X, Y)) (x : Total K X) (h : bd x = 0) :
    hc n (push f x) = singularHomologyMap K f n (hc n x) := by
  obtain ⟨z, hz⟩ := proj_lift n x h
  let z' := HomologicalComplex.cyclesMap (concreteSingularChainMap K f) n z
  have hz' : (Chain K Y).iCycles n z' = proj n (push f x) := by
    have he := congrArg (fun m : Cycle K X n ⟶ (Chain K Y).X n ↦ m z)
      (HomologicalComplex.cyclesMap_i (concreteSingularChainMap K f) n)
    change (Chain K Y).iCycles n z' = concreteMapChain K f n ((Chain K X).iCycles n z) at he
    rw [he, hz, proj_push]
  rw [hc_lift n x z hz, hc_lift n (push f x) z' hz']
  have he :
      (Chain K X).homologyπ n ≫ (singularHomologyIsoConcrete K X n).inv ≫
        singularHomologyMap K f n =
      HomologicalComplex.cyclesMap (concreteSingularChainMap K f) n ≫
        (Chain K Y).homologyπ n ≫ (singularHomologyIsoConcrete K Y n).inv := by
    rw [homologyIso_naturality, HomologicalComplex.homologyπ_naturality_assoc]
  exact congrArg (fun m : Cycle K X n ⟶ SingularHomology K Y n ↦ m z) he.symm

private theorem aug_rep_hc_zero (x : Total K X) : aug (rep 0 (hc 0 x)) = aug x := by
  have hclass : hc 0 (part 0 x) = hc 0 x := hc_inc_proj 0 x
  have hcycle : bd (part 0 x) = 0 := bd_inc_zero _
  have hdegree : inc 0 (proj 0 (part 0 x)) = part 0 x := by simp only [part, Nat.reduceAdd,
      LinearMap.coe_comp, Function.comp_apply, proj_inc]
  obtain ⟨y, hy⟩ := rep_hc 0 (part 0 x) hcycle hdegree
  have he := congrArg (aug : Total K X →ₗ[K] K) hy
  rw [map_sub, aug_bd, sub_eq_zero, aug_part_zero, hclass] at he
  exact he.symm

/-- In a path-connected space, the degree zero class vanishes exactly when augmentation does. -/
theorem aug_hc_zero [PathConnectedSpace X] (x : Total K X) : aug x = 0 ↔ hc 0 x = 0 := by
  let φ := (aug : Total K X →ₗ[K] K).comp (rep 0)
  let e := pathConnectedSingularHomologyZeroEquiv K (X := X)
  have hφ (z : SingularHomology K X 0) : φ z = e z • φ (e.symm 1) := by
    rw [← map_smul]
    congr 1
    apply e.injective
    rw [map_smul, e.apply_symm_apply, smul_eq_mul, mul_one]
  have hne : φ (e.symm 1) ≠ 0 := by
    intro h0
    obtain ⟨p⟩ := (inferInstance : PathConnectedSpace X).nonempty
    let v : Total K X := gen (ContinuousMap.const (Delta 0) p)
    have hv : φ (hc 0 v) = aug v := aug_rep_hc_zero v
    rw [hφ, h0, smul_zero] at hv
    simp only [aug_gen, ↓reduceIte, zero_ne_one, v] at hv
  have he : aug x = φ (hc 0 x) := (aug_rep_hc_zero x).symm
  rw [he, hφ, smul_eq_mul, mul_eq_zero, or_iff_left hne, LinearEquiv.map_eq_zero_iff]

/-- A cycle of augmentation zero in a contractible space bounds a chain of augmentation zero. -/
theorem fill [ContractibleSpace X] (x : Total K X) (h : bd x = 0) (ha : aug x = 0) :
    ∃ y : Total K X, bd y = x ∧ aug y = 0 := by
  classical
  have hclass (n : ℕ) : hc n (part n x) = 0 := by
    change hc n (inc n (proj n x)) = 0
    rw [hc_inc_proj]
    cases n with
    | zero => exact (aug_hc_zero x).mp ha
    | succ n =>
      have : Subsingleton (SingularHomology K X (n + 1)) :=
        contractible_singularHomology_subsingleton K (Nat.succ_pos n)
      exact Subsingleton.elim _ _
  have hpart (n : ℕ) : ∃ y : Total K X, bd y = part n x ∧ aug y = 0 := by
    have hdegree : inc n (proj n (part n x)) = part n x := by simp only [part, LinearMap.coe_comp,
        Function.comp_apply, proj_inc]
    have hcycle : bd (part n x) = 0 := by
      cases n with
      | zero => exact bd_inc_zero _
      | succ n => rw [← part_bd, h, map_zero]
    obtain ⟨y, hy⟩ := rep_hc n (part n x) hcycle hdegree
    rw [hclass, map_zero, sub_zero] at hy
    refine ⟨part (n + 1) y, ?_, aug_part_succ n y⟩
    rw [← part_bd, ← hy]
    exact hdegree
  choose y hy using hpart
  obtain ⟨S, hS⟩ := sum_parts x
  refine ⟨∑ n ∈ S, y n, ?_, ?_⟩
  · simp only [map_sum, fun n ↦ (hy n).1]
    exact hS S (Finset.Subset.refl S)
  · simp only [map_sum, fun n ↦ (hy n).2, Finset.sum_const_zero]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_006

-- Source: HSpaceObstruction/Models.lean
section _Consolidated_007

/-!
# Operations on pairs of singular chains

For each pair of spaces mapping to a base space we use bilinear operations with
values in chains of their product, or of either factor. Naturality lets us specify
such an operation on pairs of universal simplices.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]


/-- The three target spaces used in the comparison of natural chain operations. -/
inductive Target
  | left | right | both

namespace Target

/-- The value of a target at a pair of spaces. -/
abbrev obj (j : Target) (A B : Type) : Type :=
  match j with
  | left => A
  | right => B
  | both => A × B

variable {A B C' E : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace C'] [TopologicalSpace E]

instance (j : Target) : TopologicalSpace (obj j A B) := by
  cases j
  · exact ‹TopologicalSpace A›
  · exact ‹TopologicalSpace B›
  · exact inferInstanceAs (TopologicalSpace (A × B))

/-- The map induced on target spaces. -/
def map (j : Target) (p : C(A, C')) (q : C(B, E)) : C(obj j A B, obj j C' E) :=
  match j with
  | left => p
  | right => q
  | both => p.prodMap q

@[simp] theorem map_id (j : Target) :
    j.map (ContinuousMap.id A) (ContinuousMap.id B) = ContinuousMap.id _ := by
  cases j <;> rfl

@[simp] theorem map_comp (j : Target) (p : C(A, C')) (q : C(B, E))
    (r : C(X, A)) (s : C(Y, B)) :
    (j.map p q).comp (j.map r s) = j.map (p.comp r) (q.comp s) := by
  cases j <;> rfl

end Target

variable {A B A' B' : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace A'] [TopologicalSpace B'] {j : Target}

/-- A natural bilinear operation on singular chains over a fixed space. -/
structure Op (K X : Type) [Field K] [TopologicalSpace X] (j : Target) where
  /-- Evaluation at the given pair of structure maps. -/
  app : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B], C(A, X) → C(B, X) →
    Total K A →ₗ[K] Total K B →ₗ[K] Total K (j.obj A B)
  /-- Compatibility with pushforwards in both variables. -/
  nat : ∀ {A B A' B' : Type} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace A'] [TopologicalSpace B'] (f : C(A, X)) (g : C(B, X))
    (p : C(A', A)) (q : C(B', B)) (a : Total K A') (b : Total K B'),
    app f g (push p a) (push q b) =
      push (j.map p q) (app (f.comp p) (g.comp q) a b)

/-- The input boundary of a bilinear operation. -/
def diff {M : Type} [AddCommGroup M] [Module K M]
    (T : Total K A →ₗ[K] Total K B →ₗ[K] M) :
    Total K A →ₗ[K] Total K B →ₗ[K] M :=
  T.comp bd + (T.comp parity).compl₂ bd

theorem diff_apply {M : Type} [AddCommGroup M] [Module K M]
    (T : Total K A →ₗ[K] Total K B →ₗ[K] M) (x : Total K A) (y : Total K B) :
    diff T x y = T (bd x) y + T (parity x) (bd y) := rfl

@[simp] theorem diff_diff {M : Type} [AddCommGroup M] [Module K M]
    (T : Total K A →ₗ[K] Total K B →ₗ[K] M) (x : Total K A) (y : Total K B) :
    diff (diff T) x y = 0 := by simp only [diff_apply, bd_bd, map_zero, LinearMap.zero_apply,
        parity_bd, map_neg, LinearMap.neg_apply, zero_add, parity_parity, add_zero, neg_add_cancel]

theorem Op.diff_nat (F : Op K X j) (f : C(A, X)) (g : C(B, X))
    (p : C(A', A)) (q : C(B', B)) (a : Total K A') (b : Total K B') :
    diff (F.app f g) (push p a) (push q b) =
      push (j.map p q) (diff (F.app (f.comp p) (g.comp q)) a b) := by
  simp only [diff_apply, bd_push, parity_push, F.nat, map_add]

/-- The distinguished chain of the standard simplex. -/
def top (n : ℕ) : Total K (Delta n) := gen (ContinuousMap.id _)

@[simp] theorem push_top {n : ℕ} (f : C(Delta n, A)) :
    push f (top n : Total K _) = gen f := by simp only [top, push_gen, ContinuousMap.comp_id]

theorem Op.on_gen (F : Op K X j) (f : C(A, X)) (g : C(B, X))
    {m n : ℕ} (p : C(Delta m, A)) (q : C(Delta n, B)) :
    F.app f g (gen p) (gen q) =
      push (j.map p q) (F.app (f.comp p) (g.comp q) (top m) (top n)) := by
  simpa only [push_top] using F.nat f g p q (top m) (top n)

/-- Data on the standard models. -/
abbrev Values (K X : Type) [Field K] [TopologicalSpace X] (j : Target) :=
  ∀ m n : ℕ, C(Delta m, X) → C(Delta n, X) → Total K (j.obj (Delta m) (Delta n))

/-- Extend an operation on universal simplices by bilinearity. -/
def extendApp (v : Values K X j) (f : C(A, X)) (g : C(B, X)) :
    Total K A →ₗ[K] Total K B →ₗ[K] Total K (j.obj A B) :=
  Finsupp.lift _ K _ fun p : Simplex A ↦ Finsupp.lift _ K _ fun q : Simplex B ↦
    push (j.map p.2 q.2) (v p.1 q.1 (f.comp p.2) (g.comp q.2))

@[simp] theorem extendApp_gen (v : Values K X j) (f : C(A, X)) (g : C(B, X))
    {m n : ℕ} (p : C(Delta m, A)) (q : C(Delta n, B)) :
    extendApp v f g (gen p) (gen q) = push (j.map p q) (v m n (f.comp p) (g.comp q)) := by
  simp only [extendApp, gen, Finsupp.lift_apply, zero_smul, Finsupp.sum_single_index, one_smul]

/-- Naturality of the extension. -/
def extendOp (v : Values K X j) : Op K X j where
  app := extendApp v
  nat f g p q a b := by
    induction a using total_induction with
    | zero => simp only [map_zero, LinearMap.zero_apply]
    | add a a' ha ha' => simp only [map_add, LinearMap.add_apply, ha, ha']
    | smul r a ha => simp only [map_smul, LinearMap.smul_apply, ha]
    | single m s =>
      induction b using total_induction with
      | zero => simp only [push_gen, map_zero]
      | add b b' hb hb' => simp only [map_add, hb, hb']
      | smul r b hb => simp only [map_smul, hb]
      | single n t => simp only [push_gen, extendApp_gen, ContinuousMap.comp_assoc, push_push,
          Target.map_comp]

@[simp] theorem extendOp_top (v : Values K X j) (m n : ℕ)
    (f : C(Delta m, X)) (g : C(Delta n, X)) :
    (extendOp v).app f g (top m) (top n) = v m n f g := by simp only [extendOp, top, extendApp_gen,
        Target.map_id, ContinuousMap.comp_id, push_id]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_007

-- Source: HSpaceObstruction/Scalar.lean
section _Consolidated_008

/-!
# Null homotopies for scalar-valued forms on total singular chains

A bilinear cocycle over a field is a coboundary if it vanishes on all pairs of cycles.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]

/-- Over a field, an endomorphism admits a linear section on its range, extended to the
whole vector space. -/
private theorem exists_range_section {V : Type} [AddCommGroup V] [Module K V]
    (d : V →ₗ[K] V) : ∃ t : V →ₗ[K] V, ∀ x, d (t (d x)) = d x := by
  obtain ⟨s, hs⟩ := d.rangeRestrict.exists_rightInverse_of_surjective d.range_rangeRestrict
  obtain ⟨p, hp⟩ := d.range.subtype.exists_leftInverse_of_injective d.range.ker_subtype
  refine ⟨s.comp p, fun x ↦ ?_⟩
  have hpx : p (d x) = d.rangeRestrict x := LinearMap.congr_fun hp (d.rangeRestrict x)
  rw [LinearMap.comp_apply, hpx]
  exact congrArg Subtype.val (LinearMap.congr_fun hs (d.rangeRestrict x))

/-- A bilinear cocycle on total singular chains that vanishes on every pair of cycles is
a bilinear coboundary. -/
theorem scalar_homotopy (F : Total K X →ₗ[K] Total K Y →ₗ[K] K)
    (h : ∀ x y, F (bd x) y + F (parity x) (bd y) = 0)
    (hz : ∀ x y, bd x = 0 → bd y = 0 → F x y = 0) :
    ∃ G : Total K X →ₗ[K] Total K Y →ₗ[K] K,
      ∀ x y, F x y = G (bd x) y + G (parity x) (bd y) := by
  obtain ⟨t, ht⟩ := exists_range_section (bd : Total K X →ₗ[K] Total K X)
  obtain ⟨u, hu⟩ := exists_range_section (bd : Total K Y →ₗ[K] Total K Y)
  let T := parity.comp (t.comp parity)
  -- The parity conjugate gives the sign needed to cancel boundaries in the first variable.
  let P : Total K X →ₗ[K] Total K X := LinearMap.id - t.comp bd + bd.comp T
  have hT (x : Total K X) : bd (T (bd x)) = -bd x := by
    have hpar (v : Total K X) : bd (parity v) = -parity (bd v) := by
      rw [parity_bd, neg_neg]
    change bd (parity (t (parity (bd x)))) = -bd x
    rw [parity_bd, map_neg, map_neg, map_neg, hpar, ht, neg_neg, parity_bd, parity_parity]
  have hP (x : Total K X) : bd (P x) = 0 := by
    simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.id_coe, id_eq,
        LinearMap.coe_comp, Function.comp_apply, map_add, map_sub, ht, sub_self, bd_bd, add_zero, P]
  have hPbd (x : Total K X) : P (bd x) = 0 := by
    simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.id_coe, id_eq,
        LinearMap.coe_comp, Function.comp_apply, bd_bd, map_zero, sub_zero, hT, add_neg_cancel, P]
  have hPparbd (x : Total K X) : P (parity (bd x)) = 0 := by
    simp only [parity_bd, map_neg, hPbd, neg_zero]
  let G := F.comp t + (LinearMap.lcomp K K u).comp (F.comp (P.comp parity))
  refine ⟨G, fun x y ↦ ?_⟩
  have hy := hz (P x) (y - u (bd y)) (hP x) (by simp only [map_sub, hu, sub_self])
  rw [map_sub, sub_eq_zero] at hy
  have hsign : F (bd (T x)) y + F (t (parity x)) (bd y) = 0 := by
    simpa [T] using h (T x) y
  have hx : F (P x) y = F x y - F (t (bd x)) y + F (bd (T x)) y := by
    simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.id_coe, id_eq,
        LinearMap.coe_comp, Function.comp_apply, map_add, map_sub, P]
  simp only [G, LinearMap.add_apply, LinearMap.comp_apply, LinearMap.lcomp_apply, hPparbd,
    parity_parity, map_zero, add_zero]
  linear_combination hy - hx - hsign

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_008

-- Source: HSpaceObstruction/Twist.lean
section _Consolidated_009

/-!
# Signs and degree projections on total singular chains

The parity twist accounts for the sign of a degree-`k` differential relation. A linear map
raising homogeneous chains by `k` intertwines the corresponding degree projections.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]

/-- Multiply the component of degree `n` by the sign `(-1)^(k*n)`. -/
@[expose] def twist (k : ℕ) : Total K X →ₗ[K] Total K X :=
  if Even k then LinearMap.id else parity

/-- The twist interchanges with the boundary up to the sign of its degree. -/
theorem twist_bd (k : ℕ) (x : Total K X) :
    twist k (bd x) = (-1 : K) ^ k • bd (twist k x) := by
  by_cases he : Even k
  · simp only [twist, he, ↓reduceIte, LinearMap.id_coe, id_eq, he.neg_one_pow, one_smul]
  · simp only [twist, he, ↓reduceIte, parity_bd, (Nat.not_even_iff_odd.mp he).neg_one_pow,
      neg_smul, one_smul]

/-- Parity commutes with every twist. -/
theorem parity_twist (k : ℕ) (x : Total K X) : parity (twist k x) = twist k (parity x) := by
  by_cases he : Even k <;> simp [twist, he]

/-- The twist commutes with pushforward. -/
theorem twist_push (k : ℕ) (f : C(X, Y)) (x : Total K X) :
    twist k (push f x) = push f (twist k x) := by
  by_cases he : Even k <;> simp [twist, he]

/-- The twist preserves the augmentation. -/
theorem aug_twist (k : ℕ) (x : Total K X) : aug (twist k x) = aug x := by
  by_cases he : Even k <;> simp [twist, he, aug_parity]

/-- In degree `k`, twisting by `k` multiplies by the sign of `k`. -/
theorem twist_part (k : ℕ) (x : Total K X) (h : part k x = x) :
    twist k x = (-1 : K) ^ k • x := by
  by_cases he : Even k
  · simp only [twist, he, ↓reduceIte, LinearMap.id_coe, id_eq, he.neg_one_pow, one_smul]
  · rw [twist, ite_eq_right he]
    calc
      parity x = parity (inc k (proj k x)) := congrArg parity h.symm
      _ = (-1 : K) ^ k • inc k (proj k x) := parity_inc k _
      _ = (-1 : K) ^ k • x := congrArg ((-1 : K) ^ k • ·) h

/-- A degree-raising linear map intertwines projections and vanishes below its target
degree shift. -/
theorem raise_parts (k : ℕ) (L : Total K X →ₗ[K] Total K X)
    (h : ∀ n x, part n x = x → part (k + n) (L x) = L x) :
    (∀ n x, part (k + n) (L x) = L (part n x)) ∧ (∀ i, i < k → ∀ x, part i (L x) = 0) := by
  have hproj (x : Total K X) {i j : ℕ} (hij : i ≠ j) (hx : part i x = x) :
      part j x = 0 := by
    rw [← hx]
    simp only [part, LinearMap.coe_comp, Function.comp_apply, proj_inc_of_ne hij, map_zero]
  refine ⟨fun n x ↦ ?_, fun i hi x ↦ ?_⟩
  · induction x using total_induction with
    | zero => simp only [map_zero]
    | add a b ha hb => simp only [map_add, ha, hb]
    | smul r a ha => simp only [map_smul, ha]
    | single m f =>
      have hm := h m (gen f) (part_gen m f)
      by_cases hmn : m = n
      · subst m
        simpa only [part_gen] using hm
      · rw [hproj _ (by omega : k + m ≠ k + n) hm, part_gen_of_ne hmn, map_zero]
  · induction x using total_induction with
    | zero => simp only [map_zero]
    | add a b ha hb => simp only [map_add, ha, hb, add_zero]
    | smul r a ha => simp only [map_smul, ha, smul_zero]
    | single m f =>
      exact hproj _ (by omega : k + m ≠ i) (h m (gen f) (part_gen m f))

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_009

-- Source: HSpaceObstruction/Transfer.lean
section _Consolidated_010

/-!
# Transferring a graded commutator from chains to homology

The degree-`k` raising map determines which part of the lowering map contributes to the
commutator on homology. Replacing a homogeneous cycle by its chosen representative changes
the result only by a boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

open scoped BigOperators

variable {K X : Type} [Field K] [TopologicalSpace X]

/-- A graded commutator on total chains that acts as the identity in the degree of each homogeneous
cycle forces the alternating sum of the Betti numbers to vanish in the field. -/
theorem trace_of_chains (k N : ℕ)
    (hvan : ∀ n ≥ N, Subsingleton (SingularHomology K X n))
    (hfin : ∀ n, Module.Finite K (SingularHomology K X n))
    (L D : Total K X →ₗ[K] Total K X)
    (ld : ∀ x, bd (L x) = (-1 : K) ^ k • L (bd x))
    (dd : ∀ x, bd (D x) = (-1 : K) ^ k • D (bd x))
    (hl : ∀ n x, part (k + n) (L x) = L (part n x))
    (hlow : ∀ i, i < k → ∀ x, part i (L x) = 0)
    (hcomm : ∀ (n : ℕ) (x : Total K X), bd x = 0 → part n x = x →
      hc n (D (L x)) = hc n x + (-1 : K) ^ k • hc n (L (D x))) :
    (∑ n ∈ Finset.range N, (-1 : K) ^ n * (Module.finrank K (SingularHomology K X n) : K)) =
      0 := by
  let L' (n : ℕ) : SingularHomology K X n →ₗ[K] SingularHomology K X (k + n) :=
    (hc (k + n)).comp (L.comp (rep n))
  let D' (n : ℕ) : SingularHomology K X (k + n) →ₗ[K] SingularHomology K X n :=
    (hc n).comp (D.comp (rep (k + n)))
  have hcomp (F : Total K X →ₗ[K] Total K X)
      (hF : ∀ x, bd (F x) = (-1 : K) ^ k • F (bd x))
      (i j : ℕ) (x : Total K X) (hx : bd x = 0) :
      hc j (F (part i x)) = hc j (F (rep i (hc i x))) := by
    have hcycle : bd (part i x) = 0 := by
      cases i with
      | zero => exact bd_inc_zero _
      | succ i => rw [← part_bd i x, hx, map_zero]
    have hhomogeneous : inc i (proj i (part i x)) = part i x := by simp only [part,
        LinearMap.coe_comp, Function.comp_apply, proj_inc]
    obtain ⟨y, hy⟩ := rep_hc i (part i x) hcycle hhomogeneous
    have hboundary : hc j (F (bd y)) = 0 := by
      have h := congrArg (hc j) (hF y)
      simp only [hc_bd, map_smul] at h
      exact (smul_eq_zero.mp h.symm).resolve_left (pow_ne_zero k (neg_ne_zero.mpr one_ne_zero))
    have heq := congrArg (fun c ↦ hc j (F c)) hy
    simp only [map_sub, hboundary] at heq
    rw [← hc_inc_proj i x]
    exact sub_eq_zero.mp heq
  have hDL (n : ℕ) (a : SingularHomology K X n) :
      D' n (L' n a) = hc n (D (L (rep n a))) := by
    change hc n (D (rep (k + n) (hc (k + n) (L (rep n a))))) = _
    rw [← hcomp D dd (k + n) n _ (by rw [ld, bd_rep, map_zero, smul_zero]), hl]
    rw [show part n (rep n a) = rep n a from inc_proj_rep n a]
  have hLD (n : ℕ) (a : SingularHomology K X (k + n)) :
      L' n (D' n a) = hc (k + n) (L (D (rep (k + n) a))) := by
    change hc (k + n) (L (rep n (hc n (D (rep (k + n) a))))) = _
    rw [← hcomp L ld n (k + n) _ (by rw [dd, bd_rep, map_zero, smul_zero]), ← hl]
    exact hc_inc_proj (k + n) _
  apply euler_trace k N hvan hfin L' D'
  · intro n hn a
    have h := hcomm n (rep n a) (bd_rep n a) (inc_proj_rep n a)
    have hzero : hc n (L (D (rep n a))) = 0 := by
      rw [← hc_inc_proj n (L (D (rep n a)))]
      change hc n (part n (L (D (rep n a)))) = 0
      rw [hlow n hn, map_zero]
    rw [hDL, h, hc_rep, hzero, smul_zero, add_zero]
  · intro n a
    have h := hcomm (k + n) (rep (k + n) a) (bd_rep (k + n) a) (inc_proj_rep (k + n) a)
    rw [hDL, hLD, h, hc_rep, add_sub_cancel_right]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_010

-- Source: HSpaceObstruction/Primitive.lean
section _Consolidated_011

/-!
# Primitive functionals on singular chains

The first positive degree of nonzero homology carries a functional that is primitive
with respect to any graded chain multiplication with a unit on homology.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X : Type} [Field K] [TopologicalSpace X]

private theorem part_part_same (n : ℕ) (x : Total K X) : part n (part n x) = part n x := by
  simp only [part, LinearMap.coe_comp, Function.comp_apply, proj_inc]

private theorem part_part_ne {m n : ℕ} (h : m ≠ n) (x : Total K X) :
    part n (part m x) = 0 := by
  simp only [part, LinearMap.coe_comp, Function.comp_apply, proj_inc_of_ne h, map_zero]

private theorem bd_part_of_bd_eq_zero (x : Total K X) (hx : bd x = 0) (n : ℕ) :
    bd (part n x) = 0 := by
  cases n with
  | zero => simp only [part, Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, bd_inc_zero]
  | succ n => rw [← part_bd, hx, map_zero]

private theorem part_parity' (n : ℕ) (x : Total K X) :
    part n (parity x) = (-1 : K) ^ n • part n x := by
  induction x using total_induction with
  | zero => simp only [map_zero, smul_zero]
  | add a b ha hb => simp only [map_add, ha, hb, smul_add]
  | smul r a ha => simp only [map_smul, ha, smul_comm r]
  | single m f =>
    by_cases h : m = n
    · subst m
      simp only [parity_gen, map_smul, part_gen]
    · simp only [parity_gen, map_smul, part_gen_of_ne h, smul_zero]

/-- A functional in the first nonzero positive homology degree is primitive for any graded
chain multiplication that has a two-sided unit on homology. -/
theorem primitive [PathConnectedSpace X] (k : ℕ) (hk : 0 < k)
    (hne : Nontrivial (SingularHomology K X k))
    (hmin : ∀ i, 0 < i → i < k → Subsingleton (SingularHomology K X i))
    (M : Total K X →ₗ[K] Total K X →ₗ[K] Total K X)
    (hd : ∀ x y, bd (M x y) = diff M x y)
    (hg : ∀ m n x y, part m x = x → part n y = y → part (m + n) (M x y) = M x y)
    (e : Total K X) (he : aug e = 1) (he0 : part 0 e = e)
    (hl : ∀ x, bd x = 0 → hc k (M e x) = hc k x)
    (hr : ∀ x, bd x = 0 → hc k (M x e) = hc k x) :
    ∃ (a : Total K X →ₗ[K] K) (z : Total K X),
      (∀ x, a (bd x) = 0) ∧ (∀ x, a (parity x) = (-1 : K) ^ k * a x) ∧
      bd z = 0 ∧ part k z = z ∧ a z = 1 ∧
      ∀ x y, bd x = 0 → bd y = 0 → a (M x y) = a x * aug y + aug x * a y := by
  classical
  obtain ⟨v, hv⟩ := exists_ne (0 : SingularHomology K X k)
  obtain ⟨f, hf⟩ := Module.Projective.exists_dual_eq_one K hv
  let a := f.comp (hc k)
  have habd (x : Total K X) : a (bd x) = 0 := by simp only [LinearMap.coe_comp,
      Function.comp_apply, hc_bd, map_zero, a]
  have hak (x : Total K X) : a (part k x) = a x :=
    congrArg f (hc_inc_proj k x)
  have haoff {i : ℕ} (hi : i ≠ k) (x : Total K X) : a (part i x) = 0 := by
    rw [← hak (part i x), part_part_ne hi, map_zero]
  refine ⟨a, rep k v, habd, ?_, bd_rep k v, inc_proj_rep k v, ?_, ?_⟩
  · intro x
    rw [← hak (parity x), part_parity', map_smul, hak, smul_eq_mul]
  · change f (hc k (rep k v)) = 1
    rwa [hc_rep]
  have hleft (u y : Total K X) (hy : bd y = 0) : a (M (bd u) y) = 0 := by
    have h := hd u y
    rw [diff_apply, hy, map_zero, add_zero] at h
    rw [← h, habd]
  have hright (x u : Total K X) (hx : bd x = 0) : a (M x (bd u)) = 0 := by
    have hpar : bd (parity x) = 0 := by
      simpa only [hx, map_zero, neg_eq_zero] using (parity_bd x).symm
    have h : bd (M (parity x) u) = M x (bd u) := by
      simpa only [diff_apply, hpar, map_zero, LinearMap.zero_apply, parity_parity,
          zero_add] using hd (parity x) u
    rw [← h, habd]
  have hzero (x : Total K X) : ∃ b, part 0 x - aug x • e = bd b := by
    let c := part 0 x - aug x • e
    have hc0 : part 0 c = c := by simp only [map_sub, part_part_same, map_smul, he0, c]
    have hb : bd c = 0 := by
      rw [← hc0]
      simp only [part, Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, bd_inc_zero]
    have haug : aug c = 0 := by simp only [map_sub, aug_part_zero, map_smul, he, smul_eq_mul,
        mul_one, sub_self, c]
    have hh := (aug_hc_zero c).mp haug
    obtain ⟨b, hb'⟩ := rep_hc 0 c hb hc0
    exact ⟨b, by simpa only [hh, map_zero, sub_zero] using hb'⟩
  have hunit_left (x y : Total K X) (hy : bd y = 0) :
      a (M (part 0 x) y) = aug x * a y := by
    obtain ⟨b, hb⟩ := hzero x
    have h := hleft b y hy
    rw [← hb] at h
    have hu : a (M e y) = a y := congrArg f (hl y hy)
    simpa only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, hu, smul_eq_mul,
        sub_eq_zero] using h
  have hunit_right (x y : Total K X) (hx : bd x = 0) :
      a (M x (part 0 y)) = a x * aug y := by
    obtain ⟨b, hb⟩ := hzero y
    have h := hright x b hx
    rw [← hb] at h
    have hu : a (M x e) = a x := congrArg f (hr x hx)
    simpa only [mul_comm, map_sub, map_smul, hu, smul_eq_mul, sub_eq_zero] using h
  intro x y hx hy
  have hpair (i j : ℕ) :
      a (M (part i x) (part j y)) =
        (if i = 0 then aug x * a (part j y) else 0) +
          (if j = 0 then a (part i x) * aug y else 0) := by
    by_cases hi : i = 0
    · subst i
      rw [hunit_left x (part j y) (bd_part_of_bd_eq_zero y hy j)]
      simp only [↓reduceIte, haoff (by omega : 0 ≠ k), zero_mul, ite_self, add_zero]
    · by_cases hj : j = 0
      · subst j
        simp only [hunit_right (part i x) y (bd_part_of_bd_eq_zero x hx i), hi, ↓reduceIte,
            zero_add]
      · simp only [hi, hj, ite_false, add_zero]
        by_cases hdeg : i + j = k
        · have hsmall : hc i (part i x) = 0 :=
            @Subsingleton.elim _ (hmin i (by omega) (by omega)) _ _
          obtain ⟨b, hb⟩ := rep_hc i (part i x) (bd_part_of_bd_eq_zero x hx i)
            (part_part_same i x)
          have hbx : part i x = bd b := by simpa only [hsmall, map_zero, sub_zero] using hb
          rw [hbx, hleft _ _ (bd_part_of_bd_eq_zero y hy j)]
        · rw [← hg i j _ _ (part_part_same i x) (part_part_same j y), haoff hdeg]
  obtain ⟨S, hS⟩ := sum_parts x
  obtain ⟨T, hT⟩ := sum_parts y
  have hs : ∑ i ∈ insert 0 S, part i x = x := hS _ (Finset.subset_insert _ _)
  have ht : ∑ j ∈ insert 0 T, part j y = y := hT _ (Finset.subset_insert _ _)
  have haX : ∑ i ∈ insert 0 S, a (part i x) = a x := by rw [← map_sum, hs]
  have haY : ∑ j ∈ insert 0 T, a (part j y) = a y := by rw [← map_sum, ht]
  have hsum (i : ℕ) :
      (∑ j ∈ insert 0 T, if i = 0 then aug x * a (part j y) else 0) =
        if i = 0 then aug x * a y else 0 := by
    by_cases h : i = 0 <;> simp [h, ← Finset.mul_sum, haY]
  calc
    a (M x y) = ∑ i ∈ insert 0 S, ∑ j ∈ insert 0 T, a (M (part i x) (part j y)) := by
      conv_lhs => rw [← hs, ← ht]
      simp only [map_sum, LinearMap.coe_sum, Finset.sum_apply]
      rw [Finset.sum_comm]
    _ = a x * aug y + aug x * a y := by
      simp only [hpair, Finset.sum_add_distrib, hsum, Finset.sum_ite_eq', Finset.mem_insert,
        true_or, ite_true, ← Finset.sum_mul, haX]
      rw [add_comm]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_011

-- Source: HSpaceObstruction/Recursion.lean
section _Consolidated_012

/-!
# Induction on pairs of standard simplices

The input boundary of an operation only uses its values on models of lower
total dimension. This gives a recursion principle for constructing operations.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]

variable {A B A' B' : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace A'] [TopologicalSpace B'] {j : Target}

/-- Model values of an operation. -/
def Op.values (F : Op K X j) : Values K X j :=
  fun m n f g ↦ F.app f g (top m) (top n)

/-- Apply a bilinear identity on generators to arbitrary pairs. -/
theorem bilinear_ext {M : Type} [AddCommGroup M] [Module K M]
    {F G : Total K A →ₗ[K] Total K B →ₗ[K] M}
    (h : ∀ m n (p : C(Delta m, A)) (q : C(Delta n, B)),
      F (gen p) (gen q) = G (gen p) (gen q)) (x : Total K A) (y : Total K B) :
    F x y = G x y := by
  induction x using total_induction with
  | zero => simp only [map_zero, LinearMap.zero_apply]
  | add x x' hx hx' => simp only [map_add, LinearMap.add_apply, hx, hx']
  | smul r x hx => simp only [map_smul, LinearMap.smul_apply, hx]
  | single m p =>
    induction y using total_induction with
    | zero => simp only [map_zero]
    | add y y' hy hy' => simp only [map_add, hy, hy']
    | smul r y hy => simp only [map_smul, hy]
    | single n q => exact h m n p q

/-- Agreement on lower models suffices for agreement on the input boundary. -/
theorem diff_congr {F G : Op K X j} {m n : ℕ}
    (h : ∀ i l, i + l < m + n → ∀ u v, F.values i l u v = G.values i l u v)
    (f : C(Delta m, X)) (g : C(Delta n, X)) :
    diff (F.app f g) (top m) (top n) = diff (G.app f g) (top m) (top n) := by
  have he {i l : ℕ} (hlt : i + l < m + n) (p : C(Delta i, Delta m))
      (q : C(Delta l, Delta n)) :
      F.app f g (gen p) (gen q) = G.app f g (gen p) (gen q) := by
    rw [F.on_gen, G.on_gen]
    exact congrArg (push _) (h i l hlt _ _)
  rw [diff_apply, diff_apply]
  congr 1
  · cases m with
    | zero => simp only [top, bd_gen_zero, map_zero, LinearMap.zero_apply]
    | succ m =>
      simp only [top, bd_gen_succ, concreteBoundary_single, map_sum, map_smul,
        LinearMap.sum_apply, LinearMap.smul_apply, inc_single, one_smul]
      exact Finset.sum_congr rfl fun i _ ↦
        congrArg (((-1 : K) ^ i.val) • ·) (he (i := m) (l := n) (by omega) _ _)
  · cases n with
    | zero => simp [top]
    | succ n =>
      simp only [top, bd_gen_succ, concreteBoundary_single, map_sum, map_smul,
        LinearMap.smul_apply, inc_single, one_smul, parity_gen]
      simp only [he (i := m) (l := n) (by omega)]

/-- An operation whose vanishing on a pair of models follows from vanishing on
its input boundary vanishes everywhere. -/
theorem Op.vanish (F : Op K X j)
    (h : ∀ m n f g, diff (F.app f g) (top m) (top n) = 0 → F.values m n f g = 0)
    (f : C(A, X)) (g : C(B, X)) (x : Total K A) (y : Total K B) : F.app f g x y = 0 := by
  let Z : Op K X j := ⟨fun _ _ ↦ 0, by intros; simp only [LinearMap.zero_apply, map_zero]⟩
  have hz (d : ℕ) : ∀ m n, m + n = d → ∀ u v, F.values m n u v = 0 := by
    induction d using Nat.strong_induction_on with
    | ind d ih =>
      rintro m n rfl u v
      apply h
      rw [diff_congr (F := F) (G := Z) (fun i l hl ↦ ih (i + l) hl i l rfl)]
      simp only [diff_apply, LinearMap.zero_apply, add_zero, Z]
  refine bilinear_ext (G := 0) ?_ x y
  intro m n p q
  rw [F.on_gen]
  change push _ (F.values m n _ _) = 0
  rw [hz _ m n rfl, map_zero]

/-- Solve a recursion whose right hand side uses an operation only on the
input boundary of the given model. -/
theorem exists_recursive_op
    (step : ∀ m n : ℕ, C(Delta m, X) → C(Delta n, X) →
      Total K (j.obj (Delta m) (Delta n)) → Total K (j.obj (Delta m) (Delta n))) :
    ∃ F : Op K X j, ∀ m n f g, F.values m n f g =
      step m n f g (diff (F.app f g) (top m) (top n)) := by
  let next (v : Values K X j) : Values K X j := fun m n f g ↦
    step m n f g (diff ((extendOp v).app f g) (top m) (top n))
  let seq : ℕ → Values K X j := Nat.rec (fun _ _ _ _ ↦ 0) (fun _ v ↦ next v)
  have stable (d : ℕ) : ∀ e, d ≤ e → ∀ m n, m + n < d →
      ∀ u v, seq d m n u v = seq e m n u v := by
    induction d with
    | zero => intros; omega
    | succ d ih =>
      rintro (_ | e) h m n hmn f g
      · omega
      change next (seq d) m n f g = next (seq e) m n f g
      apply congrArg (step m n f g)
      refine diff_congr (F := extendOp (seq d)) (G := extendOp (seq e)) ?_ f g
      intro i l hl u v
      simp only [Op.values, extendOp_top]
      exact ih e (by omega) i l (by omega) u v
  let v : Values K X j := fun m n ↦ seq (m + n + 1) m n
  refine ⟨extendOp v, fun m n f g ↦ ?_⟩
  rw [Op.values, extendOp_top]
  change next (seq (m + n)) m n f g = _
  apply congrArg (step m n f g)
  refine diff_congr (F := extendOp (seq (m+n))) (G := extendOp v) ?_ f g
  intro i l hl u w
  simp only [Op.values, extendOp_top]
  exact (stable (i + l + 1) (m + n) (by omega) i l (by omega) u w).symm

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_012

-- Source: HSpaceObstruction/LeftScalar.lean
section _Consolidated_013

/-!
# Left multiplication by cycles of augmentation one

For homogeneous inputs, the component of a left multiplier in degree zero determines
its action on homology in the input degree.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X : Type} [Field K] [TopologicalSpace X]

/-- A cycle of augmentation one acts on each homogeneous homology class as the left unit
in the degree of that class. -/
theorem left_scalar [PathConnectedSpace X] (M : Total K X →ₗ[K] Total K X →ₗ[K] Total K X)
    (hd : ∀ x y, bd (M x y) = diff M x y)
    (hg : ∀ m n x y, part m x = x → part n y = y → part (m + n) (M x y) = M x y)
    (e : Total K X) (he : aug e = 1) (he0 : part 0 e = e) (n : ℕ)
    (hl : ∀ x, bd x = 0 → hc n (M e x) = hc n x)
    (w x : Total K X) (hw : bd w = 0) (ha : aug w = 1) (hx : bd x = 0)
    (hx' : part n x = x) : hc n (M w x) = hc n x := by
  classical
  have hpartCycle (i : ℕ) : bd (part i w) = 0 := by
    cases i with
    | zero => simp only [part, Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, bd_inc_zero]
    | succ i => rw [← part_bd, hw, map_zero]
  have heCycle : bd e = 0 := by
    rw [← he0]
    simp only [part, Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, bd_inc_zero]
  let c := part 0 w - e
  have hc0 : part 0 c = c := by
    change part 0 (part 0 w - e) = _
    rw [map_sub, he0]
    simp only [part, Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, proj_inc, c]
  have hcCycle : bd c = 0 := by simp only [map_sub, hpartCycle, heCycle, sub_self, c]
  have hcAug : aug c = 0 := by simp only [map_sub, aug_part_zero, ha, he, sub_self, c]
  have hcClass := (aug_hc_zero c).mp hcAug
  obtain ⟨b, hb⟩ := rep_hc 0 c hcCycle hc0
  have hcBoundary : c = bd b := by simpa only [hcClass, map_zero, sub_zero] using hb
  have hleft : hc n (M (part 0 w) x) = hc n x := by
    have hM : bd (M b x) = M (bd b) x := by
      simpa only [diff_apply, hx, map_zero, add_zero] using hd b x
    have hzero : hc n (M c x) = 0 := by rw [hcBoundary, ← hM, hc_bd]
    change hc n (M (part 0 w - e) x) = 0 at hzero
    simpa only [map_sub, LinearMap.sub_apply, hl x hx, sub_eq_zero] using hzero
  have hpositive (i : ℕ) (hi : i ≠ 0) : hc n (M (part i w) x) = 0 := by
    have hdeg := hg i n (part i w) x (by simp [part]) hx'
    have hne : i + n ≠ n := by omega
    calc
      hc n (M (part i w) x) = hc n (part n (M (part i w) x)) := (hc_inc_proj _ _).symm
      _ = 0 := by
        rw [← hdeg]
        simp only [part, LinearMap.coe_comp, Function.comp_apply, proj_inc_of_ne hne, map_zero]
  obtain ⟨S, hS⟩ := sum_parts w
  have hs : ∑ i ∈ insert 0 S, part i w = w := hS _ (Finset.subset_insert _ _)
  calc
    hc n (M w x) = ∑ i ∈ insert 0 S, hc n (M (part i w) x) := by
      conv_lhs => rw [← hs]
      simp only [map_sum, LinearMap.sum_apply]
    _ = hc n (M (part 0 w) x) := by
      exact Finset.sum_eq_single_of_mem 0 (Finset.mem_insert_self _ _) fun i _ hi ↦ hpositive i hi
    _ = hc n x := hleft

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_013

-- Source: HSpaceObstruction/Graded.lean
section _Consolidated_014

/-!
# Degree-preserving operations on pairs of singular chains

Projecting each operation on a pair of standard simplices to the sum of their degrees preserves
the boundary and augmentation equations. Extending those values by naturality and bilinearity
gives a degree-preserving operation.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

/-- A natural degree-preserving cross product of chains with the usual boundary and augmentation. -/
structure Cross (K X : Type) [Field K] [TopologicalSpace X] extends Op K X .both where
  /-- The differential satisfies the graded product rule. -/
  boundary : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    (f : C(A, X)) (g : C(B, X)) (x : Total K A) (y : Total K B),
    bd (app f g x y) = diff (app f g) x y
  /-- The augmentation of a product is the product of the augmentations. -/
  augmentation : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    (f : C(A, X)) (g : C(B, X)) (x : Total K A) (y : Total K B),
    aug (app f g x y) = aug x * aug y
  /-- The product of homogeneous chains lies in the sum of their degrees. -/
  degree : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    (f : C(A, X)) (g : C(B, X)) (m n : ℕ) (x : Total K A) (y : Total K B),
    part m x = x → part n y = y → part (m + n) (app f g x y) = app f g x y

variable {K X A B : Type} [Field K] [TopologicalSpace X] [TopologicalSpace A]
  [TopologicalSpace B]

private def graded (F : Op K X .both) : Op K X .both :=
  extendOp fun m n f g ↦ part (m + n) (F.app f g (top m) (top n))

private theorem graded_gen (F : Op K X .both) (f : C(A, X)) (g : C(B, X))
    {m n : ℕ} (p : C(Delta m, A)) (q : C(Delta n, B)) :
    (graded F).app f g (gen p) (gen q) = part (m + n) (F.app f g (gen p) (gen q)) := by
  rw [(graded F).on_gen, F.on_gen, part_push]
  exact congrArg (push (Target.both.map p q))
    (extendOp_top (j := .both) (fun i j u v ↦ part (i + j) (F.app u v (top i) (top j)))
      m n (f.comp p) (g.comp q))

private theorem graded_part (F : Op K X .both) (f : C(A, X)) (g : C(B, X))
    (m n : ℕ) (x : Total K A) (y : Total K B) :
    (graded F).app f g (part m x) (part n y) =
      part (m + n) (F.app f g (part m x) (part n y)) := by
  let L := (((graded F).app f g).comp (part m)).compl₂ (part n)
  let R := (((F.app f g).comp (part m)).compl₂ (part n)).compr₂ (part (m + n))
  change L x y = R x y
  apply bilinear_ext _ x y
  intro i j p q
  change (graded F).app f g (part m (gen p)) (part n (gen q)) =
    part (m + n) (F.app f g (part m (gen p)) (part n (gen q)))
  by_cases hi : i = m
  · subst i
    by_cases hj : j = n
    · subst j
      simpa only [part_gen] using graded_gen F f g p q
    · simp only [part_gen, part_gen_of_ne hj, map_zero]
  · simp only [part_gen_of_ne hi, map_zero, LinearMap.zero_apply]

private theorem graded_of_degree (F : Op K X .both) (f : C(A, X)) (g : C(B, X))
    (m n : ℕ) (x : Total K A) (y : Total K B) (hx : part m x = x) (hy : part n y = y) :
    (graded F).app f g x y = part (m + n) (F.app f g x y) := by
  simpa only [hx, hy] using graded_part F f g m n x y

private theorem graded_bd_gen (F : Op K X .both) (f : C(A, X)) (g : C(B, X))
    (hd : ∀ (x : Total K A) (y : Total K B), bd (F.app f g x y) = diff (F.app f g) x y)
    {m n : ℕ} (p : C(Delta m, A)) (q : C(Delta n, B)) :
    bd ((graded F).app f g (gen p) (gen q)) =
      diff ((graded F).app f g) (gen p) (gen q) := by
  by_cases h0 : m + n = 0
  · have hm : m = 0 := by omega
    have hn : n = 0 := by omega
    subst m
    subst n
    rw [graded_gen]
    simp only [part, Nat.add_zero, Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply,
        bd_inc_zero, diff_apply, bd_gen_zero, map_zero, LinearMap.zero_apply, parity_gen, pow_zero,
        one_smul, add_zero]
  obtain ⟨k, hk⟩ : ∃ k, m + n = k + 1 := ⟨m + n - 1, by omega⟩
  rw [graded_gen, hk, ← part_bd, hd, diff_apply, diff_apply, map_add]
  congr 1
  · cases m with
    | zero => simp only [bd_gen_zero, map_zero, LinearMap.zero_apply]
    | succ m =>
      have hm : part m (bd (gen p : Total K A)) = bd (gen p) := by
        rw [part_bd, part_gen]
      have hmn : m + n = k := by omega
      rw [graded_of_degree F f g m n _ _ hm (part_gen n q), hmn]
  · cases n with
    | zero => simp
    | succ n =>
      have hm : part m (parity (gen p : Total K A)) = parity (gen p) := by
        simp only [parity_gen, map_smul, part_gen]
      have hn : part n (bd (gen q : Total K B)) = bd (gen q) := by
        rw [part_bd, part_gen]
      have hmn : m + n = k := by omega
      rw [graded_of_degree F f g m n _ _ hm hn, hmn]

/-- The boundary and augmentation equations of a natural bilinear chain operation
can be realized by a degree-preserving operation. -/
theorem graded_cross (F : Op K X .both)
    (hd : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
      (f : C(A, X)) (g : C(B, X)) (x : Total K A) (y : Total K B),
      bd (F.app f g x y) = diff (F.app f g) x y)
    (ha : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
      (f : C(A, X)) (g : C(B, X)) (x : Total K A) (y : Total K B),
      aug (F.app f g x y) = aug x * aug y) : Nonempty (Cross K X) := by
  refine ⟨{ toOp := graded F, boundary := ?_, augmentation := ?_, degree := ?_ }⟩
  · intro A B _ _ f g x y
    exact bilinear_ext (F := ((graded F).app f g).compr₂ bd)
      (G := diff ((graded F).app f g))
      (fun _ _ p q ↦ graded_bd_gen F f g (hd f g) p q) x y
  · intro A B _ _ f g x y
    let L := ((graded F).app f g).compr₂ aug
    let R := ((LinearMap.mul K K).comp (aug : Total K A →ₗ[K] K)).compl₂ (aug : Total K B →ₗ[K] K)
    change L x y = R x y
    apply bilinear_ext _ x y
    intro m n p q
    change aug ((graded F).app f g (gen p) (gen q)) =
      aug (gen p : Total K A) * aug (gen q : Total K B)
    rw [graded_gen]
    cases m with
    | zero =>
      cases n with
      | zero => exact (aug_part_zero _).trans (ha f g (gen p) (gen q))
      | succ n => simp only [zero_add, aug_part_succ, aug_gen, ↓reduceIte, Nat.add_eq_zero_iff,
          one_ne_zero, and_false, mul_zero]
    | succ m =>
      rw [Nat.succ_add]
      simp only [Nat.succ_eq_add_one, aug_part_succ, aug_gen, Nat.add_eq_zero_iff, one_ne_zero,
          and_false, ↓reduceIte, mul_ite, mul_one, mul_zero, ite_self]
  · intro A B _ _ f g m n x y hx hy
    rw [graded_of_degree F f g m n x y hx hy]
    simp only [part, LinearMap.coe_comp, Function.comp_apply, proj_inc]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_014

-- Source: HSpaceObstruction/Lifting.lean
section _Consolidated_015

/-!
# Acyclic models with prescribed augmentation

The lifting equation is ∂H = R + c H∂. We solve it on pairs of standard
simplices with a prescribed scalar part. The same equation constructs chain
operations and the homotopies comparing them.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]

variable {A B A' B' : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace A'] [TopologicalSpace B'] {j : Target}

/-- Evaluate a bilinear form after mapping both inputs into the base space. -/
def pull (u : Total K X →ₗ[K] Total K X →ₗ[K] K) (f : C(A, X)) (g : C(B, X)) :
    Total K A →ₗ[K] Total K B →ₗ[K] K := (u.comp (push f)).compl₂ (push g)

private theorem model_contractible (j : Target) (m n : ℕ) :
    ContractibleSpace (j.obj (Delta m) (Delta n)) := by
  cases j
  · exact stdSimplex_contractibleSpace m
  · exact stdSimplex_contractibleSpace n
  · exact inferInstanceAs (ContractibleSpace (Delta m × Delta n))

private theorem exists_filler (j : Target) (m n : ℕ) (a : K)
    (x : Total K (j.obj (Delta m) (Delta n))) :
    ∃ y, aug y = a ∧ (bd x = 0 → aug x = 0 → bd y = x) := by
  let := model_contractible j m n
  let b : j.obj (Delta m) (Delta n) := Classical.arbitrary _
  let p : Total K (j.obj (Delta m) (Delta n)) := a • gen (ContinuousMap.const (Delta 0) b)
  have hp : aug p = a := by simp only [map_smul, aug_gen, ↓reduceIte, smul_eq_mul, mul_one, p]
  by_cases h : bd x = 0 ∧ aug x = 0
  · obtain ⟨z, hz, ha⟩ := fill x h.1 h.2
    exact ⟨z + p, by simp [hp, ha], fun _ _ ↦ by simp [p, hz]⟩
  exact ⟨p, hp, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩

/-- The boundary equation for an operation with inhomogeneous term `R`. -/
def Equation (H R : Op K X j) (c : K) : Prop :=
  ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, X)) (g : C(B, X))
    (x : Total K A) (y : Total K B),
    bd (H.app f g x y) = R.app f g x y + c • diff (H.app f g) x y

/-- Residual of the lifting equation. -/
def defect (H R : Op K X j) (c : K) : Op K X j where
  app f g := (H.app f g).compr₂ bd - (R.app f g + c • diff (H.app f g))
  nat f g p q x y := by
    simp only [LinearMap.sub_apply, LinearMap.add_apply, LinearMap.smul_apply,
      LinearMap.compr₂_apply, H.nat, R.nat, H.diff_nat, bd_push, map_sub, map_add, map_smul]

theorem defect_apply (H R : Op K X j) (c : K) (f : C(A, X)) (g : C(B, X))
    (x : Total K A) (y : Total K B) :
    (defect H R c).app f g x y =
      bd (H.app f g x y) - (R.app f g x y + c • diff (H.app f g) x y) := rfl

private theorem diff_defect (H R : Op K X j) (c : K) (f : C(A, X)) (g : C(B, X))
    (x : Total K A) (y : Total K B) :
    diff ((defect H R c).app f g) x y =
      bd (diff (H.app f g) x y) - diff (R.app f g) x y := by
  have h := diff_diff (H.app f g) x y
  rw [diff_apply] at h
  rw [diff_apply, defect_apply, defect_apply, sub_add_sub_comm, ← map_add, add_add_add_comm,
    ← smul_add, h, smul_zero, add_zero]
  rfl

/-- Acyclic-model lifting for natural bilinear operations. -/
theorem lift_op (R : Op K X j) (c : K) (u : Total K X →ₗ[K] Total K X →ₗ[K] K)
    (hd : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, X))
      (g : C(B, X)) (x : Total K A) (y : Total K B),
      bd (R.app f g x y) = -c • diff (R.app f g) x y)
    (ha : ∀ x y, aug (R.app (ContinuousMap.id X) (ContinuousMap.id X) x y) +
      c * diff u x y = 0) :
    ∃ H : Op K X j, Equation H R c ∧
      ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, X)) (g : C(B, X))
        (x : Total K A) (y : Total K B), aug (H.app f g x y) = u (push f x) (push g y) := by
  choose φ hφ using (fun m n (a : K) ↦ exists_filler j m n a)
  obtain ⟨H, eq⟩ := exists_recursive_op (K := K) (j := j) (X := X) fun m n f g w ↦
    φ m n (u (gen f) (gen g)) (R.values m n f g + c • w)
  have he {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, X))
      (g : C(B, X)) (x : Total K A) (y : Total K B) :
      aug (H.app f g x y) = u (push f x) (push g y) := by
    refine bilinear_ext (F := (H.app f g).compr₂ aug) (G := pull u f g) ?_ x y
    intro m n p q
    change aug (H.app f g (gen p) (gen q)) = u (push f (gen p)) (push g (gen q))
    rw [H.on_gen, aug_push, push_gen, push_gen]
    change aug (H.values m n _ _) = _
    rw [eq]
    exact (hφ ..).1
  refine ⟨H, ?_, he⟩
  have hv (m n : ℕ) (f : C(Delta m, X)) (g : C(Delta n, X))
      (h : diff ((defect H R c).app f g) (top m) (top n) = 0) :
      (defect H R c).values m n f g = 0 := by
    rw [diff_defect, sub_eq_zero] at h
    change (defect H R c).app f g _ _ = 0
    rw [defect_apply, sub_eq_zero]
    change bd (H.values m n f g) = _
    rw [eq]
    apply (hφ ..).2
    · rw [Op.values, map_add, hd, map_smul, h, neg_smul, neg_add_cancel]
    · have hn := ha (push f (top m)) (push g (top n))
      rw [R.nat, ContinuousMap.id_comp, ContinuousMap.id_comp, aug_push] at hn
      simpa only [Op.values, map_add, map_smul, smul_eq_mul, diff_apply, he, bd_push,
        parity_push] using hn
  intro A B _ _ f g x y
  exact sub_eq_zero.mp ((defect H R c).vanish hv f g x y)

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_015

-- Source: HSpaceObstruction/Comparison.lean
section _Consolidated_016

/-!
# Construction and uniqueness on cycles

Lifting a scalar cocycle produces a natural operation with the prescribed boundary
sign. For uniqueness on cycles it suffices that the augmentation of the difference
vanish on pairs of cycles in the base space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]

variable {A B A' B' : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace A'] [TopologicalSpace B'] {j : Target}

/-- A bilinear operation with the indicated boundary sign. -/
def ChainRule (T : Op K X j) (s : K) : Prop :=
  ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, X))
    (g : C(B, X)) (x : Total K A) (y : Total K B),
    bd (T.app f g x y) = s • diff (T.app f g) x y

/-- Construct a natural operation from an augmented cocycle on the base. -/
theorem chain_op (j : Target) (s : K) (u : Total K X →ₗ[K] Total K X →ₗ[K] K)
    (hu : ∀ x y, diff u x y = 0) :
    ∃ T : Op K X j, ChainRule T s ∧
      ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, X))
        (g : C(B, X)) (x : Total K A) (y : Total K B),
        aug (T.app f g x y) = u (push f x) (push g y) := by
  let Z : Op K X j := ⟨fun _ _ ↦ 0, by intros; simp only [LinearMap.zero_apply, map_zero]⟩
  obtain ⟨H, hd, ha⟩ := lift_op Z s u (by intros; simp [Z, diff_apply]) (by intros; simp [Z, hu])
  refine ⟨H, ?_, ha⟩
  intro A B _ _ f g x y
  simpa [Z] using hd f g x y

/-- A natural operation with trivial scalar pairing on cycles takes pairs of
cycles to boundaries. -/
theorem null_op (T : Op K X j) (s : K) (hs : s * s = 1) (hd : ChainRule T s)
    (hz : ∀ x y, bd x = 0 → bd y = 0 →
      aug (T.app (ContinuousMap.id X) (ContinuousMap.id X) x y) = 0)
    (x y : Total K X) (hx : bd x = 0) (hy : bd y = 0) :
    ∃ z, T.app (ContinuousMap.id X) (ContinuousMap.id X) x y = bd z := by
  let i := ContinuousMap.id X
  let F := (T.app i i).compr₂ aug
  have hf (a b : Total K X) : F (bd a) b + F (parity a) (bd b) = 0 := by
    change aug (T.app i i (bd a) b) + aug (T.app i i (parity a) (bd b)) = 0
    rw [← map_add, ← diff_apply]
    have h := aug_bd (T.app i i a b)
    rw [hd, map_smul, smul_eq_mul] at h
    exact (mul_eq_zero.mp h).resolve_left (fun h0 ↦ by simp only [h0, mul_zero, zero_ne_one] at hs)
  obtain ⟨G, hG⟩ := scalar_homotopy F hf hz
  have haug (a b : Total K X) :
      aug (T.app i i a b) + -s * diff (s • G) a b = 0 := by
    change F a b + _ = 0
    rw [hG, diff_apply, LinearMap.smul_apply, LinearMap.smul_apply, LinearMap.smul_apply,
      LinearMap.smul_apply, ← smul_add, smul_eq_mul, ← mul_assoc, neg_mul, hs, neg_one_mul,
      add_neg_cancel]
  obtain ⟨H, hH, -⟩ := lift_op T (-s) (s • G) (by
    intro A B _ _ f g a b
    rw [neg_neg, hd]) haug
  refine ⟨H.app i i x y, ?_⟩
  rw [hH, diff_apply, hx, hy]
  simp only [map_zero, LinearMap.zero_apply, add_zero, smul_zero, i]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_016

-- Source: HSpaceObstruction/Cap.lean
section _Consolidated_017

/-!
# Cap operations from scalar cocycles

Given a cocycle on the base, we lift its pullbacks to natural chain operators.
Projection onto the required parity is sufficient for the signs in the product
formula. In characteristic two the parity involution itself is the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]

variable {A B A' B' : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace A'] [TopologicalSpace B'] {j : Target}

/-- A natural cap operator with boundary sign `s` and scalar part `a`. -/
structure Cap (a : Total K X →ₗ[K] K) (s : K) where
  /-- The operator on chains of a space over the base. -/
  app : ∀ {A : Type} [TopologicalSpace A], C(A, X) → Total K A →ₗ[K] Total K A
  /-- Naturality of the operator. -/
  nat : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    (f : C(A, X)) (p : C(B, A)) (x : Total K B),
    app f (push p x) = push p (app (f.comp p) x)
  /-- Differential sign. -/
  boundary : ∀ {A : Type} [TopologicalSpace A] (f : C(A, X)) (x : Total K A),
    bd (app f x) = s • app f (bd x)
  /-- Parity sign. -/
  sign : ∀ {A : Type} [TopologicalSpace A] (f : C(A, X)) (x : Total K A),
    parity (app f x) = s • app f (parity x)
  /-- The prescribed scalar cocycle. -/
  augmentation : ∀ {A : Type} [TopologicalSpace A] (f : C(A, X)) (x : Total K A),
    aug (app f x) = a (push f x)

private theorem parity_of_two (h : (2 : K) = 0) (x : Total K A) : parity x = x := by
  have he : (-1 : K) = 1 := neg_eq_iff_add_eq_zero.mpr (by rw [one_add_one_eq_two, h])
  induction x using total_induction with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | smul r a ha => simp only [map_smul, ha]
  | single n f => simp only [parity_gen, he, one_pow, one_smul]

/-- Lift a homogeneous cocycle to a cap operation of the same parity. -/
theorem exists_cap (a : Total K X →ₗ[K] K) (ha : ∀ x, a (bd x) = 0)
    (k : ℕ) (hp : ∀ x, a (parity x) = (-1 : K) ^ k * a x) (e : X) :
    Nonempty (Cap a ((-1 : K) ^ k)) := by
  let s : K := (-1 : K) ^ k
  have hs : s * s = 1 := by simp only [← mul_pow, mul_neg, mul_one, neg_neg, one_pow, s]
  let u : Total K X →ₗ[K] Total K X →ₗ[K] K := a.smulRight aug
  have hu (x y : Total K X) : diff u x y = 0 := by
    simp only [diff_apply, LinearMap.coe_smulRight, ha, zero_smul, LinearMap.zero_apply,
        LinearMap.smul_apply, aug_bd, smul_eq_mul, mul_zero, add_zero, u]
  obtain ⟨T, hd, ht⟩ := chain_op .left s u hu
  let z : Total K X := gen (ContinuousMap.const (Delta 0) e)
  let i := ContinuousMap.id X
  let D {A : Type} [TopologicalSpace A] (f : C(A, X)) : Total K A →ₗ[K] Total K A :=
    (T.app f i).flip z
  have dn {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, X))
      (p : C(B, A)) (x : Total K B) : D f (push p x) = push p (D (f.comp p) x) := by
    have h := T.nat f i p (ContinuousMap.id X) x z
    rw [push_id, ContinuousMap.comp_id] at h
    exact h
  have dd {A : Type} [TopologicalSpace A] (f : C(A, X)) (x : Total K A) :
      bd (D f x) = s • D f (bd x) := by
    change bd (T.app f i x z) = s • T.app f i (bd x) z
    rw [hd, diff_apply, show bd z = 0 by simp [z], map_zero, add_zero]
  have da {A : Type} [TopologicalSpace A] (f : C(A, X)) (x : Total K A) :
      aug (D f x) = a (push f x) := by
    change aug (T.app f i x z) = _
    rw [ht]
    simp only [LinearMap.coe_smulRight, push_gen, ContinuousMap.comp_const, LinearMap.smul_apply,
        aug_gen, ↓reduceIte, smul_eq_mul, mul_one, u, z]
  by_cases h : (2 : K) = 0
  · refine ⟨D, dn, dd, ?_, da⟩
    intro A _ f x
    have he : (-1 : K) = 1 := neg_eq_iff_add_eq_zero.mpr (by rw [one_add_one_eq_two, h])
    simp only [parity_of_two h, he, one_pow, one_smul]
  let E {A : Type} [TopologicalSpace A] (f : C(A, X)) : Total K A →ₗ[K] Total K A :=
    (2 : K)⁻¹ • (D f + s • parity.comp ((D f).comp parity))
  have he {A : Type} [TopologicalSpace A] (f : C(A, X)) (x : Total K A) :
      E f x = (2 : K)⁻¹ • (D f x + s • parity (D f (parity x))) := rfl
  refine ⟨E, ?_, ?_, ?_, ?_⟩
  · intro A B _ _ f p x
    simp only [he, dn, parity_push, map_smul, map_add]
  · intro A _ f x
    simp only [he, map_smul, map_add, dd, parity_bd, map_neg]
    rw [show (-1 : K) ^ k = s from rfl, smul_comm s (2 : K)⁻¹, smul_add s]
    congr 2
    rw [← neg_neg (bd (parity _)), ← parity_bd, dd, map_smul]
    simp only [smul_neg]
  · intro A _ f x
    rw [he, he, map_smul, map_add, map_smul, parity_parity, parity_parity,
      show (-1 : K) ^ k = s from rfl, smul_comm s (2 : K)⁻¹, smul_add s,
      smul_smul s s, hs, one_smul, add_comm]
  · intro A _ f x
    rw [he, map_smul, map_add, map_smul, aug_parity, da, da, ← parity_push, hp,
      show (-1 : K) ^ k = s from rfl, smul_eq_mul, smul_eq_mul, ← mul_assoc s,
      hs, one_mul, ← two_mul, inv_mul_cancel_left₀ h]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_017

-- Source: HSpaceObstruction/Unit.lean
section _Consolidated_018

/-!
# The homotopy unit on singular chains

After projecting to one factor, the cross product induces multiplication by the augmentation
of the other factor on homology. Combining this with the unit homotopies gives a two-sided
unit for the induced product.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X A B : Type} [Field K] [TopologicalSpace X] [TopologicalSpace A] [TopologicalSpace B]

/-- Multiply chains by taking their cross product and pushing forward along the multiplication. -/
def mulChain (F : Cross K X) (μ : C(X × X, X)) : Total K X →ₗ[K] Total K X →ₗ[K] Total K X :=
  (F.app (ContinuousMap.id X) (ContinuousMap.id X)).compr₂ (push μ)

/-- The zero-chain of a point. -/
def pt (e : X) : Total K X := gen (ContinuousMap.const (Delta 0) e)

@[simp] theorem bd_pt (e : X) : bd (pt e : Total K X) = 0 := bd_gen_zero _

@[simp] theorem aug_pt (e : X) : aug (pt e : Total K X) = 1 := by simp [pt]

private def projectedRight (F : Cross K X) : Op K X .right where
  app f g := (F.app f g).compr₂ (push ContinuousMap.snd) - aug.smulRight LinearMap.id
  nat f g p q x y := by
    simp only [LinearMap.sub_apply, LinearMap.compr₂_apply, LinearMap.smulRight_apply,
      LinearMap.smul_apply, LinearMap.id_apply, F.nat, aug_push, map_sub, map_smul, push_push]
    rfl

private def projectedLeft (F : Cross K X) : Op K X .left where
  app f g := (F.app f g).compr₂ (push ContinuousMap.fst) - (aug.smulRight LinearMap.id).flip
  nat f g p q x y := by
    simp only [LinearMap.sub_apply, LinearMap.compr₂_apply, LinearMap.flip_apply,
      LinearMap.smulRight_apply, LinearMap.smul_apply, LinearMap.id_apply, F.nat, aug_push,
      map_sub, map_smul, push_push]
    rfl

private theorem projectedRight_apply (F : Cross K X) (f : C(A, X)) (g : C(B, X))
    (x : Total K A) (y : Total K B) :
    (projectedRight F).app f g x y = push ContinuousMap.snd (F.app f g x y) - aug x • y := rfl

private theorem projectedLeft_apply (F : Cross K X) (f : C(A, X)) (g : C(B, X))
    (x : Total K A) (y : Total K B) :
    (projectedLeft F).app f g x y = push ContinuousMap.fst (F.app f g x y) - aug y • x := rfl

private theorem hc_projectedRight (F : Cross K X) (n : ℕ) (x y : Total K X)
    (hx : bd x = 0) (hy : bd y = 0) :
    hc n (push ContinuousMap.snd (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y)) =
      aug x • hc n y := by
  have hd : ChainRule (projectedRight F) 1 := by
    intro A B _ _ f g a b
    simp only [one_smul, diff_apply, projectedRight_apply, map_sub, bd_push, F.boundary, map_add,
      map_smul, aug_bd, aug_parity, zero_smul, sub_zero]
    abel
  have ha (a b : Total K X) :
      aug ((projectedRight F).app (ContinuousMap.id X) (ContinuousMap.id X) a b) = 0 := by
    simp only [projectedRight_apply, map_sub, aug_push, F.augmentation, map_smul, smul_eq_mul,
        sub_self]
  obtain ⟨z, hz⟩ := null_op (projectedRight F) 1 (one_mul 1) hd (fun a b _ _ ↦ ha a b) x y hx hy
  have h := congrArg (hc n) hz
  simpa only [projectedRight_apply, map_sub, map_smul, hc_bd, sub_eq_zero] using h

private theorem hc_projectedLeft (F : Cross K X) (n : ℕ) (x y : Total K X)
    (hx : bd x = 0) (hy : bd y = 0) :
    hc n (push ContinuousMap.fst (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y)) =
      aug y • hc n x := by
  have hd : ChainRule (projectedLeft F) 1 := by
    intro A B _ _ f g a b
    simp only [one_smul, diff_apply, projectedLeft_apply, map_sub, bd_push, F.boundary, map_add,
      map_smul, aug_bd, zero_smul, sub_zero]
    abel
  have ha (a b : Total K X) :
      aug ((projectedLeft F).app (ContinuousMap.id X) (ContinuousMap.id X) a b) = 0 := by
    simp only [projectedLeft_apply, map_sub, aug_push, F.augmentation, map_smul, smul_eq_mul]
    exact sub_eq_zero.mpr (mul_comm _ _)
  obtain ⟨z, hz⟩ := null_op (projectedLeft F) 1 (one_mul 1) hd (fun a b _ _ ↦ ha a b) x y hx hy
  have h := congrArg (hc n) hz
  simpa only [projectedLeft_apply, map_sub, map_smul, hc_bd, sub_eq_zero] using h

/-- Multiplication by the homotopy unit on the left induces the identity on homology. -/
theorem left_unit (F : Cross K X) [HSpace X] (k : ℕ) (x : Total K X) (hx : bd x = 0) :
    hc k (mulChain F HSpace.hmul (pt HSpace.e) x) = hc k x := by
  let i := ContinuousMap.id X
  let c := ContinuousMap.const X (HSpace.e : X)
  let f : C(X, X) := HSpace.hmul.comp (c.prodMk i)
  let w : Total K (X × X) := F.app i i (pt HSpace.e) x
  have hw : bd w = 0 := by
    simp only [F.boundary, diff_apply, bd_pt, map_zero, LinearMap.zero_apply, hx, add_zero, w]
  have hnat : w = push (Target.both.map c i) (F.app c i (pt HSpace.e) x) := by
    simpa [w, i, c, pt] using F.nat i i c i (pt HSpace.e) x
  have hpush : push HSpace.hmul w = push f (push ContinuousMap.snd w) := by
    simp only [hnat, push_push]
    rfl
  change hc k (push HSpace.hmul w) = hc k x
  rw [hpush, hc_push _ _ _ (by rw [bd_push, hw, map_zero])]
  rw [show hc k (push ContinuousMap.snd w) = hc k x by
    simpa [w, i] using hc_projectedRight F k (pt HSpace.e) x (bd_pt _) hx]
  rw [singularHomologyMap_congr_homotopic K ⟨HSpace.eHmul.toHomotopy⟩,
    singularHomologyMap_id]
  rfl

/-- Multiplication by the homotopy unit on the right induces the identity on homology. -/
theorem right_unit (F : Cross K X) [HSpace X] (k : ℕ) (x : Total K X) (hx : bd x = 0) :
    hc k (mulChain F HSpace.hmul x (pt HSpace.e)) = hc k x := by
  let i := ContinuousMap.id X
  let c := ContinuousMap.const X (HSpace.e : X)
  let f : C(X, X) := HSpace.hmul.comp (i.prodMk c)
  let w : Total K (X × X) := F.app i i x (pt HSpace.e)
  have hw : bd w = 0 := by
    simp only [F.boundary, diff_apply, hx, map_zero, LinearMap.zero_apply, bd_pt, add_zero, w]
  have hnat : w = push (Target.both.map i c) (F.app i c x (pt HSpace.e)) := by
    simpa [w, i, c, pt] using F.nat i i i c x (pt HSpace.e)
  have hpush : push HSpace.hmul w = push f (push ContinuousMap.fst w) := by
    simp only [hnat, push_push]
    rfl
  change hc k (push HSpace.hmul w) = hc k x
  rw [hpush, hc_push _ _ _ (by rw [bd_push, hw, map_zero])]
  rw [show hc k (push ContinuousMap.fst w) = hc k x by
    simpa [w, i] using hc_projectedLeft F k x (pt HSpace.e) hx (bd_pt _)]
  rw [singularHomologyMap_congr_homotopic K ⟨HSpace.hmulE.toHomotopy⟩,
    singularHomologyMap_id]
  rfl

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_018

-- Source: HSpaceObstruction/Leibniz.lean
section _Consolidated_019

/-!
# A cap operator acts as a graded derivation

Let a cocycle pair primitively with the product of cycles. Subtracting the two
terms of the graded Leibniz rule from the cap of the product gives a natural
operation with trivial scalar pairing. Its values on cycles are boundaries.
The argument does not require associativity of the multiplication.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]

variable {A B A' B' : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace A'] [TopologicalSpace B'] {j : Target}

/-- Existence of a natural cross product over a base, preserving total degree. -/
theorem exists_cross (K X : Type) [Field K] [TopologicalSpace X] :
    Nonempty (Cross K X) := by
  let u : Total K X →ₗ[K] Total K X →ₗ[K] K := aug.smulRight aug
  obtain ⟨F, hd, ha⟩ := chain_op .both 1 u (by intros; simp [diff_apply, u])
  apply graded_cross F
  · intro A B _ _ f g x y
    rw [hd, one_smul]
  · intro A B _ _ f g x y
    rw [ha]
    simp only [LinearMap.coe_smulRight, aug_push, LinearMap.smul_apply, smul_eq_mul, u]

variable {a : Total K X →ₗ[K] K} {k : ℕ}
  (F : Cross K X) (μ : C(X × X, X)) (D : Cap a ((-1 : K) ^ k))

private def errorApp (f : C(A, X)) (g : C(B, X)) :
    Total K A →ₗ[K] Total K B →ₗ[K] Total K (A × B) :=
  (F.app f g).compr₂ (D.app (μ.comp (f.prodMap g))) -
    ((F.app f g).comp (D.app f) + ((F.app f g).comp (twist k)).compl₂ (D.app g))

private theorem errorApp_apply (f : C(A, X)) (g : C(B, X)) (x : Total K A) (y : Total K B) :
    errorApp F μ D f g x y =
      D.app (μ.comp (f.prodMap g)) (F.app f g x y) -
        (F.app f g (D.app f x) y + F.app f g (twist k x) (D.app g y)) := rfl

private def errorOp : Op K X .both where
  app := errorApp F μ D
  nat f g p q x y := by
    rw [errorApp_apply, errorApp_apply, F.nat, D.nat, D.nat, D.nat, twist_push,
      F.nat, F.nat, map_sub, map_add]
    rfl

private theorem chain_rule_error : ChainRule (errorOp F μ D) ((-1 : K) ^ k) := by
  intro A B _ _ f g x y
  change bd (errorApp F μ D f g x y) = (-1 : K) ^ k • diff (errorApp F μ D f g) x y
  have hs : (-1 : K) ^ k * (-1 : K) ^ k = 1 := by simp only [← mul_pow, mul_neg, mul_one, neg_neg,
      one_pow]
  simp only [diff_apply, errorApp_apply, map_sub, map_add, D.boundary, F.boundary,
    D.sign, parity_twist, twist_bd, map_smul, LinearMap.smul_apply,
    smul_sub, smul_add, smul_smul, hs, one_smul]
  abel

/-- The cap of a product of cycles is homologous to the signed sum of the
two products with a capped factor. -/
theorem leibniz
    (hp : ∀ x y, bd x = 0 → bd y = 0 →
      a (push μ (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y)) =
        a x * aug y + aug x * a y)
    (x y : Total K X) (hx : bd x = 0) (hy : bd y = 0) :
    let i := ContinuousMap.id X
    ∃ z, D.app i (push μ (F.app i i x y)) -
      (push μ (F.app i i (D.app i x) y) + push μ (F.app i i (twist k x) (D.app i y))) =
        bd z := by
  let i := ContinuousMap.id X
  have he : μ.comp (i.prodMap i) = μ := rfl
  have h (u v : Total K X) (hu : bd u = 0) (hv : bd v = 0) :
      aug ((errorOp F μ D).app i i u v) = 0 := by
    change aug (errorApp F μ D i i u v) = 0
    rw [errorApp_apply, he, map_sub, map_add, D.augmentation, F.augmentation, F.augmentation,
      aug_twist, D.augmentation, D.augmentation, push_id, push_id, hp u v hu hv, sub_self]
  obtain ⟨z, hz⟩ := null_op (errorOp F μ D) _ (by simp [← mul_pow])
    (chain_rule_error F μ D) h x y hx hy
  change errorApp F μ D i i x y = bd z at hz
  rw [errorApp_apply, he] at hz
  refine ⟨push μ z, ?_⟩
  rw [bd_push, ← hz, map_sub, map_add, D.nat, ContinuousMap.id_comp]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_019

-- Source: HSpaceObstruction/Euler.lean
section _Consolidated_020

/-!
# Euler characteristic of a connected H-space

Let k be the first positive degree with nonzero homology over the coefficient
field. Choose a class z of degree k and a dual functional a pairing to one.
Multiplication by z raises degree by k. The cap operation of a has a graded
commutator with multiplication by z whose diagonal acts as the identity. Its
alternating trace is zero by cyclicity, so the Euler characteristic vanishes
in the field. Only the unit homotopies are needed for the multiplication.

For a compact connected CW-complex the Euler characteristic is independent of
the field. Rational coefficients suffice unless all positive homology is torsion.
In that case a prime field detecting a nonzero integral group would have Euler
characteristic both zero and one.

The integral conclusion is the statement of Hatcher, *Algebraic Topology*,
§3.C, Exercise 9. Here we use a chain-level trace calculation.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]


open CWComplexes

private theorem mul_boundary (F : Cross K X) (μ : C(X × X, X)) (x y : Total K X) :
    bd (mulChain F μ x y) = diff (mulChain F μ) x y := by
  simp only [mulChain, LinearMap.compr₂_apply, bd_push, F.boundary, diff_apply, map_add]

private theorem mul_degree (F : Cross K X) (μ : C(X × X, X)) (m n : ℕ) (x y : Total K X)
    (hx : part m x = x) (hy : part n y = y) :
    part (m + n) (mulChain F μ x y) = mulChain F μ x y := by
  simp only [mulChain, LinearMap.compr₂_apply, part_push, F.degree _ _ m n x y hx hy]

/-- A path-connected H-space with finite total homology over a field, nonzero
in some positive degree, has Euler characteristic zero in that field. -/
theorem euler_in_field [PathConnectedSpace X] [HSpace X] (N : ℕ)
    (hvan : ∀ n ≥ N, Subsingleton (SingularHomology K X n))
    (hfin : ∀ n, Module.Finite K (SingularHomology K X n))
    (hpos : ∃ n : ℕ, 0 < n ∧ Nontrivial (SingularHomology K X n)) :
    (∑ n ∈ Finset.range N, (-1 : K) ^ n * (Module.finrank K (SingularHomology K X n) : K)) =
      0 := by
  classical
  let k := Nat.find hpos
  have hf : 0 < k ∧ Nontrivial (SingularHomology K X k) := Nat.find_spec hpos
  obtain ⟨hk, hn⟩ := hf
  have hmin (n : ℕ) (hn : 0 < n) (hlt : n < k) : Subsingleton (SingularHomology K X n) :=
    not_nontrivial_iff_subsingleton.mp fun h ↦ Nat.find_min hpos hlt ⟨hn, h⟩
  obtain ⟨F⟩ := exists_cross K X
  let μ : C(X × X, X) := HSpace.hmul
  let M := mulChain F μ
  let e : Total K X := pt HSpace.e
  have he : aug e = 1 := aug_pt _
  have he0 : part 0 e = e := part_gen 0 _
  obtain ⟨a, z, ha, hp, hz, hzk, haz, hprim⟩ :=
    primitive k hk hn hmin M (mul_boundary F μ) (mul_degree F μ)
      e he he0 (left_unit F k) (right_unit F k)
  obtain ⟨D⟩ := exists_cap a ha k hp HSpace.e
  let i := ContinuousMap.id X
  obtain ⟨hl, hlow⟩ := raise_parts k (M z) fun n x hx ↦ mul_degree F μ k n z x hzk hx
  have hpar : parity z = (-1 : K) ^ k • z := by
    have h := parity_inc k (proj k z)
    change parity (part k z) = (-1 : K) ^ k • part k z at h
    rwa [hzk] at h
  have hd (x : Total K X) : bd (M z x) = (-1 : K) ^ k • M z (bd x) := by
    simp only [M, mul_boundary, diff_apply, hz, hpar, map_zero, LinearMap.zero_apply,
      zero_add, map_smul, LinearMap.smul_apply]
  refine trace_of_chains k N hvan hfin (M z) (D.app i) hd (D.boundary i) hl hlow ?_
  intro n x hx hxn
  obtain ⟨w, hw⟩ := leibniz F μ D hprim z x hz hx
  change D.app i (M z x) - (M (D.app i z) x + M (twist k z) (D.app i x)) = bd w at hw
  have hw' := congrArg (hc n) hw
  rw [hc_bd, map_sub, map_add, twist_part k z hzk, map_smul, LinearMap.smul_apply,
    map_smul, sub_eq_zero] at hw'
  have hdz : bd (D.app i z) = 0 := by rw [D.boundary, hz, map_zero, smul_zero]
  have hau : aug (D.app i z) = 1 := by rw [D.augmentation, push_id, haz]
  rw [hw', left_scalar M (mul_boundary F μ) (mul_degree F μ) e he he0 n
    (left_unit F n) _ _ hdz hau hx hxn]

/-- The obstruction over coefficient fields forces an integrally nonacyclic compact connected
CW H-space to have zero Euler characteristic. -/
private theorem euler_of_hSpace {X : Type} [TopologicalSpace X] [CompactSpace X] [CWComplexSpace X]
    [PreconnectedSpace X] [h : AdmitsHSpaceStructure X]
    (hnacyclic : ¬AcyclicSpace X) : EulerCharacteristicZeroSpace X := by
  obtain ⟨hX⟩ := h.out
  have : Nonempty X := ⟨HSpace.e⟩
  have hpath : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  by_cases hQ : ∃ n : ℕ, 0 < n ∧ Nontrivial (SingularHomology ℚ X n)
  · obtain ⟨N, hvan, hfin, -, -, -⟩ := field_euler ℚ X
    refine ⟨N, hvan, hfin, Int.cast_injective (α := ℚ) ?_⟩
    push_cast
    exact euler_in_field N hvan hfin hQ
  · have hZ : ∃ n : ℕ, 0 < n ∧ Nontrivial (SingularHomology ℤ X n) := by
      by_contra hzero
      refine hnacyclic ⟨hpath, fun n hn ↦ not_nontrivial_iff_subsingleton.mp ?_⟩
      exact fun hnontriv ↦ hzero ⟨n, hn, hnontriv⟩
    obtain ⟨n, hn, hnontriv⟩ := hZ
    have : FinitelyGeneratedHomologySpace X := cw_compact_finitelyGeneratedHomology
    obtain ⟨K, _, hK⟩ := detect_field X n hnontriv
    obtain ⟨N, hKvan, hKfin, hQvan, -, hsum⟩ := field_euler K X
    have h0 : Module.finrank ℚ (SingularHomology ℚ X 0) = 1 := by
      rw [(pathConnectedSingularHomologyZeroEquiv (X := X) ℚ).finrank_eq, Module.finrank_self]
    have hN : 0 < N := by
      by_contra hN
      have := hQvan 0 (by omega)
      have : Module.finrank ℚ (SingularHomology ℚ X 0) = 0 :=
        Module.finrank_eq_zero_of_subsingleton _ _
      omega
    have hQsum :
        (∑ n ∈ Finset.range N,
          (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ X n) : ℤ)) = 1 := by
      rw [Finset.sum_eq_single 0]
      · simp only [Int.reduceNeg, pow_zero, h0, Nat.cast_one, mul_one]
      · intro m _ hm
        have : Subsingleton (SingularHomology ℚ X m) := not_nontrivial_iff_subsingleton.mp
          fun hnontriv ↦ hQ ⟨m, Nat.pos_of_ne_zero hm, hnontriv⟩
        simp only [Int.reduceNeg, Module.finrank_eq_zero_of_subsingleton, CharP.cast_eq_zero,
            mul_zero]
      · exact fun hmissing ↦ (hmissing (Finset.mem_range.mpr hN)).elim
    rw [hQsum] at hsum
    have heq := congrArg (Int.cast : ℤ → K) hsum
    push_cast at heq
    rw [euler_in_field N hKvan hKfin ⟨n, hn, hK⟩] at heq
    exact (zero_ne_one heq).elim

/-- If a compact connected CW-complex admits an H-space multiplication and
has nonzero reduced integral homology, its Euler characteristic vanishes. -/
theorem euler_zero_of_nonacyclic {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    [CWComplexSpace Y] [PreconnectedSpace Y] [AdmitsHSpaceStructure Y]
    (h : ¬AcyclicSpace Y) : EulerCharacteristicZeroSpace Y := by
  have : MetrizableSpace Y := cw_compact_metrizable
  let := metrizableSpaceMetric Y
  have : Nonempty Y := admitsHSpaceStructure_nonempty
  obtain ⟨f, hf⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := Y)
  have : Small.{0} Y := small_of_injective hf.injective
  let e := (equivShrink.{0} Y).symm
  let := e.topologicalSpace
  have : CWComplexSpace (Shrink.{0} Y) :=
    (Homeomorph.cwComplexSpace_iff e.homeomorph).mpr inferInstance
  have : CompactSpace (Shrink.{0} Y) :=
    (Homeomorph.compactSpace_iff e.homeomorph).mpr inferInstance
  have : PreconnectedSpace (Shrink.{0} Y) :=
    (Homeomorph.preconnectedSpace_iff e.homeomorph).mpr inferInstance
  have : AdmitsHSpaceStructure (Shrink.{0} Y) :=
    (Homeomorph.admitsHSpaceStructure_iff e.homeomorph).mpr inferInstance
  exact (Homeomorph.eulerCharacteristicZeroSpace_iff e.homeomorph).mp
    (euler_of_hSpace (mt (Homeomorph.acyclicSpace_iff e.homeomorph).mp h))

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end
end _Consolidated_020
