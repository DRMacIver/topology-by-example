/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyBase

/-!
# Hurewicz theorem in degree 1

Hurewicz theorem in degree 1 for singular homology.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function CategoryTheory Limits AlgebraicTopology
open Convexity
open scoped Simplicial

namespace TopologyByExample

universe u v

/-! ### Hurewicz theorem in degree 1 -/

section HurewiczDegreeOne

/-- Every standard topological `n`-simplex is contractible (via linear contraction to vertex
`0`). -/
instance stdSimplex_contractibleSpace (n : ℕ) :
    ContractibleSpace (StdSimplex ℝ (Fin (n + 1))) := by
  refine ⟨⟨{
    toFun := ContinuousMap.const _ ()
    invFun := ContinuousMap.const _ (StdSimplex.single 0)
    left_inv := ⟨{
      toFun := fun p ↦
        Convexity.convexCombPair (R := ℝ) p.1 (unitInterval.symm p.1)
          (unitInterval.nonneg _) (unitInterval.nonneg _) (by simp) p.2 (.single 0)
      continuous_toFun := by
        rw [(StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (n + 1))).continuous_iff]
        refine continuous_pi fun i ↦ ?_
        have hfun : ∀ p : unitInterval × StdSimplex ℝ (Fin (n + 1)),
            (Convexity.convexCombPair (R := ℝ) p.1 (unitInterval.symm p.1)
              (unitInterval.nonneg _) (unitInterval.nonneg _) (by simp) p.2 (.single 0)).weights i =
            (p.1 : ℝ) * p.2.weights i +
              (1 - (p.1 : ℝ)) * (StdSimplex.single (R := ℝ) (0 : Fin (n + 1))).weights i := by
          intro p
          simp only [unitInterval.coe_symm_eq, StdSimplex.weights_convexCombPair,
              StdSimplex.weights_single, Finsupp.smul_single, smul_eq_mul, mul_one,
              Finsupp.single_sub, Finsupp.coe_add, Finsupp.coe_smul, Finsupp.coe_sub, Pi.add_apply,
              Pi.smul_apply, Pi.sub_apply, Finsupp.single_apply, mul_ite, mul_zero, add_right_inj]
          split_ifs <;> ring
        simp only [Function.comp_def, hfun]
        have hwi : Continuous (fun s : StdSimplex ℝ (Fin (n + 1)) ↦ s.weights i) :=
          (continuous_apply i).comp
            (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (n + 1))).continuous
        fun_prop
      map_zero_left := fun x ↦ by simp only [Icc.coe_zero, unitInterval.symm_zero, Icc.coe_one,
          convexCombPair_zero, ContinuousMap.comp_const, ContinuousMap.const_apply]
      map_one_left := fun x ↦ by simp }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

/-- Concrete integral `1`-cycles on `X`. -/
abbrev concreteZ1 (X : Type u) [TopologicalSpace X] : Submodule ℤ (ConcreteChain ℤ X 1) :=
  LinearMap.ker (concreteBoundary ℤ X 0)

/-- The boundary map `C_2(X; ℤ) →ₗ[ℤ] Z_1(X; ℤ)`. -/
def concreteD2ToZ1 (X : Type u) [TopologicalSpace X] :
    ConcreteChain ℤ X 2 →ₗ[ℤ] concreteZ1 X :=
  (concreteBoundary ℤ X 1).codRestrict (concreteZ1 X) fun c ↦ by
    rw [LinearMap.mem_ker]
    exact LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary ℤ X 0) c

/-- Concrete integral `1`-boundaries inside `Z_1(X; ℤ)`. -/
abbrev concreteB1 (X : Type u) [TopologicalSpace X] : Submodule ℤ (concreteZ1 X) :=
  LinearMap.range (concreteD2ToZ1 X)

/-- Concrete first integral singular homology `Z_1(X; ℤ) / B_1(X; ℤ)`. -/
abbrev ConcreteH1 (X : Type u) [TopologicalSpace X] : Type u :=
  concreteZ1 X ⧸ concreteB1 X

