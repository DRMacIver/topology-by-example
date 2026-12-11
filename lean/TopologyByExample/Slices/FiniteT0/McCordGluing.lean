/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import Mathlib.Algebra.Homology.HomologySequenceLemmas

/-!
# Gluing singular homology comparisons across open covers

A map inducing isomorphisms on the singular homology of the two inverse
images and their intersection induces an isomorphism on the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory Set
open scoped ContinuousMap

namespace TopologyByExample.McCord

universe u

variable {R : Type} [CommRing R]
variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private def mapSmallSimplex (f : C(X, Y)) (U V : Set Y) (n : ℕ) :
    SmallSimplex (f ⁻¹' U) (f ⁻¹' V) n → SmallSimplex U V n :=
  fun t ↦ ⟨f.comp t.val, by
    rcases t.property with h | h
    · left
      rintro _ ⟨x, rfl⟩
      exact h ⟨x, rfl⟩
    · right
      rintro _ ⟨x, rfl⟩
      exact h ⟨x, rfl⟩⟩

private def mapSmallChain (R : Type) [CommRing R] (f : C(X, Y)) (U V : Set Y) (n : ℕ) :
    SmallChain R (f ⁻¹' U) (f ⁻¹' V) n →ₗ[R] SmallChain R U V n :=
  Finsupp.lmapDomain R R (mapSmallSimplex f U V n)

private theorem mapSmallChain_comm (R : Type) [CommRing R] (f : C(X, Y)) (U V : Set Y)
    (n : ℕ) :
    (smallChainIncl R U V n).comp (mapSmallChain R f U V n) =
      (concreteMapChain R f n).comp (smallChainIncl R (f ⁻¹' U) (f ⁻¹' V) n) := by
  apply Finsupp.lhom_ext'
  intro t
  apply LinearMap.ext
  intro r
  simp [smallChainIncl, mapSmallChain, mapSmallSimplex]

private def mapSmallComplex (R : Type) [CommRing R] (f : C(X, Y)) (U V : Set Y) :
    smallSingularChainComplex R (f ⁻¹' U) (f ⁻¹' V) ⟶ smallSingularChainComplex R U V where
  f n := ModuleCat.ofHom (mapSmallChain R f U V n)
  comm' i j hij := by
    change j + 1 = i at hij
    subst i
    rw [smallSingularChainComplex_d_succ, smallSingularChainComplex_d_succ]
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro t
    apply smallChainIncl_injective R U V j
    change (smallChainIncl R U V j)
        (smallBoundary R U V j (mapSmallChain R f U V (j + 1) t)) =
      (smallChainIncl R U V j)
        (mapSmallChain R f U V j (smallBoundary R (f ⁻¹' U) (f ⁻¹' V) j t))
    rw [← LinearMap.comp_apply, smallChainIncl_comp_smallBoundary, LinearMap.comp_apply,
      show smallChainIncl R U V (j + 1) (mapSmallChain R f U V (j + 1) t) =
        concreteMapChain R f (j + 1) (smallChainIncl R _ _ (j + 1) t) from
        LinearMap.congr_fun (mapSmallChain_comm R f U V (j + 1)) t,
      ← LinearMap.comp_apply, concreteBoundary_comp_mapChain, LinearMap.comp_apply,
      ← LinearMap.comp_apply (smallChainIncl R U V j), mapSmallChain_comm,
      LinearMap.comp_apply, ← LinearMap.comp_apply (smallChainIncl R _ _ j),
      smallChainIncl_comp_smallBoundary]
    rfl

private theorem mapSmallComplex_comm (R : Type) [CommRing R] (f : C(X, Y)) (U V : Set Y) :
    mapSmallComplex R f U V ≫ smallChainInclusion R U V =
      smallChainInclusion R (f ⁻¹' U) (f ⁻¹' V) ≫ concreteSingularChainMap R f := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
  exact ModuleCat.hom_ext (mapSmallChain_comm R f U V n)

