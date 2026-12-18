/-
Copyright (c) 2026 The Tau Ceti contributors, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors, Lucas Wiman
-/
module

import Mathlib.Algebra.Homology.HomologicalComplexAbelian
public import Mathlib.Algebra.Homology.HomologySequenceLemmas
public import Mathlib.AlgebraicTopology.SimplicialSet.SubcomplexColimits
public import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
public import Mathlib.Analysis.Normed.Group.BallSphere
public import Mathlib.Analysis.Normed.Module.Ball.Action
public import Mathlib.Analysis.Normed.Module.RCLike.Real
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Topology.Homotopy.Affine
public import Mathlib.Topology.Homotopy.Equiv
public import TauCeti.AlgebraicTopology.Part01
public import TauCeti.Analysis.All
public import TauCeti.CategoryTheory.All
public import TauCeti.Topology.All

/-!
# `TauCeti.AlgebraicTopology.Part02`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TauCeti.AlgebraicTopology.Singular.MayerVietoris.Basic
section _Consolidated_001

/-!
# The Mayer–Vietoris sequence in singular homology

Let `U` and `V` be open subsets of a topological space `X` with `U ∪ V = X`, and let `R` be an
object of an abelian category with coproducts. This file constructs the Mayer–Vietoris long exact
sequence of singular homology with coefficients in `R`,
`⋯ ⟶ Hₙ(U ∩ V) ⟶ Hₙ(U) ⊞ Hₙ(V) ⟶ Hₙ(X) ⟶ Hₙ₋₁(U ∩ V) ⟶ ⋯`,
whose first map is `(i_U, -i_V)` and whose second map is `j_U + j_V`, the `i` and `j` being the
maps induced by the inclusions. The connecting morphism is natural in maps of covered spaces.

The construction is the one of Hatcher. For any two subsets `U` and `V` of `X`, the singular
simplicial sets of `U ∩ V`, `U` and `V` form a pushout square with the subcomplex of singular
simplices of `X` lying in `U` or in `V` (`TopCat.isPushout_toSSet_inter_smallSingularSubcomplex`),
so the Mayer–Vietoris sequence of simplicial sets applies to it. When `U` and `V` are open and
cover `X`, the small-chain theorem (`TauCeti.smallSingularHomologyIso`), which is also the core
of the proof of excision, identifies the homology of that subcomplex with the singular homology
of `X`.

## Main definitions and results

* `TopCat.isPushout_toSSet_inter_smallSingularSubcomplex`: the pushout square of singular
  simplicial sets of an intersection.
* `TopCat.mayerVietorisδ`: the Mayer–Vietoris connecting morphism `Hₙ(X) ⟶ Hₘ(U ∩ V)`,
  `m + 1 = n`, characterized by `TopCat.homologyMap_ι_comp_mayerVietorisδ`. The other two maps
  of the sequence are `SSet.mayerVietorisToBiprod` and `SSet.mayerVietorisFromBiprod` applied to
  the maps of singular simplicial sets induced by the inclusions.
* `TopCat.mayerVietoris_exact₁`, `TopCat.mayerVietoris_exact₂`, `TopCat.mayerVietoris_exact₃`:
  exactness at `Hₘ(U ∩ V)`, at `Hₙ(U) ⊞ Hₙ(V)` and at `Hₙ(X)`.
* `TopCat.epi_mayerVietorisFromBiprod_zero`: surjectivity at the degree-zero endpoint.
* `TopCat.mayerVietorisδ_naturality`: naturality of the connecting morphism.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.2, the Mayer–Vietoris sequences.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits Topology

universe w v u

namespace TopCat

variable {X : TopCat.{w}}

variable (U V : Set X)

/-- **The singular simplicial sets of an intersection form a pushout square.** For subsets `U` and
`V` of `X`, the singular simplicial sets of `U ∩ V`, `U` and `V` form a pushout square with the
subcomplex of singular simplices of `X` whose image lies in `U` or in `V`. -/
theorem isPushout_toSSet_inter_smallSingularSubcomplex :
    IsPushout (toSSet.map (ofHom (ContinuousMap.inclusion (Set.inter_subset_left (t := V)))))
      (toSSet.map (ofHom (ContinuousMap.inclusion (Set.inter_subset_right (s := U)))))
      (toSmallSingularSubcomplex ![U, V] (Matrix.cons_val_zero U ![V]).superset)
      (toSmallSingularSubcomplex ![U, V]
        ((Matrix.cons_val_one U ![V]).trans (Matrix.cons_val_zero V ![])).superset) := by
  let fI := toSSet.map (ofHom (ContinuousMap.subtypeVal (U ∩ V)))
  let fU := toSSet.map (ofHom (ContinuousMap.subtypeVal U))
  let fV := toSSet.map (ofHom (ContinuousMap.subtypeVal V))
  let A := SSet.Subcomplex.range fI
  let B := SSet.Subcomplex.range fU
  let C := SSet.Subcomplex.range fV
  let D := X.smallSingularSubcomplex ![U, V]
  have h_inf : B ⊓ C = A := by
    ext n σ
    -- The lattice structure on subcomplexes is computed pointwise on their `obj` sets.
    change (σ ∈ B.obj n ∧ σ ∈ C.obj n) ↔ σ ∈ A.obj n
    rw [mem_range_toSSet_subtypeVal_iff U,
      mem_range_toSSet_subtypeVal_iff V,
      mem_range_toSSet_subtypeVal_iff (U ∩ V)]
    exact Set.subset_inter_iff.symm
  have h_sup : B ⊔ C = D := by
    ext n σ
    -- Supremum of subcomplexes is also computed pointwise.
    change (σ ∈ B.obj n ∨ σ ∈ C.obj n) ↔ σ ∈ D.obj n
    rw [mem_range_toSSet_subtypeVal_iff U,
      mem_range_toSSet_subtypeVal_iff V, mem_smallSingularSubcomplex_iff]
    simp only [Fin.exists_fin_two, Matrix.cons_val_zero, Matrix.cons_val_one]
  have sq : SSet.Subcomplex.BicartSq A B C D := ⟨h_sup, h_inf⟩
  have hi : Mono fI := Functor.map_mono _ _
  have hu : Mono fU := Functor.map_mono _ _
  have hv : Mono fV := Functor.map_mono _ _
  refine sq.isPushout.of_iso'
    (asIso (SSet.Subcomplex.toRange fI))
    (asIso (SSet.Subcomplex.toRange fU))
    (asIso (SSet.Subcomplex.toRange fV)) (Iso.refl _) ?_ ?_ ?_ ?_
  · rw [← cancel_mono B.ι]
    -- `toRange` followed by the range inclusion is the original singular map.
    change fI = toSSet.map (ofHom (ContinuousMap.inclusion (Set.inter_subset_left (t := V)))) ≫ fU
    rw [← Functor.map_comp]
    rfl
  · rw [← cancel_mono C.ι]
    -- `toRange` followed by the range inclusion is the original singular map.
    change fI = toSSet.map (ofHom (ContinuousMap.inclusion (Set.inter_subset_right (s := U)))) ≫ fV
    rw [← Functor.map_comp]
    rfl
  · rw [← cancel_mono D.ι]
    -- The range isomorphism reduces this side to the inclusion into `X.toSSet`.
    change fU = toSmallSingularSubcomplex ![U, V]
      (Matrix.cons_val_zero U ![V]).superset ≫ D.ι
    exact (toSmallSingularSubcomplex_ι _ _).symm
  · rw [← cancel_mono D.ι]
    -- The range isomorphism reduces this side to the inclusion into `X.toSSet`.
    change fV = toSmallSingularSubcomplex ![U, V]
      ((Matrix.cons_val_one U ![V]).trans (Matrix.cons_val_zero V ![])).superset ≫ D.ι
    exact (toSmallSingularSubcomplex_ι _ _).symm

/-! ### The Mayer–Vietoris sequence of an open cover by two sets -/

variable {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Abelian C] (R : C)
  {U V} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ)

include hU hV in
private lemma isOpen_vecCons : ∀ i, IsOpen (![U, V] i) := by
  simp only [Nat.succ_eq_add_one, Nat.reduceAdd, Fin.forall_fin_two, Fin.isValue,
      Matrix.cons_val_zero, hU, Matrix.cons_val_one, Matrix.cons_val_fin_one, hV, and_self]

include hUV in
private lemma iUnion_vecCons : ⋃ i, ![U, V] i = Set.univ := by
  rw [← hUV]
  ext
  simp only [Nat.succ_eq_add_one, Nat.reduceAdd, Set.mem_iUnion, Fin.exists_fin_two, Fin.isValue,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one, Set.mem_union]

/-- The Mayer–Vietoris connecting morphism `Hₙ(X) ⟶ Hₘ(U ∩ V)`, where `m + 1 = n`, for an open
cover of `X` by `U` and `V`. It is the connecting morphism of the Mayer–Vietoris sequence of the
singular simplicial sets of `U ∩ V`, `U` and `V`, precomposed with the inverse of the small-chain
isomorphism. -/
def mayerVietorisδ (n m : ℕ) (h : m + 1 = n := by lia) :
    (toSSet.obj X).homology R n ⟶ (toSSet.obj (of ↥(U ∩ V))).homology R m :=
  (TauCeti.smallSingularHomologyIso R ![U, V] (isOpen_vecCons hU hV) (iUnion_vecCons hUV) n).inv ≫
    SSet.mayerVietorisδ R (isPushout_toSSet_inter_smallSingularSubcomplex U V) n m h

/-- The Mayer–Vietoris connecting morphism of the open cover restricts, on the homology of the
singular simplices lying in `U` or in `V`, to that of the pushout square of singular simplicial
sets. Since that homology maps isomorphically onto `Hₙ(X)`, this characterizes it. -/
@[reassoc (attr := simp)]
lemma homologyMap_ι_comp_mayerVietorisδ (n m : ℕ) (h : m + 1 = n := by lia) :
    SSet.homologyMap (X.smallSingularSubcomplex ![U, V]).ι R n ≫ mayerVietorisδ R hU hV hUV n m h =
      SSet.mayerVietorisδ R (isPushout_toSSet_inter_smallSingularSubcomplex U V) n m h := by
  rw [mayerVietorisδ, SSet.homologyMap, ← TauCeti.smallSingularHomologyIso_hom R ![U, V]
    (isOpen_vecCons hU hV) (iUnion_vecCons hUV), Iso.hom_inv_id_assoc]

private lemma mayerVietorisFromBiprod_comp_homologyMap_ι (n : ℕ) :
    SSet.mayerVietorisFromBiprod R
        (toSmallSingularSubcomplex ![U, V] (Matrix.cons_val_zero U ![V]).superset)
        (toSmallSingularSubcomplex ![U, V]
          ((Matrix.cons_val_one U ![V]).trans (Matrix.cons_val_zero V ![])).superset) n ≫
      SSet.homologyMap (X.smallSingularSubcomplex ![U, V]).ι R n =
    SSet.mayerVietorisFromBiprod R (toSSet.map (ofHom (ContinuousMap.subtypeVal U)))
      (toSSet.map (ofHom (ContinuousMap.subtypeVal V))) n := by
  ext <;> simp [← SSet.homologyMap_comp]

@[reassoc (attr := simp)]
lemma mayerVietorisδ_toBiprod (n m : ℕ) (h : m + 1 = n := by lia) :
    mayerVietorisδ R hU hV hUV n m h ≫
      SSet.mayerVietorisToBiprod R
        (toSSet.map (ofHom (ContinuousMap.inclusion (Set.inter_subset_left (t := V)))))
        (toSSet.map (ofHom (ContinuousMap.inclusion (Set.inter_subset_right (s := U))))) m = 0 := by
  simp only [mayerVietorisδ, Nat.succ_eq_add_one, Nat.reduceAdd, Fin.isValue, Category.assoc,
      SSet.mayerVietorisδ_toBiprod, comp_zero]

@[reassoc (attr := simp)]
lemma mayerVietorisFromBiprod_δ (n m : ℕ) (h : m + 1 = n := by lia) :
    SSet.mayerVietorisFromBiprod R (toSSet.map (ofHom (ContinuousMap.subtypeVal U)))
        (toSSet.map (ofHom (ContinuousMap.subtypeVal V))) n ≫
      mayerVietorisδ R hU hV hUV n m h = 0 := by
  rw [← mayerVietorisFromBiprod_comp_homologyMap_ι, Category.assoc,
    homologyMap_ι_comp_mayerVietorisδ R hU hV hUV n m h, SSet.mayerVietorisFromBiprod_δ R _ n m h]

/-- **Exactness of the Mayer–Vietoris sequence at `Hₘ(U ∩ V)`.** -/
lemma mayerVietoris_exact₁ (n m : ℕ) (h : m + 1 = n := by lia) :
    (ShortComplex.mk _ _ (mayerVietorisδ_toBiprod R hU hV hUV n m h)).Exact := by
  refine (ShortComplex.exact_iff_of_iso ?_).1
    (SSet.mayerVietoris_exact₁ R (isPushout_toSSet_inter_smallSingularSubcomplex U V) n m h)
  refine ShortComplex.isoMk
    (TauCeti.smallSingularHomologyIso R _ (isOpen_vecCons hU hV) (iUnion_vecCons hUV) n)
    (Iso.refl _) (Iso.refl _) ?_ (by simp only [Iso.refl_hom, Category.id_comp, Category.comp_id])
  dsimp only
  rw [Iso.refl_hom, Category.comp_id, TauCeti.smallSingularHomologyIso_hom,
    homologyMap_ι_comp_mayerVietorisδ R hU hV hUV n m h]

include hU hV hUV in
/-- **Exactness of the Mayer–Vietoris sequence at `Hₙ(U) ⊞ Hₙ(V)`.** -/
lemma mayerVietoris_exact₂ (n : ℕ) :
    (ShortComplex.mk _ _
      (SSet.mayerVietorisToBiprod_fromBiprod R ((commSq_ofHom_inter U V).map toSSet) n)).Exact := by
  refine (ShortComplex.exact_iff_of_iso ?_).1
    (SSet.mayerVietoris_exact₂ R (isPushout_toSSet_inter_smallSingularSubcomplex U V) n)
  refine ShortComplex.isoMk (Iso.refl _) (Iso.refl _)
    (TauCeti.smallSingularHomologyIso R _ (isOpen_vecCons hU hV) (iUnion_vecCons hUV) n)
    (by simp only [Iso.refl_hom, Category.id_comp, Category.comp_id]) ?_
  dsimp only
  rw [TauCeti.smallSingularHomologyIso_hom, Iso.refl_hom, Category.id_comp,
    mayerVietorisFromBiprod_comp_homologyMap_ι]

/-- **Exactness of the Mayer–Vietoris sequence at `Hₙ(X)`.** -/
lemma mayerVietoris_exact₃ (n m : ℕ) (h : m + 1 = n := by lia) :
    (ShortComplex.mk _ _ (mayerVietorisFromBiprod_δ R hU hV hUV n m h)).Exact := by
  refine (ShortComplex.exact_iff_of_iso ?_).1
    (SSet.mayerVietoris_exact₃ R (isPushout_toSSet_inter_smallSingularSubcomplex U V) n m h)
  refine ShortComplex.isoMk (Iso.refl _)
    (TauCeti.smallSingularHomologyIso R _ (isOpen_vecCons hU hV) (iUnion_vecCons hUV) n)
    (Iso.refl _) ?_ ?_
  · dsimp only
    rw [TauCeti.smallSingularHomologyIso_hom, Iso.refl_hom, Category.id_comp,
      mayerVietorisFromBiprod_comp_homologyMap_ι]
  · dsimp only
    rw [Iso.refl_hom, Category.comp_id, TauCeti.smallSingularHomologyIso_hom,
    homologyMap_ι_comp_mayerVietorisδ R hU hV hUV n m h]