/-- Linear equivalence between `SingularHomology ℤ X 1` and `ConcreteH1 X`. -/
def singularHomologyOneEquivConcreteH1 (X : Type u) [TopologicalSpace X] :
    SingularHomology ℤ X 1 ≃ₗ[ℤ] ConcreteH1 X := by
  let K := concreteSingularChainComplex ℤ X
  let e1 : SingularHomology ℤ X 1 ≅ K.homology 1 := singularHomologyIsoConcrete ℤ X 1
  let e2 : K.homology 1 ≅ (K.sc' 2 1 0).homology :=
    ShortComplex.homologyMapIso (K.isoSc' 2 1 0 (by simp) (by simp))
  let e3 : (K.sc' 2 1 0).homology ≅ (K.sc' 2 1 0).moduleCatLeftHomologyData.H :=
    (K.sc' 2 1 0).moduleCatHomologyIso
  have hker : LinearMap.ker ((K.sc' 2 1 0).g.hom) = concreteZ1 X := by
    change LinearMap.ker ((K.d 1 0).hom) = concreteZ1 X
    rw [concreteSingularChainComplex_d_succ]
    rfl
  let eK : LinearMap.ker ((K.sc' 2 1 0).g.hom) ≃ₗ[ℤ] concreteZ1 X :=
    LinearEquiv.ofEq _ _ hker
  have hrange : (LinearMap.range (K.sc' 2 1 0).moduleCatToCycles).map eK.toLinearMap =
      concreteB1 X := by
    ext ⟨z, hz⟩
    constructor
    · rintro ⟨_, ⟨c, rfl⟩, hcz⟩
      refine ⟨c, ?_⟩
      apply Subtype.ext
      have hd : (K.sc' 2 1 0).f.hom c = concreteBoundary ℤ X 1 c := by
        change (K.d 2 1).hom c = concreteBoundary ℤ X 1 c
        rw [concreteSingularChainComplex_d_succ]
        rfl
      have hval : ((K.sc' 2 1 0).f.hom c) = z := congrArg Subtype.val hcz
      exact hd.symm.trans hval
    · rintro ⟨c, hc⟩
      have hd : (K.sc' 2 1 0).f.hom c = concreteBoundary ℤ X 1 c := by
        change (K.d 2 1).hom c = concreteBoundary ℤ X 1 c
        rw [concreteSingularChainComplex_d_succ]
        rfl
      refine ⟨(K.sc' 2 1 0).moduleCatToCycles c, ⟨c, rfl⟩, ?_⟩
      apply Subtype.ext
      exact hd.trans (congrArg Subtype.val hc)
  let eQ : (K.sc' 2 1 0).moduleCatLeftHomologyData.H ≃ₗ[ℤ] ConcreteH1 X :=
    Submodule.quotEquivOfEq _ _ (by rfl) |>.trans (Submodule.Quotient.equiv _ _ eK hrange)
  exact (e1 ≪≫ e2 ≪≫ e3).toLinearEquiv.trans eQ

/-- Convert a path `γ : Path x y` into a singular `1`-simplex `Δ¹ → X`. -/
def pathToSimplex {X : Type u} [TopologicalSpace X] {x y : X} (γ : Path x y) :
    C(StdSimplex ℝ (Fin 2), X) :=
  γ.toContinuousMap.comp StdSimplex.homeomorphI.toContinuousMap

/-- Convert a singular `1`-simplex `s : C(Δ¹, X)` into a path from `s (.single 0)` to
`s (.single 1)`. -/
def simplexToPath {X : Type u} [TopologicalSpace X] (s : C(StdSimplex ℝ (Fin 2), X)) :
    Path (s (.single 0)) (s (.single 1)) where
  toContinuousMap := s.comp StdSimplex.homeomorphI.symm.toContinuousMap
  source' := by simp only [ContinuousMap.toFun_eq_coe, ContinuousMap.comp_apply,
      Homeomorph.coe_toContinuousMap, StdSimplex.homeomorphI_symm_zero, Fin.isValue]
  target' := by simp only [ContinuousMap.toFun_eq_coe, ContinuousMap.comp_apply,
      Homeomorph.coe_toContinuousMap, StdSimplex.homeomorphI_symm_one, Fin.isValue]

/-- Converting a `1`-simplex to a path and back recovers the original `1`-simplex. -/
@[simp]
theorem pathToSimplex_simplexToPath {X : Type u} [TopologicalSpace X]
    (s : C(StdSimplex ℝ (Fin 2), X)) :
    pathToSimplex (simplexToPath s) = s := by
  ext t
  simp only [pathToSimplex, Fin.isValue, simplexToPath, ContinuousMap.comp_assoc,
      Homeomorph.symm_comp_toContinuousMap, ContinuousMap.comp_id]

/-- The singular `1`-chain associated to a path `γ : Path x y`. -/
def pathChain {X : Type u} [TopologicalSpace X] {x y : X} (γ : Path x y) : ConcreteChain ℤ X 1 :=
  Finsupp.single (pathToSimplex γ) (1 : ℤ)

/-- The constant singular `n`-simplex at a point `x : X`. -/
def constSimplex {X : Type u} [TopologicalSpace X] (n : ℕ) (x : X) :
    C(StdSimplex ℝ (Fin (n + 1)), X) :=
  ContinuousMap.const _ x

/-- The boundary of a `1`-simplex `s` is the difference of its endpoint `0`-simplices. -/
theorem concreteBoundary_zero_single {X : Type u} [TopologicalSpace X]
    (s : C(StdSimplex ℝ (Fin 2), X)) (r : ℤ) :
    concreteBoundary ℤ X 0 (Finsupp.single s r) =
      Finsupp.single (constSimplex 0 (s (.single 1))) r -
        Finsupp.single (constSimplex 0 (s (.single 0))) r := by
  rw [concreteBoundary_single, Fin.sum_univ_two]
  simp only [Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one, neg_smul, ← sub_eq_add_neg]
  have h0 : s.comp (stdFaceMap (0 : Fin 2)) = constSimplex 0 (s (.single 1)) := by
    ext t
    have ht : t = .single 0 := Subsingleton.elim t (.single 0)
    subst ht
    simp only [Nat.reduceAdd, stdFaceMap, Fin.isValue, Fin.succAbove_zero,
        ContinuousMap.comp_apply, ContinuousMap.coe_mk, StdSimplex.map_single,
        Fin.succ_zero_eq_one, constSimplex, ContinuousMap.const_apply]
  have h1 : s.comp (stdFaceMap (1 : Fin 2)) = constSimplex 0 (s (.single 0)) := by
    ext t
    have ht : t = .single 0 := Subsingleton.elim t (.single 0)
    subst ht
    simp only [Nat.reduceAdd, stdFaceMap, Fin.isValue, ContinuousMap.comp_apply,
        ContinuousMap.coe_mk, StdSimplex.map_single, ne_eq, one_ne_zero, not_false_eq_true,
        Fin.succAbove_ne_zero_zero, constSimplex, ContinuousMap.const_apply]
  rw [h0, h1]

/-- The boundary of `pathChain γ` is `constSimplex 0 y - constSimplex 0 x`. -/
theorem concreteBoundary_zero_pathChain {X : Type u} [TopologicalSpace X] {x y : X}
    (γ : Path x y) :
    concreteBoundary ℤ X 0 (pathChain γ) =
      Finsupp.single (constSimplex 0 y) 1 - Finsupp.single (constSimplex 0 x) 1 := by
  rw [pathChain, concreteBoundary_zero_single]
  have h1 : pathToSimplex γ (.single 1) = y := by simp only [pathToSimplex, Fin.isValue,
      ContinuousMap.comp_apply, Homeomorph.coe_toContinuousMap, StdSimplex.homeomorphI_single_one,
      Path.coe_toContinuousMap, Path.target]
  have h0 : pathToSimplex γ (.single 0) = x := by simp only [pathToSimplex, Fin.isValue,
      ContinuousMap.comp_apply, Homeomorph.coe_toContinuousMap, StdSimplex.homeomorphI_single_zero,
      Path.coe_toContinuousMap, Path.source]
  rw [h1, h0]

/-- Every loop `γ : Path x x` gives a `1`-cycle `pathChain γ ∈ concreteZ1 X`. -/
theorem pathChain_mem_concreteZ1 {X : Type u} [TopologicalSpace X] {x : X} (γ : Path x x) :
    pathChain γ ∈ concreteZ1 X := by
  rw [LinearMap.mem_ker, concreteBoundary_zero_pathChain, sub_self]

/-- A constant `1`-simplex is a `1`-boundary (the boundary of the constant `2`-simplex). -/
theorem constSimplex_one_mem_range_d2 {X : Type u} [TopologicalSpace X] (x : X) :
    Finsupp.single (constSimplex 1 x) (1 : ℤ) ∈ LinearMap.range (concreteBoundary ℤ X 1) := by
  refine ⟨Finsupp.single (constSimplex 2 x) 1, ?_⟩
  rw [concreteBoundary_single, Fin.sum_univ_three]
  have hc : ∀ i : Fin 3, (constSimplex 2 x).comp (stdFaceMap i) = constSimplex 1 x :=
    fun _ ↦ rfl
  simp only [Nat.reduceAdd, Int.reduceNeg, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.zero_mod,
      pow_zero, hc, one_smul, Nat.one_mod, pow_one, neg_smul, add_neg_cancel, Nat.mod_succ,
      even_two, Even.neg_pow, one_pow, zero_add]

private theorem weights_stdFaceMap_zero (t : StdSimplex ℝ (Fin 2)) :
    (stdFaceMap (0 : Fin 3) t).weights 0 = 0 ∧
    (stdFaceMap (0 : Fin 3) t).weights 1 = t.weights 0 ∧
    (stdFaceMap (0 : Fin 3) t).weights 2 = t.weights 1 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [weights_stdFaceMap_apply, Fin.sum_univ_two] <;>
    simp [Fin.succAbove]

private theorem weights_stdFaceMap_one (t : StdSimplex ℝ (Fin 2)) :
    (stdFaceMap (1 : Fin 3) t).weights 0 = t.weights 0 ∧
    (stdFaceMap (1 : Fin 3) t).weights 1 = 0 ∧
    (stdFaceMap (1 : Fin 3) t).weights 2 = t.weights 1 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [weights_stdFaceMap_apply, Fin.sum_univ_two] <;>
    simp [Fin.succAbove]

private theorem weights_stdFaceMap_two (t : StdSimplex ℝ (Fin 2)) :
    (stdFaceMap (2 : Fin 3) t).weights 0 = t.weights 0 ∧
    (stdFaceMap (2 : Fin 3) t).weights 1 = t.weights 1 ∧
    (stdFaceMap (2 : Fin 3) t).weights 2 = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [weights_stdFaceMap_apply, Fin.sum_univ_two] <;>
    simp [Fin.succAbove]

/-- Homotopic paths rel endpoints represent homologous singular `1`-chains. -/
theorem pathChain_sub_mem_range_d2_of_homotopic {X : Type u} [TopologicalSpace X] {x y : X}
    {γ₁ γ₂ : Path x y} (h : γ₁.Homotopic γ₂) :
    pathChain γ₁ - pathChain γ₂ ∈ LinearMap.range (concreteBoundary ℤ X 1) := by
  obtain ⟨H⟩ := h
  have hsum3 : ∀ u : StdSimplex ℝ (Fin 3), u.weights 0 + u.weights 1 + u.weights 2 = 1 := by
    intro u
    have := u.total_of_fintype
    rw [Fin.sum_univ_three] at this
    exact this
  let τ₁ : C(StdSimplex ℝ (Fin 3), unitInterval × unitInterval) :=
    ⟨fun u ↦
      (⟨u.weights 2, u.weights_nonneg 2, u.weights_apply_le_one 2⟩,
       ⟨u.weights 1 + u.weights 2,
         add_nonneg (u.weights_nonneg 1) (u.weights_nonneg 2),
         by linarith [hsum3 u, u.weights_nonneg 0]⟩),
      Continuous.prodMk
        (Continuous.subtype_mk (continuous_stdSimplex_weights_apply 2) _)
        (Continuous.subtype_mk
          ((continuous_stdSimplex_weights_apply 1).add (continuous_stdSimplex_weights_apply 2))
          _)⟩
  let τ₂ : C(StdSimplex ℝ (Fin 3), unitInterval × unitInterval) :=
    ⟨fun u ↦
      (⟨u.weights 1 + u.weights 2,
         add_nonneg (u.weights_nonneg 1) (u.weights_nonneg 2),
         by linarith [hsum3 u, u.weights_nonneg 0]⟩,
       ⟨u.weights 2, u.weights_nonneg 2, u.weights_apply_le_one 2⟩),
      Continuous.prodMk
        (Continuous.subtype_mk
          ((continuous_stdSimplex_weights_apply 1).add (continuous_stdSimplex_weights_apply 2))
          _)
        (Continuous.subtype_mk (continuous_stdSimplex_weights_apply 2) _)⟩
  let s₁ : C(StdSimplex ℝ (Fin 3), X) := H.toContinuousMap.comp τ₁
  let s₂ : C(StdSimplex ℝ (Fin 3), X) := H.toContinuousMap.comp τ₂
  have h10 : s₁.comp (stdFaceMap 0) = constSimplex 1 y := by
    ext t
    have h0 := weights_stdFaceMap_zero t
    have htot := t.total_fin_two
    have ht1 : (τ₁ (stdFaceMap 0 t)).2 = 1 := by
      ext
      change (stdFaceMap 0 t).weights 1 + (stdFaceMap 0 t).weights 2 = 1
      linarith [h0.2.1, h0.2.2, htot]
    have hp : τ₁ (stdFaceMap 0 t) = ((τ₁ (stdFaceMap 0 t)).1, 1) := Prod.ext rfl ht1
    change H (τ₁ (stdFaceMap 0 t)) = y
    rw [hp]
    exact (H.prop' (τ₁ (stdFaceMap 0 t)).1 1 (by simp)).trans γ₁.target
  have h12 : s₁.comp (stdFaceMap 2) = pathToSimplex γ₁ := by
    ext t
    have h2 := weights_stdFaceMap_two t
    have ht0 : (τ₁ (stdFaceMap 2 t)).1 = 0 := by
      ext
      change (stdFaceMap 2 t).weights 2 = 0
      exact h2.2.2
    have ht1 : (τ₁ (stdFaceMap 2 t)).2 = StdSimplex.homeomorphI t := by
      ext
      rw [StdSimplex.homeomorphI_apply_coe]
      change (stdFaceMap 2 t).weights 1 + (stdFaceMap 2 t).weights 2 = t.weights 1
      linarith [h2.2.1, h2.2.2]
    have hp : τ₁ (stdFaceMap 2 t) = (0, StdSimplex.homeomorphI t) := Prod.ext ht0 ht1
    change H (τ₁ (stdFaceMap 2 t)) = γ₁ (StdSimplex.homeomorphI t)
    rw [hp]
    exact H.apply_zero _
  have h20 : s₂.comp (stdFaceMap 0) = pathToSimplex γ₂ := by
    ext t
    have h0 := weights_stdFaceMap_zero t
    have htot := t.total_fin_two
    have ht0 : (τ₂ (stdFaceMap 0 t)).1 = 1 := by
      ext
      change (stdFaceMap 0 t).weights 1 + (stdFaceMap 0 t).weights 2 = 1
      linarith [h0.2.1, h0.2.2, htot]
    have ht1 : (τ₂ (stdFaceMap 0 t)).2 = StdSimplex.homeomorphI t := by
      ext
      rw [StdSimplex.homeomorphI_apply_coe]
      change (stdFaceMap 0 t).weights 2 = t.weights 1
      exact h0.2.2
    have hp : τ₂ (stdFaceMap 0 t) = (1, StdSimplex.homeomorphI t) := Prod.ext ht0 ht1
    change H (τ₂ (stdFaceMap 0 t)) = γ₂ (StdSimplex.homeomorphI t)
    rw [hp]
    exact H.apply_one _
  have h22 : s₂.comp (stdFaceMap 2) = constSimplex 1 x := by
    ext t
    have h2 := weights_stdFaceMap_two t
    have ht1 : (τ₂ (stdFaceMap 2 t)).2 = 0 := by
      ext
      change (stdFaceMap 2 t).weights 2 = 0
      exact h2.2.2
    have hp : τ₂ (stdFaceMap 2 t) = ((τ₂ (stdFaceMap 2 t)).1, 0) := Prod.ext rfl ht1
    change H (τ₂ (stdFaceMap 2 t)) = x
    rw [hp]
    exact (H.prop' (τ₂ (stdFaceMap 2 t)).1 0 (by simp)).trans γ₁.source
  have hdiag : s₁.comp (stdFaceMap 1) = s₂.comp (stdFaceMap 1) := by
    ext t
    have h1 := weights_stdFaceMap_one t
    change H (τ₁ (stdFaceMap 1 t)) = H (τ₂ (stdFaceMap 1 t))
    congr 1
    apply Prod.ext <;> apply Subtype.ext
    · change (stdFaceMap 1 t).weights 2 = (stdFaceMap 1 t).weights 1 + (stdFaceMap 1 t).weights 2
      linarith [h1.2.1]
    · change (stdFaceMap 1 t).weights 1 + (stdFaceMap 1 t).weights 2 = (stdFaceMap 1 t).weights 2
      linarith [h1.2.1]
  refine ⟨Finsupp.single s₁ 1 - Finsupp.single s₂ 1 -
      Finsupp.single (constSimplex 2 y) 1 + Finsupp.single (constSimplex 2 x) 1, ?_⟩
  simp only [map_add, map_sub, concreteBoundary_single]
  rw [Fin.sum_univ_three, Fin.sum_univ_three, Fin.sum_univ_three, Fin.sum_univ_three]
  have hc : ∀ (z : X) (i : Fin 3), (constSimplex 2 z).comp (stdFaceMap i) = constSimplex 1 z :=
    fun _ _ ↦ rfl
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two, pow_zero, pow_one,
    show (-1 : ℤ) ^ 2 = 1 by norm_num, one_smul, neg_smul, hc, h10, h12, h20, h22, hdiag,
    pathChain]
  abel

/-- Path concatenation corresponds to addition of singular `1`-chains modulo `1`-boundaries. -/
theorem pathChain_add_sub_trans_mem_range_d2 {X : Type u} [TopologicalSpace X] {x y z : X}
    (γ₁ : Path x y) (γ₂ : Path y z) :
    pathChain γ₁ + pathChain γ₂ - pathChain (γ₁.trans γ₂) ∈
      LinearMap.range (concreteBoundary ℤ X 1) := by
  have hsum3 : ∀ u : StdSimplex ℝ (Fin 3), u.weights 0 + u.weights 1 + u.weights 2 = 1 := by
    intro u
    have := u.total_of_fintype
    rw [Fin.sum_univ_three] at this
    exact this
  let τ : C(StdSimplex ℝ (Fin 3), unitInterval) :=
    ⟨fun u ↦ ⟨u.weights 1 / 2 + u.weights 2,
        add_nonneg (div_nonneg (u.weights_nonneg 1) (by norm_num)) (u.weights_nonneg 2),
        by linarith [hsum3 u, u.weights_nonneg 0, u.weights_nonneg 1]⟩,
      Continuous.subtype_mk
        (((continuous_stdSimplex_weights_apply 1).div_const 2).add
          (continuous_stdSimplex_weights_apply 2)) _⟩
  let s : C(StdSimplex ℝ (Fin 3), X) := (γ₁.trans γ₂).toContinuousMap.comp τ
  have hs0 : s.comp (stdFaceMap 0) = pathToSimplex γ₂ := by
    ext t
    have h0 := weights_stdFaceMap_zero t
    have htot := t.total_fin_two
    have hval : (τ (stdFaceMap 0 t) : ℝ) = (1 + t.weights 1) / 2 := by
      change (stdFaceMap 0 t).weights 1 / 2 + (stdFaceMap 0 t).weights 2 = (1 + t.weights 1) / 2
      linarith [h0.2.1, h0.2.2, htot]
    change (γ₁.trans γ₂) (τ (stdFaceMap 0 t)) = γ₂ (StdSimplex.homeomorphI t)
    rw [Path.trans_apply]
    split_ifs with hle
    · have ht0 : t.weights 1 = 0 := by
        have := t.weights_nonneg 1
        linarith
      have harg1 : (⟨2 * (τ (stdFaceMap 0 t) : ℝ), by
          constructor <;>
            linarith [unitInterval.nonneg (τ (stdFaceMap 0 t))]⟩ : unitInterval) = 1 := by
        apply Subtype.ext
        change 2 * (τ (stdFaceMap 0 t) : ℝ) = 1
        linarith
      have harg2 : StdSimplex.homeomorphI t = 0 := by
        apply Subtype.ext
        rw [StdSimplex.homeomorphI_apply_coe]
        exact ht0
      rw [harg1, harg2, γ₁.target, γ₂.source]
    · congr 1
      apply Subtype.ext
      rw [StdSimplex.homeomorphI_apply_coe]
      change 2 * (τ (stdFaceMap 0 t) : ℝ) - 1 = t.weights 1
      linarith
  have hs1 : s.comp (stdFaceMap 1) = pathToSimplex (γ₁.trans γ₂) := by
    ext t
    have h1 := weights_stdFaceMap_one t
    change (γ₁.trans γ₂) (τ (stdFaceMap 1 t)) =
      (γ₁.trans γ₂) (StdSimplex.homeomorphI t)
    congr 1
    apply Subtype.ext
    rw [StdSimplex.homeomorphI_apply_coe]
    change (stdFaceMap 1 t).weights 1 / 2 + (stdFaceMap 1 t).weights 2 = t.weights 1
    linarith [h1.2.1, h1.2.2]
  have hs2 : s.comp (stdFaceMap 2) = pathToSimplex γ₁ := by
    ext t
    have h2 := weights_stdFaceMap_two t
    have hval : (τ (stdFaceMap 2 t) : ℝ) = t.weights 1 / 2 := by
      change (stdFaceMap 2 t).weights 1 / 2 + (stdFaceMap 2 t).weights 2 = t.weights 1 / 2
      linarith [h2.2.1, h2.2.2]
    change (γ₁.trans γ₂) (τ (stdFaceMap 2 t)) = γ₁ (StdSimplex.homeomorphI t)
    rw [Path.trans_apply]
    split_ifs with hle
    · congr 1
      apply Subtype.ext
      rw [StdSimplex.homeomorphI_apply_coe]
      change 2 * (τ (stdFaceMap 2 t) : ℝ) = t.weights 1
      linarith
    · exfalso
      exact hle (by linarith [t.weights_apply_le_one 1])
  refine ⟨Finsupp.single s 1, ?_⟩
  rw [concreteBoundary_single, Fin.sum_univ_three]
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two, pow_zero, pow_one,
    show (-1 : ℤ) ^ 2 = 1 by norm_num, one_smul, neg_smul, hs0, hs1, hs2, pathChain]
  abel

/-- Helper: two concrete `1`-cycles represent the same class in `ConcreteH1 X` iff their difference
lies in the range of `concreteBoundary ℤ X 1`. -/
theorem concreteH1_mk_eq_iff {X : Type u} [TopologicalSpace X]
    (a b : concreteZ1 X) :
    (Submodule.Quotient.mk a : ConcreteH1 X) = Submodule.Quotient.mk b ↔
      a.val - b.val ∈ LinearMap.range (concreteBoundary ℤ X 1) := by
  rw [Submodule.Quotient.eq]
  simp only [concreteB1, concreteD2ToZ1, LinearMap.mem_range, LinearMap.codRestrict_apply,
    Subtype.ext_iff, AddSubgroupClass.coe_sub]

/-- The Hurewicz homomorphism `π₁(X, x₀) →* Multiplicative (ConcreteH1 X)`. -/
def hurewiczConcreteHom {X : Type u} [TopologicalSpace X] (x₀ : X) :
    FundamentalGroup X x₀ →* Multiplicative (ConcreteH1 X) where
  toFun g := Multiplicative.ofAdd <|
    Quotient.liftOn g.toPath
      (fun γ ↦
        (Submodule.Quotient.mk ⟨pathChain γ, pathChain_mem_concreteZ1 γ⟩ : ConcreteH1 X))
      (fun _ _ h ↦ (concreteH1_mk_eq_iff _ _).2 (pathChain_sub_mem_range_d2_of_homotopic h))
  map_one' := by
    change Multiplicative.ofAdd
        (Submodule.Quotient.mk ⟨pathChain (Path.refl x₀), pathChain_mem_concreteZ1 _⟩ :
          ConcreteH1 X) =
      Multiplicative.ofAdd 0
    apply congrArg Multiplicative.ofAdd
    rw [show (0 : ConcreteH1 X) = Submodule.Quotient.mk 0 from rfl, concreteH1_mk_eq_iff]
    have hrefl : pathToSimplex (Path.refl x₀) = constSimplex 1 x₀ := by ext; rfl
    simpa only [Nat.reduceAdd, pathChain, hrefl, ZeroMemClass.coe_zero, sub_zero,
        LinearMap.mem_range] using constSimplex_one_mem_range_d2 x₀
  map_mul' g₁ g₂ := by
    rcases g₁ with ⟨p₁⟩
    rcases g₂ with ⟨p₂⟩
    refine Quotient.inductionOn₂ p₁ p₂ fun γ₁ γ₂ ↦ ?_
    change Multiplicative.ofAdd
        (Submodule.Quotient.mk ⟨pathChain (γ₂.trans γ₁), pathChain_mem_concreteZ1 _⟩ :
          ConcreteH1 X) =
      Multiplicative.ofAdd
        ((Submodule.Quotient.mk ⟨pathChain γ₁, pathChain_mem_concreteZ1 _⟩ : ConcreteH1 X) +
          (Submodule.Quotient.mk ⟨pathChain γ₂, pathChain_mem_concreteZ1 _⟩ : ConcreteH1 X))
    apply congrArg Multiplicative.ofAdd
    rw [← Submodule.Quotient.mk_add, eq_comm, concreteH1_mk_eq_iff]
    simpa only [Nat.reduceAdd, AddMemClass.mk_add_mk, LinearMap.mem_range,
        add_comm] using pathChain_add_sub_trans_mem_range_d2 γ₂ γ₁

/-- The Hurewicz homomorphism `π₁(X, x₀) →* Multiplicative (SingularHomology ℤ X 1)`. -/
def hurewiczHom {X : Type u} [TopologicalSpace X] (x₀ : X) :
    FundamentalGroup X x₀ →* Multiplicative (SingularHomology ℤ X 1) :=
  ((singularHomologyOneEquivConcreteH1 X).symm.toAddEquiv.toMultiplicative.toMonoidHom).comp
    (hurewiczConcreteHom x₀)

/-- Helper for the degree-1 Hurewicz theorem: the loop-assignment map on `1`-chains vanishes on
all `2`-boundaries. -/
theorem hurewicz_psi_vanishes_on_d2 {X : Type u} [TopologicalSpace X]
    {x₀ : X} (lam : ∀ x : X, Path x₀ x)
    (loopOfSimplex : C(StdSimplex ℝ (Fin 2), X) → Path x₀ x₀)
    (hloop_def : ∀ s, loopOfSimplex s =
      ((lam (s (.single 0))).trans (simplexToPath s)).trans (lam (s (.single 1))).symm)
    (c : ConcreteChain ℤ X 2) :
    (Finsupp.lsum ℤ fun s ↦
      LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ))
        (Additive.ofMul
          (Group.Abelianization.of (FundamentalGroup.fromPath ⟦loopOfSimplex s⟧))))
      (concreteBoundary ℤ X 1 c) = 0 := by
  let Ψ : ConcreteChain ℤ X 1 →ₗ[ℤ]
      Additive (Group.Abelianization (FundamentalGroup X x₀)) :=
    Finsupp.lsum ℤ fun s ↦
      LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ))
        (Additive.ofMul (Group.Abelianization.of (FundamentalGroup.fromPath ⟦loopOfSimplex s⟧)))
  change Ψ (concreteBoundary ℤ X 1 c) = 0
  refine Finsupp.induction_linear c (by simp) (fun a b ha hb ↦ by simp [ha, hb]) fun τ r ↦ ?_
  rw [concreteBoundary_single, map_sum]
  have hterm : ∀ i : Fin 3,
      Ψ ((-1 : ℤ) ^ i.val • Finsupp.single (τ.comp (stdFaceMap i)) r) =
        ((-1 : ℤ) ^ i.val * r) •
          Additive.ofMul (Group.Abelianization.of
            (FundamentalGroup.fromPath ⟦loopOfSimplex (τ.comp (stdFaceMap i))⟧)) := by
    intro i
    simp only [Nat.reduceAdd, Path.Homotopic.Quotient.mk''_eq_mk, Int.reduceNeg,
        Finsupp.smul_single, Int.zsmul_eq_mul, Finsupp.lsum_single, LinearMap.coe_smulRight,
        LinearMap.id_coe, id_eq, mul_smul, Ψ]
  simp only [hterm]
  rw [Fin.sum_univ_three]
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two, pow_zero, pow_one, one_mul, neg_mul,
    show (-1 : ℤ) ^ 2 = 1 by norm_num]
  let e₀₁ : Path (StdSimplex.single (R := ℝ) (0 : Fin 3)) (.single 1) :=
    simplexToPath (stdFaceMap (2 : Fin 3)) |>.cast
      (by simp [stdFaceMap, StdSimplex.map_single, Fin.succAbove])
      (by simp [stdFaceMap, StdSimplex.map_single, Fin.succAbove])
  let e₁₂ : Path (StdSimplex.single (R := ℝ) (1 : Fin 3)) (.single 2) :=
    simplexToPath (stdFaceMap (0 : Fin 3)) |>.cast
      (by simp [stdFaceMap, StdSimplex.map_single])
      (by simp [stdFaceMap, StdSimplex.map_single])
  let e₀₂ : Path (StdSimplex.single (R := ℝ) (0 : Fin 3)) (.single 2) :=
    simplexToPath (stdFaceMap (1 : Fin 3)) |>.cast
      (by simp [stdFaceMap, StdSimplex.map_single, Fin.succAbove])
      (by simp [stdFaceMap, StdSimplex.map_single, Fin.succAbove])
  have htri_std : (e₀₁.trans e₁₂).Homotopic e₀₂ :=
    SimplyConnectedSpace.paths_homotopic _ _
  have htri : ((e₀₁.map τ.continuous).trans (e₁₂.map τ.continuous)).Homotopic
      (e₀₂.map τ.continuous) := by
    simpa only [Nat.reduceAdd, Fin.isValue, Path.map_trans] using htri_std.map τ
  have h01_eq : simplexToPath (τ.comp (stdFaceMap (2 : Fin 3))) =
      (e₀₁.map τ.continuous).cast
        (by simp [stdFaceMap, StdSimplex.map_single, Fin.succAbove])
        (by simp [stdFaceMap, StdSimplex.map_single, Fin.succAbove]) := by
    ext t; rfl
  have h12_eq : simplexToPath (τ.comp (stdFaceMap (0 : Fin 3))) =
      (e₁₂.map τ.continuous).cast
        (by simp [stdFaceMap, StdSimplex.map_single])
        (by simp [stdFaceMap, StdSimplex.map_single]) := by
    ext t; rfl
  have h02_eq : simplexToPath (τ.comp (stdFaceMap (1 : Fin 3))) =
      (e₀₂.map τ.continuous).cast
        (by simp [stdFaceMap, StdSimplex.map_single, Fin.succAbove])
        (by simp [stdFaceMap, StdSimplex.map_single, Fin.succAbove]) := by
    ext t; rfl
  have hloop_mul :
      Group.Abelianization.of
          (FundamentalGroup.fromPath ⟦loopOfSimplex (τ.comp (stdFaceMap 0))⟧) *
        Group.Abelianization.of
          (FundamentalGroup.fromPath ⟦loopOfSimplex (τ.comp (stdFaceMap 2))⟧) =
      Group.Abelianization.of
        (FundamentalGroup.fromPath ⟦loopOfSimplex (τ.comp (stdFaceMap 1))⟧) := by
    rw [← map_mul]
    apply congrArg Group.Abelianization.of
    apply congrArg FundamentalGroup.fromPath
    change Path.Homotopic.Quotient.trans
        ⟦loopOfSimplex (τ.comp (stdFaceMap 2))⟧
          ⟦loopOfSimplex (τ.comp (stdFaceMap 0))⟧ =
      ⟦loopOfSimplex (τ.comp (stdFaceMap 1))⟧
    apply Quotient.sound
    have hcast_lam : ∀ {a b : X} (hab : b = a),
        (lam a).cast rfl hab = lam b := fun {a b} hab ↦ by subst hab; rfl
    have hcast_symm : ∀ {a b : X} (hab : b = a),
        (lam a).symm.cast hab rfl = (lam b).symm := fun {a b} hab ↦ by subst hab; rfl
    let p₂ := loopOfSimplex (τ.comp (stdFaceMap 2))
    let p₀ := loopOfSimplex (τ.comp (stdFaceMap 0))
    let p₁ := loopOfSimplex (τ.comp (stdFaceMap 1))
    have hv0_2 : (τ.comp (stdFaceMap 2)) (.single 0) = τ (.single 0) := by
      simp only [Nat.reduceAdd, stdFaceMap, Fin.isValue, ContinuousMap.comp_apply,
          ContinuousMap.coe_mk, StdSimplex.map_single, Fin.succAbove, Fin.castSucc_zero,
          Fin.reduceLT, ↓reduceIte]
    have hv1_2 : (τ.comp (stdFaceMap 2)) (.single 1) = τ (.single 1) := by
      simp only [Nat.reduceAdd, stdFaceMap, Fin.isValue, ContinuousMap.comp_apply,
          ContinuousMap.coe_mk, StdSimplex.map_single, Fin.succAbove, Fin.castSucc_one,
          Fin.reduceLT, ↓reduceIte]
    have hv0_0 : (τ.comp (stdFaceMap 0)) (.single 0) = τ (.single 1) := by
      simp only [Nat.reduceAdd, stdFaceMap, Fin.isValue, Fin.succAbove_zero,
          ContinuousMap.comp_apply, ContinuousMap.coe_mk, StdSimplex.map_single,
          Fin.succ_zero_eq_one]
    have hv1_0 : (τ.comp (stdFaceMap 0)) (.single 1) = τ (.single 2) := by
      simp only [Nat.reduceAdd, stdFaceMap, Fin.isValue, Fin.succAbove_zero,
          ContinuousMap.comp_apply, ContinuousMap.coe_mk, StdSimplex.map_single,
          Fin.succ_one_eq_two]
    have hv0_1 : (τ.comp (stdFaceMap 1)) (.single 0) = τ (.single 0) := by
      simp only [Nat.reduceAdd, stdFaceMap, Fin.isValue, ContinuousMap.comp_apply,
          ContinuousMap.coe_mk, StdSimplex.map_single, Fin.succAbove, Fin.castSucc_zero,
          zero_lt_one, ↓reduceIte]
    have hv1_1 : (τ.comp (stdFaceMap 1)) (.single 1) = τ (.single 2) := by
      simp only [Nat.reduceAdd, stdFaceMap, Fin.isValue, ContinuousMap.comp_apply,
          ContinuousMap.coe_mk, StdSimplex.map_single, Fin.succAbove, Fin.castSucc_one,
          lt_self_iff_false, ↓reduceIte, Fin.succ_one_eq_two]
    have hp2 : p₂ = ((lam (τ (.single 0))).trans (e₀₁.map τ.continuous)).trans
        (lam (τ (.single 1))).symm := by
      ext t
      dsimp only [p₂]; rw [hloop_def]
      have h1 : lam ((τ.comp (stdFaceMap 2)) (.single 0)) =
          (lam (τ (.single 0))).cast rfl hv0_2 := (hcast_lam hv0_2).symm
      have h2 : (lam ((τ.comp (stdFaceMap 2)) (.single 1))).symm =
          (lam (τ (.single 1))).symm.cast hv1_2 rfl := (hcast_symm hv1_2).symm
      rw [h1, h2, h01_eq]; rfl
    have hp0 : p₀ = ((lam (τ (.single 1))).trans (e₁₂.map τ.continuous)).trans
        (lam (τ (.single 2))).symm := by
      ext t
      dsimp only [p₀]; rw [hloop_def]
      have h1 : lam ((τ.comp (stdFaceMap 0)) (.single 0)) =
          (lam (τ (.single 1))).cast rfl hv0_0 := (hcast_lam hv0_0).symm
      have h2 : (lam ((τ.comp (stdFaceMap 0)) (.single 1))).symm =
          (lam (τ (.single 2))).symm.cast hv1_0 rfl := (hcast_symm hv1_0).symm
      rw [h1, h2, h12_eq]; rfl
    have hp1 : p₁ = ((lam (τ (.single 0))).trans (e₀₂.map τ.continuous)).trans
        (lam (τ (.single 2))).symm := by
      ext t
      dsimp only [p₁]; rw [hloop_def]
      have h1 : lam ((τ.comp (stdFaceMap 1)) (.single 0)) =
          (lam (τ (.single 0))).cast rfl hv0_1 := (hcast_lam hv0_1).symm
      have h2 : (lam ((τ.comp (stdFaceMap 1)) (.single 1))).symm =
          (lam (τ (.single 2))).symm.cast hv1_1 rfl := (hcast_symm hv1_1).symm
      rw [h1, h2, h02_eq]; rfl
    change (p₂.trans p₀).Homotopic p₁
    rw [hp2, hp0, hp1]
    let ql0 : Path.Homotopic.Quotient x₀ (τ (.single 0)) := ⟦lam (τ (.single 0))⟧
    let ql1 : Path.Homotopic.Quotient x₀ (τ (.single 1)) := ⟦lam (τ (.single 1))⟧
    let ql2 : Path.Homotopic.Quotient x₀ (τ (.single 2)) := ⟦lam (τ (.single 2))⟧
    let qe01 : Path.Homotopic.Quotient (τ (.single 0)) (τ (.single 1)) :=
      ⟦e₀₁.map τ.continuous⟧
    let qe12 : Path.Homotopic.Quotient (τ (.single 1)) (τ (.single 2)) :=
      ⟦e₁₂.map τ.continuous⟧
    let qe02 : Path.Homotopic.Quotient (τ (.single 0)) (τ (.single 2)) :=
      ⟦e₀₂.map τ.continuous⟧
    have hq : ((ql0.trans qe01).trans ql1.symm).trans ((ql1.trans qe12).trans ql2.symm) =
        (ql0.trans qe02).trans ql2.symm := by
      simp only [Path.Homotopic.Quotient.trans_assoc]
      rw [← Path.Homotopic.Quotient.trans_assoc ql1.symm ql1,
        Path.Homotopic.Quotient.symm_trans, Path.Homotopic.Quotient.refl_trans,
        ← Path.Homotopic.Quotient.trans_assoc qe01 qe12,
        show qe01.trans qe12 = qe02 from Quotient.sound htri]
    exact Quotient.exact hq
  have hadd :
      Additive.ofMul (Group.Abelianization.of (FundamentalGroup.fromPath
        ⟦loopOfSimplex (τ.comp (stdFaceMap 0))⟧)) +
      Additive.ofMul (Group.Abelianization.of (FundamentalGroup.fromPath
        ⟦loopOfSimplex (τ.comp (stdFaceMap 2))⟧)) =
      Additive.ofMul (Group.Abelianization.of (FundamentalGroup.fromPath
        ⟦loopOfSimplex (τ.comp (stdFaceMap 1))⟧)) := by
    simpa only [Nat.reduceAdd, Fin.isValue, Path.Homotopic.Quotient.mk''_eq_mk,
        ofMul_mul] using congrArg Additive.ofMul hloop_mul
  calc r • Additive.ofMul (Group.Abelianization.of (FundamentalGroup.fromPath
          ⟦loopOfSimplex (τ.comp (stdFaceMap 0))⟧)) +
        (-r) • Additive.ofMul (Group.Abelianization.of (FundamentalGroup.fromPath
          ⟦loopOfSimplex (τ.comp (stdFaceMap 1))⟧)) +
        r • Additive.ofMul (Group.Abelianization.of (FundamentalGroup.fromPath
          ⟦loopOfSimplex (τ.comp (stdFaceMap 2))⟧))
      = r • (Additive.ofMul (Group.Abelianization.of (FundamentalGroup.fromPath
          ⟦loopOfSimplex (τ.comp (stdFaceMap 0))⟧)) +
          Additive.ofMul (Group.Abelianization.of (FundamentalGroup.fromPath
            ⟦loopOfSimplex (τ.comp (stdFaceMap 2))⟧))) +
        (-r) • Additive.ofMul (Group.Abelianization.of (FundamentalGroup.fromPath
          ⟦loopOfSimplex (τ.comp (stdFaceMap 1))⟧)) := by
        rw [smul_add]; abel
    _ = r • Additive.ofMul (Group.Abelianization.of (FundamentalGroup.fromPath
          ⟦loopOfSimplex (τ.comp (stdFaceMap 1))⟧)) +
        (-r) • Additive.ofMul (Group.Abelianization.of (FundamentalGroup.fromPath
          ⟦loopOfSimplex (τ.comp (stdFaceMap 1))⟧)) := by
        rw [hadd]
    _ = 0 := by rw [neg_smul, add_neg_cancel]

/-- Helper for the degree-1 Hurewicz theorem: every `1`-chain differs from its loop-closed
image by a `2`-boundary plus the cone over its `0`-boundary. -/
theorem hurewicz_loop_chain_homologous {X : Type u} [TopologicalSpace X]
    {x₀ : X} (lam : ∀ x : X, Path x₀ x)
    (loopOfSimplex : C(StdSimplex ℝ (Fin 2), X) → Path x₀ x₀)
    (hloop_def : ∀ s, loopOfSimplex s =
      ((lam (s (.single 0))).trans (simplexToPath s)).trans (lam (s (.single 1))).symm)
    (c : ConcreteChain ℤ X 1) :
    (Finsupp.lsum ℤ fun s ↦
      LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ))
        (pathChain (loopOfSimplex s))) c - c +
      (Finsupp.lsum ℤ fun s ↦
        LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ)) (pathChain (lam (s (.single 0)))))
        (concreteBoundary ℤ X 0 c) ∈ LinearMap.range (concreteBoundary ℤ X 1) := by
  let L : ConcreteChain ℤ X 1 →ₗ[ℤ] ConcreteChain ℤ X 1 :=
    Finsupp.lsum ℤ fun s ↦
      LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ)) (pathChain (loopOfSimplex s))
  let Λ : ConcreteChain ℤ X 0 →ₗ[ℤ] ConcreteChain ℤ X 1 :=
    Finsupp.lsum ℤ fun s ↦
      LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ)) (pathChain (lam (s (.single 0))))
  change L c - c + Λ (concreteBoundary ℤ X 0 c) ∈ LinearMap.range (concreteBoundary ℤ X 1)
  refine Finsupp.induction_linear c (by simp) (fun a b ha hb ↦ by
    have heq : L (a + b) - (a + b) + Λ (concreteBoundary ℤ X 0 (a + b)) =
        (L a - a + Λ (concreteBoundary ℤ X 0 a)) +
          (L b - b + Λ (concreteBoundary ℤ X 0 b)) := by
      simp only [map_add]; abel
    rw [heq]
    exact Submodule.add_mem _ ha hb) fun s r ↦ ?_
  have hsmul : L (Finsupp.single s r) - Finsupp.single s r +
        Λ (concreteBoundary ℤ X 0 (Finsupp.single s r)) =
      r • (pathChain (loopOfSimplex s) - Finsupp.single s 1 +
        (pathChain (lam (s (.single 1))) - pathChain (lam (s (.single 0))))) := by
    rw [concreteBoundary_zero_single, map_sub]
    simp only [L, Λ, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply,
      constSimplex, ContinuousMap.const_apply]
    rw [show Finsupp.single s r = r • Finsupp.single s 1 by simp, smul_add, smul_sub, smul_sub]
  rw [hsmul]
  refine Submodule.smul_mem _ r ?_
  let a := s (.single 0)
  let b := s (.single 1)
  have h1 := pathChain_add_sub_trans_mem_range_d2 (lam a) (simplexToPath s)
  have h2 := pathChain_add_sub_trans_mem_range_d2 ((lam a).trans (simplexToPath s)) (lam b).symm
  have h3 := pathChain_add_sub_trans_mem_range_d2 (lam b) (lam b).symm
  have h4 : pathChain ((lam b).trans (lam b).symm) - pathChain (Path.refl x₀) ∈
      LinearMap.range (concreteBoundary ℤ X 1) :=
    pathChain_sub_mem_range_d2_of_homotopic (Path.Homotopic.trans_symm (lam b))
  have h5 : pathChain (Path.refl x₀) ∈ LinearMap.range (concreteBoundary ℤ X 1) := by
    have hrefl : pathToSimplex (Path.refl x₀) = constSimplex 1 x₀ := by ext; rfl
    simpa only [Nat.reduceAdd, pathChain, hrefl,
        LinearMap.mem_range] using constSimplex_one_mem_range_d2 x₀
  have hcomb := Submodule.add_mem _ (Submodule.add_mem _ h3 h4) h5
  have hsymm : pathChain (lam b) + pathChain (lam b).symm ∈
      LinearMap.range (concreteBoundary ℤ X 1) := by
    convert hcomb using 1; abel
  have htot := Submodule.sub_mem _ (Submodule.add_mem _ hsymm
    (Submodule.neg_mem _ (Submodule.add_mem _ h1 h2))) (Submodule.zero_mem _)
  convert htot using 1
  have hs_eq : pathChain (simplexToPath s) = Finsupp.single s 1 := by simp only [pathChain,
      Nat.reduceAdd, Fin.isValue, pathToSimplex_simplexToPath]
  rw [← hs_eq, hloop_def s]
  dsimp only [a, b]
  abel