/-- The product of two chain maps. -/
@[expose] def prodChainMap {K L K' L' : ChainComplex (ModuleCat.{u} R) ℕ}
    (f : K ⟶ K') (g : L ⟶ L') : prodChainComplex K L ⟶ prodChainComplex K' L' where
  f n := ModuleCat.ofHom ((f.f n).hom.prodMap (g.f n).hom)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    rintro ⟨a, b⟩
    exact Prod.ext (congrArg (fun m : K.X i ⟶ K'.X j ↦ m a) (f.comm i j))
      (congrArg (fun m : L.X i ⟶ L'.X j ↦ m b) (g.comm i j))

/-- The product of two quasi-isomorphisms is a quasi-isomorphism. -/
theorem prodChainMap_quasiIso {K L K' L' : ChainComplex (ModuleCat.{u} R) ℕ}
    (f : K ⟶ K') (g : L ⟶ L') [QuasiIso f] [QuasiIso g] : QuasiIso (prodChainMap f g) := by
  rw [quasiIso_iff]
  intro n
  rw [quasiIsoAt_iff_isIso_homologyMap]
  let e := (prodChainComplexHomologyEquiv K L n).trans
    (((asIso (HomologicalComplex.homologyMap f n)).toLinearEquiv.prodCongr
      (asIso (HomologicalComplex.homologyMap g n)).toLinearEquiv).trans
        (prodChainComplexHomologyEquiv K' L' n).symm)
  suffices he : HomologicalComplex.homologyMap (prodChainMap f g) n =
      ModuleCat.ofHom e.toLinearMap by
    rw [he]
    exact (LinearEquiv.toModuleIso e).isIso_hom
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  apply (prodChainComplexHomologyEquiv K' L' n).injective
  change (_, _) = (prodChainComplexHomologyEquiv K' L' n) (e x)
  simp only [e, LinearEquiv.trans_apply, LinearEquiv.apply_symm_apply,
    LinearEquiv.prodCongr_apply, Iso.toLinearEquiv_apply, asIso_hom]
  apply Prod.ext
  · change (_ ≫ HomologicalComplex.homologyMap (prodChainFst K' L') n) x =
      (HomologicalComplex.homologyMap (prodChainFst K L) n ≫
        HomologicalComplex.homologyMap f n) x
    rw [← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp]
    rfl
  · change (_ ≫ HomologicalComplex.homologyMap (prodChainSnd K' L') n) x =
      (HomologicalComplex.homologyMap (prodChainSnd K L) n ≫
        HomologicalComplex.homologyMap g n) x
    rw [← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp]
    rfl

/-- Naturality on the short exact sequence of concrete Mayer–Vietoris chain complexes. -/
def mapMayerVietorisShortComplex (R : Type) [CommRing R] (f : C(X, Y)) (U V : Set Y) :
    mayerVietorisShortComplex R (f ⁻¹' U) (f ⁻¹' V) ⟶ mayerVietorisShortComplex R U V where
  τ₁ := concreteSingularChainMap R (f.restrictPreimage (U ∩ V))
  τ₂ := prodChainMap (concreteSingularChainMap R (f.restrictPreimage U))
    (concreteSingularChainMap R (f.restrictPreimage V))
  τ₃ := mapSmallComplex R f U V
  comm₁₂ := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
    apply ModuleCat.hom_ext
    apply Finsupp.lhom_ext'
    intro t
    apply LinearMap.ext
    intro r
    apply Prod.ext <;>
      simp only [mayerVietorisShortComplex, prodChainMap, prodChainInl, prodChainInr,
        Preadditive.comp_sub, HomologicalComplex.sub_f_apply, HomologicalComplex.comp_f,
        concreteSingularChainMap_f, ModuleCat.hom_sub, ModuleCat.hom_comp,
        ConcreteCategory.hom_ofHom, LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
        LinearMap.sub_apply, Prod.fst_sub, Prod.snd_sub, Preadditive.sub_comp, Category.assoc,
        concreteMapChain_single, LinearMap.inl_apply, LinearMap.inr_apply, LinearMap.prodMap_apply,
        map_zero, sub_zero, zero_sub] <;>
      erw [concreteMapChain_single, concreteMapChain_single] <;> rfl
  comm₂₃ := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    rintro ⟨a, b⟩
    symm
    change mapSmallChain R f U V n
        (smallMapFromU R (f ⁻¹' U) (f ⁻¹' V) n a + smallMapFromV R (f ⁻¹' U) (f ⁻¹' V) n b) =
      smallMapFromU R U V n (concreteMapChain R (f.restrictPreimage U) n a) +
        smallMapFromV R U V n (concreteMapChain R (f.restrictPreimage V) n b)
    rw [map_add]
    congr 1
    · change ((mapSmallChain R f U V n).comp (smallMapFromU R (f ⁻¹' U) (f ⁻¹' V) n)) a = _
      rw [show (mapSmallChain R f U V n).comp (smallMapFromU R (f ⁻¹' U) (f ⁻¹' V) n) =
          (smallMapFromU R U V n).comp (concreteMapChain R (f.restrictPreimage U) n) by
        apply Finsupp.lhom_ext'
        intro t
        apply LinearMap.ext
        intro r
        simp [mapSmallChain, mapSmallSimplex, smallMapFromU]
        congr 1]
      rfl
    · change ((mapSmallChain R f U V n).comp (smallMapFromV R (f ⁻¹' U) (f ⁻¹' V) n)) b = _
      rw [show (mapSmallChain R f U V n).comp (smallMapFromV R (f ⁻¹' U) (f ⁻¹' V) n) =
          (smallMapFromV R U V n).comp (concreteMapChain R (f.restrictPreimage V) n) by
        apply Finsupp.lhom_ext'
        intro t
        apply LinearMap.ext
        intro r
        simp [mapSmallChain, mapSmallSimplex, smallMapFromV]
        congr 1]
      rfl

/-- If a continuous map induces singular homology isomorphisms on the inverse images of
both members of a binary open cover and their intersection, it does so globally. -/
theorem quasiIso_of_binaryOpenCover (R : Type) [CommRing R] (f : C(X, Y))
    (U V : Set Y) (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    (hu : QuasiIso (concreteSingularChainMap R (f.restrictPreimage U)))
    (hv : QuasiIso (concreteSingularChainMap R (f.restrictPreimage V)))
    (huv : QuasiIso (concreteSingularChainMap R (f.restrictPreimage (U ∩ V)))) :
    QuasiIso (concreteSingularChainMap R f) := by
  have hpre : f ⁻¹' U ∪ f ⁻¹' V = univ := by rw [← preimage_union, hUV, preimage_univ]
  have qsmall : QuasiIso (mapSmallComplex R f U V) :=
    HomologicalComplex.HomologySequence.quasiIso_τ₃ (mapMayerVietorisShortComplex R f U V)
      (mayerVietorisShortExact R _ _) (mayerVietorisShortExact R _ _) huv
      (prodChainMap_quasiIso _ _)
  have qincl : QuasiIso (smallChainInclusion R (f ⁻¹' U) (f ⁻¹' V)) := by
    rw [quasiIso_iff]
    intro n
    exact (quasiIsoAt_iff_isIso_homologyMap _ _).2
      (isIso_smallChainInclusion_homology R (hU.preimage f.continuous)
        (hV.preimage f.continuous) hpre n)
  have qincl' : QuasiIso (smallChainInclusion R U V) := by
    rw [quasiIso_iff]
    intro n
    exact (quasiIsoAt_iff_isIso_homologyMap _ _).2
      (isIso_smallChainInclusion_homology R hU hV hUV n)
  have : QuasiIso (smallChainInclusion R (f ⁻¹' U) (f ⁻¹' V) ≫ concreteSingularChainMap R f) := by
    rw [← mapSmallComplex_comm]
    infer_instance
  exact quasiIso_of_comp_left (smallChainInclusion R (f ⁻¹' U) (f ⁻¹' V)) _


/-- The concrete singular chain map is a quasi-isomorphism exactly when each
singular homology map is an isomorphism. -/
theorem quasiIso_concreteSingularChainMap_iff (R : Type) [CommRing R] (f : C(X, Y)) :
    QuasiIso (concreteSingularChainMap R f) ↔ ∀ n, IsIso (singularHomologyMap R f n) := by
  rw [quasiIso_iff]
  apply forall_congr'
  intro n
  rw [quasiIsoAt_iff_isIso_homologyMap]
  have h := singularHomologyIsoConcrete_naturality R f n
  change singularHomologyMap R f n ≫ (singularHomologyIsoConcrete R Y n).hom =
    (singularHomologyIsoConcrete R X n).hom ≫
      HomologicalComplex.homologyMap (concreteSingularChainMap R f) n at h
  constructor
  · intro
    have : IsIso (singularHomologyMap R f n ≫ (singularHomologyIsoConcrete R Y n).hom) := by
      rw [h]
      infer_instance
    exact IsIso.of_isIso_comp_right _ (singularHomologyIsoConcrete R Y n).hom
  · intro
    have : IsIso ((singularHomologyIsoConcrete R X n).hom ≫
        HomologicalComplex.homologyMap (concreteSingularChainMap R f) n) := by
      rw [← h]
      infer_instance
    exact IsIso.of_isIso_comp_left (singularHomologyIsoConcrete R X n).hom _

/-- A homotopy equivalence induces a quasi-isomorphism on concrete singular chains. -/
theorem quasiIso_concreteSingularChainMap_of_homotopyEquiv (R : Type) [CommRing R]
    (e : X ≃ₕ Y) : QuasiIso (concreteSingularChainMap R e.toFun) := by
  rw [quasiIso_concreteSingularChainMap_iff]
  intro n
  exact (show SingularHomology R X n ≅ SingularHomology R Y n from {
    hom := singularHomologyMap R e.toFun n
    inv := singularHomologyMap R e.invFun n
    hom_inv_id := by
      rw [← singularHomologyMap_comp, singularHomologyMap_congr_homotopic R e.left_inv n,
        singularHomologyMap_id]
    inv_hom_id := by
      rw [← singularHomologyMap_comp, singularHomologyMap_congr_homotopic R e.right_inv n,
        singularHomologyMap_id] }).isIso_hom

/-- Every map between contractible spaces induces a singular homology isomorphism. -/
theorem quasiIso_concreteSingularChainMap_of_contractible (R : Type) [CommRing R]
    [ContractibleSpace X] [ContractibleSpace Y] (f : C(X, Y)) :
    QuasiIso (concreteSingularChainMap R f) := by
  obtain ⟨x, hx⟩ := id_nullhomotopic X
  obtain ⟨y, hy⟩ := id_nullhomotopic Y
  let e : X ≃ₕ Y := {
    toFun := f
    invFun := ContinuousMap.const Y x
    left_inv := hx.symm
    right_inv := by
      change (ContinuousMap.const Y (f x)).Homotopic (ContinuousMap.id Y)
      exact ((ContinuousMap.homotopic_const_iff).2 (PathConnectedSpace.joined _ _)).trans hy.symm }
  exact quasiIso_concreteSingularChainMap_of_homotopyEquiv R e

private theorem quasiIso_of_restrict_conjugate {X' Y' : Type u}
    [TopologicalSpace X'] [TopologicalSpace Y'] (f : C(X, Y)) (f' : C(X', Y'))
    (eX : X ≃ₜ X') (eY : Y ≃ₜ Y') (h : f'.comp eX.toContinuousMap = eY.toContinuousMap.comp f)
    (hf' : QuasiIso (concreteSingularChainMap R f')) :
    QuasiIso (concreteSingularChainMap R f) := by
  rw [quasiIso_concreteSingularChainMap_iff] at hf' ⊢
  have hX := (quasiIso_concreteSingularChainMap_iff R _).mp
    (quasiIso_concreteSingularChainMap_of_homotopyEquiv R eX.toHomotopyEquiv)
  have hY := (quasiIso_concreteSingularChainMap_iff R _).mp
    (quasiIso_concreteSingularChainMap_of_homotopyEquiv R eY.toHomotopyEquiv)
  intro n
  have e := congrArg (fun g : C(X, Y') ↦ singularHomologyMap R g n) h
  rw [singularHomologyMap_comp, singularHomologyMap_comp] at e
  have : IsIso (singularHomologyMap R eX.toContinuousMap n) := hX n
  have : IsIso (singularHomologyMap R eY.toContinuousMap n) := hY n
  have := hf' n
  have : IsIso (singularHomologyMap R f n ≫ singularHomologyMap R eY.toContinuousMap n) := by
    rw [← e]
    infer_instance
  exact IsIso.of_isIso_comp_right _ (singularHomologyMap R eY.toContinuousMap n)

private def subspaceWithin {A W : Set X} (hAW : A ⊆ W) :
    (Subtype.val ⁻¹' A : Set W) ≃ₜ A where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, hAW x.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

private theorem quasiIso_restrictPreimage_inclusion (f : C(X, Y)) {A W : Set Y}
    (hAW : A ⊆ W) (h : QuasiIso (concreteSingularChainMap R (f.restrictPreimage A))) :
    QuasiIso (concreteSingularChainMap R ((f.restrictPreimage W).restrictPreimage
      (Subtype.val ⁻¹' A : Set W))) := by
  apply quasiIso_of_restrict_conjugate _ _ (subspaceWithin (preimage_mono hAW))
    (subspaceWithin hAW) _ h
  rfl

private theorem quasiIso_of_empty_target (R : Type) [CommRing R] (f : C(X, Y)) [IsEmpty Y] :
    QuasiIso (concreteSingularChainMap R f) := by
  let : IsEmpty X := Function.isEmpty f
  let e : X ≃ₜ Y := {
    toFun := f
    invFun := isEmptyElim
    left_inv := isEmptyElim
    right_inv := isEmptyElim
    continuous_toFun := f.continuous
    continuous_invFun := continuous_of_discreteTopology }
  exact quasiIso_concreteSingularChainMap_of_homotopyEquiv R e.toHomotopyEquiv

private def univWithin (X : Type u) [TopologicalSpace X] : X ≃ₜ (univ : Set X) where
  toFun x := ⟨x, mem_univ _⟩
  invFun := Subtype.val
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_id.subtype_mk _
  continuous_invFun := continuous_subtypeVal

private def preimageUniv (f : C(X, Y)) : X ≃ₜ (f ⁻¹' (univ : Set Y)) where
  toFun x := ⟨x, mem_univ _⟩
  invFun := Subtype.val
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_id.subtype_mk _
  continuous_invFun := continuous_subtypeVal

section Finite

open Topology
variable [PartialOrder Y] [Finite Y] [Topology.IsUpperSet Y]

private theorem quasiIso_on_uppers (R : Type) [CommRing R] (f : C(X, Y))
    (hprincipal : ∀ a : Y, QuasiIso (concreteSingularChainMap R (f.restrictPreimage (Ici a))))
    (W : Set Y) (hW : IsUpperSet W) :
    QuasiIso (concreteSingularChainMap R (f.restrictPreimage W)) := by
  classical
  induction W using (measure (Set.ncard : Set Y → ℕ)).wf.induction with
  | h W ih =>
    by_cases hw : W.Nonempty
    · obtain ⟨a, ha⟩ := exists_minimal_of_wellFoundedLT (fun x ↦ x ∈ W) hw
      have hAW : Ici a ⊆ W := fun x hx ↦ hW hx ha.1
      by_cases h_eq : W = Ici a
      · rw [h_eq]
        exact hprincipal a
      let A : Set Y := Ici a
      let B : Set Y := W \ {a}
      have hB : IsUpperSet B := by
        intro x y hxy hx
        refine ⟨hW hxy hx.1, fun hy ↦ hx.2 ?_⟩
        have hy' : y = a := hy
        have hxa : x ≤ a := hy' ▸ hxy
        exact le_antisymm hxa (ha.2 hx.1 hxa)
      have hBW : B ⊆ W := sdiff_subset
      have hABW : A ∩ B ⊆ W := inter_subset_right.trans hBW
      have hltB : B ⊂ W := ⟨hBW, fun h ↦ (h ha.1).2 rfl⟩
      have hltAB : A ∩ B ⊂ W := (inter_subset_right : A ∩ B ⊆ B).trans_ssubset hltB
      let A' : Set W := Subtype.val ⁻¹' A
      let B' : Set W := Subtype.val ⁻¹' B
      have hA' : IsOpen A' :=
        (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a)).preimage
          continuous_subtypeVal
      have hB' : IsOpen B' :=
        (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr hB).preimage continuous_subtypeVal
      have hcov : A' ∪ B' = univ := by
        apply eq_univ_of_forall
        intro x
        by_cases hx : (x : Y) = a
        · left
          change a ≤ (x : Y)
          rw [hx]
        · exact Or.inr ⟨x.property, hx⟩
      apply quasiIso_of_binaryOpenCover R (f.restrictPreimage W) A' B' hA' hB' hcov
      · exact quasiIso_restrictPreimage_inclusion f hAW (hprincipal a)
      · exact quasiIso_restrictPreimage_inclusion f hBW
          (ih B (ncard_lt_ncard hltB) hB)
      · exact quasiIso_restrictPreimage_inclusion f hABW
          (ih (A ∩ B) (ncard_lt_ncard hltAB) ((IsUpperSet.Ici a).inter hB))
    · have he : W = ∅ := not_nonempty_iff_eq_empty.mp hw
      subst W
      exact quasiIso_of_empty_target R _

/-- For a finite partial order with the upper-set topology, a map inducing a singular
homology isomorphism over every principal open set induces one globally. -/
theorem quasiIso_of_principalOpen (R : Type) [CommRing R] (f : C(X, Y))
    (hprincipal : ∀ a : Y, QuasiIso (concreteSingularChainMap R (f.restrictPreimage (Ici a)))) :
    QuasiIso (concreteSingularChainMap R f) :=
  quasiIso_of_restrict_conjugate f _ (preimageUniv f) (univWithin Y) rfl
    (quasiIso_on_uppers R f hprincipal univ isUpperSet_univ)

end Finite

end TopologyByExample.McCord
