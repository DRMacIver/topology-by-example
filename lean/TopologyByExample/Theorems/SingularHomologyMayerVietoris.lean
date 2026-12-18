/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyHurewicz
public import TopologyByExample.Theorems.SingularHomologySubdivision
public import Mathlib.Tactic.Linter.HaveILetI

/-!
# Mayer–Vietoris sequence and singular homology of spheres and tori

Mayer–Vietoris long exact sequence and singular homology computations for circles, spheres, and
tori, re-exporting Hurewicz and subdivision.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function CategoryTheory Limits AlgebraicTopology
open Convexity
open scoped Simplicial

namespace TopologyByExample

universe u v

/-! ### Mayer–Vietoris long exact sequence -/

section MayerVietoris

/-- Naturality of the degree-`0` augmentation map `singularHomologyZeroAug`. -/
theorem singularHomologyZeroAug_naturality (R : Type) [CommRing R] {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, Y)) (x : SingularHomology R X 0) :
    singularHomologyZeroAug R Y (singularHomologyMap R f 0 x) = singularHomologyZeroAug R X x := by
  let SX := TopCat.toSSet.obj (TopCat.of X)
  let SY := TopCat.toSSet.obj (TopCat.of Y)
  let φ : SX ⟶ SY := TopCat.toSSet.map (TopCat.ofHom f)
  let M : ModuleCat.{u} R := ModuleCat.of R (ULift.{u} R)
  have hmor :
      HomologicalComplex.homologyMap (SSet.chainComplexMap φ M) 0 ≫ SY.homology₀ε M =
        SX.homology₀ε M := by
    have hshape : (SX.chainComplex M).d 0 ((ComplexShape.down ℕ).next 0) = 0 :=
      (SX.chainComplex M).shape 0 _ (by simp)
    have : IsIso ((SX.chainComplex M).iCycles 0) :=
      ShortComplex.isIso_iCycles ((SX.chainComplex M).sc 0) hshape
    rw [← cancel_epi ((SX.chainComplex M).homologyπ 0),
      ← cancel_epi (inv ((SX.chainComplex M).iCycles 0))]
    apply SSet.chainComplex_hom_ext
    intro s
    have hlift : SX.ιChainComplex s ≫ inv ((SX.chainComplex M).iCycles 0) =
        (SX.chainComplex M).liftCycles (SX.ιChainComplex s) 0 (by simp) (by simp) := by
      rw [← cancel_mono ((SX.chainComplex M).iCycles 0), Category.assoc, IsIso.inv_hom_id,
        Category.comp_id, HomologicalComplex.liftCycles_i]
    calc SX.ιChainComplex s ≫ inv ((SX.chainComplex M).iCycles 0) ≫
            (SX.chainComplex M).homologyπ 0 ≫
            HomologicalComplex.homologyMap (SSet.chainComplexMap φ M) 0 ≫ SY.homology₀ε M
        = (SX.chainComplex M).liftCycles (SX.ιChainComplex s) 0 (by simp) (by simp) ≫
            ((SX.chainComplex M).homologyπ 0 ≫
              HomologicalComplex.homologyMap (SSet.chainComplexMap φ M) 0) ≫
            SY.homology₀ε M := by
          simp only [← Category.assoc, hlift]
      _ = (SX.chainComplex M).liftCycles (SX.ιChainComplex s) 0 (by simp) (by simp) ≫
            HomologicalComplex.cyclesMap (SSet.chainComplexMap φ M) 0 ≫
            (SY.chainComplex M).homologyπ 0 ≫ SY.homology₀ε M := by
          rw [HomologicalComplex.homologyπ_naturality]
          simp only [Category.assoc]
      _ = (SY.chainComplex M).liftCycles (SY.ιChainComplex (φ.app _ s)) 0 (by simp) (by simp) ≫
            (SY.chainComplex M).homologyπ 0 ≫ SY.homology₀ε M := by
          have hl : (SX.chainComplex M).liftCycles (SX.ιChainComplex s) 0 (by simp) (by simp) ≫
              HomologicalComplex.cyclesMap (SSet.chainComplexMap φ M) 0 =
              (SY.chainComplex M).liftCycles (SY.ιChainComplex (φ.app _ s)) 0
                (by simp) (by simp) := by
            rw [← cancel_mono ((SY.chainComplex M).iCycles 0), Category.assoc,
              HomologicalComplex.cyclesMap_i, HomologicalComplex.liftCycles_i_assoc,
              HomologicalComplex.liftCycles_i, SSet.ι_chainComplexMap_f]
          rw [← Category.assoc, hl]
      _ = 𝟙 M := SSet.liftCycles_ιChainComplex_homologyπ_homology₀ε SY M (φ.app _ s)
      _ = (SX.chainComplex M).liftCycles (SX.ιChainComplex s) 0 (by simp) (by simp) ≫
            (SX.chainComplex M).homologyπ 0 ≫ SX.homology₀ε M :=
          (SSet.liftCycles_ιChainComplex_homologyπ_homology₀ε SX M s).symm
      _ = SX.ιChainComplex s ≫ inv ((SX.chainComplex M).iCycles 0) ≫
            (SX.chainComplex M).homologyπ 0 ≫ SX.homology₀ε M := by
          simp only [← Category.assoc, hlift]
  have hx := congrArg
    (fun m : SingularHomology R X 0 ⟶ M ↦ ULift.moduleEquiv (R := R) (m x)) hmor
  change ULift.moduleEquiv (R := R)
    ((HomologicalComplex.homologyMap (SSet.chainComplexMap φ M) 0 ≫
    SY.homology₀ε M) x) = ULift.moduleEquiv (R := R) (SX.homology₀ε M x)
  exact hx

/-- Naturality of `singularHomologyIsoConcrete` with respect to continuous maps. -/
theorem singularHomologyIsoConcrete_naturality (R : Type) [CommRing R] {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, Y)) (n : ℕ) :
    ((singularHomologyFunctor (ModuleCat.{u} R) n).obj (ModuleCat.of R (ULift.{u} R))).map
        (TopCat.ofHom f) ≫ (singularHomologyIsoConcrete R Y n).hom =
      (singularHomologyIsoConcrete R X n).hom ≫
        HomologicalComplex.homologyMap (concreteSingularChainMap R f) n := by
  dsimp only [singularHomologyIsoConcrete, HomologicalComplex.homologyMapIso]
  change HomologicalComplex.homologyMap
      (((singularChainComplexFunctor (ModuleCat.{u} R)).obj
        (ModuleCat.of R (ULift.{u} R))).map (TopCat.ofHom f)) n ≫
      HomologicalComplex.homologyMap (singularChainComplexIsoConcrete R Y).hom n =
    HomologicalComplex.homologyMap (singularChainComplexIsoConcrete R X).hom n ≫
      HomologicalComplex.homologyMap (concreteSingularChainMap R f) n
  rw [← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp,
    singularChainComplexIsoConcrete_naturality]

/-- Product of two chain complexes of `R`-modules. -/
abbrev prodChainComplex {R : Type} [CommRing R] (K L : ChainComplex (ModuleCat.{u} R) ℕ) :
    ChainComplex (ModuleCat.{u} R) ℕ where
  X n := ModuleCat.of R (K.X n × L.X n)
  d i j := ModuleCat.ofHom ((K.d i j).hom.prodMap (L.d i j).hom)
  shape i j h := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    rintro ⟨a, b⟩
    apply Prod.ext
    · change (K.d i j).hom a = 0
      rw [K.shape i j h]; rfl
    · change (L.d i j).hom b = 0
      rw [L.shape i j h]; rfl
  d_comp_d' i j k _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    rintro ⟨a, b⟩
    apply Prod.ext
    · exact congrArg (fun m : K.X i ⟶ K.X k ↦ m a) (K.d_comp_d i j k)
    · exact congrArg (fun m : L.X i ⟶ L.X k ↦ m b) (L.d_comp_d i j k)

/-- First projection from `prodChainComplex K L` to `K`. -/
def prodChainFst {R : Type} [CommRing R] (K L : ChainComplex (ModuleCat.{u} R) ℕ) :
    prodChainComplex K L ⟶ K where
  f n := ModuleCat.ofHom (LinearMap.fst R (K.X n) (L.X n))
  comm' _ _ _ := by apply ModuleCat.hom_ext; apply LinearMap.ext; rintro ⟨a, b⟩; rfl

/-- Second projection from `prodChainComplex K L` to `L`. -/
def prodChainSnd {R : Type} [CommRing R] (K L : ChainComplex (ModuleCat.{u} R) ℕ) :
    prodChainComplex K L ⟶ L where
  f n := ModuleCat.ofHom (LinearMap.snd R (K.X n) (L.X n))
  comm' _ _ _ := by apply ModuleCat.hom_ext; apply LinearMap.ext; rintro ⟨a, b⟩; rfl

/-- First inclusion from `K` into `prodChainComplex K L`. -/
def prodChainInl {R : Type} [CommRing R] (K L : ChainComplex (ModuleCat.{u} R) ℕ) :
    K ⟶ prodChainComplex K L where
  f n := ModuleCat.ofHom (LinearMap.inl R (K.X n) (L.X n))
  comm' _ _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro a
    apply Prod.ext
    · rfl
    · simp only [ModuleCat.hom_comp, ConcreteCategory.hom_ofHom, LinearMap.coe_comp,
        LinearMap.coe_inl, Function.comp_apply, LinearMap.prodMap_apply, map_zero]

/-- Second inclusion from `L` into `prodChainComplex K L`. -/
def prodChainInr {R : Type} [CommRing R] (K L : ChainComplex (ModuleCat.{u} R) ℕ) :
    L ⟶ prodChainComplex K L where
  f n := ModuleCat.ofHom (LinearMap.inr R (K.X n) (L.X n))
  comm' _ _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro b
    apply Prod.ext
    · simp only [ModuleCat.hom_comp, ConcreteCategory.hom_ofHom, LinearMap.coe_comp,
        LinearMap.coe_inr, Function.comp_apply, LinearMap.prodMap_apply, map_zero]
    · rfl

private theorem prodChainInl_fst {R : Type} [CommRing R]
    (K L : ChainComplex (ModuleCat.{u} R) ℕ) :
    prodChainInl K L ≫ prodChainFst K L = 𝟙 K := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
  apply ModuleCat.hom_ext; apply LinearMap.ext; intro a; rfl

private theorem prodChainInl_snd {R : Type} [CommRing R]
    (K L : ChainComplex (ModuleCat.{u} R) ℕ) :
    prodChainInl K L ≫ prodChainSnd K L = 0 := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
  apply ModuleCat.hom_ext; apply LinearMap.ext; intro a; rfl

private theorem prodChainInr_fst {R : Type} [CommRing R]
    (K L : ChainComplex (ModuleCat.{u} R) ℕ) :
    prodChainInr K L ≫ prodChainFst K L = 0 := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
  apply ModuleCat.hom_ext; apply LinearMap.ext; intro b; rfl

private theorem prodChainInr_snd {R : Type} [CommRing R]
    (K L : ChainComplex (ModuleCat.{u} R) ℕ) :
    prodChainInr K L ≫ prodChainSnd K L = 𝟙 L := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
  apply ModuleCat.hom_ext; apply LinearMap.ext; intro b; rfl

private theorem prodChain_total {R : Type} [CommRing R]
    (K L : ChainComplex (ModuleCat.{u} R) ℕ) :
    prodChainFst K L ≫ prodChainInl K L + prodChainSnd K L ≫ prodChainInr K L =
      𝟙 (prodChainComplex K L) := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  rintro ⟨a, b⟩
  apply Prod.ext
  · simp only [prodChainFst, prodChainInl, prodChainSnd, prodChainInr,
      HomologicalComplex.add_f_apply, HomologicalComplex.comp_f, ModuleCat.hom_add,
      ModuleCat.hom_comp, ConcreteCategory.hom_ofHom, LinearMap.add_apply, LinearMap.coe_comp,
      LinearMap.coe_inl, LinearMap.coe_fst, Function.comp_apply, LinearMap.coe_inr,
      LinearMap.coe_snd, Prod.mk_add_mk, add_zero, zero_add, HomologicalComplex.id_f,
      ModuleCat.hom_id, LinearMap.id_coe, id_eq]
  · simp only [prodChainFst, prodChainInl, prodChainSnd, prodChainInr,
      HomologicalComplex.add_f_apply, HomologicalComplex.comp_f, ModuleCat.hom_add,
      ModuleCat.hom_comp, ConcreteCategory.hom_ofHom, LinearMap.add_apply, LinearMap.coe_comp,
      LinearMap.coe_inl, LinearMap.coe_fst, Function.comp_apply, LinearMap.coe_inr,
      LinearMap.coe_snd, Prod.mk_add_mk, add_zero, zero_add, HomologicalComplex.id_f,
      ModuleCat.hom_id, LinearMap.id_coe, id_eq]

/-- Linear equivalence between the homology of `prodChainComplex K L` and the product of
homologies `K.homology n × L.homology n`. -/
def prodChainComplexHomologyEquiv {R : Type} [CommRing R]
    (K L : ChainComplex (ModuleCat.{u} R) ℕ) (n : ℕ) :
    (prodChainComplex K L).homology n ≃ₗ[R] K.homology n × L.homology n where
  toFun x := (HomologicalComplex.homologyMap (prodChainFst K L) n x,
    HomologicalComplex.homologyMap (prodChainSnd K L) n x)
  map_add' x y := by simp only [map_add, Prod.mk_add_mk]
  map_smul' r x := by simp only [map_smul, RingHom.id_apply, Prod.smul_mk]
  invFun p := HomologicalComplex.homologyMap (prodChainInl K L) n p.1 +
    HomologicalComplex.homologyMap (prodChainInr K L) n p.2
  left_inv x := by
    have h := congrArg (fun m : (prodChainComplex K L).homology n ⟶ _ ↦ m x)
      (by rw [← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp,
          ← HomologicalComplex.homologyMap_add, prodChain_total,
          HomologicalComplex.homologyMap_id] :
        HomologicalComplex.homologyMap (prodChainFst K L) n ≫
            HomologicalComplex.homologyMap (prodChainInl K L) n +
          HomologicalComplex.homologyMap (prodChainSnd K L) n ≫
            HomologicalComplex.homologyMap (prodChainInr K L) n = 𝟙 _)
    simpa only [ModuleCat.hom_add, ModuleCat.hom_comp, LinearMap.add_apply, LinearMap.coe_comp,
        Function.comp_apply, ModuleCat.hom_id, LinearMap.id_coe, id_eq] using h
  right_inv p := by
    rcases p with ⟨a, b⟩
    ext
    · have h1 := congrArg (fun m : K.homology n ⟶ _ ↦ m a)
        (by rw [← HomologicalComplex.homologyMap_comp, prodChainInl_fst,
            HomologicalComplex.homologyMap_id] :
          HomologicalComplex.homologyMap (prodChainInl K L) n ≫
            HomologicalComplex.homologyMap (prodChainFst K L) n = 𝟙 _)
      have h2 := congrArg (fun m : L.homology n ⟶ _ ↦ m b)
        (by rw [← HomologicalComplex.homologyMap_comp, prodChainInr_fst,
            HomologicalComplex.homologyMap_zero] :
          HomologicalComplex.homologyMap (prodChainInr K L) n ≫
            HomologicalComplex.homologyMap (prodChainFst K L) n = 0)
      simp only [map_add]
      change (HomologicalComplex.homologyMap (prodChainInl K L) n ≫
          HomologicalComplex.homologyMap (prodChainFst K L) n) a +
        (HomologicalComplex.homologyMap (prodChainInr K L) n ≫
          HomologicalComplex.homologyMap (prodChainFst K L) n) b = a
      simpa only [ModuleCat.hom_comp, LinearMap.coe_comp, Function.comp_apply, ModuleCat.hom_id,
          LinearMap.id_coe, id_eq, ModuleCat.hom_zero, LinearMap.zero_apply,
          add_zero] using congrArg₂ (· + ·) h1 h2
    · have h1 := congrArg (fun m : K.homology n ⟶ _ ↦ m a)
        (by rw [← HomologicalComplex.homologyMap_comp, prodChainInl_snd,
            HomologicalComplex.homologyMap_zero] :
          HomologicalComplex.homologyMap (prodChainInl K L) n ≫
            HomologicalComplex.homologyMap (prodChainSnd K L) n = 0)
      have h2 := congrArg (fun m : L.homology n ⟶ _ ↦ m b)
        (by rw [← HomologicalComplex.homologyMap_comp, prodChainInr_snd,
            HomologicalComplex.homologyMap_id] :
          HomologicalComplex.homologyMap (prodChainInr K L) n ≫
            HomologicalComplex.homologyMap (prodChainSnd K L) n = 𝟙 _)
      simp only [map_add]
      change (HomologicalComplex.homologyMap (prodChainInl K L) n ≫
          HomologicalComplex.homologyMap (prodChainSnd K L) n) a +
        (HomologicalComplex.homologyMap (prodChainInr K L) n ≫
          HomologicalComplex.homologyMap (prodChainSnd K L) n) b = b
      simpa only [ModuleCat.hom_comp, LinearMap.coe_comp, Function.comp_apply, ModuleCat.hom_zero,
          LinearMap.zero_apply, ModuleCat.hom_id, LinearMap.id_coe, id_eq,
          zero_add] using congrArg₂ (· + ·) h1 h2

/-- Inclusion `U ∩ V → U` as a continuous map. -/
def mvInclUVToU {X : Type u} [TopologicalSpace X] (U V : Set X) :
    C((U ∩ V : Set X), (U : Set X)) :=
  ⟨Set.inclusion Set.inter_subset_left, continuous_inclusion Set.inter_subset_left⟩

/-- Inclusion `U ∩ V → V` as a continuous map. -/
def mvInclUVToV {X : Type u} [TopologicalSpace X] (U V : Set X) :
    C((U ∩ V : Set X), (V : Set X)) :=
  ⟨Set.inclusion Set.inter_subset_right, continuous_inclusion Set.inter_subset_right⟩