include hU hV hUV in
/-- The map `H₀(U) ⊞ H₀(V) ⟶ H₀(X)` at the end of the Mayer–Vietoris sequence is an
epimorphism. -/
lemma epi_mayerVietorisFromBiprod_zero :
    Epi (SSet.mayerVietorisFromBiprod R (toSSet.map (ofHom (ContinuousMap.subtypeVal U)))
      (toSSet.map (ofHom (ContinuousMap.subtypeVal V))) 0) := by
  have hepi : Epi (SSet.mayerVietorisFromBiprod R
      (toSmallSingularSubcomplex ![U, V] (Matrix.cons_val_zero U ![V]).superset)
      (toSmallSingularSubcomplex ![U, V]
        ((Matrix.cons_val_one U ![V]).trans (Matrix.cons_val_zero V ![])).superset) 0 ≫
      SSet.homologyMap (X.smallSingularSubcomplex ![U, V]).ι R 0) := by
    have : Epi (SSet.homologyMap (X.smallSingularSubcomplex ![U, V]).ι R 0) := by
      -- `smallSingularHomologyIso` identifies this inclusion map with an isomorphism.
      change Epi (HomologicalComplex.homologyMap
        (SSet.chainComplexMap (X.smallSingularSubcomplex ![U, V]).ι R) 0)
      rw [← TauCeti.smallSingularHomologyIso_hom R ![U, V]
        (isOpen_vecCons hU hV) (iUnion_vecCons hUV)]
      infer_instance
    have := SSet.epi_mayerVietorisFromBiprod_zero R
      (isPushout_toSSet_inter_smallSingularSubcomplex U V)
    exact epi_comp _ _
  rw [mayerVietorisFromBiprod_comp_homologyMap_ι] at hepi
  exact hepi

