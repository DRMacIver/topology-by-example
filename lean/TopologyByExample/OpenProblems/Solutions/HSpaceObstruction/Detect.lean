/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import Mathlib.RingTheory.Ideal.Int
import Mathlib.RingTheory.SimpleModule.Basic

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
  | zero => simp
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
    simp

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