/-- Inclusion `U → X` as a continuous map. -/
def mvInclUToX {X : Type u} [TopologicalSpace X] (U : Set X) : C((U : Set X), X) :=
  ⟨Subtype.val, continuous_subtypeVal⟩

/-- Inclusion `V → X` as a continuous map. -/
def mvInclVToX {X : Type u} [TopologicalSpace X] (V : Set X) : C((V : Set X), X) :=
  ⟨Subtype.val, continuous_subtypeVal⟩

private theorem concreteMapChain_injective (R : Type) [CommRing R] {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {f : C(X, Y)} (hf : Function.Injective f) (n : ℕ) :
    Function.Injective (concreteMapChain R f n) := by
  have hcomp : Function.Injective (fun s : C(StdSimplex ℝ (Fin (n + 1)), X) ↦ f.comp s) := by
    intro s₁ s₂ h
    ext t
    exact hf (congrArg (fun g : C(_, Y) ↦ g t) h)
  intro a b hab
  ext s
  have h1 := congrArg (fun c : ConcreteChain R Y n ↦ c (f.comp s)) hab
  change Finsupp.mapDomain (fun t ↦ f.comp t) a (f.comp s) =
    Finsupp.mapDomain (fun t ↦ f.comp t) b (f.comp s) at h1
  rwa [Finsupp.mapDomain_apply_of_injective hcomp,
    Finsupp.mapDomain_apply_of_injective hcomp] at h1

/-- Inclusion of singular chains on `U` into `{U, V}`-small chains on `X`. -/
def smallMapFromU (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) : ConcreteChain R (U : Set X) n →ₗ[R] SmallChain R U V n :=
  Finsupp.lmapDomain R R fun s ↦
    ⟨(mvInclUToX U).comp s, Or.inl (by rintro _ ⟨t, rfl⟩; exact (s t).property)⟩

/-- Inclusion of singular chains on `V` into `{U, V}`-small chains on `X`. -/
def smallMapFromV (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) : ConcreteChain R (V : Set X) n →ₗ[R] SmallChain R U V n :=
  Finsupp.lmapDomain R R fun s ↦
    ⟨(mvInclVToX V).comp s, Or.inr (by rintro _ ⟨t, rfl⟩; exact (s t).property)⟩

private theorem smallChainIncl_comp_smallMapFromU (R : Type) [CommRing R] {X : Type u}
    [TopologicalSpace X] (U V : Set X) (n : ℕ) :
    (smallChainIncl R U V n).comp (smallMapFromU R U V n) =
      concreteMapChain R (mvInclUToX U) n := by
  apply Finsupp.lhom_ext'
  intro s
  apply LinearMap.ext
  intro r
  simp only [smallChainIncl, smallMapFromU, LinearMap.coe_comp, Function.comp_apply,
      Finsupp.lsingle_apply, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, concreteMapChain]

private theorem smallChainIncl_comp_smallMapFromV (R : Type) [CommRing R] {X : Type u}
    [TopologicalSpace X] (U V : Set X) (n : ℕ) :
    (smallChainIncl R U V n).comp (smallMapFromV R U V n) =
      concreteMapChain R (mvInclVToX V) n := by
  apply Finsupp.lhom_ext'
  intro s
  apply LinearMap.ext
  intro r
  simp only [smallChainIncl, smallMapFromV, LinearMap.coe_comp, Function.comp_apply,
      Finsupp.lsingle_apply, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, concreteMapChain]

private theorem smallMapFromU_injective (R : Type) [CommRing R] {X : Type u}
    [TopologicalSpace X] (U V : Set X) (n : ℕ) :
    Function.Injective (smallMapFromU R U V n) := by
  intro a b hab
  apply concreteMapChain_injective R (f := mvInclUToX U) Subtype.val_injective n
  rw [← smallChainIncl_comp_smallMapFromU R U V n]
  simp only [LinearMap.comp_apply, hab]

private theorem smallMapFromV_injective (R : Type) [CommRing R] {X : Type u}
    [TopologicalSpace X] (U V : Set X) (n : ℕ) :
    Function.Injective (smallMapFromV R U V n) := by
  intro a b hab
  apply concreteMapChain_injective R (f := mvInclVToX V) Subtype.val_injective n
  rw [← smallChainIncl_comp_smallMapFromV R U V n]
  simp only [LinearMap.comp_apply, hab]

/-- Chain map from concrete singular chains on `U` into `{U, V}`-small chains on `X`. -/
def smallMapFromUChainMap (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) :
    concreteSingularChainComplex R (U : Set X) ⟶ smallSingularChainComplex R U V where
  f n := ModuleCat.ofHom (smallMapFromU R U V n)
  comm' i j hij := by
    have hij' : j + 1 = i := hij
    subst hij'
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro a
    apply smallChainIncl_injective R U V j
    simp only [ModuleCat.hom_comp, LinearMap.comp_apply, ModuleCat.hom_ofHom]
    change ((smallChainIncl R U V j).comp (smallBoundary R U V j)) (smallMapFromU R U V (j + 1) a) =
      ((smallChainIncl R U V j).comp (smallMapFromU R U V j)) (concreteBoundary R (U : Set X) j a)
    rw [smallChainIncl_comp_smallBoundary, smallChainIncl_comp_smallMapFromU,
      LinearMap.comp_apply,
      show smallChainIncl R U V (j + 1) (smallMapFromU R U V (j + 1) a) =
        concreteMapChain R (mvInclUToX U) (j + 1) a from
        LinearMap.congr_fun (smallChainIncl_comp_smallMapFromU R U V (j + 1)) a]
    exact LinearMap.congr_fun (concreteBoundary_comp_mapChain R (mvInclUToX U) j) a

/-- Chain map from concrete singular chains on `V` into `{U, V}`-small chains on `X`. -/
def smallMapFromVChainMap (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) :
    concreteSingularChainComplex R (V : Set X) ⟶ smallSingularChainComplex R U V where
  f n := ModuleCat.ofHom (smallMapFromV R U V n)
  comm' i j hij := by
    have hij' : j + 1 = i := hij
    subst hij'
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro a
    apply smallChainIncl_injective R U V j
    simp only [ModuleCat.hom_comp, LinearMap.comp_apply, ModuleCat.hom_ofHom]
    change ((smallChainIncl R U V j).comp (smallBoundary R U V j)) (smallMapFromV R U V (j + 1) a) =
      ((smallChainIncl R U V j).comp (smallMapFromV R U V j)) (concreteBoundary R (V : Set X) j a)
    rw [smallChainIncl_comp_smallBoundary, smallChainIncl_comp_smallMapFromV,
      LinearMap.comp_apply,
      show smallChainIncl R U V (j + 1) (smallMapFromV R U V (j + 1) a) =
        concreteMapChain R (mvInclVToX V) (j + 1) a from
        LinearMap.congr_fun (smallChainIncl_comp_smallMapFromV R U V (j + 1)) a]
    exact LinearMap.congr_fun (concreteBoundary_comp_mapChain R (mvInclVToX V) j) a

private theorem smallMapFromUChainMap_comp_incl (R : Type) [CommRing R] {X : Type u}
    [TopologicalSpace X] (U V : Set X) :
    smallMapFromUChainMap R U V ≫ smallChainInclusion R U V =
      concreteSingularChainMap R (mvInclUToX U) := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
  apply ModuleCat.hom_ext
  exact smallChainIncl_comp_smallMapFromU R U V n

private theorem smallMapFromVChainMap_comp_incl (R : Type) [CommRing R] {X : Type u}
    [TopologicalSpace X] (U V : Set X) :
    smallMapFromVChainMap R U V ≫ smallChainInclusion R U V =
      concreteSingularChainMap R (mvInclVToX V) := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
  apply ModuleCat.hom_ext
  exact smallChainIncl_comp_smallMapFromV R U V n

/-- The Mayer–Vietoris short exact complex of chain complexes
`0 ⟶ C_*(U ∩ V) ⟶ C_*(U) × C_*(V) ⟶ C_*^{U,V}(X) ⟶ 0`. -/
abbrev mayerVietorisShortComplex (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) : ShortComplex (ChainComplex (ModuleCat.{u} R) ℕ) where
  X₁ := concreteSingularChainComplex R (U ∩ V : Set X)
  X₂ := prodChainComplex (concreteSingularChainComplex R (U : Set X))
    (concreteSingularChainComplex R (V : Set X))
  X₃ := smallSingularChainComplex R U V
  f := concreteSingularChainMap R (mvInclUVToU U V) ≫ prodChainInl _ _ -
    concreteSingularChainMap R (mvInclUVToV U V) ≫ prodChainInr _ _
  g := prodChainFst _ _ ≫ smallMapFromUChainMap R U V +
    prodChainSnd _ _ ≫ smallMapFromVChainMap R U V
  zero := by
    rw [Preadditive.sub_comp, Preadditive.comp_add, Preadditive.comp_add,
      Category.assoc, Category.assoc, Category.assoc, Category.assoc,
      ← Category.assoc (prodChainInl _ _), ← Category.assoc (prodChainInl _ _),
      ← Category.assoc (prodChainInr _ _), ← Category.assoc (prodChainInr _ _),
      prodChainInl_fst, prodChainInl_snd, prodChainInr_fst, prodChainInr_snd,
      Category.id_comp, Limits.zero_comp, Limits.comp_zero, add_zero,
      Limits.zero_comp, Limits.comp_zero, zero_add, Category.id_comp]
    rw [sub_eq_zero]
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro c
    apply smallChainIncl_injective R U V n
    have hcomp1 : (mvInclUToX U).comp (mvInclUVToU U V) =
        (mvInclVToX V).comp (mvInclUVToV U V) := rfl
    change smallChainIncl R U V n
        (smallMapFromU R U V n (concreteMapChain R (mvInclUVToU U V) n c)) =
      smallChainIncl R U V n
        (smallMapFromV R U V n (concreteMapChain R (mvInclUVToV U V) n c))
    rw [show smallChainIncl R U V n (smallMapFromU R U V n _) =
        concreteMapChain R (mvInclUToX U) n (concreteMapChain R (mvInclUVToU U V) n c) from
        LinearMap.congr_fun (smallChainIncl_comp_smallMapFromU R U V n) _,
      show smallChainIncl R U V n (smallMapFromV R U V n _) =
        concreteMapChain R (mvInclVToX V) n (concreteMapChain R (mvInclUVToV U V) n c) from
        LinearMap.congr_fun (smallChainIncl_comp_smallMapFromV R U V n) _,
      ← LinearMap.comp_apply, ← LinearMap.comp_apply,
      ← concreteMapChain_comp, ← concreteMapChain_comp, hcomp1]

/-- The Mayer–Vietoris short complex of chain complexes is short exact. -/
theorem mayerVietorisShortExact (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) : (mayerVietorisShortComplex R U V).ShortExact := by
  classical
  apply HomologicalComplex.shortExact_of_degreewise_shortExact
  intro n
  apply ModuleCat.shortComplex_shortExact
  · -- Exactness at `C_n(U) × C_n(V)`.
    intro ⟨a, b⟩
    constructor
    · intro hgab
      have hab_eq : smallMapFromU R U V n a = -smallMapFromV R U V n b :=
        eq_neg_of_add_eq_zero_left hgab
      have hinc_eq : concreteMapChain R (mvInclUToX U) n a =
          -concreteMapChain R (mvInclVToX V) n b := by
        have h := congrArg (smallChainIncl R U V n) hab_eq
        rw [map_neg,
          show smallChainIncl R U V n (smallMapFromU R U V n a) =
            concreteMapChain R (mvInclUToX U) n a from
            LinearMap.congr_fun (smallChainIncl_comp_smallMapFromU R U V n) a,
          show smallChainIncl R U V n (smallMapFromV R U V n b) =
            concreteMapChain R (mvInclVToX V) n b from
            LinearMap.congr_fun (smallChainIncl_comp_smallMapFromV R U V n) b] at h
        exact h
      have hinjU : Function.Injective
          (fun s : C(StdSimplex ℝ (Fin (n + 1)), (U : Set X)) ↦ (mvInclUToX U).comp s) := by
        intro s₁ s₂ h
        ext t
        exact congrArg (fun g : C(_, X) ↦ g t) h
      have hsuppV : ∀ s ∈ a.support, ∀ t, (s t).val ∈ V := by
        intro s hs
        have hne : concreteMapChain R (mvInclUToX U) n a ((mvInclUToX U).comp s) ≠ 0 := by
          change Finsupp.mapDomain (fun u ↦ (mvInclUToX U).comp u) a ((mvInclUToX U).comp s) ≠ 0
          rw [Finsupp.mapDomain_apply_of_injective hinjU]
          exact Finsupp.mem_support_iff.mp hs
        rw [hinc_eq] at hne
        have hne' : concreteMapChain R (mvInclVToX V) n b ((mvInclUToX U).comp s) ≠ 0 := by
          simpa only [ne_eq, Finsupp.coe_neg, Pi.neg_apply, neg_eq_zero] using hne
        have hmem : (mvInclUToX U).comp s ∈ (concreteMapChain R (mvInclVToX V) n b).support :=
          Finsupp.mem_support_iff.mpr hne'
        obtain ⟨sV, _, hsV⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hmem)
        intro t
        have ht : (sV t).val = (s t).val := congrArg (fun g : C(_, X) ↦ g t) hsV
        exact ht ▸ (sV t).property
      have hinjUV : Function.Injective
          (fun s : C(StdSimplex ℝ (Fin (n + 1)), (U ∩ V : Set X)) ↦
            (mvInclUVToU U V).comp s) := by
        intro s₁ s₂ h
        ext t
        exact congrArg (fun g : C(_, (U : Set X)) ↦ (g t).val) h
      let c : ConcreteChain R (U ∩ V : Set X) n :=
        Finsupp.comapDomain (fun s ↦ (mvInclUVToU U V).comp s) a hinjUV.injOn
      refine ⟨c, ?_⟩
      have hca : concreteMapChain R (mvInclUVToU U V) n c = a := by
        ext s
        by_cases hs : s ∈ a.support
        · let sUV : C(StdSimplex ℝ (Fin (n + 1)), (U ∩ V : Set X)) :=
            ⟨fun t ↦ ⟨(s t).val, (s t).property, hsuppV s hs t⟩,
              Continuous.subtype_mk (continuous_subtypeVal.comp s.continuous) _⟩
          have hs_eq : s = (mvInclUVToU U V).comp sUV := by ext t; rfl
          rw [hs_eq]
          change Finsupp.mapDomain (fun u ↦ (mvInclUVToU U V).comp u) c
              ((mvInclUVToU U V).comp sUV) = a ((mvInclUVToU U V).comp sUV)
          rw [Finsupp.mapDomain_apply_of_injective hinjUV]
          exact Finsupp.comapDomain_apply _ _ _ _
        · have ha0 : a s = 0 := Finsupp.notMem_support_iff.mp hs
          rw [ha0]
          by_contra hne
          have hmem : s ∈ (concreteMapChain R (mvInclUVToU U V) n c).support :=
            Finsupp.mem_support_iff.mpr hne
          obtain ⟨sUV, hsUV, hEq⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hmem)
          have hc0 : c sUV = 0 := by
            change Finsupp.comapDomain (fun u ↦ (mvInclUVToU U V).comp u) a hinjUV.injOn sUV = 0
            rw [Finsupp.comapDomain_apply, hEq, ha0]
          exact Finsupp.mem_support_iff.mp hsUV hc0
      have hcb : -concreteMapChain R (mvInclUVToV U V) n c = b := by
        apply smallMapFromV_injective R U V n
        have hzero : smallMapFromU R U V n (concreteMapChain R (mvInclUVToU U V) n c) +
            smallMapFromV R U V n (-concreteMapChain R (mvInclUVToV U V) n c) = 0 := by
          have hz := congrArg (fun m : (mayerVietorisShortComplex R U V).X₁.X n ⟶ _ ↦ m c)
            (congrArg (fun h ↦ h.f n) (mayerVietorisShortComplex R U V).zero)
          simpa [prodChainInl, prodChainInr, prodChainFst, prodChainSnd,
            smallMapFromUChainMap, smallMapFromVChainMap] using hz
        rw [hca] at hzero
        exact add_left_cancel (hzero.trans hgab.symm)
      apply Prod.ext
      · simpa only [ShortComplex.map_X₁, HomologicalComplex.eval_obj, ShortComplex.map_X₂,
          ShortComplex.map_f, prodChainInl, prodChainInr, HomologicalComplex.eval_map,
          HomologicalComplex.sub_f_apply, HomologicalComplex.comp_f, concreteSingularChainMap_f,
          ModuleCat.hom_sub, ModuleCat.hom_comp, ConcreteCategory.hom_ofHom, LinearMap.sub_apply,
          LinearMap.coe_comp, LinearMap.coe_inl, Function.comp_apply, LinearMap.coe_inr,
          Prod.mk_sub_mk, sub_zero, zero_sub] using hca
      · simpa only [ShortComplex.map_X₁, HomologicalComplex.eval_obj, ShortComplex.map_X₂,
          ShortComplex.map_f, prodChainInl, prodChainInr, HomologicalComplex.eval_map,
          HomologicalComplex.sub_f_apply, HomologicalComplex.comp_f, concreteSingularChainMap_f,
          ModuleCat.hom_sub, ModuleCat.hom_comp, ConcreteCategory.hom_ofHom, LinearMap.sub_apply,
          LinearMap.coe_comp, LinearMap.coe_inl, Function.comp_apply, LinearMap.coe_inr,
          Prod.mk_sub_mk, sub_zero, zero_sub] using hcb
    · rintro ⟨c, hc⟩
      rw [← hc]
      exact congrArg (fun m : (mayerVietorisShortComplex R U V).X₁.X n ⟶ _ ↦ m c)
        (congrArg (fun h ↦ h.f n) (mayerVietorisShortComplex R U V).zero)
  · -- Injectivity of `f_n`.
    intro c₁ c₂ h
    have h1 : concreteMapChain R (mvInclUVToU U V) n c₁ =
        concreteMapChain R (mvInclUVToU U V) n c₂ := by
      have hf := congrArg Prod.fst h
      simpa only [ShortComplex.map_X₁, HomologicalComplex.eval_obj, ShortComplex.map_X₂,
          ShortComplex.map_f, prodChainInl, prodChainInr, HomologicalComplex.eval_map,
          HomologicalComplex.sub_f_apply, HomologicalComplex.comp_f, concreteSingularChainMap_f,
          ModuleCat.hom_sub, ModuleCat.hom_comp, ConcreteCategory.hom_ofHom, LinearMap.sub_apply,
          LinearMap.coe_comp, LinearMap.coe_inl, Function.comp_apply, LinearMap.coe_inr,
          Prod.mk_sub_mk, sub_zero, zero_sub] using hf
    exact concreteMapChain_injective R (f := mvInclUVToU U V)
      (Set.inclusion_injective Set.inter_subset_left) n h1
  · -- Surjectivity of `g_n`.
    intro z
    refine Finsupp.induction_linear z ⟨(0, 0), by simp [prodChainFst, prodChainSnd]⟩
      (fun z₁ z₂ ⟨p₁, hp₁⟩ ⟨p₂, hp₂⟩ ↦
        ⟨p₁ + p₂, by rw [map_add, hp₁, hp₂]⟩) ?_
    intro ⟨s, hs⟩ r
    rcases hs with hsU | hsV
    · let sU : C(StdSimplex ℝ (Fin (n + 1)), (U : Set X)) :=
        ⟨fun t ↦ ⟨s t, hsU (Set.mem_range_self t)⟩, Continuous.subtype_mk s.continuous _⟩
      refine ⟨(Finsupp.single sU r, 0), ?_⟩
      change smallMapFromU R U V n (Finsupp.single sU r) + smallMapFromV R U V n 0 =
        Finsupp.single ⟨s, Or.inl hsU⟩ r
      simp only [map_zero, add_zero, smallMapFromU, Finsupp.lmapDomain_apply,
        Finsupp.mapDomain_single]
      rfl
    · let sV : C(StdSimplex ℝ (Fin (n + 1)), (V : Set X)) :=
        ⟨fun t ↦ ⟨s t, hsV (Set.mem_range_self t)⟩, Continuous.subtype_mk s.continuous _⟩
      refine ⟨(0, Finsupp.single sV r), ?_⟩
      change smallMapFromU R U V n 0 + smallMapFromV R U V n (Finsupp.single sV r) =
        Finsupp.single ⟨s, Or.inr hsV⟩ r
      simp only [map_zero, zero_add, smallMapFromV, Finsupp.lmapDomain_apply,
        Finsupp.mapDomain_single]
      rfl