variable {Y : TopCat.{w}} {U' V' : Set Y} (hU' : IsOpen U') (hV' : IsOpen V')
  (hUV' : U' ∪ V' = Set.univ) (f : X ⟶ Y) (hfU : Set.MapsTo f U U') (hfV : Set.MapsTo f V V')

/-- **Naturality of the Mayer–Vietoris connecting morphism.** A map `f : X ⟶ Y` carrying `U` into
`U'` and `V` into `V'` commutes with the connecting morphisms, where `U ∩ V ⟶ U' ∩ V'` is the
restriction of `f`. -/
@[reassoc]
lemma mayerVietorisδ_naturality (n m : ℕ) (h : m + 1 = n := by lia) :
    mayerVietorisδ R hU hV hUV n m h ≫
        SSet.homologyMap (toSSet.map (ofHom ⟨(hfU.inter_inter hfV).restrict,
          f.hom.continuous.restrict (hfU.inter_inter hfV)⟩)) R m =
      SSet.homologyMap (toSSet.map f) R n ≫ mayerVietorisδ R hU' hV' hUV' n m h := by
  have hf : ∀ i, Set.MapsTo f (![U, V] i) (![U', V'] (id i)) := by
    simp only [Nat.succ_eq_add_one, Nat.reduceAdd, id_eq, Fin.forall_fin_two, Fin.isValue,
        Matrix.cons_val_zero, hfU, Matrix.cons_val_one, Matrix.cons_val_fin_one, hfV, and_self]
  have hsmall := TauCeti.smallSingularHomologyIso_naturality R ![U, V] (isOpen_vecCons hU hV)
    (iUnion_vecCons hUV) ![U', V'] f id hf (isOpen_vecCons hU' hV') (iUnion_vecCons hUV') n
  have hnat := SSet.mayerVietorisδ_naturality R
    (toSSet.map (ofHom ⟨(hfU.inter_inter hfV).restrict,
      f.hom.continuous.restrict (hfU.inter_inter hfV)⟩))
    (toSSet.map (ofHom ⟨hfU.restrict, f.hom.continuous.restrict hfU⟩))
    (toSSet.map (ofHom ⟨hfV.restrict, f.hom.continuous.restrict hfV⟩))
    (X.smallSingularSubcomplexMap ![U, V] ![U', V'] f id hf)
    (isPushout_toSSet_inter_smallSingularSubcomplex U V)
    (isPushout_toSSet_inter_smallSingularSubcomplex U' V') ?_ ?_ ?_ ?_ n m h
  · rw [mayerVietorisδ, mayerVietorisδ, Category.assoc, hnat, ← Category.assoc,
      ← Category.assoc]
    congr 1
    rw [Iso.inv_comp_eq, ← Category.assoc, hsmall, Category.assoc, Iso.hom_inv_id,
      Category.comp_id]
  -- The four squares of singular simplicial sets commute because the underlying squares of
  -- continuous maps do, pointwise by definition.
  · rw [← Functor.map_comp, ← Functor.map_comp]
    rfl
  · rw [← Functor.map_comp, ← Functor.map_comp]
    rfl
  · rw [← cancel_mono (Y.smallSingularSubcomplex ![U', V']).ι, Category.assoc, Category.assoc,
      smallSingularSubcomplexMap_ι, toSmallSingularSubcomplex_ι_assoc, toSmallSingularSubcomplex_ι,
      ← Functor.map_comp, ← Functor.map_comp]
    rfl
  · rw [← cancel_mono (Y.smallSingularSubcomplex ![U', V']).ι, Category.assoc, Category.assoc,
      smallSingularSubcomplexMap_ι, toSmallSingularSubcomplex_ι_assoc, toSmallSingularSubcomplex_ι,
      ← Functor.map_comp, ← Functor.map_comp]
    rfl

end TopCat

end
end

end _Consolidated_001

-- Source: TauCeti.AlgebraicTopology.Singular.MayerVietoris.Reduced
section _Consolidated_002

/-!
# The reduced Mayer–Vietoris connecting morphism

Let `U` and `V` be open subsets of a topological space `X` with `U ∪ V = X`. The Mayer–Vietoris
connecting morphism `Hₖ₊₁(X) ⟶ Hₖ(U ∩ V)` lands in the reduced homology of `U ∩ V`: in degree
zero, it is killed by the map to `H₀(U)`, which commutes with the augmentations. The resulting
morphism `TopCat.reducedMayerVietorisδ` is natural in maps of covered spaces, and it is an
isomorphism as soon as the reduced homology of `U` and of `V` vanishes in degrees `k` and `k + 1`,
in particular when `U` and `V` are contractible.

This is the form in which the Mayer–Vietoris sequence computes the homology of a sphere from its
cover by the complements of two antipodal points.

Coefficients are an object `R` of an abelian category with coproducts.

## Main definitions and results

* `TopCat.reducedMayerVietorisδ`: the connecting morphism `Hₖ₊₁(X) ⟶ H_redₖ(U ∩ V)`.
* `TopCat.reducedMayerVietorisδ_comp_ι`: it lifts the Mayer–Vietoris connecting morphism.
* `TopCat.reducedMayerVietorisδ_naturality`: naturality in maps of covered spaces.
* `TopCat.isIso_reducedMayerVietorisδ`: it is an isomorphism when `U` and `V` have vanishing
  reduced homology in the two adjacent degrees; `TopCat.isIso_reducedMayerVietorisδ_of_contractible`
  specializes this to contractible `U` and `V`.
* `TopCat.eq_zero_of_comp_reducedSingularHomologyFunctor_map_inclusion`: for open subsets `A`
  and `B` of a space with `H_redₖ₊₁(A ∪ B) = 0`, a class of `A ∩ B` in degree `k` vanishing in
  `A` and in `B` is zero, by exactness of the Mayer–Vietoris sequence at `Hₖ(A ∩ B)`.
* `TopCat.reducedMayerVietorisIsoOfIsZero`: for open subsets `A` and `B` of a space with vanishing
  reduced homology in degrees `k` and `k + 1`, the isomorphism `H_redₖ₊₁(A ∪ B) ≅ H_redₖ(A ∩ B)`.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.2, the reduced Mayer–Vietoris sequence.
* `TopPair.reducedSingularHomologyδ` for the connecting morphism in relative singular homology.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits AlgebraicTopology TauCeti

universe w v u

namespace TopCat

variable {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Abelian C] (R : C)
  {X : TopCat.{w}} {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ)

/-- The Mayer–Vietoris connecting morphism `Hₖ₊₁(X) ⟶ Hₖ(U ∩ V)`, with its target written as the
singular homology of `U ∩ V`, the form in which reduced homology is defined. -/
private abbrev δ (k : ℕ) :
    (toSSet.obj X).homology R (k + 1) ⟶ ((singularHomologyFunctor C k).obj R).obj (of ↥(U ∩ V)) :=
  mayerVietorisδ R hU hV hUV (k + 1) k

/-- The Mayer–Vietoris connecting morphism followed by the map induced by `U ∩ V ⊆ U` vanishes,
since that map is the first component of the next map of the sequence. -/
private lemma δ_comp_homologyMap_inclusion (k : ℕ) :
    δ R hU hV hUV k ≫ ((singularHomologyFunctor C k).obj R).map
      (ofHom (ContinuousMap.inclusion (Set.inter_subset_left (t := V)))) = 0 := by
  have := mayerVietorisδ_toBiprod R hU hV hUV (k + 1) k =≫ biprod.fst
  rwa [Category.assoc, SSet.mayerVietorisToBiprod_fst, zero_comp] at this

/-- The Mayer–Vietoris connecting morphism into degree zero followed by the augmentation of
`U ∩ V` vanishes, since the augmentation of `U ∩ V` factors through `H₀(U)`. -/
private lemma δ_comp_singularHomology₀ε :
    δ R hU hV hUV 0 ≫ (of ↥(U ∩ V)).singularHomology₀ε R = 0 := by
  rw [← singularHomologyMap_singularHomology₀ε R
    (ofHom (ContinuousMap.inclusion (Set.inter_subset_left (t := V)))),
    reassoc_of% δ_comp_homologyMap_inclusion R hU hV hUV 0, zero_comp]

/-- The Mayer–Vietoris connecting morphism `Hₖ₊₁(X) ⟶ H_redₖ(U ∩ V)` of an open cover of `X` by `U`
and `V`, into the reduced singular homology of the intersection. It lifts the Mayer–Vietoris
connecting morphism through the inclusion of reduced into ordinary homology
(`TopCat.reducedMayerVietorisδ_comp_ι`). -/
def reducedMayerVietorisδ : (k : ℕ) →
    (toSSet.obj X).homology R (k + 1) ⟶ (reducedSingularHomologyFunctor R k).obj (of ↥(U ∩ V))
  | 0 => kernel.lift _ (δ R hU hV hUV 0) (δ_comp_singularHomology₀ε R hU hV hUV) ≫
      eqToHom (reducedSingularHomologyFunctor_zero_obj R _).symm
  | k + 1 => δ R hU hV hUV (k + 1) ≫ (reducedSingularHomologySuccIso R k).inv.app _

/-- The reduced Mayer–Vietoris connecting morphism followed by the inclusion of reduced into
ordinary homology is the Mayer–Vietoris connecting morphism. -/
@[reassoc (attr := simp)]
lemma reducedMayerVietorisδ_comp_ι (k : ℕ) :
    reducedMayerVietorisδ R hU hV hUV k ≫ (reducedSingularHomologyι R k).app (of ↥(U ∩ V)) =
      mayerVietorisδ R hU hV hUV (k + 1) k := by
  cases k with
  | zero => simp only [Nat.reduceAdd, reducedMayerVietorisδ, reducedSingularHomologyι_zero_app,
      Category.assoc, eqToHom_trans_assoc, eqToHom_refl, Category.id_comp, kernel.lift_ι]
  | succ k => simp only [reducedMayerVietorisδ, ← reducedSingularHomologySuccIso_hom,
      Category.assoc, Iso.inv_hom_id_app, Category.comp_id]

/-- **The reduced Mayer–Vietoris connecting morphism is an isomorphism when both open sets are
acyclic in the adjacent degrees**: if the reduced homology of `U` and of `V` vanishes in degrees
`k` and `k + 1`, then `Hₖ₊₁(X) ⟶ H_redₖ(U ∩ V)` is an isomorphism. -/
theorem isIso_reducedMayerVietorisδ {k : ℕ}
    (hU₁ : IsZero ((reducedSingularHomologyFunctor R (k + 1)).obj (of U)))
    (hV₁ : IsZero ((reducedSingularHomologyFunctor R (k + 1)).obj (of V)))
    (hU₀ : IsZero ((reducedSingularHomologyFunctor R k).obj (of U)))
    (hV₀ : IsZero ((reducedSingularHomologyFunctor R k).obj (of V))) :
    IsIso (reducedMayerVietorisδ R hU hV hUV k) := by
  -- Exactness at `Hₖ₊₁(X)` makes the connecting morphism a monomorphism, since
  -- `Hₖ₊₁(U) ⊞ Hₖ₊₁(V)` vanishes; exactness at `Hₖ(U ∩ V)` then exhibits it as a kernel of the
  -- map to `Hₖ(U) ⊞ Hₖ(V)`, through which the inclusion of reduced homology factors.
  have hB : IsZero ((toSSet.obj (of U)).homology R (k + 1) ⊞
      (toSSet.obj (of V)).homology R (k + 1)) :=
    (biprod_isZero_iff _ _).2 ⟨hU₁.of_iso ((reducedSingularHomologySuccIso R k).app _).symm,
      hV₁.of_iso ((reducedSingularHomologySuccIso R k).app _).symm⟩
  have hmono : Mono (δ R hU hV hUV k) :=
    (mayerVietoris_exact₃ R hU hV hUV (k + 1) k).mono_g (hB.eq_of_src _ _)
  -- The inclusion of reduced homology, with its target written as the homology of the singular
  -- simplicial set, the form in which the Mayer–Vietoris sequence is stated.
  let ι : (reducedSingularHomologyFunctor R k).obj (of ↥(U ∩ V)) ⟶
      (toSSet.obj (of ↥(U ∩ V))).homology R k :=
    (reducedSingularHomologyι R k).app (of ↥(U ∩ V))
  have hι : ι ≫ SSet.mayerVietorisToBiprod R
        (toSSet.map (ofHom (ContinuousMap.inclusion (Set.inter_subset_left (t := V)))))
        (toSSet.map (ofHom (ContinuousMap.inclusion (Set.inter_subset_right (s := U))))) k = 0 := by
    refine biprod.hom_ext _ _ ?_ ?_
    · rw [Category.assoc, SSet.mayerVietorisToBiprod_fst, zero_comp]
      exact ((reducedSingularHomologyι R k).naturality _).symm.trans
        ((hU₀.eq_of_tgt _ 0 =≫ _).trans zero_comp)
    · rw [Category.assoc, SSet.mayerVietorisToBiprod_snd, Preadditive.comp_neg, zero_comp,
        neg_eq_zero]
      exact ((reducedSingularHomologyι R k).naturality _).symm.trans
        ((hV₀.eq_of_tgt _ 0 =≫ _).trans zero_comp)
  have hS := mayerVietoris_exact₁ R hU hV hUV (k + 1) k
  have : Mono (ShortComplex.mk _ _ (mayerVietorisδ_toBiprod R hU hV hUV (k + 1) k)).f := hmono
  obtain ⟨m, hm⟩ := KernelFork.IsLimit.lift' hS.fIsKernel _ hι
  -- The inclusion of the kernel fork `KernelFork.ofι δ _` is `δ`, by definition.
  replace hm : m ≫ mayerVietorisδ R hU hV hUV (k + 1) k = ι := hm
  refine ⟨m, ?_, ?_⟩
  · rw [← cancel_mono (δ R hU hV hUV k), Category.assoc]
    exact (reducedMayerVietorisδ R hU hV hUV k ≫= hm).trans
      ((reducedMayerVietorisδ_comp_ι R hU hV hUV k).trans (Category.id_comp _).symm)
  · rw [← cancel_mono ((reducedSingularHomologyι R k).app (of ↥(U ∩ V))), Category.assoc]
    exact (m ≫= reducedMayerVietorisδ_comp_ι R hU hV hUV k).trans
      (hm.trans (Category.id_comp _).symm)

/-- The reduced Mayer–Vietoris connecting morphism of an open cover by two contractible sets is an
isomorphism in every degree. -/
instance isIso_reducedMayerVietorisδ_of_contractible [ContractibleSpace U] [ContractibleSpace V]
    (k : ℕ) : IsIso (reducedMayerVietorisδ R hU hV hUV k) :=
  isIso_reducedMayerVietorisδ R hU hV hUV
    (isZero_reducedSingularHomologyFunctor_of_contractibleSpace R (of U) (k + 1))
    (isZero_reducedSingularHomologyFunctor_of_contractibleSpace R (of V) (k + 1))
    (isZero_reducedSingularHomologyFunctor_of_contractibleSpace R (of U) k)
    (isZero_reducedSingularHomologyFunctor_of_contractibleSpace R (of V) k)

variable {Y : TopCat.{w}} {U' V' : Set Y} (hU' : IsOpen U') (hV' : IsOpen V')
  (hUV' : U' ∪ V' = Set.univ) (f : X ⟶ Y) (hfU : Set.MapsTo f U U') (hfV : Set.MapsTo f V V')

/-- **Naturality of the reduced Mayer–Vietoris connecting morphism.** A map `f : X ⟶ Y` carrying
`U` into `U'` and `V` into `V'` commutes with the reduced connecting morphisms, where
`U ∩ V ⟶ U' ∩ V'` is the restriction of `f`. -/
@[reassoc]
lemma reducedMayerVietorisδ_naturality (k : ℕ) :
    reducedMayerVietorisδ R hU hV hUV k ≫
        (reducedSingularHomologyFunctor R k).map (ofHom ⟨(hfU.inter_inter hfV).restrict,
          f.hom.continuous.restrict (hfU.inter_inter hfV)⟩) =
      SSet.homologyMap (toSSet.map f) R (k + 1) ≫ reducedMayerVietorisδ R hU' hV' hUV' k := by
  rw [← cancel_mono ((reducedSingularHomologyι R k).app (of ↥(U' ∩ V'))), Category.assoc,
    (reducedSingularHomologyι R k).naturality, reducedMayerVietorisδ_comp_ι_assoc,
    Category.assoc, reducedMayerVietorisδ_comp_ι]
  exact mayerVietorisδ_naturality R hU hV hUV hU' hV' hUV' f hfU hfV (k + 1) k

open Set Topology in
/-- **Injectivity in the Mayer–Vietoris sequence.** Let `A` and `B` be open subsets of a space,
and suppose that the reduced homology of `A ∪ B` vanishes in degree `k + 1`. Then a (generalized)
reduced homology class of `A ∩ B` in degree `k` that vanishes both in `A` and in `B` is zero.

The intersection and the union are allowed to be given by any sets `D` and `E` equal to them. -/
theorem eq_zero_of_comp_reducedSingularHomologyFunctor_map_inclusion {Y : TopCat.{w}}
    {A B D E : Set Y} (hA : IsOpen A) (hB : IsOpen B) (hDA : D ⊆ A) (hDB : D ⊆ B)
    (hD : A ∩ B ⊆ D) (hE : A ∪ B = E) {k : ℕ}
    (hk : IsZero ((reducedSingularHomologyFunctor R (k + 1)).obj (of E)))
    {P : C} (x : P ⟶ (reducedSingularHomologyFunctor R k).obj (of D))
    (hxA : x ≫ (reducedSingularHomologyFunctor R k).map (ofHom (ContinuousMap.inclusion hDA)) = 0)
    (hxB : x ≫ (reducedSingularHomologyFunctor R k).map (ofHom (ContinuousMap.inclusion hDB)) = 0) :
    x = 0 := by
  obtain rfl : D = A ∩ B := (subset_inter hDA hDB).antisymm hD
  subst hE
  -- The Mayer–Vietoris sequence is stated for an open cover of a space, here `A ∪ B`, by the
  -- preimages `U` and `V` of `A` and `B`; these are homeomorphic to `A` and `B` over `Y`.
  let U : Set (of ↥(A ∪ B)) := Subtype.val ⁻¹' A
  let V : Set (of ↥(A ∪ B)) := Subtype.val ⁻¹' B
  have hU : IsOpen U := hA.preimage continuous_subtypeVal
  have hV : IsOpen V := hB.preimage continuous_subtypeVal
  have hUV : U ∪ V = univ := eq_univ_of_forall fun y ↦ y.2
  let eU : ↥U ≃ₜ ↥A := IsEmbedding.subtypeVal.homeomorphOfSubsetRange
    (subset_union_left.trans Subtype.range_coe.symm.subset)
  let eV : ↥V ≃ₜ ↥B := IsEmbedding.subtypeVal.homeomorphOfSubsetRange
    (subset_union_right.trans Subtype.range_coe.symm.subset)
  let eUV : ↥(U ∩ V) ≃ₜ ↥(A ∩ B) := IsEmbedding.subtypeVal.homeomorphOfSubsetRange
    (inter_subset_left.trans (subset_union_left.trans Subtype.range_coe.symm.subset))
  let iU : of ↥U ≅ of ↥A := isoOfHomeo eU
  let iV : of ↥V ≅ of ↥B := isoOfHomeo eV
  let iUV : of ↥(U ∩ V) ≅ of ↥(A ∩ B) := isoOfHomeo eUV
  have sqU : ofHom (ContinuousMap.inclusion (inter_subset_left (s := U) (t := V))) ≫ iU.hom =
      iUV.hom ≫ ofHom (ContinuousMap.inclusion hDA) := by
    ext x
    rw [ConcreteCategory.comp_apply, ConcreteCategory.comp_apply]
    dsimp only [iU, iUV]
    rw [isoOfHomeo_hom, isoOfHomeo_hom]
    simp only [ConcreteCategory.hom_ofHom,
      ContinuousMap.inclusion_apply_coe, U, V, eU]
    -- `U ∩ V` is `Subtype.val ⁻¹' (A ∩ B)` by `Set.preimage_inter`, which holds by definition.
    exact (IsEmbedding.homeomorphOfSubsetRange_apply_coe (s := A ∩ B) _ _ x).symm
  have sqV : ofHom (ContinuousMap.inclusion (inter_subset_right (s := U) (t := V))) ≫ iV.hom =
      iUV.hom ≫ ofHom (ContinuousMap.inclusion hDB) := by
    ext x
    rw [ConcreteCategory.comp_apply, ConcreteCategory.comp_apply]
    dsimp only [iV, iUV]
    rw [isoOfHomeo_hom, isoOfHomeo_hom]
    simp only [ConcreteCategory.hom_ofHom,
      ContinuousMap.inclusion_apply_coe, U, V, eV]
    -- `U ∩ V` is `Subtype.val ⁻¹' (A ∩ B)` by `Set.preimage_inter`, which holds by definition.
    exact (IsEmbedding.homeomorphOfSubsetRange_apply_coe (s := A ∩ B) _ _ x).symm
  -- Transport the class to `U ∩ V`.
  obtain ⟨x, rfl⟩ : ∃ x' : P ⟶ (reducedSingularHomologyFunctor R k).obj (of ↥(U ∩ V)),
      x = x' ≫ (reducedSingularHomologyFunctor R k).map iUV.hom :=
    ⟨x ≫ (reducedSingularHomologyFunctor R k).map iUV.inv, by
      rw [Category.assoc, ← Functor.map_comp, Iso.inv_hom_id, CategoryTheory.Functor.map_id,
        Category.comp_id]⟩
  have hxU : x ≫ (reducedSingularHomologyFunctor R k).map
      (ofHom (ContinuousMap.inclusion (inter_subset_left (s := U) (t := V)))) = 0 := by
    rw [← cancel_mono ((reducedSingularHomologyFunctor R k).map iU.hom), Category.assoc,
      ← Functor.map_comp, sqU, Functor.map_comp, ← Category.assoc, hxA, zero_comp]
  have hxV : x ≫ (reducedSingularHomologyFunctor R k).map
      (ofHom (ContinuousMap.inclusion (inter_subset_right (s := U) (t := V)))) = 0 := by
    rw [← cancel_mono ((reducedSingularHomologyFunctor R k).map iV.hom), Category.assoc,
      ← Functor.map_comp, sqV, Functor.map_comp, ← Category.assoc, hxB, zero_comp]
  -- Exactness at `Hₖ(U ∩ V)`: the connecting morphism starts at `Hₖ₊₁(A ∪ B) = 0`, so the map to
  -- `Hₖ(U) ⊞ Hₖ(V)` is a monomorphism, and so is its composite with the inclusion of reduced
  -- homology.
  have hmono := (mayerVietoris_exact₁ R hU hV hUV (k + 1) k).mono_g
    ((hk.of_iso ((reducedSingularHomologySuccIso R k).app _).symm).eq_of_src _ _)
  -- The inclusion of reduced homology, with its target written as the homology of the singular
  -- simplicial set, the form in which the Mayer–Vietoris sequence is stated.
  let ι : (reducedSingularHomologyFunctor R k).obj (of ↥(U ∩ V)) ⟶
      (toSSet.obj (of ↥(U ∩ V))).homology R k :=
    (reducedSingularHomologyι R k).app (of ↥(U ∩ V))
  have hx : (x ≫ ι) ≫ SSet.mayerVietorisToBiprod R
        (toSSet.map (ofHom (ContinuousMap.inclusion (inter_subset_left (s := U) (t := V)))))
        (toSSet.map (ofHom (ContinuousMap.inclusion (inter_subset_right (s := U) (t := V))))) k =
      0 := by
    refine biprod.hom_ext _ _ ?_ ?_
    · simp only [Category.assoc, SSet.mayerVietorisToBiprod_fst, zero_comp]
      exact (x ≫= ((reducedSingularHomologyι R k).naturality _).symm).trans
        (((reassoc_of% hxU) _).trans zero_comp)
    · simp only [Category.assoc, SSet.mayerVietorisToBiprod_snd, Preadditive.comp_neg, zero_comp,
        neg_eq_zero]
      exact (x ≫= ((reducedSingularHomologyι R k).naturality _).symm).trans
        (((reassoc_of% hxV) _).trans zero_comp)
  have : Mono ι := inferInstanceAs (Mono ((reducedSingularHomologyι R k).app _))
  have : Mono (SSet.mayerVietorisToBiprod R
      (toSSet.map (ofHom (ContinuousMap.inclusion (inter_subset_left (s := U) (t := V)))))
      (toSSet.map (ofHom (ContinuousMap.inclusion (inter_subset_right (s := U) (t := V))))) k) :=
    hmono
  have hx0 : x = 0 := by
    rw [← cancel_mono ι, zero_comp, ← cancel_mono (SSet.mayerVietorisToBiprod R
      (toSSet.map (ofHom (ContinuousMap.inclusion (inter_subset_left (s := U) (t := V)))))
      (toSSet.map (ofHom (ContinuousMap.inclusion (inter_subset_right (s := U) (t := V))))) k),
      hx, zero_comp]
  rw [hx0, zero_comp]

open Set Topology in
/-- **The reduced Mayer–Vietoris isomorphism of two acyclic open sets.** Let `A` and `B` be open
subsets of a space, and suppose that the reduced homology of `A` and of `B` vanishes in degrees `k`
and `k + 1`. Then the reduced Mayer–Vietoris connecting morphism of the cover of `A ∪ B` by `A`
and `B` (`TopCat.reducedMayerVietorisδ`) is an isomorphism `H_redₖ₊₁(A ∪ B) ≅ H_redₖ(A ∩ B)`.

The intersection and the union are allowed to be given by any sets `D` and `E` equal to them. -/
def reducedMayerVietorisIsoOfIsZero {Y : TopCat.{w}} {A B D E : Set Y} (hA : IsOpen A)
    (hB : IsOpen B) (hD : A ∩ B = D) (hE : A ∪ B = E) {k : ℕ}
    (hA₁ : IsZero ((reducedSingularHomologyFunctor R (k + 1)).obj (of A)))
    (hB₁ : IsZero ((reducedSingularHomologyFunctor R (k + 1)).obj (of B)))
    (hA₀ : IsZero ((reducedSingularHomologyFunctor R k).obj (of A)))
    (hB₀ : IsZero ((reducedSingularHomologyFunctor R k).obj (of B))) :
    (reducedSingularHomologyFunctor R (k + 1)).obj (of E) ≅
      (reducedSingularHomologyFunctor R k).obj (of D) :=
  -- The Mayer–Vietoris sequence is stated for an open cover of a space, here `E`, by the
  -- preimages `A'` and `B'` of `A` and `B`; these are homeomorphic to `A` and `B` over `Y`.
  have hAE : A ⊆ range (Subtype.val : E → Y) := hE ▸ subset_union_left.trans Subtype.range_coe.ge
  have hBE : B ⊆ range (Subtype.val : E → Y) := hE ▸ subset_union_right.trans Subtype.range_coe.ge
  let A' : Set (of ↥E) := Subtype.val ⁻¹' A
  let B' : Set (of ↥E) := Subtype.val ⁻¹' B
  have hA' : IsOpen A' := hA.preimage continuous_subtypeVal
  have hB' : IsOpen B' := hB.preimage continuous_subtypeVal
  have hAB' : A' ∪ B' = univ := eq_univ_of_forall fun y ↦ (hE ▸ y.2 : (y : Y) ∈ A ∪ B)
  let iA : of ↥A' ≅ of ↥A := isoOfHomeo (IsEmbedding.subtypeVal.homeomorphOfSubsetRange hAE)
  let iB : of ↥B' ≅ of ↥B := isoOfHomeo (IsEmbedding.subtypeVal.homeomorphOfSubsetRange hBE)
  -- `A' ∩ B'` is `Subtype.val ⁻¹' (A ∩ B)` by `Set.preimage_inter`, which holds by definition.
  let iAB : of ↥(A' ∩ B') ≅ of ↥D := isoOfHomeo
    ((IsEmbedding.subtypeVal.homeomorphOfSubsetRange (inter_subset_left.trans hAE)).trans
      (Homeomorph.setCongr hD))
  -- `TopCat.isIso_reducedMayerVietorisδ` is a theorem with hypotheses rather than an instance, so
  -- it is supplied to `asIso` explicitly.
  (reducedSingularHomologySuccIso R k).app (of ↥E) ≪≫
    @asIso _ _ _ _ (reducedMayerVietorisδ R hA' hB' hAB' k)
      (isIso_reducedMayerVietorisδ R hA' hB' hAB'
        (hA₁.of_iso ((reducedSingularHomologyFunctor R (k + 1)).mapIso iA))
        (hB₁.of_iso ((reducedSingularHomologyFunctor R (k + 1)).mapIso iB))
        (hA₀.of_iso ((reducedSingularHomologyFunctor R k).mapIso iA))
        (hB₀.of_iso ((reducedSingularHomologyFunctor R k).mapIso iB))) ≪≫
    (reducedSingularHomologyFunctor R k).mapIso iAB

end TopCat

end
end

end _Consolidated_002

-- Source: TauCeti.AlgebraicTopology.Singular.Triple
section _Consolidated_003

/-!
# The long exact sequence of a triple in relative singular homology

For a triple `B ⊆ A ⊆ X` of topological spaces the relative singular chain complexes of the
three pairs it determines form a short exact sequence

`0 ⟶ C(A, B) ⟶ C(X, B) ⟶ C(X, A) ⟶ 0`,

because each of them is the quotient of the singular chains of the ambient space by those of the
subspace.  The associated long homology sequence is the long exact sequence of the triple

`⋯ ⟶ Hₙ(A, B) ⟶ Hₙ(X, B) ⟶ Hₙ(X, A) ⟶ Hₙ₋₁(A, B) ⟶ ⋯`.

Each of the three pairs is a functor of the triple, so the three relative homology groups are
functorial as well, and the connecting morphism is natural for morphisms of triples.

The source is Eilenberg--Steenrod, *Foundations of Algebraic Topology*, Chapters I--III.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

noncomputable section

open CategoryTheory Limits

universe w v u

namespace TauCeti

namespace TopTriple

section

variable {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Preadditive C]
  (T : TopTriple.{w}) (R : C)

@[reassoc]
lemma singularChainComplexπ_comp_innerToTotal :
    (innerPair.obj T).singularChainComplexπ R ≫
        TopPair.singularChainComplexMap (innerToTotal.app T) R =
      SSet.chainComplexMap (TopCat.toSSet.map T.outerMap) R ≫
        (totalPair.obj T).singularChainComplexπ R := by
  rw [← innerToTotal_app_fst]
  exact (((SSetPair.chainComplexFunctorπ C).app R).naturality
    (TopPair.toSSetPair.map (innerToTotal.app T))).symm

@[reassoc]
lemma singularChainComplexπ_comp_totalToOuter :
    (totalPair.obj T).singularChainComplexπ R ≫
        TopPair.singularChainComplexMap (totalToOuter.app T) R =
      (outerPair.obj T).singularChainComplexπ R := by
  -- The map of pairs `(X, B) ⟶ (X, A)` is the identity on the ambient space `X`, so the map
  -- it induces on the chains of that ambient space is the identity.  The two pairs share that
  -- ambient space only definitionally, so the identity is taken at the outer pair, which is the
  -- form the rewrite below needs.
  have key : SSet.chainComplexMap (TopPair.toSSetPair.map (totalToOuter.app T)).right R =
      𝟙 ((TopPair.toSSetPair.obj (outerPair.obj T)).right.chainComplex R) := by
    have h : TopCat.toSSet.map (TopPair.Hom.fst (totalToOuter.app T)) = 𝟙 _ := by
      rw [totalToOuter_app_fst, TopCat.toSSet.map_id]
    exact (congrArg (((SSet.chainComplexFunctor C).obj R).map) h).trans
      (((SSet.chainComplexFunctor C).obj R).map_id _)
  conv_rhs => rw [← Category.id_comp ((outerPair.obj T).singularChainComplexπ R), ← key]
  exact (((SSetPair.chainComplexFunctorπ C).app R).naturality
    (TopPair.toSSetPair.map (totalToOuter.app T))).symm

lemma singularChainComplexMap_innerToTotal_comp_totalToOuter :
    TopPair.singularChainComplexMap (innerToTotal.app T) R ≫
      TopPair.singularChainComplexMap (totalToOuter.app T) R = 0 :=
  -- The epimorphism and, below, the monomorphism are supplied explicitly rather than by
  -- instance search: the surrounding composites present these maps in definitionally equal
  -- but syntactically different forms.
  comp_eq_zero_of_epi (inferInstanceAs (Epi ((innerPair.obj T).singularChainComplexπ R)))
    (TopPair.chainComplexMap_comp_singularChainComplexπ (outerPair.obj T) R)
    (T.singularChainComplexπ_comp_innerToTotal R)
    (T.singularChainComplexπ_comp_totalToOuter R)

/-- The chain complex sequence of a triple `(X, A, B)`: the relative singular chains of `(A, B)`,
of `(X, B)` and of `(X, A)`. -/
noncomputable abbrev singularChainComplexShortComplex : ShortComplex (ChainComplex C ℕ) :=
  ShortComplex.mk _ _ (T.singularChainComplexMap_innerToTotal_comp_totalToOuter R)

/-- The morphism from the relative singular chain sequence of the pair `(X, A)` to that of the
triple `(X, A, B)` given by the quotient maps modulo the chains of `B`. -/
@[simps]
private noncomputable def outerPairToShortComplexMap :
    (outerPair.obj T).singularChainComplexShortComplex R ⟶
      T.singularChainComplexShortComplex R where
  τ₁ := (innerPair.obj T).singularChainComplexπ R
  τ₂ := (totalPair.obj T).singularChainComplexπ R
  τ₃ := 𝟙 _
  comm₁₂ := T.singularChainComplexπ_comp_innerToTotal R
  comm₂₃ := (T.singularChainComplexπ_comp_totalToOuter R).trans (Category.comp_id _).symm

/-- The morphism of relative singular chain sequences induced by a morphism of triples, used to
prove the naturality of the connecting morphism. -/
private noncomputable def singularChainComplexShortComplexMap {T T' : TopTriple.{w}} (φ : T ⟶ T')
    (R : C) : T.singularChainComplexShortComplex R ⟶ T'.singularChainComplexShortComplex R where
  τ₁ := TopPair.singularChainComplexMap (innerPair.map φ) R
  τ₂ := TopPair.singularChainComplexMap (totalPair.map φ) R
  τ₃ := TopPair.singularChainComplexMap (outerPair.map φ) R
  comm₁₂ := (Functor.whiskerRight innerToTotal
    (TopPair.toSSetPair ⋙ (SSetPair.chainComplexFunctor C).obj R)).naturality φ
  comm₂₃ := (Functor.whiskerRight totalToOuter
    (TopPair.toSSetPair ⋙ (SSetPair.chainComplexFunctor C).obj R)).naturality φ

end

section

variable {A : Type u} [Category.{v} A] [HasCoproducts.{w} A] [Abelian A]
  (T : TopTriple.{w}) (R : A)

/-- The relative singular chain sequence of a triple is short exact. -/
lemma shortExact_singularChainComplexShortComplex :
    (T.singularChainComplexShortComplex R).ShortExact := by
  refine shortExact_of_isColimit_cokernelCofork ?_
    (inferInstanceAs (Mono (SSet.chainComplexMap
      (TopPair.toSSetPair.obj (outerPair.obj T)).hom R)))
    ((innerPair.obj T).isColimitCokernelCoforkSingularChainComplex R)
    ((totalPair.obj T).isColimitCokernelCoforkSingularChainComplex R)
    ((outerPair.obj T).isColimitCokernelCoforkSingularChainComplex R)
    (T.singularChainComplexπ_comp_innerToTotal R)
    (T.singularChainComplexπ_comp_totalToOuter R)
  -- It remains to see that the chains of `B ⟶ A ⟶ X` compose to the chains of `B ⟶ X`.
  have h : TopCat.toSSet.map T.innerMap ≫ TopCat.toSSet.map T.outerMap =
      TopCat.toSSet.map T.totalMap := by
    rw [← Functor.map_comp, T.innerMap_comp_outerMap]
  exact (((SSet.chainComplexFunctor A).obj R).map_comp _ _).symm.trans (congrArg _ h)

/-- The connecting morphism `Hₙ(X, A) ⟶ Hₘ(A, B)` in the long exact sequence of a triple, for
`m + 1 = n`. -/
@[no_expose]
noncomputable def singularHomologyδ (n m : ℕ) (h : m + 1 = n := by lia) :
    (outerPair.obj T).singularHomology R n ⟶ (innerPair.obj T).singularHomology R m :=
  (T.shortExact_singularChainComplexShortComplex R).δ n m (by simpa only [ComplexShape.down_Rel])

@[reassoc (attr := simp)]
lemma singularHomologyδ_comp (n m : ℕ) (h : m + 1 = n := by lia) :
    T.singularHomologyδ R n m h ≫ TopPair.singularHomologyMap (innerToTotal.app T) R m = 0 :=
  (T.shortExact_singularChainComplexShortComplex R).δ_comp n m (by simpa)

@[reassoc (attr := simp)]
lemma comp_singularHomologyδ (n m : ℕ) (h : m + 1 = n := by lia) :
    TopPair.singularHomologyMap (totalToOuter.app T) R n ≫ T.singularHomologyδ R n m h = 0 :=
  (T.shortExact_singularChainComplexShortComplex R).comp_δ n m (by simpa)

@[reassoc (attr := simp)]
lemma singularHomologyMap_innerToTotal_comp_totalToOuter (n : ℕ) :
    TopPair.singularHomologyMap (innerToTotal.app T) R n ≫
      TopPair.singularHomologyMap (totalToOuter.app T) R n = 0 := by
  simp [← HomologicalComplex.homologyMap_comp,
    T.singularChainComplexMap_innerToTotal_comp_totalToOuter R]

/-- Exactness at `Hₘ(A, B)` in the long exact sequence of a triple. -/
lemma singularHomology_exact_inner (n m : ℕ) (h : m + 1 = n := by lia) :
    (ShortComplex.mk _ _ (T.singularHomologyδ_comp R n m h)).Exact :=
  (T.shortExact_singularChainComplexShortComplex R).homology_exact₁ n m (by simpa)

/-- Exactness at `Hₙ(X, B)` in the long exact sequence of a triple. -/
lemma singularHomology_exact_total (n : ℕ) :
    (ShortComplex.mk _ _ (T.singularHomologyMap_innerToTotal_comp_totalToOuter R n)).Exact :=
  (T.shortExact_singularChainComplexShortComplex R).homology_exact₂ n

/-- Exactness at `Hₙ(X, A)` in the long exact sequence of a triple. -/
lemma singularHomology_exact_outer (n m : ℕ) (h : m + 1 = n := by lia) :
    (ShortComplex.mk _ _ (T.comp_singularHomologyδ R n m h)).Exact :=
  (T.shortExact_singularChainComplexShortComplex R).homology_exact₃ n m (by simpa)

/-- The connecting morphism of a triple `(X, A, B)` is the connecting morphism of the pair
`(X, A)` followed by the map `Hₘ(A) ⟶ Hₘ(A, B)`.  This factorization is what makes two consecutive
connecting morphisms of a filtration compose to zero. -/
@[reassoc]
lemma singularHomologyδ_eq_comp_singularHomologyπ (n m : ℕ) (h : m + 1 = n := by lia) :
    T.singularHomologyδ R n m h =
      (outerPair.obj T).singularHomologyδ R n m h ≫
        (innerPair.obj T).singularHomologyπ R m := by
  have key := HomologicalComplex.HomologySequence.δ_naturality
    (outerPairToShortComplexMap T R)
    ((outerPair.obj T).shortExact_singularChainComplexShortComplex R)
    (T.shortExact_singularChainComplexShortComplex R) n m (by simpa only [ComplexShape.down_Rel])
  simp only [outerPairToShortComplexMap_τ₁, outerPairToShortComplexMap_τ₃,
    HomologicalComplex.homologyMap_id, Category.id_comp] at key
  exact key.symm

/-- The connecting morphism of the long exact sequence of a triple is natural: for a morphism of
triples `φ : (X, A, B) ⟶ (X', A', B')`, following `Hₙ(X, A) ⟶ Hₘ(A, B)` by the map induced by `φ`
on `Hₘ(A, B)` agrees with following the map induced by `φ` on `Hₙ(X, A)` by
`Hₙ(X', A') ⟶ Hₘ(A', B')`. -/
@[reassoc]
lemma singularHomologyδ_naturality {T T' : TopTriple.{w}} (φ : T ⟶ T') (R : A) (n m : ℕ)
    (h : m + 1 = n := by lia) :
    T.singularHomologyδ R n m h ≫ TopPair.singularHomologyMap (innerPair.map φ) R m =
      TopPair.singularHomologyMap (outerPair.map φ) R n ≫ T'.singularHomologyδ R n m h :=
  HomologicalComplex.HomologySequence.δ_naturality
    (singularChainComplexShortComplexMap φ R)
    (T.shortExact_singularChainComplexShortComplex R)
    (T'.shortExact_singularChainComplexShortComplex R) n m (by simpa only [ComplexShape.down_Rel])

/-- The map `H₀(X, B) ⟶ H₀(X, A)` at the end of the long exact sequence of a triple is an
epimorphism. -/
instance : Epi (TopPair.singularHomologyMap (totalToOuter.app T) R 0) :=
  have := (T.shortExact_singularChainComplexShortComplex R).epi_g
  HomologicalComplex.epi_homologyMap_of_epi_of_not_rel _ _ (by simp)

end

end TopTriple

end TauCeti

end
end

end _Consolidated_003

-- Source: TauCeti.AlgebraicTopology.Sphere.Puncture
section _Consolidated_004

/-!
# The punctured unit sphere

Removing a point `p` from the unit sphere of a real normed space leaves a set that can be swept
onto the antipode `-p`: for `x ≠ p` on the sphere the straight segment from `x` to `-p` never
meets the origin, so normalising it gives a contraction of the punctured sphere inside the
sphere. Consequently the inclusion of the punctured sphere into the sphere is null-homotopic, and
a loop on the sphere that misses even a single point is null-homotopic.

This is the easy half of the computation of `π₁(Sⁿ)`: the work left over is to homotope an
arbitrary loop off a point, which is done in
`TauCeti.AlgebraicTopology.Sphere.SimplyConnected`.

## Main declarations

* `Path.homotopic_of_segment_ne_zero`: radial projection of a straight-line
  homotopy between sphere paths.
* `TauCeti.contractibleSpace_sphere_compl_singleton`: the sphere minus one point is contractible.
* `TauCeti.compl_singleton_union_compl_singleton_neg`: the complements of two antipodal points
  cover the sphere.
* `TauCeti.nullhomotopic_inclusion_sphere_compl_singleton`: the inclusion of the sphere minus a
  point into the sphere is null-homotopic.
* `Path.homotopic_refl_of_notMem_range`: a loop on the unit sphere omitting a point of
  the sphere is null-homotopic.

## References

The contraction of a punctured sphere onto the antipode of the puncture is the standard one,
as in Hatcher, *Algebraic Topology*, Section 1.1.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open Metric NormedSpace
open scoped unitInterval

namespace TauCeti

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

private theorem smul_sub_smul_ne_zero_of_ne {E : Type*} [SeminormedAddCommGroup E]
    [NormedSpace ℝ E] {x p : E} (hx : ‖x‖ = 1) (hp : ‖p‖ = 1)
    (hxp : x ≠ p) (u : ℝ) : (1 - u) • x - u • p ≠ 0 := by
  intro h
  have h' : (1 - u) • x = u • p := by rwa [sub_eq_zero] at h
  have habs : |1 - u| = |u| := by
    simpa only [norm_smul, Real.norm_eq_abs, hx, mul_one, hp] using congrArg norm h'
  have hu : u = 1 / 2 := by
    have hsquare := congrArg (fun r : ℝ => r ^ 2) habs
    simp only [sq_abs] at hsquare
    nlinarith
  refine hxp ?_
  have h2 : (2 : ℝ) • ((1 - u) • x) = (2 : ℝ) • (u • p) := by rw [h']
  rw [smul_smul, smul_smul, hu] at h2
  norm_num at h2
  exact h2

/-- Radial projection of the straight-line homotopy from `f` to `g`, available whenever that
segment never meets the origin. -/
private noncomputable def normalizeSegmentToSphere {Y : Type*} [TopologicalSpace Y]
    (f g : Y → E) (hf : Continuous f) (hg : Continuous g)
    (h0 : ∀ z : I × Y, (1 - (z.1 : ℝ)) • f z.2 + (z.1 : ℝ) • g z.2 ≠ 0) :
    C(I × Y, sphere (0 : E) 1) :=
  let F : C(Y, E) := ⟨f, hf⟩
  let G : C(Y, E) := ⟨g, hg⟩
  normalizeToSphere (ContinuousMap.Homotopy.affine F G)
    (ContinuousMap.Homotopy.affine F G).continuous fun z => by
      have hline : (ContinuousMap.Homotopy.affine F G) z =
          (1 - (z.1 : ℝ)) • f z.2 + (z.1 : ℝ) • g z.2 := by
        rw [ContinuousMap.Homotopy.affine_apply, AffineMap.lineMap_apply_module]
        rfl
      rw [hline]
      exact h0 z

section Segment

variable {Y : Type*} [TopologicalSpace Y] {f g : Y → E} {hf : Continuous f} {hg : Continuous g}
  {h0 : ∀ z : I × Y, (1 - (z.1 : ℝ)) • f z.2 + (z.1 : ℝ) • g z.2 ≠ 0}

/-- The underlying vector of the segment homotopy at `(u, y)` is the normalization of the point
of the segment from `f y` to `g y` at time `u`. -/
private theorem coe_normalizeSegmentToSphere_apply (u : I) (y : Y) :
    ((normalizeSegmentToSphere f g hf hg h0 (u, y) : sphere (0 : E) 1) : E) =
      normalize ((1 - (u : ℝ)) • f y + (u : ℝ) • g y) := by
  rw [normalizeSegmentToSphere, coe_normalizeToSphere_apply,
    ContinuousMap.Homotopy.affine_apply, AffineMap.lineMap_apply_module]
  rfl

/-- The segment homotopy starts at the radial projection of `f`. -/
private theorem coe_normalizeSegmentToSphere_zero_left (y : Y) :
    ((normalizeSegmentToSphere f g hf hg h0 (0, y) : sphere (0 : E) 1) : E) = normalize (f y) := by
  rw [coe_normalizeSegmentToSphere_apply]
  simp only [Set.Icc.coe_zero, sub_zero, one_smul, zero_smul, add_zero]

/-- The segment homotopy ends at the radial projection of `g`. -/
private theorem coe_normalizeSegmentToSphere_one_left (y : Y) :
    ((normalizeSegmentToSphere f g hf hg h0 (1, y) : sphere (0 : E) 1) : E) = normalize (g y) := by
  rw [coe_normalizeSegmentToSphere_apply]
  simp only [Set.Icc.coe_one, sub_self, zero_smul, one_smul, zero_add]

/-- Where `f` and `g` agree at a unit vector the segment homotopy stays at that vector. -/
private theorem coe_normalizeSegmentToSphere_apply_of_eq {y : Y} {v : E} (hfy : f y = v)
    (hgy : g y = v) (hv : ‖v‖ = 1) (u : I) :
    ((normalizeSegmentToSphere f g hf hg h0 (u, y) : sphere (0 : E) 1) : E) = v := by
  rw [coe_normalizeSegmentToSphere_apply, hfy, hgy, ← add_smul]
  simpa only [sub_add_cancel, one_smul] using normalize_eq_self_of_norm_eq_one hv

end Segment

/-- A path in the unit sphere is homotopic to the radial projection of a continuous comparison
map when every point of their pointwise straight-line homotopy avoids the origin and the comparison
map itself takes the source and target values at the two endpoints. -/
theorem _root_.Path.homotopic_of_segment_ne_zero {a b : sphere (0 : E) 1} (γ γ' : Path a b)
    (f : I → E) (hf : Continuous f)
    (hγ' : ∀ t, ((γ' t : sphere (0 : E) 1) : E) = normalize (f t))
    (hf_zero : f 0 = (a : E)) (hf_one : f 1 = (b : E))
    (h : ∀ z : I × I,
      (1 - (z.1 : ℝ)) • ((γ z.2 : sphere (0 : E) 1) : E) +
        (z.1 : ℝ) • f z.2 ≠ 0) : γ.Homotopic γ' := by
  have hanorm : ‖((a : sphere (0 : E) 1) : E)‖ = 1 := mem_sphere_zero_iff_norm.mp a.2
  have hbnorm : ‖((b : sphere (0 : E) 1) : E)‖ = 1 := mem_sphere_zero_iff_norm.mp b.2
  refine Path.homotopic_of_continuous_square
    (normalizeSegmentToSphere (fun t => ((γ t : sphere (0 : E) 1) : E)) f
      (continuous_subtypeVal.comp γ.continuous) hf h)
    (ContinuousMap.continuous _) ?_ ?_ ?_ ?_
  · intro s
    refine Subtype.ext ?_
    rw [coe_normalizeSegmentToSphere_zero_left]
    exact normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp (γ s).2)
  · intro s
    refine Subtype.ext ?_
    rw [coe_normalizeSegmentToSphere_one_left]
    exact (hγ' s).symm
  · intro u
    refine Subtype.ext (coe_normalizeSegmentToSphere_apply_of_eq (y := (0 : I)) ?_ hf_zero hanorm u)
    exact congrArg Subtype.val γ.source
  · intro u
    refine Subtype.ext (coe_normalizeSegmentToSphere_apply_of_eq (y := (1 : I)) ?_ hf_one hbnorm u)
    exact congrArg Subtype.val γ.target

private theorem normalize_smul_sub_smul_ne_of_ne {x p : E} (hx : ‖x‖ = 1) (hp : ‖p‖ = 1)
    (hxp : x ≠ p) (u : I) : normalize ((1 - (u : ℝ)) • x - (u : ℝ) • p) ≠ p := by
  let v := (1 - (u : ℝ)) • x - (u : ℝ) • p
  have hv0 : v ≠ 0 := smul_sub_smul_ne_zero_of_ne hx hp hxp u
  have hvnorm : 0 < ‖v‖ := norm_pos_iff.mpr hv0
  intro hvp
  have hscale : ‖v‖ • p = v := by
    rw [← hvp]
    exact norm_smul_normalize v
  have heq : (‖v‖ + (u : ℝ)) • p = (1 - (u : ℝ)) • x := by
    rw [add_smul, hscale]
    simp only [v]
    abel
  have hleft : 0 < ‖v‖ + (u : ℝ) := add_pos_of_pos_of_nonneg hvnorm u.2.1
  have hright : 0 ≤ 1 - (u : ℝ) := sub_nonneg.mpr u.2.2
  have hcoeff : ‖v‖ + (u : ℝ) = 1 - (u : ℝ) := by
    simpa [norm_smul, hp, hx, Real.norm_eq_abs, abs_of_pos hleft, abs_of_nonneg hright] using
      congrArg norm heq
  have hright' : 0 < 1 - (u : ℝ) := hcoeff ▸ hleft
  rw [hcoeff] at heq
  have hinv := congrArg (fun y : E => (1 - (u : ℝ))⁻¹ • y) heq
  simp only [smul_smul, inv_mul_cancel₀ hright'.ne', one_smul] at hinv
  exact hxp hinv.symm

/-- **The unit sphere minus one point is contractible.** Radial projection of the segment towards
the antipode of the deleted point gives a contraction that stays inside the punctured sphere. -/
theorem contractibleSpace_sphere_compl_singleton (p : sphere (0 : E) 1) :
    ContractibleSpace ({p}ᶜ : Set (sphere (0 : E) 1)) := by
  refine (contractible_iff_id_nullhomotopic _).mpr ?_
  have hp : ‖(p : E)‖ = 1 := mem_sphere_zero_iff_norm.mp p.2
  let inclusion : ({p}ᶜ : Set (sphere (0 : E) 1)) → E := fun q =>
    ((q : sphere (0 : E) 1) : E)
  have hinclusion : Continuous inclusion := continuous_subtypeVal.comp continuous_subtypeVal
  have hsegment : ∀ z : I × ({p}ᶜ : Set (sphere (0 : E) 1)),
      (1 - (z.1 : ℝ)) • inclusion z.2 + (z.1 : ℝ) • (-(p : E)) ≠ 0 := by
    rintro ⟨u, q⟩
    simpa only [inclusion, smul_neg, sub_eq_add_neg] using smul_sub_smul_ne_zero_of_ne
      (mem_sphere_zero_iff_norm.mp (q : sphere (0 : E) 1).2) hp
      (fun hq => q.2 (Set.mem_singleton_iff.mpr (Subtype.ext hq))) u
  let G := normalizeSegmentToSphere inclusion (fun _ => -(p : E))
    hinclusion continuous_const hsegment
  have hGne : ∀ z, G z ≠ p := by
    rintro ⟨u, q⟩ hG
    refine normalize_smul_sub_smul_ne_of_ne
      (mem_sphere_zero_iff_norm.mp (q : sphere (0 : E) 1).2) hp
      (fun hq => q.2 (Set.mem_singleton_iff.mpr (Subtype.ext hq))) u ?_
    have hval := congrArg Subtype.val hG
    simpa only [G, coe_normalizeSegmentToSphere_apply, inclusion, smul_neg,
      ← sub_eq_add_neg] using hval
  have hneg : -p ≠ p := (ne_neg_of_mem_unit_sphere ℝ p).symm
  refine ⟨⟨-p, by simpa only [Set.mem_compl_iff, Set.mem_singleton_iff]⟩, ⟨?_⟩⟩
  exact
    { toFun := fun z => ⟨G z,
        by simpa only [Set.mem_compl_iff, Set.mem_singleton_iff] using hGne z⟩
      continuous_toFun := G.continuous.subtype_mk fun z => by
        simpa only [Set.mem_compl_iff, Set.mem_singleton_iff] using hGne z
      map_zero_left := fun q => by
        apply Subtype.ext ∘ Subtype.ext
        rw [coe_normalizeSegmentToSphere_zero_left]
        exact normalize_eq_self_of_norm_eq_one
          (mem_sphere_zero_iff_norm.mp (q : sphere (0 : E) 1).2)
      map_one_left := fun q => by
        apply Subtype.ext ∘ Subtype.ext
        rw [coe_normalizeSegmentToSphere_one_left]
        simp only [ContinuousMap.const_apply, Subtype.coe_mk, coe_neg_sphere, normalize_neg,
          normalize_eq_self_of_norm_eq_one hp] }

/-- The complements of two antipodal points cover the unit sphere. -/
lemma compl_singleton_union_compl_singleton_neg {E : Type*} [SeminormedAddCommGroup E]
    [NormedSpace ℝ E] (p : sphere (0 : E) 1) :
    ({p}ᶜ ∪ {-p}ᶜ : Set (sphere (0 : E) 1)) = Set.univ := by
  rw [← Set.compl_inter, Set.singleton_inter_of_notMem]
  · exact Set.compl_empty
  · exact ne_neg_of_mem_unit_sphere ℝ p

/-- **The inclusion of the unit sphere minus one point into the sphere is null-homotopic.** -/
theorem nullhomotopic_inclusion_sphere_compl_singleton (p : sphere (0 : E) 1) :
    (ContinuousMap.mk (Subtype.val : ({p}ᶜ : Set (sphere (0 : E) 1)) → sphere (0 : E) 1)
      continuous_subtypeVal).Nullhomotopic := by
  let _ : ContractibleSpace ({p}ᶜ : Set (sphere (0 : E) 1)) :=
    contractibleSpace_sphere_compl_singleton p
  simpa using (id_nullhomotopic ({p}ᶜ : Set (sphere (0 : E) 1))).comp_right
    (ContinuousMap.mk (Subtype.val : ({p}ᶜ : Set (sphere (0 : E) 1)) → sphere (0 : E) 1)
      continuous_subtypeVal)

/-- **A loop on the unit sphere that omits a point of the sphere is null-homotopic.** The loop
runs in the punctured sphere, whose inclusion into the sphere is null-homotopic. -/
theorem _root_.Path.homotopic_refl_of_notMem_range {x : sphere (0 : E) 1} (γ : Path x x)
    {p : sphere (0 : E) 1} (hp : p ∉ Set.range γ) : γ.Homotopic (Path.refl x) := by
  have hmem : ∀ t, γ t ∈ ({p}ᶜ : Set (sphere (0 : E) 1)) := fun t hmem =>
    hp ⟨t, Set.mem_singleton_iff.mp hmem⟩
  exact Path.Homotopic.refl_of_forall_mem_of_nullhomotopic
    (nullhomotopic_inclusion_sphere_compl_singleton p) γ hmem

end TauCeti

end

end

end _Consolidated_004

-- Source: TauCeti.AlgebraicTopology.Sphere.Zero
section _Consolidated_005

/-!
# The zero-sphere

The unit sphere of a one-dimensional real normed space consists of a point `p` on it and its
antipode `-p`.  It is therefore finite and discrete, and its path components are its two points:
the component of `-p` is the only path component other than that of `p`.

These are the inputs for the degree-zero computation of the reduced homology of spheres, which is
the base case of the induction on dimension through the suspension isomorphism.

## Main results

* `TauCeti.sphere_eq_pair_of_finrank_eq_one`: the unit sphere is `{p, -p}`.
* `TauCeti.discreteTopology_sphere_of_finrank_eq_one`: the unit sphere is discrete.
* `TauCeti.zerothHomotopySphereUnique`: the path component of `-p` is the unique path component
  other than that of `p`.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Metric Module

namespace TauCeti

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The unit sphere of a one-dimensional real normed space consists of a point on it and its
antipode. -/
theorem sphere_eq_pair_of_finrank_eq_one (h : finrank ℝ E = 1) {p : E}
    (hp : p ∈ sphere (0 : E) 1) : sphere (0 : E) 1 = {p, -p} := by
  have hp' : ‖p‖ = 1 := by simpa only [mem_sphere_iff_norm, sub_zero] using hp
  have hp0 : p ≠ 0 := by
    rintro rfl
    simp only [norm_zero, zero_ne_one] at hp'
  ext x
  simp only [mem_sphere_zero_iff_norm, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · intro hx
    obtain ⟨c, rfl⟩ := (finrank_eq_one_iff_of_ne_zero' p hp0).mp h x
    rw [norm_smul, hp', mul_one, Real.norm_eq_abs] at hx
    rcases (abs_eq zero_le_one).mp hx with rfl | rfl
    · simp only [one_smul, true_or]
    · simp only [neg_smul, one_smul, or_true]
  · rintro (rfl | rfl)
    · exact hp'
    · simpa only [norm_neg] using hp'

/-- The unit sphere of a one-dimensional real normed space is finite. -/
theorem finite_sphere_of_finrank_eq_one (h : finrank ℝ E = 1) : Finite (sphere (0 : E) 1) := by
  have : Nontrivial E := Module.nontrivial_of_finrank_eq_succ h
  obtain ⟨p, hp⟩ := NormedSpace.sphere_nonempty (E := E) (x := 0).mpr zero_le_one
  rw [sphere_eq_pair_of_finrank_eq_one h hp]
  infer_instance

/-- The unit sphere of a one-dimensional real normed space is discrete. -/
theorem discreteTopology_sphere_of_finrank_eq_one (h : finrank ℝ E = 1) :
    DiscreteTopology (sphere (0 : E) 1) :=
  have := finite_sphere_of_finrank_eq_one h
  inferInstance

/-- On the unit sphere of a one-dimensional real normed space, a point and its antipode lie in
distinct path components. -/
theorem zerothHomotopy_mk_neg_ne (h : finrank ℝ E = 1) (p : sphere (0 : E) 1) :
    ZerothHomotopy.mk (-p) ≠ ZerothHomotopy.mk p :=
  have := discreteTopology_sphere_of_finrank_eq_one h
  fun hc ↦ ne_neg_of_mem_unit_sphere ℝ p
    (ZerothHomotopy.mk_injective_of_totallyDisconnectedSpace hc).symm

/-- On the unit sphere of a one-dimensional real normed space, the path component of `-p` is the
unique path component other than that of `p`. -/
@[instance_reducible]
def zerothHomotopySphereUnique (h : finrank ℝ E = 1) (p : sphere (0 : E) 1) :
    Unique {c : ZerothHomotopy (sphere (0 : E) 1) // c ≠ ZerothHomotopy.mk p} :=
  haveI := discreteTopology_sphere_of_finrank_eq_one h
  { default := ⟨ZerothHomotopy.mk (-p), zerothHomotopy_mk_neg_ne h p⟩
    uniq := by
      rintro ⟨c, hc⟩
      obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective c
      have hx : (x : E) ∈ ({(p : E), -(p : E)} : Set E) :=
        sphere_eq_pair_of_finrank_eq_one h p.2 ▸ x.2
      rcases hx with hx | hx
      · exact absurd (congrArg ZerothHomotopy.mk (Subtype.ext hx)) hc
      · exact Subtype.ext (congrArg ZerothHomotopy.mk (Subtype.ext hx)) }

@[simp]
lemma zerothHomotopySphereUnique_default (h : finrank ℝ E = 1) (p : sphere (0 : E) 1) :
    @default _ (@Unique.instInhabited _ (zerothHomotopySphereUnique h p)) =
      ⟨ZerothHomotopy.mk (-p), zerothHomotopy_mk_neg_ne h p⟩ := by
  rfl

end TauCeti

end

end _Consolidated_005

-- Source: TauCeti.AlgebraicTopology.Sphere.Equator
section _Consolidated_006

/-!
# The equator of a unit sphere

Removing from the unit sphere of a real inner product space `E` the points of a subspace `K` (with
an orthogonal projection) leaves a space homotopy equivalent to the unit sphere of the orthogonal
complement `Kᗮ`. One map is the inclusion of that sphere; the other is radial projection of the
orthogonal projection onto `Kᗮ`. Retracting the sphere of `Kᗮ` this way fixes it, and the
deformation of the complement normalizes the segment from a point to its orthogonal projection onto
`Kᗮ`, which never meets `K`.

For the line `K = ℝ ∙ p` through a unit vector `p`, the complement is the sphere minus `p` and
`-p`, and the sphere of `Kᗮ` is the equator. Together with the contractibility of a sphere minus
one point, this is the geometric input to the Mayer–Vietoris computation of the homology of
spheres. For a plane `K` in a four-dimensional space, the complement is that of a great circle in
the three-sphere, and the sphere of `Kᗮ` is the complementary great circle.

When `E` is two-dimensional, the equator is a zero-sphere, so the circle minus `p` and `-p`
consists of two open arcs: for any point `x` of it, the path components of `x` and of `-x` are
distinct and are the only two path components.

## Main declarations

* `TauCeti.sphereDiffHomotopyEquiv`: the unit sphere minus the points of `K` is homotopy equivalent
  to the unit sphere of `Kᗮ`, with `TauCeti.coe_sphereDiffHomotopyEquiv_apply` and
  `TauCeti.coe_sphereDiffHomotopyEquiv_symm_apply` computing both maps.
* `TauCeti.equatorHomotopyEquiv`: the unit sphere minus `p` and `-p` is homotopy equivalent to
  the unit sphere of `(ℝ ∙ p)ᗮ`, with `TauCeti.coe_equatorHomotopyEquiv_apply` and
  `TauCeti.coe_equatorHomotopyEquiv_symm_apply` computing both maps.
* `TauCeti.zerothHomotopy_mk_neg_ne_of_finrank_eq_two` and
  `TauCeti.zerothHomotopy_mk_eq_or_eq_neg_of_finrank_eq_two`: in dimension two, the circle minus
  `p` and `-p` has exactly two path components, those of `x` and of `-x`.

## References

This is the deformation retraction of `Sⁿ ∖ {±p}` onto the equator `Sⁿ⁻¹` used in Hatcher,
*Algebraic Topology*, Section 2.2, to compute the homology of spheres.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open Metric Module NormedSpace
open scoped unitInterval ContinuousMap

namespace TauCeti

section Seminormed

variable {E : Type*} [SeminormedAddCommGroup E] [NormedSpace ℝ E]

omit [NormedSpace ℝ E] in
/-- The unit sphere minus two antipodal points is invariant under the antipodal map. -/
theorem neg_mem_compl_singleton_inter_compl_singleton_neg {p x : sphere (0 : E) 1}
    (hx : x ∈ ({p}ᶜ ∩ {-p}ᶜ : Set (sphere (0 : E) 1))) :
    -x ∈ ({p}ᶜ ∩ {-p}ᶜ : Set (sphere (0 : E) 1)) := by
  simp only [Set.mem_inter_iff, Set.mem_compl_singleton_iff] at hx ⊢
  exact ⟨fun h ↦ hx.2 (neg_eq_iff_eq_neg.mp h), fun h ↦ hx.1 (neg_inj.mp h)⟩

end Seminormed

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-! ### The complement of a subspace in the unit sphere -/

section Subspace

variable (K : Submodule ℝ E) [K.HasOrthogonalProjection]

/-- Radial projection of the orthogonal projection onto `Kᗮ`, retracting the unit sphere minus
`K` onto the unit sphere of `Kᗮ`. -/
private def toSphereOrthogonal :
    C({x : sphere (0 : E) 1 | (x : E) ∉ K}, sphere (0 : Kᗮ) 1) :=
  normalizeToSphere (fun x => Kᗮ.orthogonalProjectionOnto ((x : sphere (0 : E) 1) : E))
    ((ContinuousLinearMap.continuous _).comp (continuous_subtypeVal.comp continuous_subtypeVal))
    (fun x => by simpa only [ne_eq, Submodule.orthogonalProjectionOnto_eq_zero_iff,
      Submodule.orthogonal_orthogonal, Set.mem_ofPred_eq] using x.2)

private lemma coe_toSphereOrthogonal_apply (x : {x : sphere (0 : E) 1 | (x : E) ∉ K}) :
    ((toSphereOrthogonal K x : Kᗮ) : E) =
      normalize (Kᗮ.starProjection ((x : sphere (0 : E) 1) : E)) := by
  simp only [toSphereOrthogonal, Set.mem_ofPred_eq, coe_normalizeToSphere_apply,
      NormedSpace.normalize, ← Submodule.norm_coe, Submodule.coe_orthogonalProjectionOnto_apply,
      Submodule.starProjection_orthogonal_val, SetLike.val_smul]

/-- The inclusion of the unit sphere of `Kᗮ` into the unit sphere minus `K`. -/
private def ofSphereOrthogonal :
    C(sphere (0 : Kᗮ) 1, {x : sphere (0 : E) 1 | (x : E) ∉ K}) where
  toFun y := ⟨⟨((y : Kᗮ) : E),
    mem_sphere_zero_iff_norm.2 ((Submodule.norm_coe _).trans (norm_eq_of_mem_sphere y))⟩,
    fun h => ne_zero_of_mem_unit_sphere y
      ((Submodule.mem_left_iff_eq_zero_of_disjoint K.orthogonal_disjoint).1 h)⟩
  continuous_toFun := by fun_prop

/-- Retracting the unit sphere of `Kᗮ` onto itself is the identity. -/
private lemma toSphereOrthogonal_comp_ofSphereOrthogonal :
    (toSphereOrthogonal K).comp (ofSphereOrthogonal K) = ContinuousMap.id _ := by
  ext y
  rw [ContinuousMap.comp_apply, coe_toSphereOrthogonal_apply]
  simp [ofSphereOrthogonal, normalize_eq_self_of_norm_eq_one
    ((Submodule.norm_coe _).trans (norm_eq_of_mem_sphere y))]

/-- The deformation of the unit sphere minus `K` onto the unit sphere of `Kᗮ`: at time `t` a point
`x` moves to the normalization of `x - t • π x`, where `π` is the orthogonal projection onto
`K`. -/
private def deformation :
    ContinuousMap.Homotopy (ContinuousMap.id _)
      ((ofSphereOrthogonal K).comp (toSphereOrthogonal K)) :=
  let g : I × {x : sphere (0 : E) 1 | (x : E) ∉ K} → E := fun z =>
    ((z.2 : sphere (0 : E) 1) : E) - (z.1 : ℝ) • K.starProjection (z.2 : sphere (0 : E) 1)
  have hg : Continuous g := by fun_prop
  have hgK : ∀ z, g z ∉ K := fun z =>
    (K.sub_mem_iff_left (K.smul_mem z.1 (K.starProjection_apply_mem _))).not.mpr z.2.2
  have hg0 : ∀ z, g z ≠ 0 := fun z h => hgK z
    ((congrArg (· ∈ K) h).mpr K.zero_mem)
  have hmem : ∀ z, normalizeToSphere g hg hg0 z ∈ {x : sphere (0 : E) 1 | (x : E) ∉ K} :=
    fun z h => by
      apply hgK z
      simpa only [coe_normalizeToSphere_apply, norm_smul_normalize] using K.smul_mem ‖g z‖ h
  { toFun z := ⟨_, hmem z⟩
    continuous_toFun := (ContinuousMap.continuous _).subtype_mk hmem
    map_zero_left x := by
      refine Subtype.ext (Subtype.ext ?_)
      simp [g, normalize_eq_self_of_norm_eq_one
        (mem_sphere_zero_iff_norm.1 (x : sphere (0 : E) 1).2)]
    map_one_left x := by
      refine Subtype.ext (Subtype.ext ?_)
      simp only [coe_normalizeToSphere_apply, Set.Icc.coe_one, ContinuousMap.comp_apply, g]
      simp [ofSphereOrthogonal, coe_toSphereOrthogonal_apply,
        Submodule.starProjection_orthogonal_val] }

/-- **The unit sphere minus a subspace is homotopy equivalent to the unit sphere of its orthogonal
complement.** For a subspace `K` of a real inner product space `E` with an orthogonal projection,
the points of the unit sphere of `E` outside `K` form a space homotopy equivalent to the unit
sphere of `Kᗮ`: radial projection of the orthogonal projection onto `Kᗮ` is a homotopy inverse of
the inclusion. -/
def sphereDiffHomotopyEquiv :
    {x : sphere (0 : E) 1 | (x : E) ∉ K} ≃ₕ sphere (0 : Kᗮ) 1 where
  toFun := toSphereOrthogonal K
  invFun := ofSphereOrthogonal K
  left_inv := ⟨(deformation K).symm⟩
  right_inv := by
    rw [toSphereOrthogonal_comp_ofSphereOrthogonal]

/-- The homotopy equivalence `TauCeti.sphereDiffHomotopyEquiv` is radial projection of the
orthogonal projection onto `Kᗮ`. -/
@[simp]
theorem coe_sphereDiffHomotopyEquiv_apply (x : {x : sphere (0 : E) 1 | (x : E) ∉ K}) :
    ((sphereDiffHomotopyEquiv K x : Kᗮ) : E) =
      normalize (Kᗮ.starProjection ((x : sphere (0 : E) 1) : E)) :=
  coe_toSphereOrthogonal_apply K x

/-- The homotopy inverse of `TauCeti.sphereDiffHomotopyEquiv` is the inclusion of the unit sphere
of `Kᗮ`. -/
@[simp]
theorem coe_sphereDiffHomotopyEquiv_symm_apply (y : sphere (0 : Kᗮ) 1) :
    (((sphereDiffHomotopyEquiv K).symm y : sphere (0 : E) 1) : E) = ((y : Kᗮ) : E) :=
  (rfl)

end Subspace

/-! ### The equator -/

variable (p : sphere (0 : E) 1)

/-- **The sphere minus two antipodal points is homotopy equivalent to the equator.** For a point
`p` of the unit sphere of a real inner product space `E`, the unit sphere minus `p` and `-p` is
homotopy equivalent to the unit sphere of the orthogonal complement `(ℝ ∙ p)ᗮ`: radial projection
of the orthogonal projection is a homotopy inverse of the inclusion. -/
def equatorHomotopyEquiv :
    ({p}ᶜ ∩ {-p}ᶜ : Set (sphere (0 : E) 1)) ≃ₕ sphere (0 : (ℝ ∙ (p : E))ᗮ) 1 :=
  (Homeomorph.setCongr (compl_singleton_inter_compl_singleton_neg_eq p)).toHomotopyEquiv.trans
    (sphereDiffHomotopyEquiv (ℝ ∙ (p : E)))

/-- The homotopy equivalence `TauCeti.equatorHomotopyEquiv` is radial projection of the
orthogonal projection onto `(ℝ ∙ p)ᗮ`. -/
@[simp]
theorem coe_equatorHomotopyEquiv_apply (x : ({p}ᶜ ∩ {-p}ᶜ : Set (sphere (0 : E) 1))) :
    ((equatorHomotopyEquiv p x : (ℝ ∙ (p : E))ᗮ) : E) =
      normalize ((ℝ ∙ (p : E))ᗮ.starProjection ((x : sphere (0 : E) 1) : E)) :=
  coe_sphereDiffHomotopyEquiv_apply _ _

/-- The homotopy inverse of `TauCeti.equatorHomotopyEquiv` is the inclusion of the equator. -/
@[simp]
theorem coe_equatorHomotopyEquiv_symm_apply (y : sphere (0 : (ℝ ∙ (p : E))ᗮ) 1) :
    (((equatorHomotopyEquiv p).symm y : sphere (0 : E) 1) : E) = ((y : (ℝ ∙ (p : E))ᗮ) : E) :=
  (rfl)

/-- Radial projection onto the equator commutes with the antipodal map. -/
private lemma equatorHomotopyEquiv_neg {x : sphere (0 : E) 1}
    (hx : x ∈ ({p}ᶜ ∩ {-p}ᶜ : Set (sphere (0 : E) 1))) :
    equatorHomotopyEquiv p ⟨-x, neg_mem_compl_singleton_inter_compl_singleton_neg hx⟩ =
      -equatorHomotopyEquiv p ⟨x, hx⟩ := by
  ext
  simp only [coe_equatorHomotopyEquiv_apply, coe_neg_sphere, Submodule.coe_neg, map_neg,
    normalize_neg]

/-- Every point of the sphere minus `±p` is joined by a path to its image under the retraction
onto the equator. -/
private lemma zerothHomotopy_mk_equatorHomotopyEquiv_symm
    (x : ({p}ᶜ ∩ {-p}ᶜ : Set (sphere (0 : E) 1))) :
    ZerothHomotopy.mk ((equatorHomotopyEquiv p).symm (equatorHomotopyEquiv p x)) =
      ZerothHomotopy.mk x :=
  ZerothHomotopy.sound ((equatorHomotopyEquiv p).left_inv.some.evalAt x)

section Circle

variable {p} (hE : finrank ℝ E = 2)
include hE

/-- In dimension two the equator is a zero-sphere. -/
private lemma finrank_orthogonal_span_eq_one : finrank ℝ (ℝ ∙ (p : E))ᗮ = 1 :=
  have : Fact (finrank ℝ E = 1 + 1) := ⟨hE⟩
  Submodule.finrank_orthogonal_span_singleton (ne_zero_of_mem_unit_sphere p)

/-- **The two arcs of a punctured circle are distinct.** On the unit circle of a two-dimensional
real inner product space minus two antipodal points `p` and `-p`, a point `x` and its antipode
`-x` lie in distinct path components. -/
theorem zerothHomotopy_mk_neg_ne_of_finrank_eq_two {x : sphere (0 : E) 1}
    (hx : x ∈ ({p}ᶜ ∩ {-p}ᶜ : Set (sphere (0 : E) 1))) :
    ZerothHomotopy.mk (⟨-x, neg_mem_compl_singleton_inter_compl_singleton_neg hx⟩ :
        ({p}ᶜ ∩ {-p}ᶜ : Set (sphere (0 : E) 1))) ≠
      ZerothHomotopy.mk ⟨x, hx⟩ := fun h ↦ by
  -- Radial projection onto the equator, a zero-sphere, would join `-y` to `y`.
  have hj := (Quotient.exact h).map (equatorHomotopyEquiv p).continuous
  rw [equatorHomotopyEquiv_neg p hx] at hj
  exact zerothHomotopy_mk_neg_ne (finrank_orthogonal_span_eq_one hE)
    (equatorHomotopyEquiv p ⟨x, hx⟩) (Quotient.sound hj)

/-- **A punctured circle has no third arc.** On the unit circle of a two-dimensional real inner
product space minus two antipodal points `p` and `-p`, every point lies in the path component of
`x` or in that of `-x`. -/
theorem zerothHomotopy_mk_eq_or_eq_neg_of_finrank_eq_two {x : sphere (0 : E) 1}
    (hx : x ∈ ({p}ᶜ ∩ {-p}ᶜ : Set (sphere (0 : E) 1)))
    (y : ({p}ᶜ ∩ {-p}ᶜ : Set (sphere (0 : E) 1))) :
    ZerothHomotopy.mk y = ZerothHomotopy.mk ⟨x, hx⟩ ∨
      ZerothHomotopy.mk y =
        ZerothHomotopy.mk ⟨-x, neg_mem_compl_singleton_inter_compl_singleton_neg hx⟩ := by
  -- The retraction of `y` onto the equator, a zero-sphere, is that of `x` or its antipode.
  have hy := (sphere_eq_pair_of_finrank_eq_one (finrank_orthogonal_span_eq_one hE)
    (equatorHomotopyEquiv p ⟨x, hx⟩).2).subset (equatorHomotopyEquiv p y).2
  rw [← zerothHomotopy_mk_equatorHomotopyEquiv_symm p y]
  rcases hy with hy | hy
  · left
    rw [Subtype.ext hy, zerothHomotopy_mk_equatorHomotopyEquiv_symm]
  · right
    rw [← zerothHomotopy_mk_equatorHomotopyEquiv_symm p
        ⟨-x, neg_mem_compl_singleton_inter_compl_singleton_neg hx⟩,
      equatorHomotopyEquiv_neg p hx, Subtype.ext ((Set.mem_singleton_iff.mp hy).trans
        (coe_neg_sphere _).symm)]

end Circle

end TauCeti

end
end

end _Consolidated_006

-- Source: TauCeti.AlgebraicTopology.Singular.Sphere
section _Consolidated_007

/-!
# The homology of spheres

For a point `p` of the unit sphere `S` of a real normed space, the complements of `p` and of `-p`
form an open cover of `S` by two contractible sets whose intersection is `S ∖ {p, -p}`. The
reduced Mayer–Vietoris connecting morphism of this cover is therefore an isomorphism
`Hₖ₊₁(S) ≅ H_redₖ(S ∖ {p, -p})` in every degree. In a real inner product space, `S ∖ {p, -p}` is
homotopy equivalent to the unit sphere of the orthogonal complement `(ℝ ∙ p)ᗮ`, and composing
gives the isomorphism `H_redₖ₊₁(S) ≅ H_redₖ(S ∩ (ℝ ∙ p)ᗮ)`, lowering both the sphere's dimension
and the degree.

Iterating this suspension isomorphism down to the zero-sphere, whose reduced homology is one copy
of the coefficient object in degree zero and vanishes above, computes the reduced homology of the
unit sphere of an `(n + 1)`-dimensional real inner product space: it is one copy of the
coefficient object in degree `n` and vanishes in every other degree.  Mathlib's `TopCat.sphere n`
is the universe lift of the unit sphere of `EuclideanSpace ℝ (Fin (n + 1))`; through
`TauCeti.diskBoundaryHomeomorph` it is homeomorphic to the unit sphere of a Euclidean space of the
same dimension in the lifted universe, so the same computation applies to it.

For the unit circle `S` of a two-dimensional real inner product space, the explicit form of the
Mayer–Vietoris sequence is recorded directly: the cover is by the two open arcs `S ∖ {p}` and
`S ∖ {-p}`, whose intersection `S ∖ {p, -p}` consists of two open arcs, the path components of any
of its points `x` and of `-x`.  The connecting morphism `H₁(S) ⟶ H₀(S ∖ {p, -p})` identifies
`H₁(S)` with one copy of the coefficient object and sends the resulting generator to `[-x] - [x]`.

Coefficients are an object `R` of an abelian category with coproducts.

## Main definitions and results

* `TauCeti.isZero_reducedSingularHomologyFunctor_sphere_compl_singleton`: the unit sphere minus a
  point is acyclic.
* `TauCeti.isIso_reducedMayerVietorisδ_sphere`: the reduced Mayer–Vietoris connecting morphism
  `Hₖ₊₁(S) ⟶ H_redₖ(S ∖ {p, -p})` of the cover of `S` by the complements of `p` and `-p` is an
  isomorphism.
* `TauCeti.reducedSingularHomologySphereSuccIso`: the isomorphism
  `H_redₖ₊₁(S) ≅ H_redₖ(S ∩ (ℝ ∙ p)ᗮ)`, given by that connecting morphism followed by the homotopy
  equivalence of `S ∖ {p, -p}` with the equator.
* `TauCeti.reducedSingularHomologySphereIsoOfFinrankEq`: the unit spheres of two
  finite-dimensional real normed spaces of the same dimension have isomorphic reduced homology,
  which transports the computations below from inner product spaces to normed spaces.
* `TauCeti.reducedSingularHomologySphereZeroIso`: `H_red₀(S) ≅ R` for the zero-sphere, with
  generator `[-p] - [p]`.
* `TauCeti.singularHomologySphereOneIso` and
  `TauCeti.singularHomologySphereOneIso_inv_mayerVietorisδ`: `H₁(S) ≅ R` for the circle, whose
  generator the Mayer–Vietoris connecting morphism of the cover by `S ∖ {p}` and `S ∖ {-p}` sends
  to `[-x] - [x]` in the zeroth homology of `S ∖ {p, -p}`.
* `TauCeti.isZero_reducedSingularHomologyFunctor_sphere_of_ne` and
  `TauCeti.reducedSingularHomologySphereIso`: for `finrank ℝ E = n + 1`, the reduced homology of
  the unit sphere of `E` vanishes in degrees `k ≠ n` and is isomorphic to `R` in degree `n`.
* `TauCeti.isZero_reducedSingularHomologyFunctor_topCatSphere_of_ne` and
  `TauCeti.reducedSingularHomologyTopCatSphereIso`: the same for Mathlib's `TopCat.sphere n`.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.2, Example 2.46: the reduced Mayer–Vietoris sequence
  of a cover of `Sⁿ` by two contractible open sets meeting in a space homotopy equivalent to
  `Sⁿ⁻¹`, there neighbourhoods of the two hemispheres and here the complements of two antipodal
  points, and the resulting induction on dimension.  The computed groups are those of Section 2.1,
  Corollary 2.14.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits Metric Module

universe w v u

namespace TauCeti

variable {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Abelian C] (R : C)

section Normed

variable {E : Type w} [NormedAddCommGroup E] [NormedSpace ℝ E] (p : sphere (0 : E) 1)

/-- **The Mayer–Vietoris isomorphism of a sphere.** The reduced Mayer–Vietoris connecting
morphism `Hₖ₊₁(S) ⟶ H_redₖ(S ∖ {p, -p})` of the cover of the unit sphere `S` by the complements of
`p` and `-p` is an isomorphism in every degree, since both complements are contractible. -/
theorem isIso_reducedMayerVietorisδ_sphere (k : ℕ) :
    IsIso (TopCat.reducedMayerVietorisδ R (X := TopCat.of (sphere (0 : E) 1))
      isOpen_compl_singleton isOpen_compl_singleton
      (compl_singleton_union_compl_singleton_neg p) k) :=
  have := contractibleSpace_sphere_compl_singleton p
  have := contractibleSpace_sphere_compl_singleton (-p)
  inferInstance

/-- **The unit sphere minus a point is acyclic.** For a point `p` of the unit sphere of a real
normed space, the reduced homology of the complement of `p` vanishes in every degree, since that
complement is contractible. -/
theorem isZero_reducedSingularHomologyFunctor_sphere_compl_singleton (k : ℕ) :
    IsZero ((reducedSingularHomologyFunctor R k).obj
      (TopCat.of ↥({p}ᶜ : Set (sphere (0 : E) 1)))) :=
  have := contractibleSpace_sphere_compl_singleton p
  isZero_reducedSingularHomologyFunctor_of_contractibleSpace R _ k

/-- **Reduced homology of the zero-sphere.**  For a point `p` of the unit sphere of a
one-dimensional real normed space, the reduced homology of the sphere in degree zero is one copy
of the coefficient object, generated by the class `[-p] - [p]`
(`TauCeti.reducedSingularHomologySphereZeroIso_inv_ι`). -/
def reducedSingularHomologySphereZeroIso (h : finrank ℝ E = 1) (p : sphere (0 : E) 1) :
    (reducedSingularHomologyFunctor R 0).obj (TopCat.of (sphere (0 : E) 1)) ≅ R :=
  haveI := zerothHomotopySphereUnique h p
  reducedSingularHomology₀Iso R (X := TopCat.of (sphere (0 : E) 1)) p ≪≫ coproductUniqueIso _

/-- The generator of the reduced homology of the zero-sphere `{p, -p}` is the class
`[-p] - [p]`. -/
-- Not a simp lemma: `reducedSingularHomologyι_zero_app` rewrites the degree-zero inclusion
-- inside the left-hand side first, so this would fail the `simpNF` linter.
@[reassoc]
lemma reducedSingularHomologySphereZeroIso_inv_ι (h : finrank ℝ E = 1) (p : sphere (0 : E) 1) :
    (reducedSingularHomologySphereZeroIso R h p).inv ≫
        (reducedSingularHomologyι R 0).app (TopCat.of (sphere (0 : E) 1)) =
      singularHomology₀Section R (X := TopCat.of (sphere (0 : E) 1)) (-p) -
        singularHomology₀Section R (X := TopCat.of (sphere (0 : E) 1)) p := by
  have := zerothHomotopySphereUnique h p
  simp only [reducedSingularHomologySphereZeroIso, Iso.trans_inv, Category.assoc,
    coproductUniqueIso_inv, zerothHomotopySphereUnique_default]
  exact ι_reducedSingularHomology₀Iso_inv_ι R (X := TopCat.of (sphere (0 : E) 1)) p (-p) _

/-- The unit spheres of two finite-dimensional real normed spaces of the same dimension have
isomorphic reduced homology, through the homeomorphism `TauCeti.sphereHomeomorphOfFinrankEq`.
This transports the computations of this file from inner product spaces to normed spaces. -/
def reducedSingularHomologySphereIsoOfFinrankEq [FiniteDimensional ℝ E] {F : Type w}
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (hEF : finrank ℝ E = finrank ℝ F) (k : ℕ) :
    (reducedSingularHomologyFunctor R k).obj (TopCat.of (sphere (0 : E) 1)) ≅
      (reducedSingularHomologyFunctor R k).obj (TopCat.of (sphere (0 : F) 1)) :=
  (reducedSingularHomologyFunctor R k).mapIso (TopCat.isoOfHomeo (sphereHomeomorphOfFinrankEq hEF))

/-- `TauCeti.reducedSingularHomologySphereIsoOfFinrankEq` is the map induced by
`TauCeti.sphereHomeomorphOfFinrankEq`. -/
@[simp]
lemma reducedSingularHomologySphereIsoOfFinrankEq_hom [FiniteDimensional ℝ E] {F : Type w}
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (hEF : finrank ℝ E = finrank ℝ F) (k : ℕ) :
    (reducedSingularHomologySphereIsoOfFinrankEq R hEF k).hom =
      (reducedSingularHomologyFunctor R k).map
        (TopCat.ofHom (sphereHomeomorphOfFinrankEq hEF).toContinuousMap) :=
  (rfl)

end Normed

variable {E : Type w} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (p : sphere (0 : E) 1)

-- `reducedSingularHomologySuccIso` targets `singularHomologyFunctor`, while the
-- Mayer–Vietoris connecting morphism starts at `TopCat.toSSet` homology. Ordinary
-- singular homology is defined using `TopCat.toSSet`, so these objects are definitionally equal.
private abbrev singularHomologyFunctor_obj_eq_toSSetHomology (n : ℕ) (X : TopCat.{w}) :
    ((AlgebraicTopology.singularHomologyFunctor C n).obj R).obj X =
      (TopCat.toSSet.obj X).homology R n := rfl

private lemma singularHomologyFunctor_obj_eq_toSSetHomology_hom_comp
    (n : ℕ) (X : TopCat.{w}) {Y : C}
    (f : (TopCat.toSSet.obj X).homology R n ⟶ Y) :
    (eqToIso (singularHomologyFunctor_obj_eq_toSSetHomology R n X)).hom ≫ f = f := by
  -- The equality above is `rfl`, so its `eqToIso` is the identity after reduction.
  change 𝟙 _ ≫ f = f
  exact Category.id_comp f

/-- **The suspension isomorphism for the homology of spheres.** For a point `p` of the unit
sphere `S` of a real inner product space `E`, the reduced homology of `S` in degree `k + 1` is
isomorphic to the reduced homology in degree `k` of the equator, the unit sphere of
`(ℝ ∙ p)ᗮ`. It is the Mayer–Vietoris connecting morphism of the cover of `S` by the complements of
`p` and `-p`, followed by the homotopy equivalence `TauCeti.equatorHomotopyEquiv` of
`S ∖ {p, -p}` with the equator. -/
def reducedSingularHomologySphereSuccIso (k : ℕ) :
    (reducedSingularHomologyFunctor R (k + 1)).obj (TopCat.of (sphere (0 : E) 1)) ≅
      (reducedSingularHomologyFunctor R k).obj (TopCat.of (sphere (0 : (ℝ ∙ (p : E))ᗮ) 1)) :=
  -- `TauCeti.isIso_reducedMayerVietorisδ_sphere` is a theorem rather than an instance, so it is
  -- supplied to `asIso` explicitly.
  (reducedSingularHomologySuccIso R k).app _ ≪≫
    eqToIso (singularHomologyFunctor_obj_eq_toSSetHomology R (k + 1) _) ≪≫
    @asIso _ _ _ _ (TopCat.reducedMayerVietorisδ R (X := TopCat.of (sphere (0 : E) 1))
      isOpen_compl_singleton isOpen_compl_singleton
      (compl_singleton_union_compl_singleton_neg p) k)
      (isIso_reducedMayerVietorisδ_sphere R p k) ≪≫
    (equatorHomotopyEquiv p).reducedSingularHomologyIso R k

/-- The suspension isomorphism is the identification of reduced with ordinary homology in positive
degrees, followed by the reduced Mayer–Vietoris connecting morphism of the cover by the complements
of `p` and `-p`, and by the map induced by radial projection of the orthogonal projection onto
`(ℝ ∙ p)ᗮ`. -/
@[simp]
lemma reducedSingularHomologySphereSuccIso_hom (k : ℕ) :
    (reducedSingularHomologySphereSuccIso R p k).hom =
      (reducedSingularHomologyι R (k + 1)).app _ ≫
        TopCat.reducedMayerVietorisδ R (X := TopCat.of (sphere (0 : E) 1))
          isOpen_compl_singleton isOpen_compl_singleton
          (compl_singleton_union_compl_singleton_neg p) k ≫
        (reducedSingularHomologyFunctor R k).map (TopCat.ofHom (equatorHomotopyEquiv p).toFun) := by
  simp only [reducedSingularHomologySphereSuccIso, Iso.trans_hom, Iso.app_hom,
    reducedSingularHomologySuccIso_hom, ContinuousMap.HomotopyEquiv.reducedSingularHomologyIso_hom]
  simp only [singularHomologyFunctor_obj_eq_toSSetHomology_hom_comp, asIso_hom]
  -- Both remaining compositions use the same `toSSet` homology object definitionally.
  rfl

section Circle

variable {p} (hE : finrank ℝ E = 2) {x : sphere (0 : E) 1}
  (hx : x ∈ ({p}ᶜ ∩ {-p}ᶜ : Set (sphere (0 : E) 1)))

/-- On the unit circle minus `p` and `-p`, the path component of `-x` is the unique path
component other than that of `x`. -/
@[instance_reducible]
private def zerothHomotopyComplUnique :
    Unique {c : ZerothHomotopy ({p}ᶜ ∩ {-p}ᶜ : Set (sphere (0 : E) 1)) //
      c ≠ ZerothHomotopy.mk ⟨x, hx⟩} where
  default := ⟨_, zerothHomotopy_mk_neg_ne_of_finrank_eq_two hE hx⟩
  uniq := by
    rintro ⟨c, hc⟩
    obtain ⟨y, rfl⟩ := ZerothHomotopy.mk_surjective c
    exact Subtype.ext ((zerothHomotopy_mk_eq_or_eq_neg_of_finrank_eq_two hE hx y).resolve_left hc)

/-- **The first homology of a circle through its Mayer–Vietoris sequence.** For a point `p` of
the unit circle `S` of a two-dimensional real inner product space, the Mayer–Vietoris connecting
morphism of the cover of `S` by the two open arcs `S ∖ {p}` and `S ∖ {-p}` identifies `H₁(S)`
with the reduced zeroth homology of their intersection, which consists of two open arcs.  For a
point `x` of that intersection, the arcs are the path components of `x` and of `-x`, so this
reduced homology is one copy of the coefficient object, generated by `[-x] - [x]`.  The
connecting morphism therefore sends the generator of `H₁(S)` determined by this isomorphism to
`[-x] - [x]` (`TauCeti.singularHomologySphereOneIso_inv_mayerVietorisδ`). -/
def singularHomologySphereOneIso :
    (TopCat.toSSet.obj (TopCat.of (sphere (0 : E) 1))).homology R 1 ≅ R :=
  haveI := zerothHomotopyComplUnique hE hx
  -- `TauCeti.isIso_reducedMayerVietorisδ_sphere` is a theorem rather than an instance, so it is
  -- supplied to `asIso` explicitly.
  @asIso _ _ _ _ (TopCat.reducedMayerVietorisδ R (X := TopCat.of (sphere (0 : E) 1))
      isOpen_compl_singleton isOpen_compl_singleton
      (compl_singleton_union_compl_singleton_neg p) 0)
      (isIso_reducedMayerVietorisδ_sphere R p 0) ≪≫
    reducedSingularHomology₀Iso R (X := TopCat.of ({p}ᶜ ∩ {-p}ᶜ : Set (sphere (0 : E) 1)))
      ⟨x, hx⟩ ≪≫ coproductUniqueIso _

/-- **The Mayer–Vietoris sequence of a circle covered by two arcs.**  The generator of `H₁(S)`
given by `TauCeti.singularHomologySphereOneIso` is sent by the Mayer–Vietoris connecting morphism
of the cover of `S` by `S ∖ {p}` and `S ∖ {-p}` to the class `[-x] - [x]` in the zeroth homology
of `S ∖ {p, -p}`, the difference of points on its two arcs. -/
@[reassoc]
lemma singularHomologySphereOneIso_inv_mayerVietorisδ :
    (singularHomologySphereOneIso R hE hx).inv ≫
        TopCat.mayerVietorisδ R (X := TopCat.of (sphere (0 : E) 1))
          isOpen_compl_singleton isOpen_compl_singleton
          (compl_singleton_union_compl_singleton_neg p) 1 0 =
      singularHomology₀Section R
          (X := TopCat.of ({p}ᶜ ∩ {-p}ᶜ : Set (sphere (0 : E) 1)))
          ⟨-x, neg_mem_compl_singleton_inter_compl_singleton_neg hx⟩ -
        singularHomology₀Section R
          (X := TopCat.of ({p}ᶜ ∩ {-p}ᶜ : Set (sphere (0 : E) 1))) ⟨x, hx⟩ := by
  have := isIso_reducedMayerVietorisδ_sphere R p 0
  let := zerothHomotopyComplUnique hE hx
  -- The inverse of the reduced connecting morphism, followed by the connecting morphism, is the
  -- inclusion of reduced homology.
  have key : inv (TopCat.reducedMayerVietorisδ R (X := TopCat.of (sphere (0 : E) 1))
        isOpen_compl_singleton isOpen_compl_singleton
        (compl_singleton_union_compl_singleton_neg p) 0) ≫
      TopCat.mayerVietorisδ R (X := TopCat.of (sphere (0 : E) 1))
        isOpen_compl_singleton isOpen_compl_singleton
        (compl_singleton_union_compl_singleton_neg p) 1 0 =
      (reducedSingularHomologyι R 0).app _ :=
    (IsIso.inv_comp_eq _).2 (TopCat.reducedMayerVietorisδ_comp_ι R _ _ _ 0).symm
  simp only [singularHomologySphereOneIso, Iso.trans_inv, asIso_inv, coproductUniqueIso_inv,
    Category.assoc, key]
  exact ι_reducedSingularHomology₀Iso_inv_ι R (X := TopCat.of ({p}ᶜ ∩ {-p}ᶜ : Set _)) ⟨x, hx⟩
    ⟨-x, neg_mem_compl_singleton_inter_compl_singleton_neg hx⟩
    (zerothHomotopy_mk_neg_ne_of_finrank_eq_two hE hx)

end Circle

section Dimension

/-- **The reduced homology of a sphere vanishes outside its dimension.**  For a real inner product
space `E` of dimension `n + 1`, the reduced singular homology of its unit sphere vanishes in every
degree `k ≠ n`. -/
theorem isZero_reducedSingularHomologyFunctor_sphere_of_ne {n k : ℕ} (h : finrank ℝ E = n + 1)
    (hk : k ≠ n) :
    IsZero ((reducedSingularHomologyFunctor R k).obj (TopCat.of (sphere (0 : E) 1))) := by
  induction n generalizing E k with
  | zero =>
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk
    have : Nontrivial E := Module.nontrivial_of_finrank_eq_succ h
    obtain ⟨p⟩ := (NormedSpace.sphere_nonempty (E := E) (x := 0).mpr zero_le_one).coe_sort
    have : Fact (finrank ℝ E = 0 + 1) := ⟨h⟩
    have : FiniteDimensional ℝ E := .of_fact_finrank_eq_succ 0
    have hE : finrank ℝ (ℝ ∙ (p : E))ᗮ = 0 :=
      Submodule.finrank_orthogonal_span_singleton (ne_zero_of_mem_unit_sphere p)
    have : Subsingleton (ℝ ∙ (p : E))ᗮ := Module.finrank_zero_iff.mp hE
    have : IsEmpty (sphere (0 : (ℝ ∙ (p : E))ᗮ) 1) :=
      Set.isEmpty_coe_sort.mpr (sphere_eq_empty_of_subsingleton one_ne_zero)
    exact (isZero_reducedSingularHomologyFunctor_of_isEmpty R
      (TopCat.of (sphere (0 : (ℝ ∙ (p : E))ᗮ) 1)) k).of_iso
      (reducedSingularHomologySphereSuccIso R p k)
  | succ n ih =>
    have : Nontrivial E := Module.nontrivial_of_finrank_eq_succ h
    obtain ⟨p⟩ := (NormedSpace.sphere_nonempty (E := E) (x := 0).mpr zero_le_one).coe_sort
    have : Fact (finrank ℝ E = (n + 1) + 1) := ⟨h⟩
    have : FiniteDimensional ℝ E := .of_fact_finrank_eq_succ (n + 1)
    cases k with
    | zero =>
      have : PathConnectedSpace (sphere (0 : E) 1) :=
        isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_sphere (by
          rw [← Module.finrank_eq_rank, h]
          exact_mod_cast (by omega : 1 < n + 1 + 1)) 0 zero_le_one)
      exact isZero_reducedSingularHomologyFunctor_zero R (TopCat.of (sphere (0 : E) 1))
    | succ k =>
      exact (ih (Submodule.finrank_orthogonal_span_singleton (ne_zero_of_mem_unit_sphere p))
        (fun hkn ↦ hk (by omega))).of_iso (reducedSingularHomologySphereSuccIso R p k)

/-- The recursion behind `TauCeti.reducedSingularHomologySphereIso`, with the space as an explicit
argument so that it can vary along the induction on the dimension. -/
private def reducedSingularHomologySphereIsoAux :
    (n : ℕ) → (E : Type w) → [NormedAddCommGroup E] → [InnerProductSpace ℝ E] →
      finrank ℝ E = n + 1 →
      ((reducedSingularHomologyFunctor R n).obj (TopCat.of (sphere (0 : E) 1)) ≅ R)
  | 0, E, _, _, h =>
    haveI : Nontrivial E := Module.nontrivial_of_finrank_eq_succ h
    haveI := (NormedSpace.sphere_nonempty (E := E) (x := 0).mpr zero_le_one).coe_sort
    reducedSingularHomologySphereZeroIso R h (Classical.arbitrary _)
  | n + 1, E, _, _, h =>
    haveI : Nontrivial E := Module.nontrivial_of_finrank_eq_succ h
    haveI := (NormedSpace.sphere_nonempty (E := E) (x := 0).mpr zero_le_one).coe_sort
    haveI : Fact (finrank ℝ E = (n + 1) + 1) := ⟨h⟩
    let p : sphere (0 : E) 1 := Classical.arbitrary _
    reducedSingularHomologySphereSuccIso R p n ≪≫ reducedSingularHomologySphereIsoAux n _
      (Submodule.finrank_orthogonal_span_singleton (ne_zero_of_mem_unit_sphere p))

/-- **The reduced homology of a sphere in its dimension.**  For a real inner product space `E` of
dimension `n + 1`, the reduced singular homology of its unit sphere in degree `n` is one copy of
the coefficient object.  The isomorphism iterates the suspension isomorphism
`TauCeti.reducedSingularHomologySphereSuccIso` along a chosen point of each sphere down to the
zero-sphere `TauCeti.reducedSingularHomologySphereZeroIso`; it depends on these choices, and is
one choice of generator rather than a canonical identification. -/
def reducedSingularHomologySphereIso {n : ℕ} (h : finrank ℝ E = n + 1) :
    (reducedSingularHomologyFunctor R n).obj (TopCat.of (sphere (0 : E) 1)) ≅ R :=
  reducedSingularHomologySphereIsoAux R n E h

/-- For a one-dimensional space, the chosen generator of `H_red₀(S)` is the zero-sphere
isomorphism `TauCeti.reducedSingularHomologySphereZeroIso` at the point `Classical.arbitrary` of
the sphere. -/
@[simp]
lemma reducedSingularHomologySphereIso_zero (h : finrank ℝ E = 0 + 1)
    [Nonempty (sphere (0 : E) 1)] :
    reducedSingularHomologySphereIso R h =
      reducedSingularHomologySphereZeroIso R h (Classical.arbitrary _) := (rfl)

/-- For a space of dimension `n + 2`, the chosen generator of `H_redₙ₊₁(S)` is the suspension
isomorphism at the point `p = Classical.arbitrary` of the sphere, followed by the chosen generator
of the reduced homology of the equator, the unit sphere of `(ℝ ∙ p)ᗮ`.  The dimension hypothesis
`hp` on the equator may be any proof of it. -/
@[simp]
lemma reducedSingularHomologySphereIso_succ {n : ℕ} (h : finrank ℝ E = n + 1 + 1)
    [Nonempty (sphere (0 : E) 1)]
    (hp : finrank ℝ (ℝ ∙ ((Classical.arbitrary (sphere (0 : E) 1) : sphere (0 : E) 1) : E))ᗮ =
      n + 1) :
    reducedSingularHomologySphereIso R h =
      reducedSingularHomologySphereSuccIso R (Classical.arbitrary _) n ≪≫
        reducedSingularHomologySphereIso R hp := (rfl)

end Dimension

section TopCatSphere

/-- **The reduced homology of `TopCat.sphere n` vanishes outside degree `n`.** -/
theorem isZero_reducedSingularHomologyFunctor_topCatSphere_of_ne {n k : ℕ} (hk : k ≠ n) :
    IsZero ((reducedSingularHomologyFunctor R k).obj (TopCat.sphere.{w} n)) :=
  (isZero_reducedSingularHomologyFunctor_sphere_of_ne R (finrank_euclideanSpace_ulift_fin (n + 1))
    hk).of_iso ((diskBoundaryHomeomorph (n + 1)).toHomotopyEquiv.reducedSingularHomologyIso R k)

/-- **The reduced homology of `TopCat.sphere n` in degree `n` is one copy of the coefficient
object.**  This is one choice of generator, transported from
`TauCeti.reducedSingularHomologySphereIso` along `TauCeti.diskBoundaryHomeomorph`. -/
def reducedSingularHomologyTopCatSphereIso (n : ℕ) :
    (reducedSingularHomologyFunctor R n).obj (TopCat.sphere.{w} n) ≅ R :=
  (diskBoundaryHomeomorph (n + 1)).toHomotopyEquiv.reducedSingularHomologyIso R n ≪≫
    reducedSingularHomologySphereIso R (finrank_euclideanSpace_ulift_fin (n + 1))

/-- The chosen generator of `H_redₙ(TopCat.sphere n)` is the map induced by the homeomorphism
`TauCeti.diskBoundaryHomeomorph` with the unit sphere of `EuclideanSpace ℝ (ULift (Fin (n + 1)))`,
followed by the chosen generator `TauCeti.reducedSingularHomologySphereIso` of that sphere. -/
@[simp]
lemma reducedSingularHomologyTopCatSphereIso_hom (n : ℕ) :
    (reducedSingularHomologyTopCatSphereIso R n).hom =
      (reducedSingularHomologyFunctor R n).map
          (TopCat.ofHom (diskBoundaryHomeomorph (n + 1)).toHomotopyEquiv.toFun) ≫
        (reducedSingularHomologySphereIso R (finrank_euclideanSpace_ulift_fin (n + 1))).hom :=
  -- The source object of the composite is `TopCat.sphere n` only up to unfolding, so `simp` and
  -- `rw` cannot apply `Iso.trans_hom` here; the equations are chained as terms instead.
  (Iso.trans_hom _ _).trans
    (congrArg (· ≫ _) (ContinuousMap.HomotopyEquiv.reducedSingularHomologyIso_hom R _ n))

end TopCatSphere

end TauCeti

end
end

end _Consolidated_007