/-- The Hurewicz theorem in degree 1: for a path-connected space `X` with basepoint `x₀`, the
Hurewicz homomorphism induces a group isomorphism
`Group.Abelianization (FundamentalGroup X x₀) ≃* Multiplicative (SingularHomology ℤ X 1)`. -/
def hurewiczH1 {X : Type u} [TopologicalSpace X] [PathConnectedSpace X] (x₀ : X) :
    Group.Abelianization (FundamentalGroup X x₀) ≃*
      Multiplicative (SingularHomology ℤ X 1) := by
  classical
  let lam : ∀ x : X, Path x₀ x := fun x ↦
    if h : x = x₀ then h ▸ Path.refl x₀ else PathConnectedSpace.somePath x₀ x
  have hlam₀ : lam x₀ = Path.refl x₀ := by simp only [dite_eq_ite, ↓reduceIte, lam]
  let loopOfSimplex (s : C(StdSimplex ℝ (Fin 2), X)) : Path x₀ x₀ :=
    ((lam (s (.single 0))).trans (simplexToPath s)).trans (lam (s (.single 1))).symm
  let Ψ : ConcreteChain ℤ X 1 →ₗ[ℤ]
      Additive (Group.Abelianization (FundamentalGroup X x₀)) :=
    Finsupp.lsum ℤ fun s ↦
      LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ))
        (Additive.ofMul (Group.Abelianization.of (FundamentalGroup.fromPath ⟦loopOfSimplex s⟧)))
  have hΨ_d2 : ∀ c : ConcreteChain ℤ X 2, Ψ (concreteBoundary ℤ X 1 c) = 0 :=
    fun c ↦ hurewicz_psi_vanishes_on_d2 lam loopOfSimplex (fun _ ↦ rfl) c
  let ψ : ConcreteH1 X →ₗ[ℤ] Additive (Group.Abelianization (FundamentalGroup X x₀)) :=
    Submodule.liftQ (concreteB1 X) (Ψ.comp (concreteZ1 X).subtype) fun ⟨z, hz⟩ hB ↦ by
      rcases hB with ⟨c, hc⟩
      have hzc : concreteBoundary ℤ X 1 c = z := congrArg Subtype.val hc
      change Ψ z = 0
      rw [← hzc]
      exact hΨ_d2 c
  let φ : Group.Abelianization (FundamentalGroup X x₀) →* Multiplicative (ConcreteH1 X) :=
    Group.Abelianization.lift (hurewiczConcreteHom x₀)
  have hleft : ∀ g : Group.Abelianization (FundamentalGroup X x₀),
      Additive.toMul (ψ (Multiplicative.toAdd (φ g))) = g := by
    intro g
    refine QuotientGroup.induction_on g fun h ↦ ?_
    rcases h with ⟨p⟩
    refine Quotient.inductionOn p fun γ ↦ ?_
    have hφ : Multiplicative.toAdd
        (φ (Group.Abelianization.of (FundamentalGroup.fromPath ⟦γ⟧))) =
        Submodule.Quotient.mk ⟨pathChain γ, pathChain_mem_concreteZ1 γ⟩ := rfl
    change Additive.toMul (ψ (Multiplicative.toAdd
        (φ (Group.Abelianization.of (FundamentalGroup.fromPath ⟦γ⟧))))) =
      Group.Abelianization.of (FundamentalGroup.fromPath ⟦γ⟧)
    rw [hφ]
    change Additive.toMul (Ψ (pathChain γ)) =
      Group.Abelianization.of (FundamentalGroup.fromPath ⟦γ⟧)
    simp only [Ψ, pathChain, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply,
      one_smul, toMul_ofMul]
    apply congrArg Group.Abelianization.of
    apply congrArg FundamentalGroup.fromPath
    apply Quotient.sound
    have h0 : pathToSimplex γ (.single 0) = x₀ := by simp only [pathToSimplex, Fin.isValue,
        ContinuousMap.comp_apply, Homeomorph.coe_toContinuousMap,
        StdSimplex.homeomorphI_single_zero, Path.coe_toContinuousMap, Path.source]
    have h1 : pathToSimplex γ (.single 1) = x₀ := by simp only [pathToSimplex, Fin.isValue,
        ContinuousMap.comp_apply, Homeomorph.coe_toContinuousMap,
        StdSimplex.homeomorphI_single_one, Path.coe_toContinuousMap, Path.target]
    have hloop : loopOfSimplex (pathToSimplex γ) =
        ((Path.refl x₀).trans γ).trans (Path.refl x₀).symm := by
      have hcast_lam : ∀ {a : X} (ha : a = x₀), lam a = (Path.refl x₀).cast rfl ha :=
        fun {a} ha ↦ by subst ha; exact hlam₀
      have hcast_symm : ∀ {a : X} (ha : a = x₀),
          (lam a).symm = (Path.refl x₀).symm.cast ha rfl :=
        fun {a} ha ↦ by subst ha; rw [hlam₀]; rfl
      ext t
      dsimp only [loopOfSimplex]
      have hstp : simplexToPath (pathToSimplex γ) = γ.cast h0 h1 := by
        ext u
        change γ (StdSimplex.homeomorphI (StdSimplex.homeomorphI.symm u)) = γ u
        simp only [Homeomorph.apply_symm_apply]
      rw [hcast_lam h0, hcast_symm h1, hstp]
      rfl
    rw [hloop]
    have hq : (⟦((Path.refl x₀).trans γ).trans (Path.refl x₀).symm⟧ :
        Path.Homotopic.Quotient x₀ x₀) = ⟦γ⟧ := by
      change Path.Homotopic.Quotient.trans
          (Path.Homotopic.Quotient.trans
            (⟦Path.refl x₀⟧ : Path.Homotopic.Quotient x₀ x₀) ⟦γ⟧)
          (⟦(Path.refl x₀).symm⟧ : Path.Homotopic.Quotient x₀ x₀) = ⟦γ⟧
      simp only [Path.Homotopic.Quotient.mk''_eq_mk, Path.Homotopic.Quotient.mk_refl,
          Path.Homotopic.Quotient.refl_trans, Path.refl_symm, Path.Homotopic.Quotient.trans_refl]
    exact Quotient.exact hq
  let Φ : Additive (Group.Abelianization (FundamentalGroup X x₀)) →ₗ[ℤ] ConcreteH1 X :=
    { toFun := fun a ↦ Multiplicative.toAdd (φ (Additive.toMul a))
      map_add' := fun a b ↦ by simp only [toMul_add, map_mul, toAdd_mul]
      map_smul' := fun r a ↦ by
        change Multiplicative.toAdd (φ (Additive.toMul (r • a))) =
          r • Multiplicative.toAdd (φ (Additive.toMul a))
        have h1 : Additive.toMul (r • a) = (Additive.toMul a) ^ r := by rfl
        rw [h1, map_zpow]
        rfl }
  let L : ConcreteChain ℤ X 1 →ₗ[ℤ] ConcreteChain ℤ X 1 :=
    Finsupp.lsum ℤ fun s ↦
      LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ)) (pathChain (loopOfSimplex s))
  have hL_Z1 : ∀ c : ConcreteChain ℤ X 1, L c ∈ concreteZ1 X := by
    intro c
    refine Finsupp.induction_linear c (Submodule.zero_mem _) (fun a b ha hb ↦ by
      rw [map_add]; exact Submodule.add_mem _ ha hb) fun s r ↦ ?_
    simp only [L, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply]
    exact Submodule.smul_mem _ r (pathChain_mem_concreteZ1 (loopOfSimplex s))
  have hL_eq_ΦΨ : ∀ c : ConcreteChain ℤ X 1,
      (Submodule.Quotient.mk ⟨L c, hL_Z1 c⟩ : ConcreteH1 X) = Φ (Ψ c) := by
    intro c
    refine Finsupp.induction_linear c (by simp only [map_zero]; rfl) (fun a b ha hb ↦ by
      simp only [map_add]
      rw [← ha, ← hb, ← Submodule.Quotient.mk_add]
      congr 1) fun s r ↦ ?_
    have hlhs : (Submodule.Quotient.mk ⟨L (Finsupp.single s r), hL_Z1 _⟩ : ConcreteH1 X) =
        r • (Submodule.Quotient.mk ⟨pathChain (loopOfSimplex s),
          pathChain_mem_concreteZ1 _⟩ : ConcreteH1 X) := by
      rw [← Submodule.Quotient.mk_smul]
      congr 1
      ext
      simp only [Nat.reduceAdd, Finsupp.lsum_single, LinearMap.coe_smulRight, LinearMap.id_coe,
          id_eq, Finsupp.coe_smul, Pi.smul_apply, Int.zsmul_eq_mul, SetLike.mk_smul_mk, L]
    rw [hlhs]
    simp only [Ψ, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply, map_smul]
    congr 1
  have hright : ∀ y : ConcreteH1 X, Multiplicative.toAdd (φ (Additive.toMul (ψ y))) = y := by
    intro y
    refine Submodule.Quotient.induction_on _ y fun ⟨z, hz⟩ ↦ ?_
    change Φ (Ψ z) = Submodule.Quotient.mk ⟨z, hz⟩
    rw [← hL_eq_ΦΨ z, concreteH1_mk_eq_iff]
    have h := hurewicz_loop_chain_homologous lam loopOfSimplex (fun _ ↦ rfl) z
    rw [LinearMap.mem_ker.1 hz, map_zero, add_zero] at h
    exact h
  let eConcrete :
      Group.Abelianization (FundamentalGroup X x₀) ≃* Multiplicative (ConcreteH1 X) :=
    { toFun := φ
      invFun := fun y ↦ Additive.toMul (ψ (Multiplicative.toAdd y))
      left_inv := hleft
      right_inv := fun y ↦ by
        change Multiplicative.ofAdd
            (Multiplicative.toAdd (φ (Additive.toMul (ψ (Multiplicative.toAdd y))))) = y
        rw [hright]
        rfl
      map_mul' := map_mul φ }
  exact eConcrete.trans (singularHomologyOneEquivConcreteH1 X).symm.toAddEquiv.toMultiplicative

/-- Every simply connected space has trivial first integral singular homology. -/
theorem simplyConnected_trivialFirstHomology {X : Type u} [TopologicalSpace X]
    [SimplyConnectedSpace X] : TrivialFirstHomologySpace X := by
  obtain ⟨x₀⟩ := (inferInstance : PathConnectedSpace X).nonempty
  have : Subsingleton (Group.Abelianization (FundamentalGroup X x₀)) :=
    (Group.Abelianization.surjective_of (FundamentalGroup X x₀)).subsingleton
  have : Subsingleton (Multiplicative (SingularHomology ℤ X 1)) :=
    (hurewiczH1 x₀).symm.toEquiv.subsingleton
  exact ⟨Equiv.subsingleton (α := SingularHomology ℤ X 1)
    (β := Multiplicative (SingularHomology ℤ X 1)) Multiplicative.ofAdd⟩

/-- A path-connected space with abelian fundamental group and trivial first integral singular
homology is simply connected. -/
theorem pathConnected_abelianFundamentalGroup_trivialFirstHomology_simplyConnected
    {X : Type u} [TopologicalSpace X] [PathConnectedSpace X]
    [hAb : AbelianFundamentalGroupSpace X] [hH1 : TrivialFirstHomologySpace X] :
    SimplyConnectedSpace X := by
  obtain ⟨x₀⟩ := (inferInstance : PathConnectedSpace X).nonempty
  let : CommGroup (FundamentalGroup X x₀) :=
    { mul_comm := hAb.out x₀ }
  have : Subsingleton (SingularHomology ℤ X 1) := hH1.out
  have : Subsingleton (Multiplicative (SingularHomology ℤ X 1)) :=
    Equiv.subsingleton Multiplicative.toAdd
  have hAbSub : Subsingleton (Group.Abelianization (FundamentalGroup X x₀)) :=
    (hurewiczH1 x₀).toEquiv.subsingleton
  have hpi1 : Subsingleton (FundamentalGroup X x₀) := by
    let liftId : Group.Abelianization (FundamentalGroup X x₀) →* FundamentalGroup X x₀ :=
      Group.Abelianization.lift (MonoidHom.id _)
    refine ⟨fun a b ↦ ?_⟩
    have ha : liftId (Group.Abelianization.of a) = a :=
      Group.Abelianization.lift_apply_of (MonoidHom.id _) a
    have hb : liftId (Group.Abelianization.of b) = b :=
      Group.Abelianization.lift_apply_of (MonoidHom.id _) b
    rw [← ha, ← hb, hAbSub.elim (Group.Abelianization.of a) (Group.Abelianization.of b)]
  rw [simply_connected_iff_paths_homotopic]
  refine ⟨inferInstance, fun x y ↦ ⟨fun p₁ p₂ ↦ ?_⟩⟩
  refine Quotient.inductionOn₂ p₁ p₂ fun γ₁ γ₂ ↦ ?_
  let lam_x : Path x₀ x := PathConnectedSpace.somePath x₀ x
  let loop : Path x₀ x₀ := (lam_x.trans (γ₁.trans γ₂.symm)).trans lam_x.symm
  have hloop1 : FundamentalGroup.fromPath ⟦loop⟧ = 1 := hpi1.elim _ _
  have hq1 : (⟦loop⟧ : Path.Homotopic.Quotient x₀ x₀) = ⟦Path.refl x₀⟧ :=
    congrArg FundamentalGroup.toPath hloop1
  let qlam : Path.Homotopic.Quotient x₀ x := ⟦lam_x⟧
  let qγ₁ : Path.Homotopic.Quotient x y := ⟦γ₁⟧
  let qγ₂ : Path.Homotopic.Quotient x y := ⟦γ₂⟧
  let qrefl₀ : Path.Homotopic.Quotient x₀ x₀ := ⟦Path.refl x₀⟧
  let qreflₓ : Path.Homotopic.Quotient x x := ⟦Path.refl x⟧
  have h1 : (qlam.trans (qγ₁.trans qγ₂.symm)).trans qlam.symm = qrefl₀ := hq1
  have h2 : qlam.trans (qγ₁.trans qγ₂.symm) = qlam := by
    calc qlam.trans (qγ₁.trans qγ₂.symm)
        = ((qlam.trans (qγ₁.trans qγ₂.symm)).trans qlam.symm).trans qlam := by
          simp only [Path.Homotopic.Quotient.trans_assoc, Path.Homotopic.Quotient.symm_trans,
              Path.Homotopic.Quotient.trans_refl]
      _ = qrefl₀.trans qlam := by rw [h1]
      _ = qlam := Path.Homotopic.Quotient.refl_trans qlam
  have h3 : qγ₁.trans qγ₂.symm = qreflₓ := by
    calc qγ₁.trans qγ₂.symm
        = qlam.symm.trans (qlam.trans (qγ₁.trans qγ₂.symm)) := by
          simp only [← Path.Homotopic.Quotient.trans_assoc, Path.Homotopic.Quotient.symm_trans,
              Path.Homotopic.Quotient.refl_trans]
      _ = qlam.symm.trans qlam := by rw [h2]
      _ = qreflₓ := Path.Homotopic.Quotient.symm_trans qlam
  calc qγ₁
      = (qγ₁.trans qγ₂.symm).trans qγ₂ := by
        simp only [Path.Homotopic.Quotient.trans_assoc, Path.Homotopic.Quotient.symm_trans,
            Path.Homotopic.Quotient.trans_refl]
    _ = qreflₓ.trans qγ₂ := by rw [h3]
    _ = qγ₂ := Path.Homotopic.Quotient.refl_trans qγ₂

end HurewiczDegreeOne

end TopologyByExample