/-- First map in the Mayer–Vietoris sequence:
`H_n(U ∩ V; R) →ₗ[R] H_n(U; R) × H_n(V; R)`, sending `x ↦ (i₁_* x, -i₂_* x)`. -/
def mayerVietorisIn (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) :
    SingularHomology R (U ∩ V : Set X) n →ₗ[R]
      SingularHomology R (U : Set X) n × SingularHomology R (V : Set X) n :=
  (singularHomologyMap R (mvInclUVToU U V) n).hom.prod
    (-(singularHomologyMap R (mvInclUVToV U V) n).hom)

/-- Evaluation formula for `mayerVietorisIn`. -/
@[simp]
theorem mayerVietorisIn_apply (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) (x : SingularHomology R (U ∩ V : Set X) n) :
    mayerVietorisIn R U V n x =
      (singularHomologyMap R (mvInclUVToU U V) n x,
        -singularHomologyMap R (mvInclUVToV U V) n x) :=
  rfl

/-- Second map in the Mayer–Vietoris sequence:
`H_n(U; R) × H_n(V; R) →ₗ[R] H_n(X; R)`, sending `(a, b) ↦ j₁_* a + j₂_* b`. -/
def mayerVietorisOut (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) :
    SingularHomology R (U : Set X) n × SingularHomology R (V : Set X) n →ₗ[R]
      SingularHomology R X n :=
  (singularHomologyMap R (mvInclUToX U) n).hom.coprod
    (singularHomologyMap R (mvInclVToX V) n).hom

/-- Evaluation formula for `mayerVietorisOut`. -/
@[simp]
theorem mayerVietorisOut_apply (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) (a : SingularHomology R (U : Set X) n)
    (b : SingularHomology R (V : Set X) n) :
    mayerVietorisOut R U V n (a, b) =
      singularHomologyMap R (mvInclUToX U) n a + singularHomologyMap R (mvInclVToX V) n b :=
  rfl

private def mvEquivX₁ (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) :
    SingularHomology R (U ∩ V : Set X) n ≃ₗ[R]
      (mayerVietorisShortComplex R U V).X₁.homology n :=
  (singularHomologyIsoConcrete R (U ∩ V : Set X) n).toLinearEquiv

private def mvEquivX₂ (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) :
    (SingularHomology R (U : Set X) n × SingularHomology R (V : Set X) n) ≃ₗ[R]
      (mayerVietorisShortComplex R U V).X₂.homology n :=
  ((singularHomologyIsoConcrete R (U : Set X) n).toLinearEquiv.prodCongr
    (singularHomologyIsoConcrete R (V : Set X) n).toLinearEquiv).trans
    (prodChainComplexHomologyEquiv _ _ n).symm

private def mvEquivX₃ (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ) (n : ℕ) :
    SingularHomology R X n ≃ₗ[R] (mayerVietorisShortComplex R U V).X₃.homology n :=
  haveI : IsIso (HomologicalComplex.homologyMap (smallChainInclusion R U V) n) :=
    isIso_smallChainInclusion_homology R hU hV hUV n
  (singularHomologyIsoConcrete R X n).toLinearEquiv.trans
    (asIso (HomologicalComplex.homologyMap (smallChainInclusion R U V) n)).symm.toLinearEquiv

/-- Connecting homomorphism `δ : H_{n+1}(X; R) →ₗ[R] H_n(U ∩ V; R)` in the Mayer–Vietoris
long exact sequence for an open cover `U ∪ V = Set.univ`. -/
def mayerVietorisBoundary (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ) (n : ℕ) :
    SingularHomology R X (n + 1) →ₗ[R] SingularHomology R (U ∩ V : Set X) n :=
  haveI : IsIso (HomologicalComplex.homologyMap (smallChainInclusion R U V) (n + 1)) :=
    isIso_smallChainInclusion_homology R hU hV hUV (n + 1)
  ((singularHomologyIsoConcrete R (U ∩ V : Set X) n).symm.toLinearEquiv.toLinearMap.comp
    ((mayerVietorisShortExact R U V).δ (n + 1) n (by simp)).hom).comp
    (((singularHomologyIsoConcrete R X (n + 1)).toLinearEquiv.trans
      (asIso (HomologicalComplex.homologyMap (smallChainInclusion R U V)
        (n + 1))).symm.toLinearEquiv).toLinearMap)

private theorem mvEquiv_comm_f (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    (U V : Set X) (n : ℕ) (x : SingularHomology R (U ∩ V : Set X) n) :
    mvEquivX₂ R U V n (mayerVietorisIn R U V n x) =
      HomologicalComplex.homologyMap (mayerVietorisShortComplex R U V).f n
        (mvEquivX₁ R U V n x) := by
  have h1 : (singularHomologyIsoConcrete R (U : Set X) n).hom
      (singularHomologyMap R (mvInclUVToU U V) n x) =
      HomologicalComplex.homologyMap (concreteSingularChainMap R (mvInclUVToU U V)) n
        ((singularHomologyIsoConcrete R (U ∩ V : Set X) n).hom x) :=
    congrArg (fun m ↦ m x) (singularHomologyIsoConcrete_naturality R (mvInclUVToU U V) n)
  have h2 : (singularHomologyIsoConcrete R (V : Set X) n).hom
      (singularHomologyMap R (mvInclUVToV U V) n x) =
      HomologicalComplex.homologyMap (concreteSingularChainMap R (mvInclUVToV U V)) n
        ((singularHomologyIsoConcrete R (U ∩ V : Set X) n).hom x) :=
    congrArg (fun m ↦ m x) (singularHomologyIsoConcrete_naturality R (mvInclUVToV U V) n)
  dsimp only [mvEquivX₂, mvEquivX₁, mayerVietorisShortComplex]
  rw [LinearEquiv.trans_apply, LinearEquiv.prodCongr_apply]
  simp only [mayerVietorisIn_apply, Iso.toLinearEquiv_apply, map_neg, h1, h2]
  change HomologicalComplex.homologyMap (prodChainInl _ _) n
      (HomologicalComplex.homologyMap (concreteSingularChainMap R (mvInclUVToU U V)) n _) +
    HomologicalComplex.homologyMap (prodChainInr _ _) n
      (-HomologicalComplex.homologyMap (concreteSingularChainMap R (mvInclUVToV U V)) n _) = _
  rw [map_neg, ← sub_eq_add_neg]
  have hmap :
      HomologicalComplex.homologyMap
        (concreteSingularChainMap R (mvInclUVToU U V) ≫ prodChainInl _ _ -
          concreteSingularChainMap R (mvInclUVToV U V) ≫ prodChainInr _ _) n =
      HomologicalComplex.homologyMap (concreteSingularChainMap R (mvInclUVToU U V)) n ≫
        HomologicalComplex.homologyMap (prodChainInl _ _) n -
      HomologicalComplex.homologyMap (concreteSingularChainMap R (mvInclUVToV U V)) n ≫
        HomologicalComplex.homologyMap (prodChainInr _ _) n := by
    rw [sub_eq_add_neg, HomologicalComplex.homologyMap_add, HomologicalComplex.homologyMap_neg,
      HomologicalComplex.homologyMap_comp, HomologicalComplex.homologyMap_comp, ← sub_eq_add_neg]
  rw [hmap]
  rfl

private theorem mvEquiv_comm_g (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ) (n : ℕ)
    (p : SingularHomology R (U : Set X) n × SingularHomology R (V : Set X) n) :
    mvEquivX₃ R hU hV hUV n (mayerVietorisOut R U V n p) =
      HomologicalComplex.homologyMap (mayerVietorisShortComplex R U V).g n
        (mvEquivX₂ R U V n p) := by
  have : IsIso (HomologicalComplex.homologyMap (smallChainInclusion R U V) n) :=
    isIso_smallChainInclusion_homology R hU hV hUV n
  apply (asIso
    (HomologicalComplex.homologyMap (smallChainInclusion R U V) n)).toLinearEquiv.injective
  rcases p with ⟨a, b⟩
  have h1 : (singularHomologyIsoConcrete R X n).hom
      (singularHomologyMap R (mvInclUToX U) n a) =
      HomologicalComplex.homologyMap (concreteSingularChainMap R (mvInclUToX U)) n
        ((singularHomologyIsoConcrete R (U : Set X) n).hom a) :=
    congrArg (fun m ↦ m a) (singularHomologyIsoConcrete_naturality R (mvInclUToX U) n)
  have h2 : (singularHomologyIsoConcrete R X n).hom
      (singularHomologyMap R (mvInclVToX V) n b) =
      HomologicalComplex.homologyMap (concreteSingularChainMap R (mvInclVToX V)) n
        ((singularHomologyIsoConcrete R (V : Set X) n).hom b) :=
    congrArg (fun m ↦ m b) (singularHomologyIsoConcrete_naturality R (mvInclVToX V) n)
  have hLHS :
      (asIso (HomologicalComplex.homologyMap (smallChainInclusion R U V) n)).toLinearEquiv
        (mvEquivX₃ R hU hV hUV n (mayerVietorisOut R U V n (a, b))) =
      HomologicalComplex.homologyMap (concreteSingularChainMap R (mvInclUToX U)) n
        ((singularHomologyIsoConcrete R (U : Set X) n).hom a) +
      HomologicalComplex.homologyMap (concreteSingularChainMap R (mvInclVToX V)) n
        ((singularHomologyIsoConcrete R (V : Set X) n).hom b) := by
    dsimp only [mvEquivX₃]
    rw [LinearEquiv.trans_apply]
    simp only [Iso.toLinearEquiv_apply, Iso.symm_hom, Iso.inv_hom_id_apply,
      mayerVietorisOut_apply, map_add, h1, h2]
  rw [hLHS]
  have hcomp :
      HomologicalComplex.homologyMap (mayerVietorisShortComplex R U V).g n ≫
        HomologicalComplex.homologyMap (smallChainInclusion R U V) n =
      HomologicalComplex.homologyMap (prodChainFst _ _) n ≫
        HomologicalComplex.homologyMap (concreteSingularChainMap R (mvInclUToX U)) n +
      HomologicalComplex.homologyMap (prodChainSnd _ _) n ≫
        HomologicalComplex.homologyMap (concreteSingularChainMap R (mvInclVToX V)) n := by
    rw [← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp,
      ← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_add]
    congr 1
    dsimp only [mayerVietorisShortComplex]
    rw [Preadditive.add_comp, Category.assoc, Category.assoc,
      smallMapFromUChainMap_comp_incl, smallMapFromVChainMap_comp_incl]
  have hRHS := congrArg (fun m ↦ m (mvEquivX₂ R U V n (a, b))) hcomp
  have hp : prodChainComplexHomologyEquiv _ _ n (mvEquivX₂ R U V n (a, b)) =
      ((singularHomologyIsoConcrete R (U : Set X) n).hom a,
        (singularHomologyIsoConcrete R (V : Set X) n).hom b) := by
    dsimp only [mvEquivX₂]
    rw [LinearEquiv.trans_apply, LinearEquiv.apply_symm_apply]
    rfl
  have hfst : HomologicalComplex.homologyMap (prodChainFst _ _) n (mvEquivX₂ R U V n (a, b)) =
      (singularHomologyIsoConcrete R (U : Set X) n).hom a := congrArg Prod.fst hp
  have hsnd : HomologicalComplex.homologyMap (prodChainSnd _ _) n (mvEquivX₂ R U V n (a, b)) =
      (singularHomologyIsoConcrete R (V : Set X) n).hom b := congrArg Prod.snd hp
  change _ = (HomologicalComplex.homologyMap (mayerVietorisShortComplex R U V).g n ≫
    HomologicalComplex.homologyMap (smallChainInclusion R U V) n) (mvEquivX₂ R U V n (a, b))
  rw [hRHS]
  change _ = HomologicalComplex.homologyMap (concreteSingularChainMap R (mvInclUToX U)) n
      (HomologicalComplex.homologyMap (prodChainFst _ _) n (mvEquivX₂ R U V n (a, b))) +
    HomologicalComplex.homologyMap (concreteSingularChainMap R (mvInclVToX V)) n
      (HomologicalComplex.homologyMap (prodChainSnd _ _) n (mvEquivX₂ R U V n (a, b)))
  rw [hfst, hsnd]

private theorem mvEquiv_comm_δ (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ) (n : ℕ)
    (x : SingularHomology R X (n + 1)) :
    mvEquivX₁ R U V n (mayerVietorisBoundary R hU hV hUV n x) =
      ((mayerVietorisShortExact R U V).δ (n + 1) n (by simp))
        (mvEquivX₃ R hU hV hUV (n + 1) x) := by
  dsimp only [mayerVietorisBoundary, mvEquivX₁, mvEquivX₃]
  simp only [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, Iso.toLinearEquiv_apply,
    Iso.symm_hom, Iso.inv_hom_id_apply]

private theorem function_exact_of_shortComplex_exact {R : Type} [CommRing R]
    {A B C : Type u} [AddCommGroup A] [Module R A] [AddCommGroup B] [Module R B]
    [AddCommGroup C] [Module R C]
    {f : A →ₗ[R] B} {g : B →ₗ[R] C}
    {S : ShortComplex (ModuleCat.{u} R)} (hS : S.Exact)
    (eA : A ≃ₗ[R] S.X₁) (eB : B ≃ₗ[R] S.X₂) (eC : C ≃ₗ[R] S.X₃)
    (hf : ∀ a, eB (f a) = S.f (eA a))
    (hg : ∀ b, eC (g b) = S.g (eB b)) :
    Function.Exact f g := by
  have hex : Function.Exact S.f S.g :=
    (ShortComplex.ShortExact.moduleCat_exact_iff_function_exact S).mp hS
  intro b
  constructor
  · intro hgb
    have h1 : S.g (eB b) = 0 := by rw [← hg b, hgb, map_zero]
    obtain ⟨a', ha'⟩ := (hex (eB b)).mp h1
    refine ⟨eA.symm a', ?_⟩
    apply eB.injective
    rw [hf, LinearEquiv.apply_symm_apply, ha']
  · rintro ⟨a, rfl⟩
    apply eC.injective
    rw [hg, hf, map_zero]
    exact (hex (S.f (eA a))).mpr ⟨eA a, rfl⟩

/-- Exactness of the Mayer–Vietoris sequence at `H_n(U; R) × H_n(V; R)`:
`H_n(U ∩ V; R) → H_n(U; R) × H_n(V; R) → H_n(X; R)`. -/
theorem mayerVietoris_exact_mid (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ) (n : ℕ) :
    Function.Exact (mayerVietorisIn R U V n) (mayerVietorisOut R U V n) :=
  function_exact_of_shortComplex_exact
    ((mayerVietorisShortExact R U V).homology_exact₂ n)
    (mvEquivX₁ R U V n) (mvEquivX₂ R U V n) (mvEquivX₃ R hU hV hUV n)
    (mvEquiv_comm_f R U V n) (mvEquiv_comm_g R hU hV hUV n)

/-- Exactness of the Mayer–Vietoris sequence at `H_{n+1}(X; R)`:
`H_{n+1}(U; R) × H_{n+1}(V; R) → H_{n+1}(X; R) → H_n(U ∩ V; R)`. -/
theorem mayerVietoris_exact_right (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ) (n : ℕ) :
    Function.Exact (mayerVietorisOut R U V (n + 1)) (mayerVietorisBoundary R hU hV hUV n) :=
  function_exact_of_shortComplex_exact
    ((mayerVietorisShortExact R U V).homology_exact₃ (n + 1) n (by simp))
    (mvEquivX₂ R U V (n + 1)) (mvEquivX₃ R hU hV hUV (n + 1)) (mvEquivX₁ R U V n)
    (mvEquiv_comm_g R hU hV hUV (n + 1)) (mvEquiv_comm_δ R hU hV hUV n)

/-- Exactness of the Mayer–Vietoris sequence at `H_n(U ∩ V; R)`:
`H_{n+1}(X; R) → H_n(U ∩ V; R) → H_n(U; R) × H_n(V; R)`. -/
theorem mayerVietoris_exact_left (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ) (n : ℕ) :
    Function.Exact (mayerVietorisBoundary R hU hV hUV n) (mayerVietorisIn R U V n) :=
  function_exact_of_shortComplex_exact
    ((mayerVietorisShortExact R U V).homology_exact₁ (n + 1) n (by simp))
    (mvEquivX₃ R hU hV hUV (n + 1)) (mvEquivX₁ R U V n) (mvEquivX₂ R U V n)
    (mvEquiv_comm_δ R hU hV hUV n) (mvEquiv_comm_f R U V n)

/-- In degree `0`, `H_0(U; R) × H_0(V; R) → H_0(X; R)` is surjective for any open cover
`U ∪ V = Set.univ`. -/
theorem mayerVietoris_surjective_zero (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ) :
    Function.Surjective (mayerVietorisOut R U V 0) := by
  let S := mayerVietorisShortComplex R U V
  have hS := mayerVietorisShortExact R U V
  have : Epi S.g := hS.epi_g
  have : Epi (S.g.f 0) :=
    (HomologicalComplex.shortExact_iff_degreewise_shortExact S).mp hS 0 |>.epi_g
  have : Epi (HomologicalComplex.opcyclesMap S.g 0) := by
    have hcomp : S.X₂.pOpcycles 0 ≫ HomologicalComplex.opcyclesMap S.g 0 =
        S.g.f 0 ≫ S.X₃.pOpcycles 0 := by simp only [HomologicalComplex.p_opcyclesMap]
    have : Epi (S.X₂.pOpcycles 0 ≫ HomologicalComplex.opcyclesMap S.g 0) := by
      rw [hcomp]; infer_instance
    exact epi_of_epi (S.X₂.pOpcycles 0) (HomologicalComplex.opcyclesMap S.g 0)
  have : IsIso (S.X₂.homologyι 0) :=
    ShortComplex.isIso_homologyι (S.X₂.sc 0) (S.X₂.shape 0 _ (by simp))
  have : IsIso (S.X₃.homologyι 0) :=
    ShortComplex.isIso_homologyι (S.X₃.sc 0) (S.X₃.shape 0 _ (by simp))
  have : Epi (HomologicalComplex.homologyMap S.g 0) := by
    have hcomp : HomologicalComplex.homologyMap S.g 0 ≫ S.X₃.homologyι 0 =
        S.X₂.homologyι 0 ≫ HomologicalComplex.opcyclesMap S.g 0 := by simp only [
            HomologicalComplex.homologyι_naturality]
    have h' : HomologicalComplex.homologyMap S.g 0 =
        S.X₂.homologyι 0 ≫ HomologicalComplex.opcyclesMap S.g 0 ≫
          inv (S.X₃.homologyι 0) := by
      rw [← Category.assoc, ← hcomp, Category.assoc, IsIso.hom_inv_id, Category.comp_id]
    rw [h']; infer_instance
  have hsurj : Function.Surjective (HomologicalComplex.homologyMap S.g 0) :=
    (ModuleCat.epi_iff_surjective _).mp inferInstance
  intro x
  obtain ⟨y, hy⟩ := hsurj (mvEquivX₃ R hU hV hUV 0 x)
  refine ⟨(mvEquivX₂ R U V 0).symm y, ?_⟩
  apply (mvEquivX₃ R hU hV hUV 0).injective
  rw [mvEquiv_comm_g, LinearEquiv.apply_symm_apply, hy]

/-- Mayer–Vietoris isomorphism for a contractible open cover: if `U` and `V` are contractible open
sets covering `X`, then `H_{n+1}(X; R) ≃ₗ[R] H_n(U ∩ V; R)` for every `n ≥ 1`. -/
def mayerVietorisIsoOfContractibleCover (R : Type) [CommRing R] {X : Type u}
    [TopologicalSpace X] {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ)
    [ContractibleSpace (U : Set X)] [ContractibleSpace (V : Set X)]
    {n : ℕ} (hn : 1 ≤ n) :
    SingularHomology R X (n + 1) ≃ₗ[R] SingularHomology R (U ∩ V : Set X) n :=
  LinearEquiv.ofBijective (mayerVietorisBoundary R hU hV hUV n) ⟨by
    intro x y hxy
    have h0 : mayerVietorisBoundary R hU hV hUV n (x - y) = 0 := by
      rw [map_sub, hxy, sub_self]
    obtain ⟨p, hp⟩ := (mayerVietoris_exact_right R hU hV hUV n (x - y)).mp h0
    have : Subsingleton (SingularHomology R (U : Set X) (n + 1)) :=
      contractible_singularHomology_subsingleton R (by omega)
    have : Subsingleton (SingularHomology R (V : Set X) (n + 1)) :=
      contractible_singularHomology_subsingleton R (by omega)
    have hp0 : p = 0 := Subsingleton.elim p 0
    rw [hp0, map_zero] at hp
    exact sub_eq_zero.mp hp.symm, by
    intro y
    have : Subsingleton (SingularHomology R (U : Set X) n) :=
      contractible_singularHomology_subsingleton R hn
    have : Subsingleton (SingularHomology R (V : Set X) n) :=
      contractible_singularHomology_subsingleton R hn
    have hy0 : mayerVietorisIn R U V n y = 0 := Subsingleton.elim _ _
    exact (mayerVietoris_exact_left R hU hV hUV n y).mp hy0⟩

/-- For a contractible open cover `U ∪ V = Set.univ`, the connecting map
`H_1(X; R) →ₗ[R] H_0(U ∩ V; R)` is injective. -/
theorem mayerVietoris_boundary_zero_injective_of_contractible_cover (R : Type) [CommRing R]
    {X : Type u} [TopologicalSpace X] {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ)
    [ContractibleSpace (U : Set X)] [ContractibleSpace (V : Set X)] :
    Function.Injective (mayerVietorisBoundary R hU hV hUV 0) := by
  intro x y hxy
  have h0 : mayerVietorisBoundary R hU hV hUV 0 (x - y) = 0 := by
    rw [map_sub, hxy, sub_self]
  obtain ⟨p, hp⟩ := (mayerVietoris_exact_right R hU hV hUV 0 (x - y)).mp h0
  have : Subsingleton (SingularHomology R (U : Set X) 1) :=
    contractible_singularHomology_subsingleton R le_rfl
  have : Subsingleton (SingularHomology R (V : Set X) 1) :=
    contractible_singularHomology_subsingleton R le_rfl
  have hp0 : p = 0 := Subsingleton.elim p 0
  rw [hp0, map_zero] at hp
  exact sub_eq_zero.mp hp.symm

/-- For a contractible open cover `U ∪ V = Set.univ`, `H_1(X; R)` is linearly equivalent to the
kernel of `mayerVietorisIn R U V 0 : H_0(U ∩ V; R) →ₗ[R] H_0(U; R) × H_0(V; R)`. -/
def mayerVietorisH1EquivKerOfContractibleCover (R : Type) [CommRing R]
    {X : Type u} [TopologicalSpace X] {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ)
    [ContractibleSpace (U : Set X)] [ContractibleSpace (V : Set X)] :
    SingularHomology R X 1 ≃ₗ[R] LinearMap.ker (mayerVietorisIn R U V 0) :=
  LinearEquiv.ofBijective
    ((mayerVietorisBoundary R hU hV hUV 0).codRestrict (LinearMap.ker (mayerVietorisIn R U V 0))
      fun x ↦ (mayerVietoris_exact_left R hU hV hUV 0 _).mpr ⟨x, rfl⟩)
    ⟨fun x y h ↦ mayerVietoris_boundary_zero_injective_of_contractible_cover R hU hV hUV
        (congrArg Subtype.val h),
      fun ⟨y, hy⟩ ↦ by
        obtain ⟨x, hx⟩ := (mayerVietoris_exact_left R hU hV hUV 0 y).mp hy
        exact ⟨x, Subtype.ext hx⟩⟩

/-- If `U` and `V` are contractible open sets covering `X` and `U ∩ V` is path-connected, then
`H_1(X; R)` is trivial. -/
theorem mayerVietoris_trivial_H1_of_pathConnected_inter (R : Type) [CommRing R]
    {X : Type u} [TopologicalSpace X] {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ)
    [ContractibleSpace (U : Set X)] [ContractibleSpace (V : Set X)]
    [PathConnectedSpace (U ∩ V : Set X)] :
    Subsingleton (SingularHomology R X 1) := by
  have : Subsingleton (LinearMap.ker (mayerVietorisIn R U V 0)) := by
    refine ⟨fun ⟨a, ha⟩ ⟨b, hb⟩ ↦ Subtype.ext ?_⟩
    have ha0 : a = 0 := by
      have hfst := congrArg Prod.fst ha
      simp only [mayerVietorisIn_apply, Prod.fst_zero] at hfst
      have haug := congrArg (singularHomologyZeroAug R (U : Set X)) hfst
      rw [singularHomologyZeroAug_naturality, map_zero] at haug
      exact (pathConnectedSingularHomologyZeroEquiv R).injective
        (by simpa only [pathConnectedSingularHomologyZeroEquiv_apply, map_zero] using haug)
    have hb0 : b = 0 := by
      have hfst := congrArg Prod.fst hb
      simp only [mayerVietorisIn_apply, Prod.fst_zero] at hfst
      have haug := congrArg (singularHomologyZeroAug R (U : Set X)) hfst
      rw [singularHomologyZeroAug_naturality, map_zero] at haug
      exact (pathConnectedSingularHomologyZeroEquiv R).injective
        (by simpa only [pathConnectedSingularHomologyZeroEquiv_apply, map_zero] using haug)
    change a = b
    rw [ha0, hb0]
  exact (mayerVietorisH1EquivKerOfContractibleCover R hU hV hUV).toEquiv.subsingleton

/-- Explicit linear equivalence `(R × R) ≃ₗ[R] H_0(Bool; R)` obtained from the clopen cover
`{false} ∪ {true}` of `Bool`. -/
def singularHomologyBoolZeroEquiv (R : Type) [CommRing R] :
    (R × R) ≃ₗ[R] SingularHomology R Bool 0 :=
  let U : Set Bool := {false}
  let V : Set Bool := {true}
  have hU : IsOpen U := isOpen_discrete U
  have hV : IsOpen V := isOpen_discrete V
  have hUV : U ∪ V = Set.univ := by ext b; cases b <;> simp [U, V]
  letI : Unique (U : Set Bool) := ⟨⟨⟨false, rfl⟩⟩, fun ⟨_, hb⟩ ↦ Subtype.ext hb⟩
  letI : Unique (V : Set Bool) := ⟨⟨⟨true, rfl⟩⟩, fun ⟨_, hb⟩ ↦ Subtype.ext hb⟩
  haveI : IsEmpty (U ∩ V : Set Bool) :=
    ⟨fun ⟨_, h1, h2⟩ ↦ Bool.false_ne_true (h1.symm.trans h2)⟩
  haveI : Subsingleton (SingularHomology R (U ∩ V : Set Bool) 0) :=
    isEmpty_singularHomology_subsingleton R 0
  have hout : Function.Bijective (mayerVietorisOut R U V 0) := ⟨by
    intro p q hpq
    have h0 : mayerVietorisOut R U V 0 (p - q) = 0 := by rw [map_sub, hpq, sub_self]
    obtain ⟨c, hc⟩ := (mayerVietoris_exact_mid R hU hV hUV 0 (p - q)).mp h0
    have hc0 : c = 0 := Subsingleton.elim c 0
    rw [hc0, map_zero] at hc
    exact sub_eq_zero.mp hc.symm, mayerVietoris_surjective_zero R hU hV hUV⟩
  ((pathConnectedSingularHomologyZeroEquiv R).symm.prodCongr
    (pathConnectedSingularHomologyZeroEquiv R).symm).trans
    (LinearEquiv.ofBijective (mayerVietorisOut R U V 0) hout)

/-- Augmentation of `singularHomologyBoolZeroEquiv R (r₁, r₂)` under any continuous map from
`Bool` into a space `Z` equals `r₁ + r₂`. -/
theorem singularHomologyZeroAug_map_bool_equiv (R : Type) [CommRing R]
    {Z : Type} [TopologicalSpace Z] (g : C(Bool, Z)) (r₁ r₂ : R) :
    singularHomologyZeroAug R Z
      (singularHomologyMap R g 0 (singularHomologyBoolZeroEquiv R (r₁, r₂))) =
        r₁ + r₂ := by
  let U : Set Bool := {false}
  let V : Set Bool := {true}
  let : Unique (U : Set Bool) := ⟨⟨⟨false, rfl⟩⟩, fun ⟨_, hb⟩ ↦ Subtype.ext hb⟩
  let : Unique (V : Set Bool) := ⟨⟨⟨true, rfl⟩⟩, fun ⟨_, hb⟩ ↦ Subtype.ext hb⟩
  change singularHomologyZeroAug R Z
      (singularHomologyMap R g 0
        (singularHomologyMap R (mvInclUToX U) 0
            ((pathConnectedSingularHomologyZeroEquiv R).symm r₁) +
          singularHomologyMap R (mvInclVToX V) 0
            ((pathConnectedSingularHomologyZeroEquiv R).symm r₂))) = r₁ + r₂
  rw [map_add, map_add, singularHomologyZeroAug_naturality, singularHomologyZeroAug_naturality,
    singularHomologyZeroAug_naturality, singularHomologyZeroAug_naturality]
  rw [← pathConnectedSingularHomologyZeroEquiv_apply,
    ← pathConnectedSingularHomologyZeroEquiv_apply,
    LinearEquiv.apply_symm_apply, LinearEquiv.apply_symm_apply]

/-- If `U` and `V` are contractible open sets covering a `Type`-valued space `X` and `U ∩ V` is
homotopy equivalent to `Bool`, then `H_1(X; R) ≃ₗ[R] R`. -/
def mayerVietorisH1OfBoolInter (R : Type) [CommRing R]
    {X : Type} [TopologicalSpace X] {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ)
    [ContractibleSpace (U : Set X)] [ContractibleSpace (V : Set X)]
    (e : ContinuousMap.HomotopyEquiv (U ∩ V : Set X) Bool) :
    SingularHomology R X 1 ≃ₗ[R] R := by
  let eUV : (R × R) ≃ₗ[R] SingularHomology R (U ∩ V : Set X) 0 :=
    (singularHomologyBoolZeroEquiv R).trans (homotopyEquivSingularHomologyEquiv R e.symm 0)
  have hmem : ∀ r₁ r₂ : R,
      eUV (r₁, r₂) ∈ LinearMap.ker (mayerVietorisIn R U V 0) ↔ r₁ + r₂ = 0 := by
    intro r₁ r₂
    rw [LinearMap.mem_ker, mayerVietorisIn_apply, Prod.mk_eq_zero]
    have h1 :
        singularHomologyMap R (mvInclUVToU U V) 0 (eUV (r₁, r₂)) = 0 ↔ r₁ + r₂ = 0 := by
      have haug : singularHomologyZeroAug R (U : Set X)
          (singularHomologyMap R (mvInclUVToU U V) 0 (eUV (r₁, r₂))) = r₁ + r₂ := by
        rw [singularHomologyZeroAug_naturality]
        exact singularHomologyZeroAug_map_bool_equiv R e.invFun r₁ r₂
      constructor
      · intro h0; rw [h0, map_zero] at haug; exact haug.symm
      · intro hr
        apply (pathConnectedSingularHomologyZeroEquiv R).injective
        rw [map_zero, pathConnectedSingularHomologyZeroEquiv_apply, haug, hr]
    have h2 :
        -singularHomologyMap R (mvInclUVToV U V) 0 (eUV (r₁, r₂)) = 0 ↔ r₁ + r₂ = 0 := by
      rw [neg_eq_zero]
      have haug : singularHomologyZeroAug R (V : Set X)
          (singularHomologyMap R (mvInclUVToV U V) 0 (eUV (r₁, r₂))) = r₁ + r₂ := by
        rw [singularHomologyZeroAug_naturality]
        exact singularHomologyZeroAug_map_bool_equiv R e.invFun r₁ r₂
      constructor
      · intro h0; rw [h0, map_zero] at haug; exact haug.symm
      · intro hr
        apply (pathConnectedSingularHomologyZeroEquiv R).injective
        rw [map_zero, pathConnectedSingularHomologyZeroEquiv_apply, haug, hr]
    exact ⟨fun ⟨ha, _⟩ ↦ h1.mp ha, fun hr ↦ ⟨h1.mpr hr, h2.mpr hr⟩⟩
  let eKer : LinearMap.ker (mayerVietorisIn R U V 0) ≃ₗ[R] R :=
    { toFun := fun x ↦ (eUV.symm x.val).1
      map_add' := fun x y ↦ by simp only [Submodule.coe_add, map_add, Prod.fst_add]
      map_smul' := fun r x ↦ by simp only [SetLike.val_smul, map_smul, Prod.smul_fst, smul_eq_mul,
          RingHom.id_apply]
      invFun := fun r ↦ ⟨eUV (r, -r), (hmem r (-r)).mpr (add_neg_cancel r)⟩
      left_inv := fun ⟨x, hx⟩ ↦ by
        apply Subtype.ext
        rcases hxy : eUV.symm x with ⟨r₁, r₂⟩
        have hx' : eUV (r₁, r₂) = x := by rw [← hxy, LinearEquiv.apply_symm_apply]
        have hsum : r₁ + r₂ = 0 := (hmem r₁ r₂).mp (hx'.symm ▸ hx)
        have hr2 : r₂ = -r₁ := eq_neg_of_add_eq_zero_right hsum
        simpa only [hxy, hr2] using hx'
      right_inv := fun r ↦ by simp only [LinearEquiv.symm_apply_apply] }
  exact (mayerVietorisH1EquivKerOfContractibleCover R hU hV hUV).trans eKer

end MayerVietoris

/-! ### Singular homology of spheres and the circle -/

section SphereHomology

/-- The unit `k`-sphere in `EuclideanSpace ℝ (Fin (k + 1))`. -/
abbrev EuclSphere (k : ℕ) : Type :=
  Metric.sphere (0 : EuclideanSpace ℝ (Fin (k + 1))) 1

/-- The squared Euclidean coordinates of a point on `EuclSphere k` sum to `1`. -/
theorem euclSphere_norm_sq {k : ℕ} (x : EuclSphere k) :
    ∑ i : Fin (k + 1), (x.val i) ^ 2 = 1 := by
  have h1 : ‖x.val‖ = 1 := mem_sphere_zero_iff_norm.mp x.property
  have h2 := PiLp.norm_sq_eq_of_L2 (fun _ : Fin (k + 1) ↦ ℝ) x.val
  simp only [Real.norm_eq_abs, sq_abs] at h2
  rw [h1, one_pow] at h2
  exact h2.symm

/-- A vector in `EuclideanSpace ℝ (Fin (k + 1))` lies on the unit sphere iff the sum of squares
of its coordinates equals `1`. -/
theorem euclSphere_mem_iff {k : ℕ} (v : EuclideanSpace ℝ (Fin (k + 1))) :
    v ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin (k + 1))) 1 ↔
      ∑ i : Fin (k + 1), (v i) ^ 2 = 1 := by
  rw [mem_sphere_zero_iff_norm]
  have h2 := PiLp.norm_sq_eq_of_L2 (fun _ : Fin (k + 1) ↦ ℝ) v
  simp only [Real.norm_eq_abs, sq_abs] at h2
  constructor
  · intro h; rw [← h2, h, one_pow]
  · intro h
    have hsq : ‖v‖ ^ 2 = 1 := h2.trans h
    nlinarith [norm_nonneg v]

/-- Homeomorphism `EuclSphere 0 ≃ₜ Bool`. -/
def euclSphereZeroHomeomorphBool : EuclSphere 0 ≃ₜ Bool where
  toFun x := decide (0 ≤ x.val 0)
  invFun b := ⟨WithLp.toLp 2 (fun _ ↦ if b then (1 : ℝ) else -1), by
    rw [euclSphere_mem_iff]
    cases b <;> simp⟩
  left_inv x := by
    have hx : (x.val 0) ^ 2 = 1 := by simpa only [Nat.reduceAdd, Fin.isValue, sq_eq_one_iff,
        Finset.univ_unique, Fin.default_eq_zero, Finset.sum_singleton] using euclSphere_norm_sq x
    have hcases : x.val 0 = 1 ∨ x.val 0 = -1 := sq_eq_one_iff.mp hx
    apply Subtype.ext
    ext i
    fin_cases i
    rcases hcases with h1 | h2
    · simp only [Nat.reduceAdd, Fin.isValue, h1, zero_le_one, decide_true, ↓reduceIte, Fin.zero_eta]
    · simp only [Nat.reduceAdd, Fin.isValue, h2, Left.nonneg_neg_iff, decide_eq_true_eq,
        Fin.zero_eta, ite_eq_right_iff, isEmpty_Prop, not_le, zero_lt_one, IsEmpty.forall_iff]
  right_inv b := by cases b <;> simp
  continuous_toFun := by
    rw [continuous_discrete_rng]
    intro b
    have hcont : Continuous (fun x : EuclSphere 0 ↦ x.val 0) :=
      (PiLp.continuous_apply 2 (fun _ : Fin 1 ↦ ℝ) 0).comp continuous_subtypeVal
    cases b
    · have heq : (fun x : EuclSphere 0 ↦ decide (0 ≤ x.val 0)) ⁻¹' {false} =
          (fun x : EuclSphere 0 ↦ x.val 0) ⁻¹' Set.Iio 0 := by
        ext x
        simp only [Set.mem_preimage, Set.mem_singleton_iff, decide_eq_false_iff_not, not_le,
          Set.mem_Iio]
      rw [heq]
      exact isOpen_Iio.preimage hcont
    · have heq : (fun x : EuclSphere 0 ↦ decide (0 ≤ x.val 0)) ⁻¹' {true} =
          (fun x : EuclSphere 0 ↦ x.val 0) ⁻¹' Set.Ioi (-1 : ℝ) := by
        ext x
        have hx : (x.val 0) ^ 2 = 1 := by simpa only [Nat.reduceAdd, Fin.isValue, sq_eq_one_iff,
            Finset.univ_unique, Fin.default_eq_zero,
            Finset.sum_singleton] using euclSphere_norm_sq x
        rcases sq_eq_one_iff.mp hx with h | h <;> simp [h]
      rw [heq]
      exact isOpen_Ioi.preimage hcont
  continuous_invFun := continuous_of_discreteTopology

/-- Homeomorphism `Circle ≃ₜ EuclSphere 1`. -/
def circleHomeomorphEuclSphereOne : Circle ≃ₜ EuclSphere 1 where
  toFun z := ⟨WithLp.toLp 2 ![z.val.re, z.val.im], by
    rw [euclSphere_mem_iff, Fin.sum_univ_two]
    have hz : ‖z.val‖ = 1 := mem_sphere_zero_iff_norm.mp z.property
    have hsq : z.val.re ^ 2 + z.val.im ^ 2 = 1 := by
      have h := Complex.sq_norm z.val
      rw [hz, one_pow] at h
      simpa only [sq, Complex.normSq_apply] using h.symm
    simpa using hsq⟩
  invFun x := ⟨⟨x.val 0, x.val 1⟩, by
    simp only [Submonoid.unitSphere, Submonoid.mem_mk, Subsemigroup.mem_mk,
      mem_sphere_zero_iff_norm]
    have hx : (x.val 0) ^ 2 + (x.val 1) ^ 2 = 1 := by
      simpa only [Nat.reduceAdd, Fin.isValue, Fin.sum_univ_two] using euclSphere_norm_sq x
    have hsq : ‖(⟨x.val 0, x.val 1⟩ : ℂ)‖ ^ 2 = 1 := by
      rw [Complex.sq_norm, Complex.normSq_apply]
      simpa only [Nat.reduceAdd, Fin.isValue, sq] using hx
    nlinarith [norm_nonneg (⟨x.val 0, x.val 1⟩ : ℂ)]⟩
  left_inv z := by
    apply Subtype.ext
    apply Complex.ext <;> simp
  right_inv x := by
    apply Subtype.ext
    ext i
    fin_cases i <;> simp
  continuous_toFun := by
    refine Continuous.subtype_mk ((PiLp.continuous_toLp 2 _).comp (continuous_pi fun i ↦ ?_)) _
    fin_cases i
    · exact Complex.continuous_re.comp continuous_subtypeVal
    · exact Complex.continuous_im.comp continuous_subtypeVal
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    have heq : (fun x : EuclSphere 1 ↦ (⟨x.val 0, x.val 1⟩ : ℂ)) =
        fun x ↦ (x.val 0 : ℂ) + (x.val 1 : ℂ) * Complex.I := by
      funext x
      apply Complex.ext <;> simp
    rw [heq]
    exact (Complex.continuous_ofReal.comp
        ((PiLp.continuous_apply 2 (fun _ : Fin 2 ↦ ℝ) 0).comp continuous_subtypeVal)).add
      ((Complex.continuous_ofReal.comp
        ((PiLp.continuous_apply 2 (fun _ : Fin 2 ↦ ℝ) 1).comp continuous_subtypeVal)).mul
        continuous_const)

private def euclSphereSouthPole (k : ℕ) : EuclSphere (k + 1) :=
  ⟨WithLp.toLp 2 (fun i : Fin (k + 2) ↦ if i = Fin.last (k + 1) then (-1 : ℝ) else 0), by
    rw [euclSphere_mem_iff]
    simp⟩

/-- The lower open cap `{x ∈ S^{k+1} | x_{k+1} < 1}` (the sphere minus the north pole). -/
def euclSphereLower (k : ℕ) : Set (EuclSphere (k + 1)) :=
  {x | x.val (Fin.last (k + 1)) < 1}

/-- The upper open cap `{x ∈ S^{k+1} | -1 < x_{k+1}}` (the sphere minus the south pole). -/
def euclSphereUpper (k : ℕ) : Set (EuclSphere (k + 1)) :=
  {x | -1 < x.val (Fin.last (k + 1))}

/-- `euclSphereLower k` is open in `EuclSphere (k + 1)`. -/
theorem isOpen_euclSphereLower (k : ℕ) : IsOpen (euclSphereLower k) :=
  isOpen_lt ((PiLp.continuous_apply 2 (fun _ : Fin (k + 2) ↦ ℝ) (Fin.last (k + 1))).comp
    continuous_subtypeVal) continuous_const

/-- `euclSphereUpper k` is open in `EuclSphere (k + 1)`. -/
theorem isOpen_euclSphereUpper (k : ℕ) : IsOpen (euclSphereUpper k) :=
  isOpen_lt continuous_const
    ((PiLp.continuous_apply 2 (fun _ : Fin (k + 2) ↦ ℝ) (Fin.last (k + 1))).comp
      continuous_subtypeVal)

/-- `euclSphereLower k` and `euclSphereUpper k` cover `EuclSphere (k + 1)`. -/
theorem euclSphereLower_union_upper (k : ℕ) :
    euclSphereLower k ∪ euclSphereUpper k = Set.univ := by
  ext x
  simp only [Set.mem_union, euclSphereLower, euclSphereUpper, Set.mem_ofPred_eq, Set.mem_univ,
    iff_true]
  by_contra h
  push Not at h
  linarith

/-- `euclSphereLower k` is contractible (via straight-line contraction to the south pole). -/
theorem euclSphereLower_contractible (k : ℕ) :
    ContractibleSpace (euclSphereLower k : Set (EuclSphere (k + 1))) := by
  let s₀ : (euclSphereLower k : Set (EuclSphere (k + 1))) :=
    ⟨euclSphereSouthPole k, by simp [euclSphereLower, euclSphereSouthPole]⟩
  let w : unitInterval × (euclSphereLower k : Set (EuclSphere (k + 1))) →
      EuclideanSpace ℝ (Fin (k + 2)) :=
    fun p ↦ (1 - (p.1 : ℝ)) • p.2.val.val + (p.1 : ℝ) • (euclSphereSouthPole k).val
  have hw_cont : Continuous w := by
    have ht : Continuous (fun p : unitInterval × (euclSphereLower k : Set (EuclSphere (k + 1))) ↦
        (p.1 : ℝ)) := continuous_subtypeVal.comp continuous_fst
    have hx : Continuous (fun p : unitInterval × (euclSphereLower k : Set (EuclSphere (k + 1))) ↦
        p.2.val.val) := continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_snd)
    exact ((continuous_const.sub ht).smul hx).add (ht.smul continuous_const)
  have hw_ne : ∀ p, w p ≠ 0 := by
    rintro ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩ h0
    have hlast : (1 - t) * x.val (Fin.last (k + 1)) - t = 0 := by
      have h := congrArg (fun v : EuclideanSpace ℝ (Fin (k + 2)) ↦ v (Fin.last (k + 1))) h0
      simp only [w, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, euclSphereSouthPole,
        ↓reduceIte, mul_neg, mul_one, PiLp.zero_apply] at h
      linarith
    have hother : ∀ i : Fin (k + 2), i ≠ Fin.last (k + 1) → (1 - t) * x.val i = 0 := by
      intro i hi
      have h := congrArg (fun v : EuclideanSpace ℝ (Fin (k + 2)) ↦ v i) h0
      simp only [w, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, euclSphereSouthPole,
        hi, ↓reduceIte, mul_zero, add_zero, PiLp.zero_apply] at h
      exact h
    by_cases ht1' : t = 1
    · subst ht1'; linarith
    · have h1mt : 0 < 1 - t := sub_pos.mpr (lt_of_le_of_ne ht1 ht1')
      have hxother : ∀ i : Fin (k + 2), i ≠ Fin.last (k + 1) → x.val i = 0 := by
        intro i hi
        exact (mul_eq_zero.mp (hother i hi)).resolve_left (ne_of_gt h1mt)
      have hsq : (x.val (Fin.last (k + 1))) ^ 2 = 1 := by
        have hsum := euclSphere_norm_sq x
        rw [Fin.sum_univ_castSucc] at hsum
        have hzero : ∑ i : Fin (k + 1), (x.val i.castSucc) ^ 2 = 0 := by
          apply Finset.sum_eq_zero
          intro i _
          rw [hxother i.castSucc (Fin.castSucc_ne_last i), zero_pow (by norm_num)]
        linarith
      have hxlt : x.val (Fin.last (k + 1)) < 1 := hxU
      rcases sq_eq_one_iff.mp hsq with h1 | hneg1
      · linarith
      · rw [hneg1] at hlast
        linarith
  have hw_mem : ∀ p,
      (‖w p‖⁻¹ • w p) ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin (k + 2))) 1 := by
    intro p
    rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
      inv_mul_cancel₀ (norm_ne_zero_iff.mpr (hw_ne p))]
  have hw_lower : ∀ p, (‖w p‖⁻¹ • w p) (Fin.last (k + 1)) < 1 := by
    rintro ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩
    have hpos : 0 < ‖w ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩‖ := norm_pos_iff.mpr (hw_ne _)
    change ‖w ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩‖⁻¹ *
      w ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩ (Fin.last (k + 1)) < 1
    rw [inv_mul_lt_iff₀ hpos, mul_one]
    by_contra hge
    push Not at hge
    have hnormsq : ‖w ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩‖ ^ 2 =
        (∑ i : Fin (k + 1), (w ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩ i.castSucc) ^ 2) +
          (w ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩ (Fin.last (k + 1))) ^ 2 := by
      have h := PiLp.norm_sq_eq_of_L2 (fun _ : Fin (k + 2) ↦ ℝ)
        (w ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩)
      simp only [Real.norm_eq_abs, sq_abs] at h
      rw [h, Fin.sum_univ_castSucc]
    have hsum_nonneg :
        0 ≤ ∑ i : Fin (k + 1), (w ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩ i.castSucc) ^ 2 :=
      Finset.sum_nonneg fun i _ ↦ sq_nonneg _
    have hsum_le :
        ∑ i : Fin (k + 1), (w ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩ i.castSucc) ^ 2 ≤ 0 := by
      nlinarith
    have hsum0 :
        ∑ i : Fin (k + 1), (w ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩ i.castSucc) ^ 2 = 0 :=
      le_antisymm hsum_le hsum_nonneg
    have hw_zero : ∀ i : Fin (k + 1), w ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩ i.castSucc = 0 := by
      intro i
      have hsq0 : (w ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩ i.castSucc) ^ 2 = 0 :=
        (Finset.sum_eq_zero_iff_of_nonneg (fun j _ ↦ sq_nonneg _)).mp hsum0 i (Finset.mem_univ i)
      exact sq_eq_zero_iff.mp hsq0
    have hw_last : w ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩ (Fin.last (k + 1)) =
        (1 - t) * x.val (Fin.last (k + 1)) - t := by
      simp only [w, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, euclSphereSouthPole,
        ↓reduceIte, mul_neg, mul_one]
      ring
    by_cases ht1' : t = 1
    · have hval : w ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩ (Fin.last (k + 1)) = -1 := by
        rw [hw_last, ht1']; ring
      linarith
    · have h1mt : 0 < 1 - t := sub_pos.mpr (lt_of_le_of_ne ht1 ht1')
      have hxother : ∀ i : Fin (k + 1), x.val i.castSucc = 0 := by
        intro i
        have hi := hw_zero i
        simp only [w, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, euclSphereSouthPole,
          Fin.castSucc_ne_last i, ↓reduceIte, mul_zero, add_zero] at hi
        exact (mul_eq_zero.mp hi).resolve_left (ne_of_gt h1mt)
      have hsq : (x.val (Fin.last (k + 1))) ^ 2 = 1 := by
        have hsum := euclSphere_norm_sq x
        rw [Fin.sum_univ_castSucc] at hsum
        have hz : ∑ i : Fin (k + 1), (x.val i.castSucc) ^ 2 = 0 := by
          apply Finset.sum_eq_zero
          intro i _
          rw [hxother i, zero_pow (by norm_num)]
        linarith
      have hxlt : x.val (Fin.last (k + 1)) < 1 := hxU
      rcases sq_eq_one_iff.mp hsq with h1 | hneg1
      · linarith
      · have hval : w ⟨⟨t, ht0, ht1⟩, ⟨x, hxU⟩⟩ (Fin.last (k + 1)) = -1 := by
          rw [hw_last, hneg1]; ring
        linarith
  have hH_cont :
      Continuous (fun p : unitInterval × (euclSphereLower k : Set (EuclSphere (k + 1))) ↦
      (⟨⟨‖w p‖⁻¹ • w p, hw_mem p⟩, hw_lower p⟩ :
        (euclSphereLower k : Set (EuclSphere (k + 1))))) := by
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    exact (hw_cont.norm.inv₀ fun p ↦ norm_ne_zero_iff.mpr (hw_ne p)).smul hw_cont
  let H : ContinuousMap.Homotopy
      (ContinuousMap.id (euclSphereLower k : Set (EuclSphere (k + 1))))
      (ContinuousMap.const _ s₀) :=
    { toFun := fun p ↦ ⟨⟨‖w p‖⁻¹ • w p, hw_mem p⟩, hw_lower p⟩
      continuous_toFun := hH_cont
      map_zero_left := fun x ↦ by
        apply Subtype.ext; apply Subtype.ext
        have hw0 : w (0, x) = x.val.val := by simp only [Icc.coe_zero, sub_zero, one_smul,
            zero_smul, add_zero, w]
        change ‖w (0, x)‖⁻¹ • w (0, x) = x.val.val
        rw [hw0, mem_sphere_zero_iff_norm.mp x.val.property, inv_one, one_smul]
      map_one_left := fun x ↦ by
        apply Subtype.ext; apply Subtype.ext
        have hw1 : w (1, x) = (euclSphereSouthPole k).val := by simp only [Icc.coe_one, sub_self,
            zero_smul, one_smul, zero_add, w]
        change ‖w (1, x)‖⁻¹ • w (1, x) = (euclSphereSouthPole k).val
        rw [hw1, mem_sphere_zero_iff_norm.mp (euclSphereSouthPole k).property, inv_one, one_smul] }
  refine ⟨⟨{
    toFun := ContinuousMap.const _ ()
    invFun := ContinuousMap.const _ s₀
    left_inv := ⟨H.symm⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

private def euclSphereLowerHomeomorphUpper (k : ℕ) :
    (euclSphereLower k : Set (EuclSphere (k + 1))) ≃ₜ
      (euclSphereUpper k : Set (EuclSphere (k + 1))) where
  toFun x := ⟨⟨-x.val.val, by simp [mem_sphere_zero_iff_norm.mp x.val.property]⟩,
    by
      have hx : x.val.val (Fin.last (k + 1)) < 1 := x.property
      simp only [euclSphereUpper, Set.mem_ofPred_eq, PiLp.neg_apply]; linarith⟩
  invFun y := ⟨⟨-y.val.val, by simp [mem_sphere_zero_iff_norm.mp y.val.property]⟩,
    by
      have hy : -1 < y.val.val (Fin.last (k + 1)) := y.property
      simp only [euclSphereLower, Set.mem_ofPred_eq, PiLp.neg_apply]; linarith⟩
  left_inv x := by apply Subtype.ext; apply Subtype.ext; exact neg_neg x.val.val
  right_inv y := by apply Subtype.ext; apply Subtype.ext; exact neg_neg y.val.val
  continuous_toFun := Continuous.subtype_mk
    (Continuous.subtype_mk (continuous_subtypeVal.comp continuous_subtypeVal).neg _) _
  continuous_invFun := Continuous.subtype_mk
    (Continuous.subtype_mk (continuous_subtypeVal.comp continuous_subtypeVal).neg _) _

/-- `euclSphereUpper k` is contractible (homeomorphic to `euclSphereLower k` via negation). -/
theorem euclSphereUpper_contractible (k : ℕ) :
    ContractibleSpace (euclSphereUpper k : Set (EuclSphere (k + 1))) :=
  have : ContractibleSpace (euclSphereLower k : Set (EuclSphere (k + 1))) :=
    euclSphereLower_contractible k
  (euclSphereLowerHomeomorphUpper k).symm.contractibleSpace

/-- Homotopy equivalence between the equatorial band `euclSphereLower k ∩ euclSphereUpper k` of
`EuclSphere (k + 1)` and `EuclSphere k`. -/
def euclSphereInterHomotopyEquiv (k : ℕ) :
    ContinuousMap.HomotopyEquiv
      ((euclSphereLower k ∩ euclSphereUpper k : Set (EuclSphere (k + 1))) : Type)
      (EuclSphere k) := by
  let ISet := (euclSphereLower k ∩ euclSphereUpper k : Set (EuclSphere (k + 1)))
  let proj : ISet → EuclideanSpace ℝ (Fin (k + 1)) :=
    fun x ↦ WithLp.toLp 2 (fun i : Fin (k + 1) ↦ x.val.val i.castSucc)
  have hproj_cont : Continuous proj :=
    (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i ↦
      (PiLp.continuous_apply 2 (fun _ : Fin (k + 2) ↦ ℝ) i.castSucc).comp
        (continuous_subtypeVal.comp continuous_subtypeVal))
  have hproj_norm_sq : ∀ x : ISet,
      ‖proj x‖ ^ 2 = 1 - (x.val.val (Fin.last (k + 1))) ^ 2 := by
    intro x
    have h1 := PiLp.norm_sq_eq_of_L2 (fun _ : Fin (k + 1) ↦ ℝ) (proj x)
    simp only [Real.norm_eq_abs, sq_abs, proj] at h1
    have h2 := euclSphere_norm_sq x.val
    rw [Fin.sum_univ_castSucc] at h2
    linarith
  have hproj_pos : ∀ x : ISet, 0 < ‖proj x‖ := by
    intro x
    have hsq : 0 < ‖proj x‖ ^ 2 := by
      rw [hproj_norm_sq x]
      have hlt : x.val.val (Fin.last (k + 1)) < 1 := x.property.1
      have hgt : -1 < x.val.val (Fin.last (k + 1)) := x.property.2
      nlinarith
    nlinarith [norm_nonneg (proj x)]
  have hproj_mem : ∀ x : ISet,
      ‖proj x‖⁻¹ • proj x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin (k + 1))) 1 := by
    intro x
    rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
      inv_mul_cancel₀ (ne_of_gt (hproj_pos x))]
  let toFun : C(ISet, EuclSphere k) :=
    ⟨fun x ↦ ⟨‖proj x‖⁻¹ • proj x, hproj_mem x⟩,
      Continuous.subtype_mk
        ((hproj_cont.norm.inv₀ fun x ↦ ne_of_gt (hproj_pos x)).smul hproj_cont) _⟩
  have hsnoc_mem : ∀ y : EuclSphere k,
      WithLp.toLp 2 (Fin.snoc (fun i : Fin (k + 1) ↦ y.val i) (0 : ℝ)) ∈
        Metric.sphere (0 : EuclideanSpace ℝ (Fin (k + 2))) 1 := by
    intro y
    rw [euclSphere_mem_iff, Fin.sum_univ_castSucc]
    simp only [Fin.snoc_castSucc, Fin.snoc_last, ne_eq, OfNat.ofNat_ne_zero,
      not_false_eq_true, zero_pow, add_zero]
    exact euclSphere_norm_sq y
  have hsnoc_inter : ∀ y : EuclSphere k,
      (⟨WithLp.toLp 2 (Fin.snoc (fun i : Fin (k + 1) ↦ y.val i) (0 : ℝ)), hsnoc_mem y⟩ :
        EuclSphere (k + 1)) ∈ euclSphereLower k ∩ euclSphereUpper k := by
    intro y
    simp only [Set.mem_inter_iff, euclSphereLower, euclSphereUpper, Set.mem_ofPred_eq,
      Fin.snoc_last]
    constructor <;> norm_num
  let invFun : C(EuclSphere k, ISet) :=
    ⟨fun y ↦
        ⟨⟨WithLp.toLp 2 (Fin.snoc (fun i : Fin (k + 1) ↦ y.val i) (0 : ℝ)), hsnoc_mem y⟩,
        hsnoc_inter y⟩, by
      refine Continuous.subtype_mk (Continuous.subtype_mk
        ((PiLp.continuous_toLp 2 _).comp (continuous_pi fun i ↦ ?_)) _) _
      refine Fin.lastCases ?_ (fun j ↦ ?_) i
      · simp only [Fin.snoc_last]; exact continuous_const
      · simp only [Fin.snoc_castSucc]
        exact (PiLp.continuous_apply 2 (fun _ : Fin (k + 1) ↦ ℝ) j).comp
          continuous_subtypeVal⟩
  have hright : toFun.comp invFun = ContinuousMap.id _ := by
    ext y
    have hp : proj (invFun y) = y.val := by
      ext i
      simp only [ContinuousMap.coe_mk, Fin.snoc_castSucc, invFun, proj]
    change (‖proj (invFun y)‖⁻¹ • proj (invFun y)) _ = y.val _
    rw [hp, mem_sphere_zero_iff_norm.mp y.property, inv_one, one_smul]
  -- Deformation retraction `invFun.comp toFun ≃ id` via shrinking the last coordinate.
  let v : unitInterval × ISet → EuclideanSpace ℝ (Fin (k + 2)) :=
    fun p ↦ WithLp.toLp 2
      (Fin.snoc (fun i : Fin (k + 1) ↦ p.2.val.val i.castSucc)
        ((1 - (p.1 : ℝ)) * p.2.val.val (Fin.last (k + 1))))
  have hv_cont : Continuous v := by
    refine (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i ↦ ?_)
    refine Fin.lastCases ?_ (fun j ↦ ?_) i
    · simp only [Fin.snoc_last]
      exact (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
        ((PiLp.continuous_apply 2 (fun _ : Fin (k + 2) ↦ ℝ) (Fin.last (k + 1))).comp
          (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_snd)))
    · simp only [Fin.snoc_castSucc]
      exact (PiLp.continuous_apply 2 (fun _ : Fin (k + 2) ↦ ℝ) j.castSucc).comp
        (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_snd))
  have hv_norm_sq : ∀ p : unitInterval × ISet,
      ‖v p‖ ^ 2 =
        ‖proj p.2‖ ^ 2 + ((1 - (p.1 : ℝ)) * p.2.val.val (Fin.last (k + 1))) ^ 2 := by
    intro p
    have h1 := PiLp.norm_sq_eq_of_L2 (fun _ : Fin (k + 2) ↦ ℝ) (v p)
    simp only [Real.norm_eq_abs, sq_abs] at h1
    rw [h1, Fin.sum_univ_castSucc]
    have h2 := PiLp.norm_sq_eq_of_L2 (fun _ : Fin (k + 1) ↦ ℝ) (proj p.2)
    simp only [Real.norm_eq_abs, sq_abs, proj] at h2
    simp only [v, Fin.snoc_castSucc, Fin.snoc_last]
    rw [← h2]
  have hv_pos : ∀ p : unitInterval × ISet, 0 < ‖v p‖ := by
    intro p
    have hp := hproj_pos p.2
    have hsq : 0 < ‖v p‖ ^ 2 := by rw [hv_norm_sq p]; nlinarith
    nlinarith [norm_nonneg (v p)]
  have hv_mem : ∀ p : unitInterval × ISet,
      ‖v p‖⁻¹ • v p ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin (k + 2))) 1 := by
    intro p
    rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
      inv_mul_cancel₀ (ne_of_gt (hv_pos p))]
  have hv_inter : ∀ p : unitInterval × ISet,
      (⟨‖v p‖⁻¹ • v p, hv_mem p⟩ : EuclSphere (k + 1)) ∈
        euclSphereLower k ∩ euclSphereUpper k := by
    intro p
    have hpos : 0 < ‖v p‖ := hv_pos p
    have hlast_sq : (v p (Fin.last (k + 1))) ^ 2 < ‖v p‖ ^ 2 := by
      have hp := hproj_pos p.2
      rw [hv_norm_sq p]
      simp only [v, Fin.snoc_last]
      nlinarith
    have habs : |v p (Fin.last (k + 1))| < ‖v p‖ := by
      have h1 : |v p (Fin.last (k + 1))| ^ 2 < ‖v p‖ ^ 2 := by rwa [sq_abs]
      nlinarith [abs_nonneg (v p (Fin.last (k + 1)))]
    have hlt1 : ‖v p‖⁻¹ * v p (Fin.last (k + 1)) < 1 := by
      rw [inv_mul_lt_iff₀ hpos, mul_one]
      exact lt_of_le_of_lt (le_abs_self _) habs
    have hgt1 : -1 < ‖v p‖⁻¹ * v p (Fin.last (k + 1)) := by
      have hneg : -(‖v p‖) < v p (Fin.last (k + 1)) := (abs_lt.mp habs).1
      rw [lt_inv_mul_iff₀ hpos]
      linarith
    exact ⟨hlt1, hgt1⟩
  have hH_cont : Continuous (fun p : unitInterval × ISet ↦
      (⟨⟨‖v p‖⁻¹ • v p, hv_mem p⟩, hv_inter p⟩ : ISet)) :=
    Continuous.subtype_mk (Continuous.subtype_mk
      ((hv_cont.norm.inv₀ fun p ↦ ne_of_gt (hv_pos p)).smul hv_cont) _) _
  let H : ContinuousMap.Homotopy (ContinuousMap.id ISet) (invFun.comp toFun) :=
    { toFun := fun p ↦ ⟨⟨‖v p‖⁻¹ • v p, hv_mem p⟩, hv_inter p⟩
      continuous_toFun := hH_cont
      map_zero_left := fun x ↦ by
        apply Subtype.ext; apply Subtype.ext
        have hv0 : v (0, x) = x.val.val := by
          ext i
          refine Fin.lastCases ?_ (fun j ↦ ?_) i
          · simp only [Icc.coe_zero, sub_zero, one_mul, Fin.snoc_last, v]
          · simp only [Icc.coe_zero, sub_zero, one_mul, Fin.snoc_castSucc, v]
        change ‖v (0, x)‖⁻¹ • v (0, x) = x.val.val
        rw [hv0, mem_sphere_zero_iff_norm.mp x.val.property, inv_one, one_smul]
      map_one_left := fun x ↦ by
        apply Subtype.ext; apply Subtype.ext
        have hv1_norm : ‖v (1, x)‖ = ‖proj x‖ := by
          have hsq : ‖v (1, x)‖ ^ 2 = ‖proj x‖ ^ 2 := by
            rw [hv_norm_sq (1, x)]; simp only [Icc.coe_one, sub_self, zero_mul, ne_eq,
                OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, add_zero]
          nlinarith [norm_nonneg (v (1, x)), norm_nonneg (proj x)]
        ext i
        refine Fin.lastCases ?_ (fun j ↦ ?_) i
        · change ‖v (1, x)‖⁻¹ * v (1, x) (Fin.last (k + 1)) = _
          simp only [Icc.coe_one, sub_self, zero_mul, Fin.snoc_last, mul_zero,
              ContinuousMap.comp_apply, ContinuousMap.coe_mk, v, invFun]
        · change ‖v (1, x)‖⁻¹ * v (1, x) j.castSucc = _
          rw [hv1_norm]
          simp [v, invFun, toFun, proj] }
  exact
    { toFun := toFun
      invFun := invFun
      left_inv := ⟨H.symm⟩
      right_inv := by rw [hright] }

/-- Path-connectedness is preserved under homotopy equivalence. -/
theorem pathConnectedSpace_of_homotopyEquiv {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) [PathConnectedSpace Y] : PathConnectedSpace X := by
  have hne : Nonempty X := ⟨e.invFun (Classical.arbitrary Y)⟩
  refine ⟨hne, fun x y ↦ ?_⟩
  have h1 : Joined (e.toFun x) (e.toFun y) := PathConnectedSpace.joined _ _
  have h2 : Joined (e.invFun (e.toFun x)) (e.invFun (e.toFun y)) :=
    h1.map e.invFun.continuous
  have hL : Joined (e.invFun (e.toFun x)) x := by
    obtain ⟨H⟩ := e.left_inv
    exact ⟨{
      toFun := fun t ↦ H (t, x)
      continuous_toFun := H.continuous.comp (continuous_id.prodMk continuous_const)
      source' := H.map_zero_left x
      target' := H.map_one_left x }⟩
  have hR : Joined (e.invFun (e.toFun y)) y := by
    obtain ⟨H⟩ := e.left_inv
    exact ⟨{
      toFun := fun t ↦ H (t, y)
      continuous_toFun := H.continuous.comp (continuous_id.prodMk continuous_const)
      source' := H.map_zero_left y
      target' := H.map_one_left y }⟩
  exact (hL.symm.trans h2).trans hR

/-- Every Euclidean sphere `EuclSphere (k + 1)` of dimension `≥ 1` is path-connected. -/
theorem euclSphere_pathConnected (k : ℕ) : PathConnectedSpace (EuclSphere (k + 1)) := by
  have : ContractibleSpace (euclSphereLower k : Set (EuclSphere (k + 1))) :=
    euclSphereLower_contractible k
  have : ContractibleSpace (euclSphereUpper k : Set (EuclSphere (k + 1))) :=
    euclSphereUpper_contractible k
  let z : EuclSphere (k + 1) :=
    ⟨WithLp.toLp 2 (fun i : Fin (k + 2) ↦ if i = 0 then (1 : ℝ) else 0), by
      rw [euclSphere_mem_iff]; simp⟩
  have hzU : z ∈ euclSphereLower k := by
    have h0ne : (0 : Fin (k + 2)) ≠ Fin.last (k + 1) := by
      intro h; have := congrArg Fin.val h; simp only [Fin.coe_ofNat_eq_mod, Nat.zero_mod,
          Fin.val_last, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero, and_false] at this
    simp only [euclSphereLower, mem_ofPred_eq, h0ne.symm, ↓reduceIte, zero_lt_one, z]
  have hzV : z ∈ euclSphereUpper k := by
    have h0ne : (0 : Fin (k + 2)) ≠ Fin.last (k + 1) := by
      intro h; have := congrArg Fin.val h; simp only [Fin.coe_ofNat_eq_mod, Nat.zero_mod,
          Fin.val_last, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero, and_false] at this
    simp only [euclSphereUpper, mem_ofPred_eq, h0ne.symm, ↓reduceIte, Left.neg_neg_iff,
        zero_lt_one, z]
  have hjoin : ∀ x : EuclSphere (k + 1), Joined z x := by
    intro x
    have hx : x ∈ euclSphereLower k ∨ x ∈ euclSphereUpper k := by
      have := euclSphereLower_union_upper k
      rw [← Set.mem_union, this]
      trivial
    rcases hx with hxU | hxV
    · exact (PathConnectedSpace.joined
        (⟨z, hzU⟩ : (euclSphereLower k : Set (EuclSphere (k + 1))))
        ⟨x, hxU⟩).map continuous_subtypeVal
    · exact (PathConnectedSpace.joined
        (⟨z, hzV⟩ : (euclSphereUpper k : Set (EuclSphere (k + 1))))
        ⟨x, hxV⟩).map continuous_subtypeVal
  exact ⟨⟨z⟩, fun x y ↦ (hjoin x).symm.trans (hjoin y)⟩

/-- Top-degree singular homology of the `k`-sphere `EuclSphere k`:
for every `k ≥ 1`, `H_k(S^k; R) ≃ₗ[R] R`. -/
def singularHomologyEuclSphereTopEquiv (R : Type) [CommRing R] :
    ∀ k : ℕ, 1 ≤ k → SingularHomology R (EuclSphere k) k ≃ₗ[R] R :=
  fun k hk ↦ match k, hk with
  | 0, hk => (Nat.not_succ_le_zero 0 hk).elim
  | 1, _ =>
      haveI : ContractibleSpace (euclSphereLower 0 : Set (EuclSphere 1)) :=
        euclSphereLower_contractible 0
      haveI : ContractibleSpace (euclSphereUpper 0 : Set (EuclSphere 1)) :=
        euclSphereUpper_contractible 0
      mayerVietorisH1OfBoolInter R (isOpen_euclSphereLower 0) (isOpen_euclSphereUpper 0)
        (euclSphereLower_union_upper 0)
        ((euclSphereInterHomotopyEquiv 0).trans euclSphereZeroHomeomorphBool.toHomotopyEquiv)
  | k + 2, _ =>
      haveI : ContractibleSpace (euclSphereLower (k + 1) : Set (EuclSphere (k + 2))) :=
        euclSphereLower_contractible (k + 1)
      haveI : ContractibleSpace (euclSphereUpper (k + 1) : Set (EuclSphere (k + 2))) :=
        euclSphereUpper_contractible (k + 1)
      ((mayerVietorisIsoOfContractibleCover R (isOpen_euclSphereLower (k + 1))
        (isOpen_euclSphereUpper (k + 1)) (euclSphereLower_union_upper (k + 1))
        (Nat.succ_le_succ (Nat.zero_le k))).trans
        (homotopyEquivSingularHomologyEquiv R
          (euclSphereInterHomotopyEquiv (k + 1)) (k + 1))).trans
        (singularHomologyEuclSphereTopEquiv R (k + 1) (Nat.succ_le_succ (Nat.zero_le k)))

/-- For every `k ≥ 1`, `H_0(S^k; R) ≃ₗ[R] R`. -/
def singularHomologyEuclSphereZeroEquiv (R : Type) [CommRing R] (k : ℕ) (hk : 1 ≤ k) :
    SingularHomology R (EuclSphere k) 0 ≃ₗ[R] R :=
  match k, hk with
  | k' + 1, _ =>
      haveI : PathConnectedSpace (EuclSphere (k' + 1)) := euclSphere_pathConnected k'
      pathConnectedSingularHomologyZeroEquiv R

/-- For every `k ≥ 1` and every `m ≠ 0` with `m ≠ k`, `H_m(S^k; R)` is trivial. -/
theorem singularHomology_euclSphere_subsingleton (R : Type) [CommRing R] (k : ℕ) (hk : 1 ≤ k) :
    ∀ m : ℕ, m ≠ 0 → m ≠ k → Subsingleton (SingularHomology R (EuclSphere k) m) := by
  induction k with
  | zero => exact (Nat.not_succ_le_zero 0 hk).elim
  | succ k ih =>
      cases k with
      | zero =>
          intro m hm0 hm1
          have : ContractibleSpace (euclSphereLower 0 : Set (EuclSphere 1)) :=
            euclSphereLower_contractible 0
          have : ContractibleSpace (euclSphereUpper 0 : Set (EuclSphere 1)) :=
            euclSphereUpper_contractible 0
          obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
          have hn : 1 ≤ n := by omega
          let e := (mayerVietorisIsoOfContractibleCover R (isOpen_euclSphereLower 0)
            (isOpen_euclSphereUpper 0) (euclSphereLower_union_upper 0) hn).trans
            (homotopyEquivSingularHomologyEquiv R
              ((euclSphereInterHomotopyEquiv 0).trans
                euclSphereZeroHomeomorphBool.toHomotopyEquiv) n)
          have : Subsingleton (SingularHomology R Bool n) :=
            totallyDisconnected_singularHomology_subsingleton R hn
          exact e.toEquiv.subsingleton
      | succ k =>
          intro m hm0 hmk
          have : ContractibleSpace (euclSphereLower (k + 1) : Set (EuclSphere (k + 2))) :=
            euclSphereLower_contractible (k + 1)
          have : ContractibleSpace (euclSphereUpper (k + 1) : Set (EuclSphere (k + 2))) :=
            euclSphereUpper_contractible (k + 1)
          obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
          by_cases hn0 : n = 0
          · subst hn0
            have : PathConnectedSpace (EuclSphere (k + 1)) := euclSphere_pathConnected k
            have : PathConnectedSpace
                ((euclSphereLower (k + 1) ∩ euclSphereUpper (k + 1) :
                  Set (EuclSphere (k + 2))) : Type) :=
              pathConnectedSpace_of_homotopyEquiv (euclSphereInterHomotopyEquiv (k + 1))
            exact mayerVietoris_trivial_H1_of_pathConnected_inter R (isOpen_euclSphereLower (k + 1))
              (isOpen_euclSphereUpper (k + 1)) (euclSphereLower_union_upper (k + 1))
          · have hn : 1 ≤ n := by omega
            let e := (mayerVietorisIsoOfContractibleCover R (isOpen_euclSphereLower (k + 1))
              (isOpen_euclSphereUpper (k + 1)) (euclSphereLower_union_upper (k + 1)) hn).trans
              (homotopyEquivSingularHomologyEquiv R (euclSphereInterHomotopyEquiv (k + 1)) n)
            have : Subsingleton (SingularHomology R (EuclSphere (k + 1)) n) :=
              ih (by omega) n hn0 (by omega)
            exact e.toEquiv.subsingleton

/-- Singular homology of `Circle` with coefficients in any commutative ring `R`:
`H_0(Circle; R) ≃ₗ[R] R`, `H_1(Circle; R) ≃ₗ[R] R`, and
`H_n(Circle; R) = 0` for `n ≥ 2`. -/
def singularHomologyCircleEquiv (R : Type) [CommRing R] :
    PProd (SingularHomology R Circle 0 ≃ₗ[R] R)
      (PProd (SingularHomology R Circle 1 ≃ₗ[R] R)
        (∀ n : ℕ, 2 ≤ n → Subsingleton (SingularHomology R Circle n))) :=
  let e := circleHomeomorphEuclSphereOne.toHomotopyEquiv
  ⟨(homotopyEquivSingularHomologyEquiv R e 0).trans
      (singularHomologyEuclSphereZeroEquiv R 1 le_rfl),
    ⟨(homotopyEquivSingularHomologyEquiv R e 1).trans
        (singularHomologyEuclSphereTopEquiv R 1 le_rfl),
      fun n hn ↦ by
        have : Subsingleton (SingularHomology R (EuclSphere 1) n) :=
          singularHomology_euclSphere_subsingleton R 1 le_rfl n (by omega) (by omega)
        exact (homotopyEquivSingularHomologyEquiv R e n).toEquiv.subsingleton⟩⟩

/-- Singular homology of the 2-sphere `S² = Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1`:
`H_0(S²; R) ≃ₗ[R] R`, `H_1(S²; R) = 0`, `H_2(S²; R) ≃ₗ[R] R`, and
`H_n(S²; R) = 0` for `n ≥ 3`. -/
def singularHomologySphereEquiv (R : Type) [CommRing R] :
    PProd (SingularHomology R (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) 0 ≃ₗ[R] R)
      (PProd
        (Subsingleton (SingularHomology R (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) 1))
        (PProd (SingularHomology R (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) 2 ≃ₗ[R] R)
          (∀ n : ℕ, 3 ≤ n →
            Subsingleton
              (SingularHomology R (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) n)))) :=
  ⟨singularHomologyEuclSphereZeroEquiv R 2 (by omega),
    ⟨singularHomology_euclSphere_subsingleton R 2 (by omega) 1 (by omega) (by omega),
      ⟨singularHomologyEuclSphereTopEquiv R 2 (by omega),
        fun n hn ↦ singularHomology_euclSphere_subsingleton R 2 (by omega) n
          (by omega) (by omega)⟩⟩⟩

/-- Singular homology of the 3-sphere `S³ = Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1`:
`H_0(S³; R) ≃ₗ[R] R`, `H_1(S³; R) = 0`, `H_2(S³; R) = 0`, `H_3(S³; R) ≃ₗ[R] R`, and
`H_n(S³; R) = 0` for `n ≥ 4`. -/
def singularHomologySphere3Equiv (R : Type) [CommRing R] :
    PProd (SingularHomology R (Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) 0 ≃ₗ[R] R)
      (PProd
        (Subsingleton (SingularHomology R (Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) 1))
        (PProd
          (Subsingleton (SingularHomology R (Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) 2))
          (PProd
            (SingularHomology R (Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) 3 ≃ₗ[R] R)
            (∀ n : ℕ, 4 ≤ n →
              Subsingleton
                (SingularHomology R (Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) n))))) :=
  ⟨singularHomologyEuclSphereZeroEquiv R 3 (by omega),
    ⟨singularHomology_euclSphere_subsingleton R 3 (by omega) 1 (by omega) (by omega),
      ⟨singularHomology_euclSphere_subsingleton R 3 (by omega) 2 (by omega) (by omega),
        ⟨singularHomologyEuclSphereTopEquiv R 3 (by omega),
          fun n hn ↦ singularHomology_euclSphere_subsingleton R 3 (by omega) n
            (by omega) (by omega)⟩⟩⟩⟩

end SphereHomology

/-! ### Künneth splitting for `Circle × Y` and homology of the 2-torus -/

section TorusHomology

/-- Singular homology of `Bool × Y` splits as `H_n(Y; R) × H_n(Y; R)` in every degree `n`. -/
def boolProdSingularHomologyEquiv (R : Type) [CommRing R]
    (Y : Type) [TopologicalSpace Y] (n : ℕ) :
    (SingularHomology R Y n × SingularHomology R Y n) ≃ₗ[R]
      SingularHomology R (Bool × Y) n :=
  let U : Set (Bool × Y) := ({false} : Set Bool) ×ˢ Set.univ
  let V : Set (Bool × Y) := ({true} : Set Bool) ×ˢ Set.univ
  have hU : IsOpen U := (isOpen_discrete _).prod isOpen_univ
  have hV : IsOpen V := (isOpen_discrete _).prod isOpen_univ
  have hUV : U ∪ V = Set.univ := by
    ext ⟨b, y⟩; cases b <;> simp [U, V]
  haveI : IsEmpty (U ∩ V : Set (Bool × Y)) :=
    ⟨fun ⟨⟨_, _⟩, ⟨h1, _⟩, ⟨h2, _⟩⟩ ↦ Bool.false_ne_true (h1.symm.trans h2)⟩
  have hout : Function.Bijective (mayerVietorisOut R U V n) := ⟨by
    intro p q hpq
    have h0 : mayerVietorisOut R U V n (p - q) = 0 := by rw [map_sub, hpq, sub_self]
    obtain ⟨c, hc⟩ := (mayerVietoris_exact_mid R hU hV hUV n (p - q)).mp h0
    have : Subsingleton (SingularHomology R (U ∩ V : Set (Bool × Y)) n) :=
      isEmpty_singularHomology_subsingleton R n
    have hc0 : c = 0 := Subsingleton.elim c 0
    rw [hc0, map_zero] at hc
    exact sub_eq_zero.mp hc.symm, by
    cases n with
    | zero => exact mayerVietoris_surjective_zero R hU hV hUV
    | succ m =>
        intro z
        have : Subsingleton (SingularHomology R (U ∩ V : Set (Bool × Y)) m) :=
          isEmpty_singularHomology_subsingleton R m
        have hz0 : mayerVietorisBoundary R hU hV hUV m z = 0 := Subsingleton.elim _ _
        exact (mayerVietoris_exact_right R hU hV hUV m z).mp hz0⟩
  let eF : Y ≃ₜ (U : Set (Bool × Y)) :=
    { toFun := fun y ↦ ⟨(false, y), rfl, trivial⟩
      invFun := fun x ↦ x.val.2
      left_inv := fun _ ↦ rfl
      right_inv := fun ⟨⟨b, y⟩, hb, _⟩ ↦ by
        apply Subtype.ext; apply Prod.ext
        · exact hb.symm
        · rfl
      continuous_toFun := Continuous.subtype_mk (continuous_const.prodMk continuous_id) _
      continuous_invFun := continuous_snd.comp continuous_subtypeVal }
  let eT : Y ≃ₜ (V : Set (Bool × Y)) :=
    { toFun := fun y ↦ ⟨(true, y), rfl, trivial⟩
      invFun := fun x ↦ x.val.2
      left_inv := fun _ ↦ rfl
      right_inv := fun ⟨⟨b, y⟩, hb, _⟩ ↦ by
        apply Subtype.ext; apply Prod.ext
        · exact hb.symm
        · rfl
      continuous_toFun := Continuous.subtype_mk (continuous_const.prodMk continuous_id) _
      continuous_invFun := continuous_snd.comp continuous_subtypeVal }
  ((homotopyEquivSingularHomologyEquiv R eF.toHomotopyEquiv n).prodCongr
    (homotopyEquivSingularHomologyEquiv R eT.toHomotopyEquiv n)).trans
    (LinearEquiv.ofBijective (mayerVietorisOut R U V n) hout)

/-- Pushing `boolProdSingularHomologyEquiv R Y n (a, b)` forward along
`Prod.snd : Bool × Y → Y` gives `a + b`. -/
theorem singularHomologyMap_snd_boolProd_equiv (R : Type) [CommRing R]
    (Y : Type) [TopologicalSpace Y] (n : ℕ) (a b : SingularHomology R Y n) :
    singularHomologyMap R ContinuousMap.snd n (boolProdSingularHomologyEquiv R Y n (a, b)) =
      a + b := by
  let U : Set (Bool × Y) := ({false} : Set Bool) ×ˢ Set.univ
  let V : Set (Bool × Y) := ({true} : Set Bool) ×ˢ Set.univ
  let eF : C(Y, (U : Set (Bool × Y))) :=
    ⟨fun y ↦ ⟨(false, y), rfl, trivial⟩,
      Continuous.subtype_mk (continuous_const.prodMk continuous_id) _⟩
  let eT : C(Y, (V : Set (Bool × Y))) :=
    ⟨fun y ↦ ⟨(true, y), rfl, trivial⟩,
      Continuous.subtype_mk (continuous_const.prodMk continuous_id) _⟩
  change singularHomologyMap R ContinuousMap.snd n
      (singularHomologyMap R (mvInclUToX U) n (singularHomologyMap R eF n a) +
        singularHomologyMap R (mvInclVToX V) n (singularHomologyMap R eT n b)) = a + b
  rw [map_add]
  have hF : (ContinuousMap.snd.comp (mvInclUToX U)).comp eF = ContinuousMap.id Y := rfl
  have hT : (ContinuousMap.snd.comp (mvInclVToX V)).comp eT = ContinuousMap.id Y := rfl
  have h1 : singularHomologyMap R ContinuousMap.snd n
      (singularHomologyMap R (mvInclUToX U) n (singularHomologyMap R eF n a)) = a := by
    have hm : singularHomologyMap R eF n ≫ singularHomologyMap R (mvInclUToX U) n ≫
        singularHomologyMap R ContinuousMap.snd n = 𝟙 _ := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hF, singularHomologyMap_id]
    simpa only [ModuleCat.hom_comp, LinearMap.coe_comp, Function.comp_apply, ModuleCat.hom_id,
        LinearMap.id_coe, id_eq] using congrArg (fun m ↦ m a) hm
  have h2 : singularHomologyMap R ContinuousMap.snd n
      (singularHomologyMap R (mvInclVToX V) n (singularHomologyMap R eT n b)) = b := by
    have hm : singularHomologyMap R eT n ≫ singularHomologyMap R (mvInclVToX V) n ≫
        singularHomologyMap R ContinuousMap.snd n = 𝟙 _ := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hT, singularHomologyMap_id]
    simpa only [ModuleCat.hom_comp, LinearMap.coe_comp, Function.comp_apply, ModuleCat.hom_id,
        LinearMap.id_coe, id_eq] using congrArg (fun m ↦ m b) hm
  rw [h1, h2]

/-- Projection `A × Y → Y` is a homotopy equivalence whenever `A` is contractible. -/
def prodContractibleSndHomotopyEquiv (A Y : Type) [TopologicalSpace A]
    [TopologicalSpace Y] [ContractibleSpace A] :
    ContinuousMap.HomotopyEquiv (A × Y) Y :=
  let eA := Classical.choice (ContractibleSpace.hequiv A Unit)
  let a₀ : A := eA.invFun ()
  let toFun : C(A × Y, Y) := ContinuousMap.snd
  let invFun : C(Y, A × Y) := ⟨fun y ↦ (a₀, y), continuous_const.prodMk continuous_id⟩
  { toFun := toFun
    invFun := invFun
    left_inv := by
      obtain ⟨HA⟩ := eA.left_inv
      exact ⟨{
        toFun := fun p ↦ (HA (p.1, p.2.1), p.2.2)
        continuous_toFun :=
          (HA.continuous.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).prodMk
            (continuous_snd.comp continuous_snd)
        map_zero_left := fun ⟨a, y⟩ ↦ Prod.ext (HA.map_zero_left a) rfl
        map_one_left := fun ⟨a, y⟩ ↦ Prod.ext (HA.map_one_left a) rfl }⟩
    right_inv := ContinuousMap.Homotopic.refl _ }

/-- Homeomorphism between `(S ×ˢ Set.univ : Set (A × B))` and `↥S × B`. -/
def prodSetUnivHomeomorph {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (S : Set A) :
    ↥(S ×ˢ (Set.univ : Set B)) ≃ₜ ↥S × B where
  toFun x := (⟨x.val.1, x.property.1⟩, x.val.2)
  invFun p := ⟨(p.1.val, p.2), p.1.property, trivial⟩
  left_inv := fun ⟨⟨_, _⟩, _, _⟩ ↦ rfl
  right_inv := fun ⟨⟨_, _⟩, _⟩ ↦ rfl
  continuous_toFun :=
    (Continuous.subtype_mk (continuous_fst.comp continuous_subtypeVal) _).prodMk
      (continuous_snd.comp continuous_subtypeVal)
  continuous_invFun := Continuous.subtype_mk
    ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd) _

/-- Product of a homotopy equivalence `A ≃ₕ B` on the left with the identity on `Y`. -/
def homotopyEquivProdRight {A B Y : Type} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace Y] (e : ContinuousMap.HomotopyEquiv A B) :
    ContinuousMap.HomotopyEquiv (A × Y) (B × Y) where
  toFun := ⟨fun p ↦ (e.toFun p.1, p.2),
    (e.toFun.continuous.comp continuous_fst).prodMk continuous_snd⟩
  invFun := ⟨fun p ↦ (e.invFun p.1, p.2),
    (e.invFun.continuous.comp continuous_fst).prodMk continuous_snd⟩
  left_inv := by
    obtain ⟨HL⟩ := e.left_inv
    exact ⟨{
      toFun := fun p ↦ (HL (p.1, p.2.1), p.2.2)
      continuous_toFun :=
        (HL.continuous.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).prodMk
          (continuous_snd.comp continuous_snd)
      map_zero_left := fun ⟨a, y⟩ ↦ Prod.ext (HL.map_zero_left a) rfl
      map_one_left := fun ⟨a, y⟩ ↦ Prod.ext (HL.map_one_left a) rfl }⟩
  right_inv := by
    obtain ⟨HR⟩ := e.right_inv
    exact ⟨{
      toFun := fun p ↦ (HR (p.1, p.2.1), p.2.2)
      continuous_toFun :=
        (HR.continuous.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).prodMk
          (continuous_snd.comp continuous_snd)
      map_zero_left := fun ⟨b, y⟩ ↦ Prod.ext (HR.map_zero_left b) rfl
      map_one_left := fun ⟨b, y⟩ ↦ Prod.ext (HR.map_one_left b) rfl }⟩

/-- Künneth splitting for a product with `Circle`: for any commutative ring `R`, any space `Y`,
and any `n : ℕ`, `H_{n+1}(Circle × Y; R) ≃ₗ[R] H_{n+1}(Y; R) × H_n(Y; R)`. -/
def singularHomologyCircleProdSuccEquiv (R : Type) [CommRing R]
    (Y : Type) [TopologicalSpace Y] (n : ℕ) :
    SingularHomology R (Circle × Y) (n + 1) ≃ₗ[R]
      SingularHomology R Y (n + 1) × SingularHomology R Y n := by
  let eCirc : (Circle × Y) ≃ₜ (EuclSphere 1 × Y) :=
    circleHomeomorphEuclSphereOne.prodCongr (Homeomorph.refl Y)
  suffices hS1 : SingularHomology R (EuclSphere 1 × Y) (n + 1) ≃ₗ[R]
      SingularHomology R Y (n + 1) × SingularHomology R Y n by
    exact (homotopyEquivSingularHomologyEquiv R eCirc.toHomotopyEquiv (n + 1)).trans hS1
  let X := EuclSphere 1 × Y
  let U : Set X := euclSphereLower 0 ×ˢ Set.univ
  let V : Set X := euclSphereUpper 0 ×ˢ Set.univ
  have hU : IsOpen U := (isOpen_euclSphereLower 0).prod isOpen_univ
  have hV : IsOpen V := (isOpen_euclSphereUpper 0).prod isOpen_univ
  have hUV : U ∪ V = Set.univ := by
    ext ⟨x, y⟩
    have hx : x ∈ euclSphereLower 0 ∪ euclSphereUpper 0 := by
      rw [euclSphereLower_union_upper 0]; trivial
    rcases hx with h1 | h2
    · exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inl ⟨h1, trivial⟩⟩
    · exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inr ⟨h2, trivial⟩⟩
  haveI : ContractibleSpace (euclSphereLower 0 : Set (EuclSphere 1)) :=
    euclSphereLower_contractible 0
  haveI : ContractibleSpace (euclSphereUpper 0 : Set (EuclSphere 1)) :=
    euclSphereUpper_contractible 0
  let hEqU : ContinuousMap.HomotopyEquiv (U : Set X) Y :=
    (prodSetUnivHomeomorph (B := Y) (euclSphereLower 0)).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv (euclSphereLower 0 : Set (EuclSphere 1)) Y)
  let hEqV : ContinuousMap.HomotopyEquiv (V : Set X) Y :=
    (prodSetUnivHomeomorph (B := Y) (euclSphereUpper 0)).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv (euclSphereUpper 0 : Set (EuclSphere 1)) Y)
  let eU : ∀ m : ℕ, SingularHomology R (U : Set X) m ≃ₗ[R] SingularHomology R Y m :=
    fun m ↦ homotopyEquivSingularHomologyEquiv R hEqU m
  let eV : ∀ m : ℕ, SingularHomology R (V : Set X) m ≃ₗ[R] SingularHomology R Y m :=
    fun m ↦ homotopyEquivSingularHomologyEquiv R hEqV m
  let homeoUV : (U ∩ V : Set X) ≃ₜ
      ((euclSphereLower 0 ∩ euclSphereUpper 0 : Set (EuclSphere 1)) × Y) :=
    { toFun := fun x ↦ (⟨x.val.1, x.property.1.1, x.property.2.1⟩, x.val.2)
      invFun := fun p ↦
        ⟨(p.1.val, p.2), ⟨p.1.property.1, trivial⟩, ⟨p.1.property.2, trivial⟩⟩
      left_inv := fun ⟨⟨_, _⟩, ⟨_, _⟩, ⟨_, _⟩⟩ ↦ rfl
      right_inv := fun ⟨⟨_, _, _⟩, _⟩ ↦ rfl
      continuous_toFun :=
        (Continuous.subtype_mk (continuous_fst.comp continuous_subtypeVal) _).prodMk
          (continuous_snd.comp continuous_subtypeVal)
      continuous_invFun := Continuous.subtype_mk
        ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd) _ }
  let hUVEq : ContinuousMap.HomotopyEquiv (U ∩ V : Set X) (Bool × Y) :=
    homeoUV.toHomotopyEquiv.trans
      (homotopyEquivProdRight
        ((euclSphereInterHomotopyEquiv 0).trans euclSphereZeroHomeomorphBool.toHomotopyEquiv))
  let eUV : ∀ m : ℕ,
      (SingularHomology R Y m × SingularHomology R Y m) ≃ₗ[R]
        SingularHomology R (U ∩ V : Set X) m :=
    fun m ↦ (boolProdSingularHomologyEquiv R Y m).trans
      (homotopyEquivSingularHomologyEquiv R hUVEq.symm m)
  have hpU_eq : hEqU.toFun = ContinuousMap.snd.comp (mvInclUToX U) := rfl
  have hpV_eq : hEqV.toFun = ContinuousMap.snd.comp (mvInclVToX V) := rfl
  have hmvIn_fst : ∀ (m : ℕ) (a b : SingularHomology R Y m),
      eU m (mayerVietorisIn R U V m (eUV m (a, b))).1 = a + b := by
    intro m a b
    have hcomp : (hEqU.toFun.comp (mvInclUVToU U V)).comp hUVEq.invFun = ContinuousMap.snd := by
      ext ⟨b', y⟩; rfl
    have hm : singularHomologyMap R hUVEq.invFun m ≫
        singularHomologyMap R (mvInclUVToU U V) m ≫ singularHomologyMap R hEqU.toFun m =
        singularHomologyMap R ContinuousMap.snd m := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hcomp]
    have hval := congrArg (fun f ↦ f (boolProdSingularHomologyEquiv R Y m (a, b))) hm
    change (singularHomologyMap R hUVEq.invFun m ≫ singularHomologyMap R (mvInclUVToU U V) m ≫
      singularHomologyMap R hEqU.toFun m) (boolProdSingularHomologyEquiv R Y m (a, b)) = a + b
    rw [hval]
    exact singularHomologyMap_snd_boolProd_equiv R Y m a b
  have hmvIn_snd : ∀ (m : ℕ) (a b : SingularHomology R Y m),
      eV m (mayerVietorisIn R U V m (eUV m (a, b))).2 = -(a + b) := by
    intro m a b
    have hcomp : (hEqV.toFun.comp (mvInclUVToV U V)).comp hUVEq.invFun = ContinuousMap.snd := by
      ext ⟨b', y⟩; rfl
    have hm : singularHomologyMap R hUVEq.invFun m ≫
        singularHomologyMap R (mvInclUVToV U V) m ≫ singularHomologyMap R hEqV.toFun m =
        singularHomologyMap R ContinuousMap.snd m := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hcomp]
    have hval := congrArg (fun f ↦ f (boolProdSingularHomologyEquiv R Y m (a, b))) hm
    change eV m (-singularHomologyMap R (mvInclUVToV U V) m
      (singularHomologyMap R hUVEq.invFun m (boolProdSingularHomologyEquiv R Y m (a, b)))) =
      -(a + b)
    rw [map_neg]
    congr 1
    change (singularHomologyMap R hUVEq.invFun m ≫ singularHomologyMap R (mvInclUVToV U V) m ≫
      singularHomologyMap R hEqV.toFun m) (boolProdSingularHomologyEquiv R Y m (a, b)) = a + b
    rw [hval]
    exact singularHomologyMap_snd_boolProd_equiv R Y m a b
  have hsnd_out : ∀ (u : SingularHomology R (U : Set X) (n + 1))
      (v : SingularHomology R (V : Set X) (n + 1)),
      singularHomologyMap R ContinuousMap.snd (n + 1) (mayerVietorisOut R U V (n + 1) (u, v)) =
        eU (n + 1) u + eV (n + 1) v := by
    intro u v
    rw [mayerVietorisOut_apply, map_add]
    have h1 : singularHomologyMap R (mvInclUToX U) (n + 1) ≫
        singularHomologyMap R ContinuousMap.snd (n + 1) =
        singularHomologyMap R hEqU.toFun (n + 1) := by
      rw [← singularHomologyMap_comp, ← hpU_eq]
    have h2 : singularHomologyMap R (mvInclVToX V) (n + 1) ≫
        singularHomologyMap R ContinuousMap.snd (n + 1) =
        singularHomologyMap R hEqV.toFun (n + 1) := by
      rw [← singularHomologyMap_comp, ← hpV_eq]
    have hu := congrArg (fun f ↦ f u) h1
    have hv := congrArg (fun f ↦ f v) h2
    exact congrArg₂ (· + ·) hu hv
  let pMap : SingularHomology R X (n + 1) →ₗ[R] SingularHomology R Y (n + 1) :=
    (singularHomologyMap R ContinuousMap.snd (n + 1)).hom
  let qMap : SingularHomology R X (n + 1) →ₗ[R] SingularHomology R Y n :=
    ((LinearMap.fst R (SingularHomology R Y n) (SingularHomology R Y n)).comp
      (eUV n).symm.toLinearMap).comp (mayerVietorisBoundary R hU hV hUV n)
  let Φ : SingularHomology R X (n + 1) →ₗ[R]
      SingularHomology R Y (n + 1) × SingularHomology R Y n :=
    pMap.prod qMap
  refine LinearEquiv.ofBijective Φ ⟨?_, ?_⟩
  · -- Injectivity of `Φ`.
    intro z₁ z₂ hz
    have h0 : Φ (z₁ - z₂) = 0 := by rw [map_sub, hz, sub_self]
    suffices hsub : z₁ - z₂ = 0 from sub_eq_zero.mp hsub
    set z := z₁ - z₂
    have hp0 : pMap z = 0 := congrArg Prod.fst h0
    have hq0 : qMap z = 0 := congrArg Prod.snd h0
    have hδ0 : mayerVietorisBoundary R hU hV hUV n z = 0 := by
      rcases hab : (eUV n).symm (mayerVietorisBoundary R hU hV hUV n z) with ⟨a, b⟩
      have hδeq : mayerVietorisBoundary R hU hV hUV n z = eUV n (a, b) := by
        rw [← hab, LinearEquiv.apply_symm_apply]
      have ha0 : a = 0 := by
        have hq : qMap z = a := by simp only [LinearMap.coe_comp, LinearMap.coe_fst,
            LinearEquiv.coe_toLinearMap, Function.comp_apply, hab, qMap]
        rw [← hq, hq0]
      have hin0 : mayerVietorisIn R U V n (eUV n (a, b)) = 0 := by
        rw [← hδeq]
        exact (mayerVietoris_exact_left R hU hV hUV n _).mpr ⟨z, rfl⟩
      have hsum : a + b = 0 := by
        have hf := congrArg (fun p ↦ eU n p.1) hin0
        rw [hmvIn_fst n a b] at hf
        simpa only [Prod.fst_zero, map_zero] using hf
      have hb0 : b = 0 := by rw [ha0, zero_add] at hsum; exact hsum
      rw [hδeq, ha0, hb0]
      exact map_zero (eUV n)
    obtain ⟨⟨u, v⟩, huv⟩ := (mayerVietoris_exact_right R hU hV hUV n z).mp hδ0
    have hsum : eU (n + 1) u + eV (n + 1) v = 0 := by
      have hp := hsnd_out u v
      rw [huv] at hp
      exact hp.symm.trans hp0
    have heq : mayerVietorisIn R U V (n + 1) (eUV (n + 1) (eU (n + 1) u, 0)) = (u, v) := by
      apply Prod.ext
      · apply (eU (n + 1)).injective
        rw [hmvIn_fst (n + 1) (eU (n + 1) u) 0, add_zero]
      · apply (eV (n + 1)).injective
        rw [hmvIn_snd (n + 1) (eU (n + 1) u) 0, add_zero]
        exact (eq_neg_of_add_eq_zero_right hsum).symm
    rw [← huv]
    exact (mayerVietoris_exact_mid R hU hV hUV (n + 1) (u, v)).mpr
      ⟨eUV (n + 1) (eU (n + 1) u, 0), heq⟩
  · -- Surjectivity of `Φ`.
    rintro ⟨y₁, y₀⟩
    have hin0 : mayerVietorisIn R U V n (eUV n (y₀, -y₀)) = 0 := by
      apply Prod.ext
      · apply (eU n).injective
        rw [hmvIn_fst n y₀ (-y₀), add_neg_cancel, Prod.fst_zero, map_zero]
      · apply (eV n).injective
        rw [hmvIn_snd n y₀ (-y₀), add_neg_cancel, neg_zero, Prod.snd_zero, map_zero]
    obtain ⟨z₀, hz₀⟩ :=
      (mayerVietoris_exact_left R hU hV hUV n (eUV n (y₀, -y₀))).mp hin0
    let z := z₀ + mayerVietorisOut R U V (n + 1) ((eU (n + 1)).symm (y₁ - pMap z₀), 0)
    refine ⟨z, Prod.ext ?_ ?_⟩
    · change pMap z = y₁
      dsimp only [z, pMap]
      rw [map_add]
      change pMap z₀ + singularHomologyMap R ContinuousMap.snd (n + 1)
          (mayerVietorisOut R U V (n + 1) ((eU (n + 1)).symm (y₁ - pMap z₀), 0)) = y₁
      rw [hsnd_out, LinearEquiv.apply_symm_apply, map_zero, add_zero, add_sub_cancel]
    · change qMap z = y₀
      have hδout : mayerVietorisBoundary R hU hV hUV n
          (mayerVietorisOut R U V (n + 1) ((eU (n + 1)).symm (y₁ - pMap z₀), 0)) = 0 :=
        (mayerVietoris_exact_right R hU hV hUV n _).mpr ⟨_, rfl⟩
      simp only [z, qMap, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, map_add, hδout,
        map_zero, add_zero, hz₀, LinearEquiv.symm_apply_apply, LinearMap.fst_apply]

/-- Singular homology of the 2-torus `T² = Circle × Circle` with coefficients in any commutative
ring `R`: `H_0(T²; R) ≃ₗ[R] R`, `H_1(T²; R) ≃ₗ[R] R × R`, `H_2(T²; R) ≃ₗ[R] R`, and
`H_n(T²; R) = 0` for `n ≥ 3`. -/
def singularHomologyTorusEquiv (R : Type) [CommRing R] :
    PProd (SingularHomology R (Circle × Circle) 0 ≃ₗ[R] R)
      (PProd (SingularHomology R (Circle × Circle) 1 ≃ₗ[R] R × R)
        (PProd (SingularHomology R (Circle × Circle) 2 ≃ₗ[R] R)
          (∀ n : ℕ, 3 ≤ n → Subsingleton (SingularHomology R (Circle × Circle) n)))) :=
  haveI : PathConnectedSpace (EuclSphere 1) := euclSphere_pathConnected 0
  haveI : PathConnectedSpace Circle :=
    pathConnectedSpace_of_homotopyEquiv circleHomeomorphEuclSphereOne.toHomotopyEquiv
  let eC := singularHomologyCircleEquiv R
  ⟨pathConnectedSingularHomologyZeroEquiv R,
    ⟨(singularHomologyCircleProdSuccEquiv R Circle 0).trans (eC.2.1.prodCongr eC.1),
      ⟨(singularHomologyCircleProdSuccEquiv R Circle 1).trans
          ({ toFun := fun p ↦ eC.2.1 p.2
             map_add' := fun p q ↦ by simp only [Nat.reduceAdd, Prod.snd_add, map_add]
             map_smul' := fun r p ↦ by simp only [Nat.reduceAdd, Prod.smul_snd, map_smul,
                 smul_eq_mul, RingHom.id_apply]
             invFun := fun r ↦ (0, eC.2.1.symm r)
             left_inv := fun ⟨a, b⟩ ↦ by
               have : Subsingleton (SingularHomology R Circle 2) := eC.2.2 2 le_rfl
               exact Prod.ext (Subsingleton.elim 0 a) (eC.2.1.symm_apply_apply b)
             right_inv := fun r ↦ eC.2.1.apply_symm_apply r }),
        fun n hn ↦ by
          obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
          have : Subsingleton (SingularHomology R Circle (m + 1)) := eC.2.2 (m + 1) (by omega)
          have : Subsingleton (SingularHomology R Circle m) := eC.2.2 m (by omega)
          exact (singularHomologyCircleProdSuccEquiv R Circle m).toEquiv.subsingleton⟩⟩⟩

end TorusHomology

end TopologyByExample
