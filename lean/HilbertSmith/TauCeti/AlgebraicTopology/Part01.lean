/-
Copyright (c) 2026 The Tau Ceti contributors, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors, Lucas Wiman
-/
module

public import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
public import Mathlib.Algebra.Homology.HomologicalComplexAbelian
public import Mathlib.Algebra.Homology.HomologicalComplexLimits
public import Mathlib.Algebra.Homology.HomologySequenceLemmas
public import Mathlib.Algebra.Homology.QuasiIso
public import Mathlib.Algebra.Homology.ShortComplex.Exact
public import Mathlib.AlgebraicTopology.SimplicialObject.ChainHomotopy
public import Mathlib.AlgebraicTopology.SimplicialSet.Homology.Basic
public import Mathlib.AlgebraicTopology.SimplicialSet.Homology.HomologyZero
public import Mathlib.AlgebraicTopology.SimplicialSet.Homology.HomotopyInvariance
public import Mathlib.AlgebraicTopology.SimplicialSet.Homology.Relative
public import Mathlib.AlgebraicTopology.SimplicialSet.Homotopy
public import Mathlib.AlgebraicTopology.SimplicialSet.SSetPair
public import Mathlib.AlgebraicTopology.SimplicialSet.TopAdj
public import Mathlib.AlgebraicTopology.SingularHomology.Basic
public import Mathlib.AlgebraicTopology.SingularHomology.HomologyZero
public import Mathlib.AlgebraicTopology.SingularHomology.HomotopyInvariance
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.CategoryTheory.Abelian.CommSq
public import Mathlib.CategoryTheory.Endomorphism
public import Mathlib.CategoryTheory.Limits.ConcreteCategory.WithAlgebraicStructures
public import Mathlib.CategoryTheory.Limits.FunctorCategory.EpiMono
public import Mathlib.CategoryTheory.Limits.MonoCoprod
public import Mathlib.CategoryTheory.Limits.Preserves.SigmaConst
public import Mathlib.Geometry.Convex.ConvexSpace.CompactSpaceStdSimplex
public import Mathlib.GroupTheory.Perm.Fin
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.Topology.Category.TopCat.EpiMono
public import Mathlib.Topology.Category.TopCat.Sphere
public import Mathlib.Topology.Category.TopPair
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Homotopy.Equiv
public import Mathlib.Topology.Homotopy.TopCat.ToSSet
public import TauCeti.Algebra.All
public import TauCeti.Analysis.All
public import TauCeti.CategoryTheory.All
public import TauCeti.Geometry.All
public import TauCeti.Topology.All

/-!
# `TauCeti.AlgebraicTopology.Part01`

Consolidated from 30 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TauCeti.AlgebraicTopology.Disk
section _Consolidated_001

/-!
# Euclidean disks and their boundaries

The closed Euclidean disk is contractible, and its boundary is path-connected when the disk has
dimension at least two.  This module also constructs the standard `TopPair` consisting of a disk
and its boundary, providing the topological input for relative-homology calculations.

Mathlib's `TopCat.diskBoundary n` is the universe lift of the unit sphere of
`EuclideanSpace ℝ (Fin n)`.  It is homeomorphic to the unit sphere of the Euclidean space
`EuclideanSpace ℝ (ULift (Fin n))` of the same dimension in the lifted universe
(`TauCeti.diskBoundaryHomeomorph`), which lets results about unit spheres of inner product spaces
in that universe be applied to it.  In particular the boundary of the `0`-disk is empty.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section
open CategoryTheory
universe u

namespace TauCeti.TopCat

/-- The `n`-dimensional Euclidean disk is contractible. -/
instance contractibleSpace_disk (n : ℕ) :
    ContractibleSpace (TopCat.disk n) := by
  -- `TopCat.disk` stores its metric closed ball inside a `ULift`; expose that carrier so the
  -- closed-ball contractibility instance can be transported through the lift equivalence.
  change ContractibleSpace (ULift (Metric.closedBall (0 : EuclideanSpace ℝ (Fin n)) 1))
  let hX : ContractibleSpace (Metric.closedBall (0 : EuclideanSpace ℝ (Fin n)) 1) :=
    Metric.contractibleSpace_closedBall (x := 0) (r := 1) (by norm_num)
  have h : (ULift (Metric.closedBall (0 : EuclideanSpace ℝ (Fin n)) 1)) ≃ₜ
      Metric.closedBall (0 : EuclideanSpace ℝ (Fin n)) 1 := Homeomorph.ulift
  exact h.contractibleSpace_iff.mpr hX

/-- The boundary of the `n`-dimensional disk is path-connected when `n ≥ 2`. -/
lemma pathConnectedSpace_diskBoundary {n : ℕ} (hn : 2 ≤ n) :
    PathConnectedSpace (TopCat.diskBoundary n) := by
  -- The `TopCat` carrier is the lift of the metric sphere.
  change PathConnectedSpace (ULift (Metric.sphere (0 : EuclideanSpace ℝ (Fin n)) 1))
  let _ : PathConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin n)) 1) :=
    isPathConnected_iff_pathConnectedSpace.mp
      (isPathConnected_sphere
        (E := EuclideanSpace ℝ (Fin n))
        (by
          rw [← Module.finrank_eq_rank]
          norm_num [finrank_euclideanSpace_fin]
          omega)
        0 (by norm_num))
  exact Homeomorph.ulift.symm.pathConnectedSpace

end TauCeti.TopCat

namespace TauCeti

/-- The standard pair consisting of the `n`-dimensional disk and its boundary, used to express
relative singular homology of the disk with respect to its boundary. -/
abbrev diskBoundaryPair (n : ℕ) : TopPair.{u} :=
  TopPair.of (TopCat.diskBoundaryInclusion n) (by
    let hT2 : T2Space (TopCat.disk n) := by
      -- Typeclass synthesis does not unfold the `TopCat.disk` wrapper, whose carrier is the
      -- lifted closed ball.
      change T2Space (ULift (Metric.closedBall (0 : EuclideanSpace ℝ (Fin n)) 1))
      infer_instance
    exact
      (((ConcreteCategory.hom (TopCat.diskBoundaryInclusion n)).continuous_toFun).isClosedEmbedding
        ((TopCat.mono_iff_injective _).mp
          (inferInstance : Mono (TopCat.diskBoundaryInclusion n)))).isEmbedding)

@[simp]
lemma diskBoundaryPair_fst (n : ℕ) :
    (diskBoundaryPair n).fst = TopCat.disk n := rfl

@[simp]
lemma diskBoundaryPair_snd (n : ℕ) :
    (diskBoundaryPair n).snd = TopCat.diskBoundary n := rfl

/-- The underlying map of `diskBoundaryPair n` is the standard boundary inclusion. -/
-- This equation is definitional for the reducible abbreviation; an `@[simp]` attribute would be
-- rejected by `simpNF` as a duplicate rule.
lemma diskBoundaryPair_map (n : ℕ) :
    (diskBoundaryPair n).map = TopCat.diskBoundaryInclusion n := (rfl)

/-- The ambient space of the pair consisting of a disk and its boundary is contractible.  This
lets instances about pairs with contractible ambient space apply to `diskBoundaryPair n`. -/
instance contractibleSpace_diskBoundaryPair_fst (n : ℕ) :
    ContractibleSpace (diskBoundaryPair.{u} n).fst :=
  TopCat.contractibleSpace_disk n

/-- Mathlib's boundary `TopCat.diskBoundary n` of the `n`-disk, the universe lift of the unit
sphere of `EuclideanSpace ℝ (Fin n)`, is homeomorphic to the unit sphere of the Euclidean space
`EuclideanSpace ℝ (ULift (Fin n))` of the same dimension in the lifted universe. -/
def diskBoundaryHomeomorph (n : ℕ) :
    TopCat.diskBoundary.{u} n ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (ULift.{u} (Fin n))) 1 :=
  Homeomorph.ulift.trans <|
    (LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ (Equiv.ulift.{u}.symm : Fin n ≃ ULift.{u} (Fin n)))
      |>.toHomeomorph.subtype fun x ↦ by simp only [mem_sphere_iff_norm, sub_zero,
          LinearIsometryEquiv.coe_toHomeomorph, norm_map]

/-- The dimension of the Euclidean space `EuclideanSpace ℝ (ULift (Fin n))`. -/
lemma finrank_euclideanSpace_ulift_fin (n : ℕ) :
    Module.finrank ℝ (EuclideanSpace ℝ (ULift.{u} (Fin n))) = n := by
  rw [finrank_euclideanSpace, Fintype.card_ulift, Fintype.card_fin]

/-- The boundary of the `0`-disk is empty. -/
instance isEmpty_diskBoundary_zero : IsEmpty (TopCat.diskBoundary.{u} 0) :=
  have : Subsingleton (EuclideanSpace ℝ (ULift.{u} (Fin 0))) :=
    Module.finrank_zero_iff.mp (finrank_euclideanSpace_ulift_fin 0)
  have : IsEmpty (Metric.sphere (0 : EuclideanSpace ℝ (ULift.{u} (Fin 0))) 1) :=
    Set.isEmpty_coe_sort.mpr (Metric.sphere_eq_empty_of_subsingleton one_ne_zero)
  (diskBoundaryHomeomorph 0).toEquiv.isEmpty

/-- The subspace of the pair consisting of the `0`-disk and its boundary is empty.  This lets
instances about pairs with empty subspace apply to `diskBoundaryPair 0`. -/
instance isEmpty_diskBoundaryPair_zero_snd : IsEmpty (diskBoundaryPair.{u} 0).snd :=
  inferInstanceAs (IsEmpty (TopCat.diskBoundary.{u} 0))

end TauCeti
end

end

end _Consolidated_001

-- Source: TauCeti.AlgebraicTopology.SimplicialObject.ChainHomotopy
section _Consolidated_002

/-!
# Chain homotopies of simplicial objects in a commutative square

A simplicial homotopy between morphisms of simplicial objects induces a chain homotopy between
the induced morphisms of alternating face map complexes.  This file records that the construction
is compatible with a commutative square: two simplicial homotopies whose defining families of
morphisms commute with a pair of morphisms of simplicial objects give chain homotopies whose
components commute with the induced chain maps.

This is the form in which the construction is applied to a pair of simplicial sets, where the
square is the inclusion of the subcomplex.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open CategoryTheory Limits Opposite AlgebraicTopology

open scoped Simplicial

universe v u

namespace CategoryTheory.SimplicialObject.Homotopy

variable {C : Type u} [Category.{v} C] [Preadditive C]
  {X Y X' Y' : SimplicialObject C} {f g : X ⟶ Y} {f' g' : X' ⟶ Y'}

/-- Simplicial homotopies which are compatible with a commutative square of simplicial objects
induce compatible chain homotopies on the alternating face map complexes. -/
lemma toChainHomotopy_hom_comm (H : Homotopy f g) (H' : Homotopy f' g') (u : X ⟶ X') (v : Y ⟶ Y')
    (hu : ∀ (n : ℕ) (i : Fin (n + 1)), u.app (op ⦋n⦌) ≫ H'.h i = H.h i ≫ v.app (op ⦋n + 1⦌))
    (p q : ℕ) :
    ((alternatingFaceMapComplex C).map u).f p ≫ H'.toChainHomotopy.hom p q =
      H.toChainHomotopy.hom p q ≫ ((alternatingFaceMapComplex C).map v).f q := by
  rcases eq_or_ne (p + 1) q with rfl | h
  · dsimp only [toChainHomotopy]
    rw [ToChainHomotopy.hom_eq, ToChainHomotopy.hom_eq, alternatingFaceMapComplex_map_f,
      alternatingFaceMapComplex_map_f]
    simp only [Preadditive.comp_neg, Preadditive.neg_comp, Preadditive.comp_sum,
      Preadditive.sum_comp, Preadditive.comp_zsmul, Preadditive.zsmul_comp]
    exact congrArg _ (Finset.sum_congr rfl fun i _ ↦ by rw [hu])
  · dsimp only [toChainHomotopy]
    rw [ToChainHomotopy.hom_eq_zero _ _ _ h, ToChainHomotopy.hom_eq_zero _ _ _ h]
    simp only [alternatingFaceMapComplex_obj_X, alternatingFaceMapComplex_map_f, comp_zero,
        zero_comp]

end CategoryTheory.SimplicialObject.Homotopy

end

end _Consolidated_002

-- Source: TauCeti.AlgebraicTopology.SimplicialSet.Homology.Coproduct
section _Consolidated_003

/-!
# The simplicial chain complex preserves colimits

In degree `n` the chain complex of a simplicial set `X` with coefficients in an object `R` is the
coproduct of copies of `R` indexed by the `n`-simplices of `X`.  Evaluating a simplicial set in a
fixed degree preserves colimits, because colimits of presheaves are computed pointwise, and
forming a coproduct of copies of `R` preserves colimits; hence so does `X ↦ X.chainComplex R`.

The case of a coproduct is chain-level additivity: the chain complex of a disjoint union of
simplicial sets is the coproduct of the chain complexes of the summands.
The chain map induced by a monomorphism of simplicial sets is also a monomorphism.

## Sources

The argument assembles three Mathlib constructions.  The simplicial chain complex
`SSet.chainComplexFunctor` and its degreewise cofan `SSet.isColimitChainComplexXCofan`
are due to Joël Riou and Andrew Yang in `Mathlib/AlgebraicTopology/SimplicialSet/Homology/Basic`;
the coproduct-of-copies functor `CategoryTheory.Limits.sigmaConst` and its colimit preservation
are due to Joël Riou in `Mathlib/CategoryTheory/Limits/Preserves/SigmaConst`, as is the reduction
of colimit preservation to the degreewise statement,
`HomologicalComplex.preservesColimitsOfShape_of_eval`.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits

open scoped Simplicial

universe w v u v' u'

namespace TauCeti

variable (C : Type u) [Category.{v} C] [HasCoproducts.{w} C] [Preadditive C] (R : C)

variable {J : Type u'} [Category.{v'} J] [HasColimitsOfShape J (Type w)]

/-- The simplicial chain complex with coefficients in `R` preserves every shape of colimit that
the category of `w`-small types has: in each degree it is the composite of evaluation, which
preserves colimits of presheaves, with `sigmaConst.obj R`. -/
instance : PreservesColimitsOfShape J ((SSet.chainComplexFunctor.{w} C).obj R) :=
  HomologicalComplex.preservesColimitsOfShape_of_eval _ fun n ↦ by
    have : PreservesColimitsOfShape J
        ((evaluation SimplexCategoryᵒᵖ (Type w)).obj (Opposite.op ⦋n⦌) ⋙ sigmaConst.obj R) :=
      comp_preservesColimitsOfShape _ _
    -- The two functors named below are the same functor.  `SSet.chainComplexFunctor C` is
    -- `X ↦ X ⋙ sigmaConst.obj R` postcomposed with `alternatingFaceMapComplex`, and degree `n`
    -- of an alternating face map complex is evaluation at `⦋n⦌`, on morphisms as well as on
    -- objects; Mathlib records both halves of that as `rfl`, in `alternatingFaceMapComplex_obj_X`
    -- and `alternatingFaceMapComplex_map_f`.  The comparison therefore has no content beyond the
    -- identity, and no interface lemma can stand in for `Iso.refl` here; the `show` spells out
    -- which two functors are being identified.
    exact preservesColimitsOfShape_of_natIso
      (show (evaluation SimplexCategoryᵒᵖ (Type w)).obj (Opposite.op ⦋n⦌) ⋙ sigmaConst.obj R ≅
        (SSet.chainComplexFunctor.{w} C).obj R ⋙ HomologicalComplex.eval C _ n from Iso.refl _)

end TauCeti

namespace SSet

variable {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Preadditive C]
  {X Y : SSet.{w}} (f : X ⟶ Y) (R : C)

/-- The chain map induced by a monomorphism of simplicial sets is a monomorphism. -/
instance mono_chainComplexMap [Mono f] : Mono (chainComplexMap f R) :=
  HomologicalComplex.mono_of_mono_f _ fun _ ↦
    inferInstanceAs (Mono ((sigmaConst.obj R).map (f.app _)))

end SSet

end
end

end _Consolidated_003

-- Source: TauCeti.AlgebraicTopology.SimplicialSet.Homology.MayerVietoris
section _Consolidated_004

/-!
# The Mayer–Vietoris sequence of a pushout of simplicial sets

Consider a commutative square of simplicial sets
```
     t
 X₁  ⟶  X₂
l|       |r
 v       v
 X₃  ⟶  X₄
     b
```
and an object `R` of an abelian category with coproducts. Its Mayer–Vietoris short complex of
chain complexes is `C(X₁; R) ⟶ C(X₂; R) ⊞ C(X₃; R) ⟶ C(X₄; R)`, with first map `(t, -l)` and
second map `r + b`. When the square is a pushout and `t` is a monomorphism, this short complex is
short exact: the chain complex functor preserves pushouts, and a pushout square in an abelian
category is right exact in this form. The homology sequence of this short exact sequence is the
Mayer–Vietoris long exact sequence
`⋯ ⟶ Hₙ(X₁) ⟶ Hₙ(X₂) ⊞ Hₙ(X₃) ⟶ Hₙ(X₄) ⟶ Hₙ₋₁(X₁) ⟶ ⋯`,
whose first two maps are `(t_*, -l_*)` and `r_* + b_*`.

The typical pushout square is that of two subcomplexes `A` and `B` of a simplicial set, their
intersection and their union (`SSet.Subcomplex.BicartSq.isPushout`). The Mayer–Vietoris sequence
of singular homology for an open cover by two sets is obtained from such a square.

## Main definitions and results

* `SSet.shortExact_mayerVietorisShortComplex`: it is short exact for a pushout square whose top
  map is a monomorphism.
* `SSet.mayerVietorisToBiprod`, `SSet.mayerVietorisFromBiprod`: the maps
  `Hₙ(X₁) ⟶ Hₙ(X₂) ⊞ Hₙ(X₃)` and `Hₙ(X₂) ⊞ Hₙ(X₃) ⟶ Hₙ(X₄)`.
* `SSet.mayerVietorisδ`: the connecting morphism `Hₙ(X₄) ⟶ Hₘ(X₁)` for `m + 1 = n`.
* `SSet.mayerVietoris_exact₁`, `SSet.mayerVietoris_exact₂`, `SSet.mayerVietoris_exact₃`:
  exactness at `Hₘ(X₁)`, at `Hₙ(X₂) ⊞ Hₙ(X₃)` and at `Hₙ(X₄)`.
* `SSet.epi_mayerVietorisFromBiprod_zero`: surjectivity at the degree-zero endpoint.
* `SSet.mayerVietorisδ_naturality`: the connecting morphism is natural in maps of pushout squares.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.2, the Mayer–Vietoris sequences.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits

attribute [local instance] preservesBinaryBiproduct_of_preservesBiproduct

universe w v u

namespace SSet

variable {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Abelian C] (R : C)
  {X₁ X₂ X₃ X₄ : SSet.{w}} {t : X₁ ⟶ X₂} {l : X₁ ⟶ X₃} {r : X₂ ⟶ X₄} {b : X₃ ⟶ X₄}

private lemma mayerVietorisShortComplex_f (sq : IsPushout t l r b) :
    (sq.map ((chainComplexFunctor C).obj R)).shortComplex.f =
      biprod.lift (chainComplexMap t R) (-chainComplexMap l R) := rfl

private lemma mayerVietorisShortComplex_g (sq : IsPushout t l r b) :
    (sq.map ((chainComplexFunctor C).obj R)).shortComplex.g =
      biprod.desc (chainComplexMap r R) (chainComplexMap b R) := rfl

/-- **The Mayer–Vietoris short exact sequence of chain complexes.** For a pushout square of
simplicial sets whose top map is a monomorphism, the Mayer–Vietoris short complex is short
exact. -/
lemma shortExact_mayerVietorisShortComplex (sq : IsPushout t l r b) [Mono t] :
    (sq.map ((chainComplexFunctor C).obj R)).shortComplex.ShortExact where
  -- The chain complex functor preserves pushouts.
  exact := (sq.map ((chainComplexFunctor C).obj R)).exact_shortComplex
  mono_f := by
    -- Expose the chain map before typeclass synthesis of its mono instance.
    change Mono (biprod.lift (chainComplexMap t R) (-chainComplexMap l R))
    have : Mono (chainComplexMap t R) := inferInstance
    exact mono_of_mono_fac (biprod.lift_fst (chainComplexMap t R) (-chainComplexMap l R))
  epi_g := (sq.map ((chainComplexFunctor C).obj R)).epi_shortComplex_g

/-! ### The long exact sequence -/

/-- The first map `Hₙ(X₁) ⟶ Hₙ(X₂) ⊞ Hₙ(X₃)` of the Mayer–Vietoris sequence, with components
`t_*` and `-l_*`. -/
def mayerVietorisToBiprod (t : X₁ ⟶ X₂) (l : X₁ ⟶ X₃) (n : ℕ) :
    X₁.homology R n ⟶ X₂.homology R n ⊞ X₃.homology R n :=
  biprod.lift (SSet.homologyMap t R n) (-SSet.homologyMap l R n)

@[reassoc (attr := simp)]
lemma mayerVietorisToBiprod_fst (t : X₁ ⟶ X₂) (l : X₁ ⟶ X₃) (n : ℕ) :
    mayerVietorisToBiprod R t l n ≫ biprod.fst = SSet.homologyMap t R n :=
  biprod.lift_fst _ _

@[reassoc (attr := simp)]
lemma mayerVietorisToBiprod_snd (t : X₁ ⟶ X₂) (l : X₁ ⟶ X₃) (n : ℕ) :
    mayerVietorisToBiprod R t l n ≫ biprod.snd = -SSet.homologyMap l R n :=
  biprod.lift_snd _ _

/-- The second map `Hₙ(X₂) ⊞ Hₙ(X₃) ⟶ Hₙ(X₄)` of the Mayer–Vietoris sequence, the sum of `r_*`
and `b_*`. -/
def mayerVietorisFromBiprod (r : X₂ ⟶ X₄) (b : X₃ ⟶ X₄) (n : ℕ) :
    X₂.homology R n ⊞ X₃.homology R n ⟶ X₄.homology R n :=
  biprod.desc (SSet.homologyMap r R n) (SSet.homologyMap b R n)

@[reassoc (attr := simp)]
lemma inl_mayerVietorisFromBiprod (r : X₂ ⟶ X₄) (b : X₃ ⟶ X₄) (n : ℕ) :
    biprod.inl ≫ mayerVietorisFromBiprod R r b n = SSet.homologyMap r R n :=
  biprod.inl_desc _ _

@[reassoc (attr := simp)]
lemma inr_mayerVietorisFromBiprod (r : X₂ ⟶ X₄) (b : X₃ ⟶ X₄) (n : ℕ) :
    biprod.inr ≫ mayerVietorisFromBiprod R r b n = SSet.homologyMap b R n :=
  biprod.inr_desc _ _

@[reassoc (attr := simp)]
lemma mayerVietorisToBiprod_fromBiprod (sq : CommSq t l r b) (n : ℕ) :
    mayerVietorisToBiprod R t l n ≫ mayerVietorisFromBiprod R r b n = 0 := by
  simp only [mayerVietorisToBiprod, mayerVietorisFromBiprod, biprod.lift_desc, ← homologyMap_comp,
      sq.w, Preadditive.neg_comp, add_neg_cancel]

variable {Y₁ Y₂ Y₃ Y₄ : SSet.{w}} {t' : Y₁ ⟶ Y₂} {l' : Y₁ ⟶ Y₃} {r' : Y₂ ⟶ Y₄} {b' : Y₃ ⟶ Y₄}
  (φ₁ : X₁ ⟶ Y₁) (φ₂ : X₂ ⟶ Y₂) (φ₃ : X₃ ⟶ Y₃) (φ₄ : X₄ ⟶ Y₄)

/-- The first map of the Mayer–Vietoris sequence is natural in maps of squares. -/
@[reassoc]
lemma mayerVietorisToBiprod_naturality (ht : t ≫ φ₂ = φ₁ ≫ t') (hl : l ≫ φ₃ = φ₁ ≫ l')
    (n : ℕ) :
    mayerVietorisToBiprod R t l n ≫ biprod.map (SSet.homologyMap φ₂ R n) (SSet.homologyMap φ₃ R n) =
      SSet.homologyMap φ₁ R n ≫ mayerVietorisToBiprod R t' l' n := by
  ext <;> simp [← homologyMap_comp, ht, hl]

/-- The second map of the Mayer–Vietoris sequence is natural in maps of squares. -/
@[reassoc]
lemma mayerVietorisFromBiprod_naturality (hr : r ≫ φ₄ = φ₂ ≫ r') (hb : b ≫ φ₄ = φ₃ ≫ b')
    (n : ℕ) :
    mayerVietorisFromBiprod R r b n ≫ SSet.homologyMap φ₄ R n =
      biprod.map (SSet.homologyMap φ₂ R n) (SSet.homologyMap φ₃ R n) ≫
        mayerVietorisFromBiprod R r' b' n := by
  ext <;> simp [← homologyMap_comp, hr, hb]

/-- Homology commutes with the biproduct in the middle of the Mayer–Vietoris short complex. -/
private abbrev homologyBiprodIso (n : ℕ) :
    (X₂.chainComplex R ⊞ X₃.chainComplex R).homology n ≅
      X₂.homology R n ⊞ X₃.homology R n :=
  (HomologicalComplex.homologyFunctor C _ n).mapBiprod _ _

private lemma homologyMap_lift_comp_homologyBiprodIso_hom (t : X₁ ⟶ X₂) (l : X₁ ⟶ X₃) (n : ℕ) :
    HomologicalComplex.homologyMap (biprod.lift (chainComplexMap t R) (-chainComplexMap l R)) n ≫
        (homologyBiprodIso R n).hom =
      mayerVietorisToBiprod R t l n :=
  (biprod.map_lift_mapBiprod (HomologicalComplex.homologyFunctor C _ n) (X₂.chainComplex R)
    (X₃.chainComplex R) (chainComplexMap t R) (-chainComplexMap l R)).trans
    (by rw [Functor.map_neg]; rfl)

private lemma homologyBiprodIso_hom_comp_fromBiprod (r : X₂ ⟶ X₄) (b : X₃ ⟶ X₄) (n : ℕ) :
    (homologyBiprodIso R n).hom ≫ mayerVietorisFromBiprod R r b n =
      HomologicalComplex.homologyMap (biprod.desc (chainComplexMap r R) (chainComplexMap b R)) n :=
  biprod.mapBiprod_hom_desc (HomologicalComplex.homologyFunctor C _ n) _ _ _ _

variable (sq : IsPushout t l r b) [Mono t]

/-- The Mayer–Vietoris connecting morphism `Hₙ(X₄) ⟶ Hₘ(X₁)`, where `m + 1 = n`: the connecting
morphism of the Mayer–Vietoris short exact sequence of chain complexes. -/
def mayerVietorisδ (n m : ℕ) (h : m + 1 = n := by lia) : X₄.homology R n ⟶ X₁.homology R m :=
  (shortExact_mayerVietorisShortComplex R sq).δ n m h

lemma mayerVietorisδ_def (n m : ℕ) (h : m + 1 = n := by lia) :
    mayerVietorisδ R sq n m h = (shortExact_mayerVietorisShortComplex R sq).δ n m h := (rfl)

@[reassoc (attr := simp)]
lemma mayerVietorisδ_toBiprod (n m : ℕ) (h : m + 1 = n := by lia) :
    mayerVietorisδ R sq n m h ≫ mayerVietorisToBiprod R t l m = 0 := by
  have hcomp := (shortExact_mayerVietorisShortComplex R sq).δ_comp n m h
  rw [mayerVietorisShortComplex_f R sq] at hcomp
  -- Identify the homology objects of the mapped square with the original complexes.
  change (shortExact_mayerVietorisShortComplex R sq).δ n m h ≫
    HomologicalComplex.homologyMap
      (biprod.lift (chainComplexMap t R) (-chainComplexMap l R)) m = 0 at hcomp
  rw [mayerVietorisδ, ← homologyMap_lift_comp_homologyBiprodIso_hom]
  rw [← Category.assoc, hcomp, zero_comp]

@[reassoc (attr := simp)]
lemma mayerVietorisFromBiprod_δ (n m : ℕ) (h : m + 1 = n := by lia) :
    mayerVietorisFromBiprod R r b n ≫ mayerVietorisδ R sq n m h = 0 := by
  have := (shortExact_mayerVietorisShortComplex R sq).comp_δ n m h
  rw [mayerVietorisShortComplex_g R sq] at this
  rw [← cancel_epi (homologyBiprodIso R n).hom, comp_zero, ← Category.assoc,
    homologyBiprodIso_hom_comp_fromBiprod, mayerVietorisδ]
  exact this

/-- **Exactness of the Mayer–Vietoris sequence at `Hₘ(X₁)`.** -/
lemma mayerVietoris_exact₁ (n m : ℕ) (h : m + 1 = n := by lia) :
    (ShortComplex.mk _ _ (mayerVietorisδ_toBiprod R sq n m h)).Exact := by
  refine (ShortComplex.exact_iff_of_iso ?_).1
    ((shortExact_mayerVietorisShortComplex R sq).homology_exact₁ n m h)
  refine ShortComplex.isoMk (Iso.refl _) (Iso.refl _) (homologyBiprodIso R m) ?_ ?_
  -- Identify the homology objects of the mapped square in the two iso components.
  · change (𝟙 (X₄.homology R n)) ≫ mayerVietorisδ R sq n m h =
      (shortExact_mayerVietorisShortComplex R sq).δ n m h ≫ 𝟙 (X₁.homology R m)
    exact (Category.id_comp (mayerVietorisδ R sq n m h)).trans
      (Category.comp_id (mayerVietorisδ R sq n m h)).symm
  · change (𝟙 (X₁.homology R m)) ≫ mayerVietorisToBiprod R t l m =
      HomologicalComplex.homologyMap
        (biprod.lift (chainComplexMap t R) (-chainComplexMap l R)) m ≫
          (homologyBiprodIso R m).hom
    simpa only [Category.id_comp] using
      (homologyMap_lift_comp_homologyBiprodIso_hom R t l m).symm

/-- **Exactness of the Mayer–Vietoris sequence at `Hₙ(X₂) ⊞ Hₙ(X₃)`.** -/
lemma mayerVietoris_exact₂ (n : ℕ) :
    (ShortComplex.mk _ _ (mayerVietorisToBiprod_fromBiprod R sq.toCommSq n)).Exact := by
  refine (ShortComplex.exact_iff_of_iso ?_).1
    ((shortExact_mayerVietorisShortComplex R sq).homology_exact₂ n)
  refine ShortComplex.isoMk (Iso.refl _) (homologyBiprodIso R n) (Iso.refl _) ?_ ?_
  -- Here `change` also identifies the mapped square's homology objects with those of `Xᵢ`.
  · change (𝟙 (X₁.homology R n)) ≫ mayerVietorisToBiprod R t l n =
      HomologicalComplex.homologyMap
        (biprod.lift (chainComplexMap t R) (-chainComplexMap l R)) n ≫
          (homologyBiprodIso R n).hom
    simpa only [Category.id_comp] using
      (homologyMap_lift_comp_homologyBiprodIso_hom R t l n).symm
  · change (homologyBiprodIso R n).hom ≫ mayerVietorisFromBiprod R r b n =
      HomologicalComplex.homologyMap
        (biprod.desc (chainComplexMap r R) (chainComplexMap b R)) n ≫
          𝟙 (X₄.homology R n)
    simpa only [Category.comp_id] using homologyBiprodIso_hom_comp_fromBiprod R r b n

/-- **Exactness of the Mayer–Vietoris sequence at `Hₙ(X₄)`.** -/
lemma mayerVietoris_exact₃ (n m : ℕ) (h : m + 1 = n := by lia) :
    (ShortComplex.mk _ _ (mayerVietorisFromBiprod_δ R sq n m h)).Exact := by
  refine (ShortComplex.exact_iff_of_iso ?_).1
    ((shortExact_mayerVietorisShortComplex R sq).homology_exact₃ n m h)
  refine ShortComplex.isoMk (homologyBiprodIso R n) (Iso.refl _) (Iso.refl _) ?_ ?_
  -- As above, these `change` steps identify the homology objects of the mapped square.
  · change (homologyBiprodIso R n).hom ≫ mayerVietorisFromBiprod R r b n =
      HomologicalComplex.homologyMap
        (biprod.desc (chainComplexMap r R) (chainComplexMap b R)) n ≫
          𝟙 (X₄.homology R n)
    simpa only [Category.comp_id] using homologyBiprodIso_hom_comp_fromBiprod R r b n
  · change (𝟙 (X₄.homology R n)) ≫ mayerVietorisδ R sq n m h =
      (shortExact_mayerVietorisShortComplex R sq).δ n m h ≫ 𝟙 (X₁.homology R m)
    exact (Category.id_comp (mayerVietorisδ R sq n m h)).trans
      (Category.comp_id (mayerVietorisδ R sq n m h)).symm

include sq in
/-- The map `H₀(X₂) ⊞ H₀(X₃) ⟶ H₀(X₄)` at the end of the Mayer–Vietoris sequence is an
epimorphism. -/
lemma epi_mayerVietorisFromBiprod_zero : Epi (mayerVietorisFromBiprod R r b 0) := by
  have hepi : Epi ((homologyBiprodIso R 0).hom ≫ mayerVietorisFromBiprod R r b 0) := by
    rw [homologyBiprodIso_hom_comp_fromBiprod]
    have : Epi ((biprod.desc (chainComplexMap r R) (chainComplexMap b R)).f 0) :=
      ((HomologicalComplex.shortExact_iff_degreewise_shortExact _).1
        (shortExact_mayerVietorisShortComplex R sq) 0).epi_g
    exact HomologicalComplex.epi_homologyMap_of_epi_of_not_rel _ _ (by simp)
  exact (epi_comp_iff_of_epi (homologyBiprodIso R 0).hom _).1 hepi

/-- **Naturality of the Mayer–Vietoris connecting morphism** in maps of pushout squares. -/
@[reassoc]
lemma mayerVietorisδ_naturality (sq' : IsPushout t' l' r' b') [Mono t']
    (ht : t ≫ φ₂ = φ₁ ≫ t') (hl : l ≫ φ₃ = φ₁ ≫ l') (hr : r ≫ φ₄ = φ₂ ≫ r')
    (hb : b ≫ φ₄ = φ₃ ≫ b') (n m : ℕ) (h : m + 1 = n := by lia) :
    mayerVietorisδ R sq n m h ≫ SSet.homologyMap φ₁ R m =
      SSet.homologyMap φ₄ R n ≫ mayerVietorisδ R sq' n m h := by
  let ψ : (sq.map ((chainComplexFunctor C).obj R)).shortComplex ⟶
      (sq'.map ((chainComplexFunctor C).obj R)).shortComplex :=
    { τ₁ := chainComplexMap φ₁ R
      τ₂ := biprod.map (chainComplexMap φ₂ R) (chainComplexMap φ₃ R)
      τ₃ := chainComplexMap φ₄ R
      comm₁₂ := by
        -- Expose the two `f` maps to check the square on both biproduct projections.
        change chainComplexMap φ₁ R ≫
            biprod.lift (chainComplexMap t' R) (-chainComplexMap l' R) =
          biprod.lift (chainComplexMap t R) (-chainComplexMap l R) ≫
            biprod.map (chainComplexMap φ₂ R) (chainComplexMap φ₃ R)
        apply biprod.hom_ext <;> simp [← Functor.map_comp, ht, hl]
      comm₂₃ := by
        -- Expose the two `g` maps to check the square on both biproduct inclusions.
        change biprod.map (chainComplexMap φ₂ R) (chainComplexMap φ₃ R) ≫
            biprod.desc (chainComplexMap r' R) (chainComplexMap b' R) =
          biprod.desc (chainComplexMap r R) (chainComplexMap b R) ≫ chainComplexMap φ₄ R
        apply biprod.hom_ext' <;> simp [← Functor.map_comp, hr, hb] }
  exact HomologicalComplex.HomologySequence.δ_naturality ψ _ _ n m h

end SSet

end
end

end _Consolidated_004

-- Source: TauCeti.AlgebraicTopology.SimplicialSet.Homology.Relative
section _Consolidated_005

/-!
# Naturality in relative simplicial homology

For a pair of simplicial sets `P`, given by a monomorphism `X ⟶ Y`, Mathlib constructs the short
exact sequence of chain complexes `0 ⟶ C(X) ⟶ C(Y) ⟶ C(Y, X) ⟶ 0` and the connecting morphism
`Hₙ(Y, X) ⟶ Hₘ(X)` for `m + 1 = n`.  This file shows that a morphism of pairs induces a morphism
of these short exact sequences, and deduces that the connecting morphism is natural, so that it
forms a natural transformation `SSetPair.homologyδNatTrans`.

It also records that the quotient maps from ambient to relative homology are natural in the pair:
they commute with morphisms of simplicial-set pairs. The short exact sequence of chain complexes
of a pair is split in each degree, because the map `C(X) ⟶ C(Y)` is induced by the injection of
the `n`-simplices of `X` into those of `Y`. A morphism of pairs which is a quasi-isomorphism on
subcomplexes and ambient simplicial sets is a quasi-isomorphism on relative chains
(`SSetPair.quasiIso_chainComplexMap`), hence induces isomorphisms on relative homology.

The source is Eilenberg--Steenrod, *Foundations of Algebraic Topology*, Chapters I--III.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits Opposite Simplicial

universe w

namespace SSetPair

variable {C : Type*} [Category* C] [HasCoproducts.{w} C] [Preadditive C]

/-- The morphism of chain complex sequences `C(X) ⟶ C(Y) ⟶ C(Y, X)` induced by a morphism of
pairs of simplicial sets. -/
noncomputable def chainComplexShortComplexMap {P P' : SSetPair.{w}} (f : P ⟶ P') (R : C) :
    P.chainComplexShortComplex R ⟶ P'.chainComplexShortComplex R where
  τ₁ := SSet.chainComplexMap f.left R
  τ₂ := SSet.chainComplexMap f.right R
  τ₃ := chainComplexMap f R
  comm₁₂ := ((chainComplexFunctorLeftToRight C).app R).naturality f
  comm₂₃ := ((chainComplexFunctorπ C).app R).naturality f

@[simp]
lemma chainComplexShortComplexMap_τ₁ {P P' : SSetPair.{w}} (f : P ⟶ P') (R : C) :
    (chainComplexShortComplexMap f R).τ₁ = SSet.chainComplexMap f.left R := by
  rw [chainComplexShortComplexMap.eq_def]

@[simp]
lemma chainComplexShortComplexMap_τ₂ {P P' : SSetPair.{w}} (f : P ⟶ P') (R : C) :
    (chainComplexShortComplexMap f R).τ₂ = SSet.chainComplexMap f.right R := by
  rw [chainComplexShortComplexMap.eq_def]

@[simp]
lemma chainComplexShortComplexMap_τ₃ {P P' : SSetPair.{w}} (f : P ⟶ P') (R : C) :
    (chainComplexShortComplexMap f R).τ₃ = chainComplexMap f R := by
  rw [chainComplexShortComplexMap.eq_def]

/-- In each degree, the map from the chains of the subobject of a pair of simplicial sets to the
chains of the ambient simplicial set is a split monomorphism. -/
-- The term has type `IsSplitMono (Sigma.map' (P.hom.app (op ⦋n⦌)) fun _ ↦ 𝟙 R)`, so it uses the
-- definitional unfolding of `(sigmaConst.obj R).map` through which the degree-`n` component of
-- `SSet.chainComplexMap` reindexes a coproduct of copies of `R`.
instance (R : C) (P : SSetPair.{w}) (n : ℕ) : IsSplitMono ((SSet.chainComplexMap P.hom R).f n) :=
  TauCeti.isSplitMono_sigmaMap' (fun _ ↦ R) (P.hom.app (op ⦋n⦌))

variable {A : Type*} [Category* A] [HasCoproducts.{w} A] [Abelian A]

/-- The connecting morphism of the long exact sequence of a pair of simplicial sets is natural:
for a morphism of pairs `f : P ⟶ P'`, the square formed by the connecting morphisms
`Hₙ(P) ⟶ Hₘ(P.left)` and `Hₙ(P') ⟶ Hₘ(P'.left)` and the maps induced by `f` commutes. -/
@[reassoc]
lemma homologyδ_naturality {P P' : SSetPair.{w}} (f : P ⟶ P') (R : A) (n m : ℕ)
    (h : m + 1 = n := by lia) :
    P.homologyδ R n m h ≫ SSet.homologyMap f.left R m =
      SSetPair.homologyMap f R n ≫ P'.homologyδ R n m h :=
  HomologicalComplex.HomologySequence.δ_naturality (chainComplexShortComplexMap f R)
    (P.shortExact_chainComplexShortComplex R) (P'.shortExact_chainComplexShortComplex R) n m
    (by simpa only [ComplexShape.down_Rel])

/-- The connecting morphism `Hₙ(Y, X) ⟶ Hₘ(X)` of the long exact sequence of a pair of simplicial
sets `X ⟶ Y`, for `m + 1 = n`, as a natural transformation from relative homology to the homology
of the subobject. -/
noncomputable def homologyδNatTrans (R : A) (n m : ℕ) (h : m + 1 = n := by lia) :
    SSetPair.homologyFunctor.{w} R n ⟶
      (SSetPair.forget ⋙ Arrow.leftFunc) ⋙ SSet.homologyFunctor R m where
  app P := P.homologyδ R n m h
  naturality _ _ f := (homologyδ_naturality f R n m h).symm

@[simp]
lemma homologyδNatTrans_app (R : A) (n m : ℕ) (h : m + 1 = n) (P : SSetPair.{w}) :
    (homologyδNatTrans R n m h).app P = P.homologyδ R n m h := by
  rw [homologyδNatTrans.eq_def]

/-- A morphism of pairs of simplicial sets which is a quasi-isomorphism on the subcomplexes and
on the ambient simplicial sets is a quasi-isomorphism on relative chains. -/
lemma quasiIso_chainComplexMap {P P' : SSetPair.{w}} (f : P ⟶ P') (R : A)
    [QuasiIso (SSet.chainComplexMap f.left R)] [QuasiIso (SSet.chainComplexMap f.right R)] :
    QuasiIso (SSetPair.chainComplexMap f R) := by
  have := HomologicalComplex.HomologySequence.quasiIso_τ₃ (chainComplexShortComplexMap f R)
    (P.shortExact_chainComplexShortComplex R) (P'.shortExact_chainComplexShortComplex R)
    (by rw [chainComplexShortComplexMap_τ₁]; infer_instance)
    (by rw [chainComplexShortComplexMap_τ₂]; infer_instance)
  rwa [chainComplexShortComplexMap_τ₃] at this

/-- A morphism of pairs of simplicial sets which is a quasi-isomorphism on the subcomplexes and
on the ambient simplicial sets induces isomorphisms on relative homology. -/
lemma isIso_homologyMap_of_quasiIso {P P' : SSetPair.{w}} (f : P ⟶ P') (R : A)
    [QuasiIso (SSet.chainComplexMap f.left R)] [QuasiIso (SSet.chainComplexMap f.right R)]
    (n : ℕ) : IsIso (SSetPair.homologyMap f R n) := by
  have := quasiIso_chainComplexMap f R
  infer_instance

variable {D : Type*} [Category* D] [HasCoproducts.{w} D] [Preadditive D]
  [CategoryWithHomology D]

/-- The quotient maps from ambient to relative simplicial homology are natural in the pair. -/
@[reassoc (attr := simp)]
lemma homologyπ_naturality {P P' : SSetPair.{w}} (f : P ⟶ P') (R : D) (n : ℕ) :
    SSet.homologyMap f.right R n ≫ P'.homologyπ R n =
      P.homologyπ R n ≫ SSetPair.homologyMap f R n := by
  have h : SSet.chainComplexMap f.right R ≫ P'.chainComplexπ R =
      P.chainComplexπ R ≫ SSetPair.chainComplexMap f R :=
    ((chainComplexFunctorπ D).app R).naturality f
  rw [← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp, h]

end SSetPair

end
end

end _Consolidated_005

-- Source: TauCeti.AlgebraicTopology.SimplicialSet.Homology.Excision
section _Consolidated_006

/-!
# Relative chains and complementary simplices

This file uses the coproduct presentation of relative chains to give a criterion for a map of
pairs to induce an isomorphism: the map must biject the simplices of the ambient simplicial sets
that do not come from their respective subspaces, in every degree.

The criterion isolates the algebraic step in singular-homology excision. For the cover by the
complement of the excised set and the interior of the subspace, the complementary small simplices
are exactly the complementary simplices of the excised pair.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.1, proof of excision.
* S. Eilenberg and N. Steenrod, *Foundations of Algebraic Topology*, Chapter I, Section 9.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits Opposite Simplicial
open scoped Simplicial

universe w v u

namespace SSetPair

/-- The simplices of the ambient simplicial set of a pair that do not come from its subspace. -/
abbrev RelativeSimplex (P : SSetPair.{w}) (n : ℕ) :=
  ((Set.range (P.hom.app (Opposite.op (SimplexCategory.mk n))))ᶜ :
    Set (P.right.obj (Opposite.op (SimplexCategory.mk n))))

variable {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Preadditive C]
  {P P' : SSetPair.{w}} (f : P ⟶ P') (R : C)
  (e : ∀ n, P.RelativeSimplex n ≃ P'.RelativeSimplex n)
  (he : ∀ n (x : P.RelativeSimplex n),
    (e n x).1 = f.right.app (Opposite.op (SimplexCategory.mk n)) x.1)

open Classical in
/-- The degree-`n` relative chains identify with the coproduct indexed by the complementary
simplices. -/
private noncomputable def relativeChainComplexXIso (P : SSetPair.{w}) (n : ℕ) :
    (P.chainComplex R).X n ≅ ∐ fun (_ : P.RelativeSimplex n) ↦ R :=
  IsColimit.coconePointUniqueUpToIso
    (P.isColimitCokernelCoforkChainComplexX R n)
    (isColimitSigmaConstCokernelCofork R
      (P.hom.app (Opposite.op (SimplexCategory.mk n))))

@[reassoc]
private lemma chainComplexπ_f_relativeChainComplexXIso_hom (P : SSetPair.{w}) (n : ℕ) :
    (P.chainComplexπ R).f n ≫ (relativeChainComplexXIso R P n).hom =
      (sigmaConstCokernelCofork R
        (P.hom.app (Opposite.op (SimplexCategory.mk n)))).π := by
  exact IsColimit.comp_coconePointUniqueUpToIso_hom
    (P.isColimitCokernelCoforkChainComplexX R n)
    (isColimitSigmaConstCokernelCofork R
      (P.hom.app (Opposite.op (SimplexCategory.mk n)))) WalkingParallelPair.one

@[reassoc]
private lemma sigmaConstCokernelCofork_π_relativeChainComplexXIso_inv
    (P : SSetPair.{w}) (n : ℕ) :
    (sigmaConstCokernelCofork R
          (P.hom.app (Opposite.op (SimplexCategory.mk n)))).π ≫
        (relativeChainComplexXIso R P n).inv =
      (P.chainComplexπ R).f n := by
  exact IsColimit.comp_coconePointUniqueUpToIso_inv
    (P.isColimitCokernelCoforkChainComplexX R n)
    (isColimitSigmaConstCokernelCofork R
      (P.hom.app (Opposite.op (SimplexCategory.mk n)))) WalkingParallelPair.one

@[reassoc]
private lemma ιChainComplex_chainComplexπ_f_relativeChainComplexXIso_hom (P : SSetPair.{w})
    (n : ℕ) (x : P.right.obj (Opposite.op (SimplexCategory.mk n)))
    (hx : x ∉ Set.range (P.hom.app (Opposite.op (SimplexCategory.mk n)))) :
    P.right.ιChainComplex x ≫ (P.chainComplexπ R).f n ≫
        (relativeChainComplexXIso R P n).hom =
      Sigma.ι (fun (_ : P.RelativeSimplex n) ↦ R) ⟨x, hx⟩ := by
  rw [chainComplexπ_f_relativeChainComplexXIso_hom]
  exact ι_sigmaConstCokernelCofork_π R _ x hx

@[reassoc]
private lemma ι_relativeChainComplexXIso_inv (P : SSetPair.{w}) (n : ℕ)
    (x : P.RelativeSimplex n) :
    Sigma.ι (fun (_ : P.RelativeSimplex n) ↦ R) x ≫
        (relativeChainComplexXIso R P n).inv =
      P.right.ιChainComplex x.1 ≫ (P.chainComplexπ R).f n := by
  rw [← ι_sigmaConstCokernelCofork_π_assoc R _ x.1 x.2,
    sigmaConstCokernelCofork_π_relativeChainComplexXIso_inv]
  rfl

@[reassoc]
private lemma chainComplexπ_f_comp_chainComplexMap_f (n : ℕ) :
    (P.chainComplexπ R).f n ≫ (SSetPair.chainComplexMap f R).f n =
      (SSet.chainComplexMap f.right R).f n ≫ (P'.chainComplexπ R).f n :=
  congrArg (fun g ↦ g.f n) (((chainComplexFunctorπ C).app R).naturality f).symm

include he in
private lemma chainComplexMap_f_eq (n : ℕ) :
    (SSetPair.chainComplexMap f R).f n =
      (relativeChainComplexXIso R P n).hom ≫
        (Sigma.reindex (e n) (fun _ ↦ R)).hom ≫
        (relativeChainComplexXIso R P' n).inv := by
  classical
  apply (cancel_epi ((P.chainComplexπ R).f n)).1
  rw [chainComplexπ_f_comp_chainComplexMap_f]
  ext x
  rw [← Category.assoc, SSet.ι_chainComplexMap_f]
  by_cases hx : x ∈ Set.range (P.hom.app (Opposite.op (SimplexCategory.mk n)))
  · obtain ⟨a, rfl⟩ := hx
    have hval : f.right.app (Opposite.op (SimplexCategory.mk n))
        (P.hom.app (Opposite.op (SimplexCategory.mk n)) a) =
          P'.hom.app (Opposite.op (SimplexCategory.mk n))
            (f.left.app (Opposite.op (SimplexCategory.mk n)) a) :=
      by simpa only [Functor.id_obj, Functor.id_map, NatTrans.comp_app,
          comp_apply] using (ConcreteCategory.congr_hom (NatTrans.congr_app f.w _) a).symm
    rw [hval, ← SSet.ι_chainComplexMap_f, Category.assoc,
      P'.chainComplex_condition_f, comp_zero]
    have hz : P.right.ιChainComplex
          (P.hom.app (Opposite.op (SimplexCategory.mk n)) a) ≫
            (P.chainComplexπ R).f n = 0 := by
      rw [← SSet.ι_chainComplexMap_f, Category.assoc,
        P.chainComplex_condition_f, comp_zero]
    rw [← Category.assoc, hz, zero_comp]
  · rw [ιChainComplex_chainComplexπ_f_relativeChainComplexXIso_hom_assoc R P n x hx,
      ← he n ⟨x, hx⟩, ← ι_relativeChainComplexXIso_inv R P' n (e n ⟨x, hx⟩)]
    -- The constant family `fun _ ↦ R` on `P.RelativeSimplex n` is the composite of the one on
    -- `P'.RelativeSimplex n` with `e n` only up to unfolding `Function.comp`, so Mathlib's
    -- reindexing lemma has to be applied as a term rather than rewritten with.
    exact (Sigma.ι_reindex_hom_assoc (e n) (fun (_ : P'.RelativeSimplex n) ↦ R) ⟨x, hx⟩ _).symm

include e he

/-- A map of simplicial-set pairs that bijects the ambient simplices outside the subspaces in
every degree induces an isomorphism of relative chain complexes. -/
theorem isIso_chainComplexMap_of_relativeSimplex_equiv :
    IsIso (SSetPair.chainComplexMap f R) := by
  let _ : ∀ n, IsIso ((SSetPair.chainComplexMap f R).f n) := fun n ↦
    chainComplexMap_f_eq f R e he n ▸ inferInstance
  exact HomologicalComplex.Hom.isIso_of_components _

variable [CategoryWithHomology C]

/-- A map of simplicial-set pairs that bijects the ambient simplices outside the subspaces
induces an isomorphism on relative homology. -/
theorem isIso_homologyMap_of_relativeSimplex_equiv (n : ℕ) :
    IsIso (SSetPair.homologyMap f R n) := by
  let _ := isIso_chainComplexMap_of_relativeSimplex_equiv f R e he
  infer_instance

end SSetPair

namespace SSet.Subcomplex

variable {X : SSet.{w}} (A B : X.Subcomplex)

/-- The pair consisting of `A ∩ B` as a subcomplex of `A`. -/
abbrev interPair : SSetPair.{w} :=
  SSetPair.of (homOfLE (inf_le_left : A ⊓ B ≤ A))

/-- The canonical map `(A, A ∩ B) ⟶ (X, B)` of simplicial-set pairs. -/
def excisionMap : interPair A B ⟶ B.pair :=
  SSetPair.homMk (homOfLE (inf_le_right : A ⊓ B ≤ B)) A.ι

@[simp]
lemma excisionMap_left : (excisionMap A B).left = homOfLE (inf_le_right : A ⊓ B ≤ B) :=
  (rfl)

@[simp]
lemma excisionMap_right : (excisionMap A B).right = A.ι := (rfl)

variable {A B}

/-- If `A` and `B` cover a simplicial set, the simplices of `A` outside `A ∩ B` correspond
exactly to the simplices of the ambient simplicial set outside `B`. -/
def excisionRelativeSimplexEquiv (h : A ⊔ B = ⊤) (n : ℕ) :
    (interPair A B).RelativeSimplex n ≃ B.pair.RelativeSimplex n where
  toFun x := ⟨x.1.1, by
    rintro ⟨b, hb⟩
    apply x.2
    refine ⟨⟨x.1.1, x.1.2, ?_⟩, ?_⟩
    · exact hb ▸ b.2
    · apply Subtype.ext
      rfl⟩
  invFun x := ⟨⟨x.1, by
    have hx : x.1 ∈ (A ⊔ B).obj (Opposite.op (SimplexCategory.mk n)) := by
      rw [h]
      trivial
    rcases hx with hxA | hxB
    · exact hxA
    · exact (x.2 ⟨⟨x.1, hxB⟩, rfl⟩).elim⟩, by
    rintro ⟨z, hz⟩
    apply x.2
    refine ⟨⟨x.1, ?_⟩, rfl⟩
    exact congrArg Subtype.val hz ▸ z.2.2⟩
  left_inv x := by
    apply Subtype.ext
    apply Subtype.ext
    rfl
  right_inv x := by
    apply Subtype.ext
    rfl

@[simp]
lemma excisionRelativeSimplexEquiv_apply_val (h : A ⊔ B = ⊤) (n : ℕ)
    (x : (interPair A B).RelativeSimplex n) :
    (excisionRelativeSimplexEquiv h n x).1 = x.1.1 := (rfl)

@[simp]
lemma excisionRelativeSimplexEquiv_symm_apply_val (h : A ⊔ B = ⊤) (n : ℕ)
    (x : B.pair.RelativeSimplex n) :
    ((excisionRelativeSimplexEquiv h n).symm x).1.1 = x.1 := (rfl)

variable {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Preadditive C]
  (R : C)

/-- **Simplicial chain excision.** If two subcomplexes cover a simplicial set, inclusion induces
an isomorphism from the chains of `(A, A ∩ B)` to the chains of `(X, B)`. -/
theorem isIso_chainComplexMap_excisionMap (h : A ⊔ B = ⊤) :
    IsIso (SSetPair.chainComplexMap (excisionMap A B) R) :=
  SSetPair.isIso_chainComplexMap_of_relativeSimplex_equiv (excisionMap A B) R
    (excisionRelativeSimplexEquiv h) (by
      intro n x
      rw [excisionRelativeSimplexEquiv_apply_val, excisionMap_right]
      rfl)

variable [CategoryWithHomology C]

/-- **Simplicial homology excision.** If two subcomplexes cover a simplicial set, inclusion
induces an isomorphism from `Hₙ(A, A ∩ B)` to `Hₙ(X, B)`. -/
theorem isIso_homologyMap_excisionMap (h : A ⊔ B = ⊤) (n : ℕ) :
    IsIso (SSetPair.homologyMap (excisionMap A B) R n) := by
  let _ := isIso_chainComplexMap_excisionMap R h
  infer_instance

end SSet.Subcomplex

end
end

end _Consolidated_006

-- Source: TauCeti.AlgebraicTopology.SimplicialSet.Homology.Zero
section _Consolidated_007

/-!
# Vertex classes and the augmentation in degree zero

Vertex classes generate zeroth simplicial homology and commute with induced maps. In particular,
the augmentation is natural. These facts let the augmentation kernels form a functor and let a
chosen vertex split the augmentation.

The construction uses Mathlib's `SSet.homology₀ε` and `SSet.homology₀Iso`.
The mathematical convention is that of Hatcher, *Algebraic Topology*, Section 2.1.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits Simplicial

universe w v u

namespace TauCeti.SSet

variable {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Preadditive C]
  [CategoryWithHomology C] {X Y : _root_.SSet.{w}} (R : C)

/-- The class in zeroth homology of a vertex, with coefficients in `R`. -/
def ιHomology₀ (x : X _⦋0⦌) : R ⟶ X.homology R 0 :=
  (X.chainComplex R).liftCycles (X.ιChainComplex x) 0 (by simp) (by simp) ≫
    (X.chainComplex R).homologyπ 0

/-- A vertex class corresponds to the coproduct inclusion indexed by its connected component. -/
@[reassoc (attr := simp)]
lemma ιHomology₀_homology₀Iso_hom (x : X _⦋0⦌) :
    ιHomology₀ R x ≫ (X.homology₀Iso R).hom =
      Sigma.ι (fun _ : _root_.SSet.π₀ X ↦ R) (_root_.SSet.π₀.mk x) := by
  simp only [ιHomology₀, Category.assoc, SSet.liftCycles_ιChainComplex_homologyπ_homology₀Iso_hom]

/-- Vertex classes generate zeroth homology. -/
@[ext]
lemma homology₀_hom_ext {T : C} {f g : X.homology R 0 ⟶ T}
    (h : ∀ x, ιHomology₀ R x ≫ f = ιHomology₀ R x ≫ g) : f = g := by
  apply (cancel_epi ((X.chainComplex R).homologyπ 0)).1
  apply (cancel_epi ((X.chainComplex R).cycles₀Iso.inv)).1
  apply _root_.SSet.chainComplex_hom_ext
  intro x
  have hx : X.ιChainComplex x ≫ (X.chainComplex R).cycles₀Iso.inv =
      (X.chainComplex R).liftCycles (X.ιChainComplex x) 0 (by simp) (by simp) := by
    apply (cancel_mono ((X.chainComplex R).iCycles 0)).1
    simp only [Category.assoc, HomologicalComplex.iCyclesIso_inv_hom_id, Category.comp_id,
        HomologicalComplex.liftCycles_i]
  simpa only [ιHomology₀, Category.assoc, ← hx] using h x

/-- The homology map of a simplicial map sends a vertex class to the class of its image. -/
@[reassoc (attr := simp)]
lemma ιHomology₀_homologyMap (f : X ⟶ Y) (x : X _⦋0⦌) :
    ιHomology₀ R x ≫ _root_.SSet.homologyMap f R 0 =
      ιHomology₀ R (f.app _ x) := by
  simp only [ιHomology₀, _root_.SSet.homologyMap, Category.assoc,
    HomologicalComplex.homologyπ_naturality,
    HomologicalComplex.liftCycles_comp_cyclesMap_assoc, _root_.SSet.ι_chainComplexMap_f]

/-- The augmentation sends each vertex class to the identity of the coefficient object. -/
@[reassoc (attr := simp)]
lemma ιHomology₀_homology₀ε (x : X _⦋0⦌) :
    ιHomology₀ R x ≫ X.homology₀ε R = 𝟙 R := by
  simp only [ιHomology₀, Category.assoc, SSet.liftCycles_ιChainComplex_homologyπ_homology₀ε]

/-- The augmentation of zeroth homology commutes with maps of simplicial sets. -/
@[reassoc (attr := simp)]
lemma homologyMap_homology₀ε (f : X ⟶ Y) :
    _root_.SSet.homologyMap f R 0 ≫ Y.homology₀ε R = X.homology₀ε R := by
  apply homology₀_hom_ext
  intro x
  simp only [ιHomology₀_homologyMap_assoc, ιHomology₀_homology₀ε]

end TauCeti.SSet

end
end

end _Consolidated_007

-- Source: TauCeti.AlgebraicTopology.SimplicialSet.Homotopy
section _Consolidated_008

/-!
# Homotopies of morphisms of pairs of simplicial sets

A homotopy between morphisms of a pair of simplicial sets consists of a homotopy on the
subcomplexes and a homotopy on the total complexes which agree on the subcomplexes, that is,
`SSetPair.Homotopy`.  This is the simplicial analogue of `TopPair.Homotopy` in
`Mathlib/Topology/Category/TopPair.lean` (J. Scharmberg), with the same two homotopies and the
same whiskered commuting square.

The file also records what such a commuting square gives on the combinatorial homotopies that
`SSet.Homotopy.toSimplicialObjectHomotopy` extracts: the two families of morphisms
`Xₙ ⟶ Y'ₙ₊₁` commute with the morphisms of the square.  That compatibility is what makes the
chain homotopies of the absolute case descend to relative chains.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open CategoryTheory MonoidalCategory Opposite

open scoped Simplicial

universe w

namespace SSet.Homotopy

variable {X Y X' Y' : SSet.{w}} {f g : X ⟶ Y} {f' g' : X' ⟶ Y'} {u : X ⟶ X'} {v : Y ⟶ Y'}

/-- The combinatorial homotopy extracted from a simplicial homotopy sends an `n`-simplex `x` to
the value of the homotopy at the `i`-th nondegenerate `(n + 1)`-simplex of `Δ[n] ⊗ Δ[1]`. -/
private lemma toSimplicialObjectHomotopy_h_apply (H : SSet.Homotopy f g) {n : ℕ} (i : Fin (n + 1))
    (x : X _⦋n⦌) :
    H.toSimplicialObjectHomotopy.h i x =
      (yonedaEquiv.symm x ▷ Δ[1] ≫ H.h).app (op ⦋n + 1⦌)
        (prodStdSimplex₁.nonDegenerateEquiv i).1 := rfl

/-- Simplicial homotopies which fit into a commutative square induce compatible families of
morphisms `Xₙ ⟶ Y'ₙ₊₁`. -/
lemma toSimplicialObjectHomotopy_h_comm (H : SSet.Homotopy f g) (H' : SSet.Homotopy f' g')
    (hu : u ▷ Δ[1] ≫ H'.h = H.h ≫ v) (n : ℕ) (i : Fin (n + 1)) :
    u.app (op ⦋n⦌) ≫ H'.toSimplicialObjectHomotopy.h i =
      H.toSimplicialObjectHomotopy.h i ≫ v.app (op ⦋n + 1⦌) := by
  have key : ∀ x : X _⦋n⦌, yonedaEquiv.symm (u.app (op ⦋n⦌) x) ▷ Δ[1] ≫ H'.h =
      (yonedaEquiv.symm x ▷ Δ[1] ≫ H.h) ≫ v := fun x ↦ by
    rw [← yonedaEquiv_symm_comp, comp_whiskerRight, Category.assoc, hu, Category.assoc]
  ext x
  simp only [TypeCat.Fun.toFun_apply, CategoryTheory.comp_apply,
    toSimplicialObjectHomotopy_h_apply]
  rw [key x, NatTrans.comp_app, CategoryTheory.comp_apply]

end SSet.Homotopy

namespace SSetPair

/-- A homotopy between morphisms of pairs of simplicial sets consists of a homotopy on the
subcomplexes and a homotopy on the total complexes which agree on the subcomplexes. -/
@[ext]
structure Homotopy {P P' : SSetPair.{w}} (f g : P ⟶ P') where
  /-- The homotopy on the subcomplexes. -/
  left : SSet.Homotopy f.left g.left
  /-- The homotopy on the total complexes. -/
  right : SSet.Homotopy f.right g.right
  /-- The two homotopies agree on the subcomplexes. -/
  w : P.hom ▷ Δ[1] ≫ right.h = left.h ≫ P'.hom

end SSetPair

end

end _Consolidated_008

-- Source: TauCeti.AlgebraicTopology.SimplicialSet.Homology.HomotopyInvariance
section _Consolidated_009

/-!
# Homotopy invariance of relative simplicial homology

A homotopy between morphisms of a pair of simplicial sets, that is, an `SSetPair.Homotopy`,
induces a chain homotopy between the maps of relative chain complexes, so that homotopic
morphisms of pairs induce the same map on relative simplicial homology, and morphisms of pairs
that are inverse to each other up to homotopy induce isomorphisms.

The relative chain complex is the degreewise cokernel of the inclusion of the chains of the
subcomplex, and the chain homotopy is obtained from `Homotopy.descCokernel`.  The input is the
compatibility of the chain homotopies of Mathlib's absolute homotopy invariance
(`Mathlib/AlgebraicTopology/SimplicialSet/Homology/HomotopyInvariance.lean`, F. Odermatt,
J. Riou), which comes from the commutative square of simplicial homotopies.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

noncomputable section

open CategoryTheory Limits MonoidalCategory

open scoped Simplicial

universe w v u

namespace SSet.Homotopy

variable {X Y X' Y' : SSet.{w}} {f g : X ⟶ Y} {f' g' : X' ⟶ Y'} {u : X ⟶ X'} {v : Y ⟶ Y'}
  {C : Type u} [Category.{v} C] [Preadditive C] [HasCoproducts.{w} C]

/-- The chain homotopies induced by simplicial homotopies which fit into a commutative square are
compatible with the chain maps induced by that square. -/
lemma chainComplexMap_hom_comm (H : SSet.Homotopy f g) (H' : SSet.Homotopy f' g')
    (hu : u ▷ Δ[1] ≫ H'.h = H.h ≫ v) (R : C) (p q : ℕ) :
    (SSet.chainComplexMap u R).f p ≫ (H'.chainComplexMap R).hom p q =
      (H.chainComplexMap R).hom p q ≫ (SSet.chainComplexMap v R).f q := by
  dsimp only [SSet.Homotopy.chainComplexMap, SimplicialObject.Homotopy.sSetChainComplexMap]
  exact SimplicialObject.Homotopy.toChainHomotopy_hom_comm _ _
    (((SimplicialObject.whiskering _ _).obj (sigmaConst.obj R)).map u)
    (((SimplicialObject.whiskering _ _).obj (sigmaConst.obj R)).map v)
    (fun n i ↦ by
      simp only [SimplicialObject.Homotopy.whiskerRight_h, Functor.whiskeringRight_obj_map,
        Functor.whiskerRight_app, ← Functor.map_comp,
        H.toSimplicialObjectHomotopy_h_comm H' hu n i]) p q

end SSet.Homotopy

namespace SSetPair.Homotopy

variable {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Preadditive C]
  {P P' : SSetPair.{w}} {f g : P ⟶ P'} (H : Homotopy f g) (R : C)

/-- The chain homotopy on the total complexes carries the chains of the subcomplex into the
kernel of the quotient map onto relative chains. -/
lemma chainComplexMap_condition (i j : ℕ) :
    (SSet.chainComplexMap P.hom R).f i ≫ (H.right.chainComplexMap R).hom i j ≫
      (P'.chainComplexπ R).f j = 0 := by
  rw [← Category.assoc, H.left.chainComplexMap_hom_comm H.right H.w R i j, Category.assoc,
    P'.chainComplex_condition_f, comp_zero]

/-- A homotopy of morphisms of pairs of simplicial sets induces a chain homotopy between the
induced morphisms of relative chain complexes. -/
@[no_expose]
def chainComplexMap :
    _root_.Homotopy (SSetPair.chainComplexMap f R) (SSetPair.chainComplexMap g R) :=
  _root_.Homotopy.descCokernel (H.right.chainComplexMap R)
    (SSet.chainComplexMap P.hom R) (P.chainComplexπ R)
    (P'.chainComplexπ R)
    (fun n ↦ P.chainComplex_condition_f R n)
    (fun n ↦ P.isColimitCokernelCoforkChainComplexX R n)
    (H.chainComplexMap_condition R)
    (((chainComplexFunctorπ C).app R).naturality f).symm
    (((chainComplexFunctorπ C).app R).naturality g).symm

@[reassoc (attr := simp)]
lemma chainComplexMap_hom (p q : ℕ) :
    (P.chainComplexπ R).f p ≫ (H.chainComplexMap R).hom p q =
      (H.right.chainComplexMap R).hom p q ≫ (P'.chainComplexπ R).f q :=
  _root_.Homotopy.π_descCokernel_hom (H.right.chainComplexMap R)
    (SSet.chainComplexMap P.hom R) (P.chainComplexπ R)
    (P'.chainComplexπ R) (fun n ↦ P.chainComplex_condition_f R n)
    (fun n ↦ P.isColimitCokernelCoforkChainComplexX R n)
    (H.chainComplexMap_condition R)
    (((chainComplexFunctorπ C).app R).naturality f).symm
    (((chainComplexFunctorπ C).app R).naturality g).symm p q

include H in
/-- Homotopic morphisms of pairs of simplicial sets induce the same morphism on relative
simplicial homology. -/
lemma congr_homologyMap [CategoryWithHomology C] (n : ℕ) :
    SSetPair.homologyMap f R n = SSetPair.homologyMap g R n :=
  (H.chainComplexMap R).homologyMap_eq n

end SSetPair.Homotopy

namespace SSetPair

variable {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Preadditive C]
  [CategoryWithHomology C] {P P' : SSetPair.{w}}

/-- Morphisms of pairs of simplicial sets which are inverse to each other up to homotopy induce
isomorphisms on relative simplicial homology. -/
lemma isIso_homologyMap (f : P ⟶ P') (f' : P' ⟶ P) (H : Homotopy (f ≫ f') (𝟙 P))
    (H' : Homotopy (f' ≫ f) (𝟙 P')) (R : C) (n : ℕ) :
    IsIso (SSetPair.homologyMap f R n) := by
  refine ⟨SSetPair.homologyMap f' R n, ?_, ?_⟩
  · rw [← SSetPair.homologyMap_comp, H.congr_homologyMap R n, SSetPair.homologyMap_id]
  · rw [← SSetPair.homologyMap_comp, H'.congr_homologyMap R n, SSetPair.homologyMap_id]

end SSetPair

end
end

end _Consolidated_009

-- Source: TauCeti.AlgebraicTopology.SimplicialSet.Restrict
section _Consolidated_010

/-!
# Restricting a pair of simplicial sets to a subcomplex

For a pair of simplicial sets `P`, given by a monomorphism `P.hom : P.left ⟶ P.right`, and a
subcomplex `S` of the ambient simplicial set `P.right`, the restriction `P.restrict S` is the pair
`(S, S ∩ P.left)`, whose subcomplex is the preimage of `S` under `P.hom`.  The inclusions of `S`
and of its preimage assemble into a morphism of pairs `P.restrictι S : P.restrict S ⟶ P`, and a
morphism of pairs `f : P ⟶ P'` carrying `S` into `S'` restricts to a morphism
`SSetPair.restrictMap f h : P.restrict S ⟶ P'.restrict S'`.  Restriction of morphisms is compatible
with the inclusions (`SSetPair.restrictMap_comp_restrictι`), with identities
(`SSetPair.restrictMap_id`) and with composition (`SSetPair.restrictMap_comp`).

Restriction is the combinatorial step of excision for singular homology, where the singular pair
of a topological pair is restricted to the simplices subordinate to an open cover; the comparison
of relative homology is in `TauCeti.AlgebraicTopology.SimplicialSet.Homology.Restrict`.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.1, proof of Theorem 2.20.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits

universe w

namespace SSet.Subcomplex

variable {X Y : SSet.{w}} (S : X.Subcomplex) (p : Y ⟶ X)

instance [Mono p] : Mono (S.fromPreimage p) := mono_of_mono_fac (S.fromPreimage_ι p)

/-- A simplex of `S` lies in the image of the preimage of `S` under `p` exactly when it lies in
the image of `p`. -/
lemma mem_range_fromPreimage_app_iff {n : SimplexCategoryᵒᵖ} (x : (S : SSet).obj n) :
    x ∈ Set.range ((S.fromPreimage p).app n) ↔ x.1 ∈ Set.range (p.app n) := by
  constructor
  · rintro ⟨a, rfl⟩
    exact ⟨a.1, rfl⟩
  · rintro ⟨a, ha⟩
    refine ⟨⟨a, ?_⟩, Subtype.ext ha⟩
    rw [preimage_obj, Set.mem_preimage, ha]
    exact x.2

end SSet.Subcomplex

namespace SSetPair

variable (P : SSetPair.{w}) (S : P.right.Subcomplex)

/-- The restriction of a pair of simplicial sets `P` to a subcomplex `S` of its ambient simplicial
set: the pair `(S, S ∩ P.left)`, whose subcomplex is the preimage of `S` under `P.hom`. -/
abbrev restrict : SSetPair.{w} := SSetPair.of (S.fromPreimage P.hom)

/-- The inclusion of the restriction of a pair to a subcomplex into the pair. -/
def restrictι : P.restrict S ⟶ P :=
  SSetPair.homMk (S.preimage P.hom).ι S.ι

@[simp]
lemma restrictι_left : (P.restrictι S).left = (S.preimage P.hom).ι := (rfl)

@[simp]
lemma restrictι_right : (P.restrictι S).right = S.ι := (rfl)

/-- A simplex of the restricted pair comes from its subcomplex exactly when the underlying simplex
of `P` comes from the subcomplex of `P`. -/
lemma mem_range_restrict_hom_app_iff {n : SimplexCategoryᵒᵖ} (x : (P.restrict S).right.obj n) :
    x ∈ Set.range ((P.restrict S).hom.app n) ↔ x.1 ∈ Set.range (P.hom.app n) :=
  S.mem_range_fromPreimage_app_iff P.hom x

variable {P S} {P' : SSetPair.{w}} {S' : P'.right.Subcomplex} (f : P ⟶ P')
  (h : S ≤ S'.preimage f.right)

include h in
private lemma range_ι_comp_right_le : SSet.Subcomplex.range (S.ι ≫ f.right) ≤ S' := by
  rintro n _ ⟨x, rfl⟩
  exact h n x.2

include h in
private lemma range_ι_comp_left_le :
    SSet.Subcomplex.range ((S.preimage P.hom).ι ≫ f.left) ≤ S'.preimage P'.hom := by
  rintro n _ ⟨x, rfl⟩
  have hx : f.right.app n (P.hom.app n x.1) ∈ S'.obj n := h n x.2
  have hw : P'.hom.app n (f.left.app n x.1) = f.right.app n (P.hom.app n x.1) := by
    have := congr($(f.w).app n x.1)
    simpa only [Functor.id_obj, Functor.id_map, NatTrans.comp_app, comp_apply] using this
  simpa only [Functor.id_obj, SSet.Subcomplex.preimage_obj, NatTrans.comp_app,
      Subfunctor.toFunctor_obj, Subfunctor.ι_app, comp_apply, TypeCat.hom_ofHom,
      TypeCat.Fun.coe_mk, Set.mem_preimage, hw] using hx

/-- A morphism of pairs `f : P ⟶ P'` carrying a subcomplex `S` of `P.right` into a subcomplex `S'`
of `P'.right` restricts to a morphism of the restricted pairs. -/
def restrictMap : P.restrict S ⟶ P'.restrict S' :=
  SSetPair.homMk
    (SSet.Subcomplex.lift ((S.preimage P.hom).ι ≫ f.left) (range_ι_comp_left_le f h))
    (SSet.Subcomplex.lift (S.ι ≫ f.right) (range_ι_comp_right_le f h)) (by
      have hw : f.left ≫ P'.hom = P.hom ≫ f.right := by simpa only [Functor.id_obj,
          Functor.id_map] using f.w
      ext n x
      apply Subtype.ext
      exact congr($(hw).app n x.1))

@[simp]
lemma restrictMap_left_app_coe {n : SimplexCategoryᵒᵖ} (x : (P.restrict S).left.obj n) :
    ((restrictMap f h).left.app n x).1 = f.left.app n x.1 := (rfl)

@[simp]
lemma restrictMap_right_app_coe {n : SimplexCategoryᵒᵖ} (x : (P.restrict S).right.obj n) :
    ((restrictMap f h).right.app n x).1 = f.right.app n x.1 := (rfl)

/-- The restriction of a morphism of pairs commutes with the inclusions of the restricted pairs. -/
@[reassoc]
lemma restrictMap_comp_restrictι :
    restrictMap f h ≫ P'.restrictι S' = P.restrictι S ≫ f := by
  ext : 2 <;> rfl

variable (P S) in
/-- Restricting the identity of a pair gives the identity of the restricted pair. -/
@[simp]
lemma restrictMap_id (h : S ≤ S.preimage (𝟙 P.right)) :
    restrictMap (𝟙 P) h = 𝟙 (P.restrict S) := by
  ext : 2 <;> rfl

/-- Restricting a composite of morphisms of pairs gives the composite of the restrictions. -/
@[reassoc]
lemma restrictMap_comp {P'' : SSetPair.{w}} {S'' : P''.right.Subcomplex} (g : P' ⟶ P'')
    (h' : S' ≤ S''.preimage g.right) :
    restrictMap f h ≫ restrictMap g h' =
      restrictMap (f ≫ g) (h.trans (SSet.Subcomplex.preimage_monotone f.right h')) := by
  ext : 2 <;> rfl

end SSetPair

end
end

end _Consolidated_010

-- Source: TauCeti.AlgebraicTopology.SimplicialSet.Homology.Restrict
section _Consolidated_011

/-!
# Relative homology of a restricted pair

For a pair of simplicial sets `P` and a subcomplex `S` of its ambient simplicial set, the
inclusion `P.restrictι S : P.restrict S ⟶ P` of the restricted pair `(S, S ∩ P.left)` induces
isomorphisms on relative homology as soon as the inclusions of `S` and of its preimage in `P.left`
are quasi-isomorphisms on chains (`SSetPair.isIso_homologyMap_restrictι`).  This is the algebraic
step reducing excision for singular homology to the small-chain theorem: restricting the singular
pair of a topological pair to the simplices subordinate to an open cover does not change relative
homology.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.1, proof of Theorem 2.20.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits

universe w

namespace SSetPair

variable {P : SSetPair.{w}} {S : P.right.Subcomplex}
  {A : Type*} [Category* A] [HasCoproducts.{w} A] [Abelian A]

/-- If the inclusions of a subcomplex `S` of the ambient simplicial set of a pair `P` and of its
preimage in the subcomplex of `P` are quasi-isomorphisms on chains, then the inclusion of the
restricted pair induces isomorphisms on relative homology. -/
lemma isIso_homologyMap_restrictι (R : A)
    (h₁ : QuasiIso (SSet.chainComplexMap (S.preimage P.hom).ι R))
    (h₂ : QuasiIso (SSet.chainComplexMap S.ι R)) (n : ℕ) :
    IsIso (SSetPair.homologyMap (P.restrictι S) R n) := by
  have : QuasiIso (SSet.chainComplexMap (P.restrictι S).left R) := by
    rw [restrictι_left]
    exact h₁
  have : QuasiIso (SSet.chainComplexMap (P.restrictι S).right R) := by
    rw [restrictι_right]
    exact h₂
  exact isIso_homologyMap_of_quasiIso _ R n

end SSetPair

end
end

end _Consolidated_011

-- Source: TauCeti.AlgebraicTopology.SimplicialSet.TopAdj
section _Consolidated_012

/-!
# Naturality of singular simplices

The identification of singular simplices with continuous maps from standard simplices commutes
with continuous maps, which act by postcomposition; in particular, so does the identification of
points with singular zero-simplices. Faces of singular simplices obtained by precomposition with
affine simplices are also expressed in terms of their vertex maps.
This transfers naturality of simplicial vertex classes to singular homology, giving naturality
of the basepoint section of the augmentation in `TauCeti.singularHomology₀Section_naturality`.
Along an inducing map, a singular simplex of the target is induced from the source exactly when
its image lies in the range (`Topology.IsInducing.mem_range_toSSet_map_app_iff`).

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open CategoryTheory Simplicial Convexity

universe u

namespace TauCeti.TopCat

/-- Mapping the singular vertex of a point gives the singular vertex of its image. -/
@[simp]
lemma toSSet_map_app_toSSetObj₀Equiv_symm {X Y : TopCat.{u}} (f : X ⟶ Y) (x : X) :
    (TopCat.toSSet.map f).app (Opposite.op ⦋0⦌) (TopCat.toSSetObj₀Equiv.symm x) =
      TopCat.toSSetObj₀Equiv.symm (f x) := rfl

/-- The map of singular simplicial sets induced by a continuous map acts on singular simplices
by postcomposition. -/
@[simp]
lemma toSSetObjEquiv_toSSet_map_app {X Y : TopCat.{u}} (f : X ⟶ Y) {n : SimplexCategoryᵒᵖ}
    (σ : (TopCat.toSSet.obj X).obj n) :
    Y.toSSetObjEquiv n ((TopCat.toSSet.map f).app n σ) =
      (ConcreteCategory.hom f).comp (X.toSSetObjEquiv n σ) := rfl

/-- The map of singular simplicial sets induced by a continuous map sends the singular simplex
of a continuous map `g` from a standard simplex to that of its composite with the map. -/
@[simp]
lemma toSSet_map_app_toSSetObjEquiv_symm {X Y : TopCat.{u}} (f : X ⟶ Y) {n : SimplexCategoryᵒᵖ}
    (g : C(StdSimplex ℝ (Fin (n.unop.len + 1)), X)) :
    (TopCat.toSSet.map f).app n ((X.toSSetObjEquiv n).symm g) =
      (Y.toSSetObjEquiv n).symm ((ConcreteCategory.hom f).comp g) := rfl

/-- Precomposing a singular simplex with the affine simplex with vertices `v`, and then with
the inclusion of a facet, is precomposing it with the affine simplex with the restricted vertices.
-/
@[simp]
lemma δ_toSSetObjEquiv_symm_comp_affineMapMk {X : TopCat.{u}} {m n : ℕ}
    (σ : C(StdSimplex ℝ (Fin (m + 1)), X)) (v : Fin (n + 2) → StdSimplex ℝ (Fin (m + 1)))
    (k : Fin (n + 2)) :
    (TopCat.toSSet.obj X).δ k ((X.toSSetObjEquiv _).symm
        (σ.comp (StdSimplex.continuousAffineMapMk v))) =
      (X.toSSetObjEquiv _).symm (σ.comp
        (StdSimplex.continuousAffineMapMk (v ∘ k.succAbove))) := by
  apply (X.toSSetObjEquiv _).injective
  ext z
  simp only [TopCat.toSSetObjEquiv_δ_apply, Equiv.apply_symm_apply, ContinuousMap.comp_apply,
      StdSimplex.continuousAffineMapMk_apply, StdSimplex.affineMapMk_apply, iConvexComb_map,
      Function.comp_apply]

/-- Precomposing a facet of a singular simplex with the affine simplex with vertices `v` is
precomposing the singular simplex with the affine simplex with the pushed-forward vertices. -/
@[simp]
lemma toSSetObjEquiv_symm_comp_affineMapMk_δ {X : TopCat.{u}} {m n : ℕ}
    (σ : TopCat.toSSet.obj X _⦋m + 1⦌)
    (v : Fin (n + 1) → StdSimplex ℝ (Fin (m + 1))) (j : Fin (m + 2)) :
    (X.toSSetObjEquiv (.op ⦋n⦌)).symm ((X.toSSetObjEquiv _ ((TopCat.toSSet.obj X).δ j σ)).comp
        (StdSimplex.continuousAffineMapMk v)) =
      (X.toSSetObjEquiv (.op ⦋n⦌)).symm ((X.toSSetObjEquiv _ σ).comp
        (StdSimplex.continuousAffineMapMk (StdSimplex.map j.succAbove ∘ v))) := by
  apply (X.toSSetObjEquiv _).injective
  ext z
  have h := congr($(StdSimplex.comp_affineMapMk (R := ℝ) (StdSimplex.affineMap j.succAbove) v) z)
  simp only [ConvexSpace.AffineMap.coe_comp, Function.comp_apply,
    StdSimplex.coe_affineMap] at h
  simp only [Equiv.apply_symm_apply, ContinuousMap.comp_apply,
      StdSimplex.continuousAffineMapMk_apply, TopCat.toSSetObjEquiv_δ_apply, h]

end TauCeti.TopCat

namespace Topology.IsInducing

open TauCeti.TopCat in
/-- A singular simplex of `X` is induced from `Y` along an inducing map `f : Y ⟶ X` exactly when
its image lies in the range of `f`. -/
lemma mem_range_toSSet_map_app_iff {X Y : TopCat.{u}} {f : Y ⟶ X} (hf : IsInducing f)
    (n : SimplexCategoryᵒᵖ) (σ : (TopCat.toSSet.obj X).obj n) :
    σ ∈ Set.range ((TopCat.toSSet.map f).app n) ↔
      Set.range (X.toSSetObjEquiv n σ) ⊆ Set.range f := by
  constructor
  · rintro ⟨τ, rfl⟩
    rw [toSSetObjEquiv_toSSet_map_app, ContinuousMap.coe_comp, Set.range_comp]
    exact Set.image_subset_range _ _
  · intro h
    choose g hg using fun t ↦ h (Set.mem_range_self t)
    have hgc : Continuous g := hf.continuous_iff.mpr (by
      convert (X.toSSetObjEquiv n σ).continuous using 1
      exact funext hg)
    refine ⟨(Y.toSSetObjEquiv n).symm ⟨g, hgc⟩, ?_⟩
    rw [toSSet_map_app_toSSetObjEquiv_symm, Equiv.symm_apply_eq]
    ext t
    exact hg t

end Topology.IsInducing

end

end _Consolidated_012

-- Source: TauCeti.AlgebraicTopology.Singular.Basic
section _Consolidated_013

/-!
# Singular chain complexes

This module relates the singular-chain functor to the chain map induced by a map of singular
simplicial sets.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits

universe w v u

namespace TauCeti

variable {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Preadditive C] (R : C)

/-- The singular chain complex functor with coefficients in `R` sends a continuous map `f` to the
simplicial chain map induced by the singular simplicial map `TopCat.toSSet.map f`. -/
@[simp]
lemma singularChainComplexFunctor_obj_map {X Y : TopCat.{w}} (f : X ⟶ Y) :
    ((AlgebraicTopology.singularChainComplexFunctor C).obj R).map f =
      SSet.chainComplexMap (TopCat.toSSet.map f) R := rfl

/-- A coefficient morphism acts on singular chains by its simplicial chain map evaluated
at the singular simplicial set. -/
@[simp]
lemma singularChainComplexFunctor_map_app {R R' : C} (g : R ⟶ R') (X : TopCat.{w}) :
    ((AlgebraicTopology.singularChainComplexFunctor C).map g).app X =
      ((SSet.chainComplexFunctor C).map g).app (TopCat.toSSet.obj X) :=
  (rfl)

end TauCeti

end
end

end _Consolidated_013

-- Source: TauCeti.AlgebraicTopology.Singular.DirectedUnion
section _Consolidated_014

/-!
# Singular homology of a directed union

A singular simplex has compact image, so it lies in one member of any directed family of subspaces
whose members absorb every compact subset. Consequently the singular simplicial set of a space is
the filtered colimit of the singular simplicial sets of such a family, and, since the singular
chain complex preserves colimits and homology commutes with exact filtered colimits, singular
homology of the space is the colimit of the singular homology of the members. This is the
"compact supports" property of singular homology.

The typical family is an increasing family of open subsets covering a space: a compact set is
covered by finitely many of them, hence by one. For coefficients in modules, the colimit statement
says that a class in the homology of a member which vanishes in the whole space already vanishes in
some larger member. This is the compactness step in the computation of the homology of the
complement of an embedded cube or sphere (`TauCeti/AlgebraicTopology/Singular/CubeComplement`).

## Main definitions and results

* `TauCeti.isColimitMapCoconeToSSet`: for a cocone over a filtered diagram of spaces whose legs
  are embeddings, such that every compact subset of the apex lies in the range of a leg, the
  singular simplicial sets form a colimit cocone.
* `TauCeti.isColimitMapCoconeSingularHomology`: the same cocone is a colimit cocone after applying
  singular homology, for coefficients in an abelian category whose filtered colimits are exact.
* `TauCeti.exists_singularHomologyMap_inclusion_eq_zero`: with coefficients in a module, a class of
  one member of an increasing cover of a subspace by relatively open sets that vanishes in the
  subspace already vanishes in some larger member.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.1, Proposition 2.6 and the compactness argument in
  the proof of Proposition 2B.1.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits AlgebraicTopology Topology TopCat

universe w v u

namespace TauCeti

section SSet

variable {J : Type*} [Category J] {F : J ⥤ TopCat.{w}} (c : Cocone F)

/-- **Singular simplices have compact support.** Let `c` be a cocone over a filtered diagram of
spaces whose legs are embeddings, such that every compact subset of the apex lies in the range of
some leg. Then the singular simplicial sets of the diagram form a colimit cocone with apex the
singular simplicial set of `c.pt`. -/
def isColimitMapCoconeToSSet [IsFiltered J] (hc : ∀ j, IsEmbedding (c.ι.app j))
    (hK : ∀ K : Set c.pt, IsCompact K → ∃ j, K ⊆ Set.range (c.ι.app j)) :
    IsColimit (toSSet.mapCocone c) :=
  evaluationJointlyReflectsColimits _ fun n ↦ by
    refine Types.FilteredColimit.isColimitOf' _ _ (fun σ ↦ ?_) (fun j x y hxy ↦ ?_)
    · obtain ⟨j, hj⟩ := hK _ (isCompact_range (c.pt.toSSetObjEquiv n σ).continuous)
      obtain ⟨τ, hτ⟩ :=
        ((hc j).isInducing.mem_range_toSSet_map_app_iff n σ).2 hj
      exact ⟨j, τ, hτ.symm⟩
    · refine ⟨j, 𝟙 j, ?_⟩
      have : Mono (c.ι.app j) := (TopCat.mono_iff_injective _).2 (hc j).injective
      have : Mono ((((evaluation _ _).obj n).mapCocone (toSSet.mapCocone c)).ι.app j) :=
        inferInstanceAs (Mono ((toSSet.map (c.ι.app j)).app n))
      rw [(CategoryTheory.mono_iff_injective _).1 this hxy]

end SSet

section Homology

variable {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Abelian C] (R : C) (n : ℕ)
  {J : Type*} [Category J] [IsFiltered J] [HasColimitsOfShape J (Type w)]
  [HasColimitsOfShape J C] [HasExactColimitsOfShape J C] {F : J ⥤ TopCat.{w}} (c : Cocone F)

/-- **Singular homology has compact supports.** For a cocone over a filtered diagram of spaces
whose legs are embeddings, such that every compact subset of the apex lies in the range of some
leg, singular homology of the apex is the colimit of singular homology of the diagram, provided
filtered colimits of the coefficient category are exact. -/
def isColimitMapCoconeSingularHomology (hc : ∀ j, IsEmbedding (c.ι.app j))
    (hK : ∀ K : Set c.pt, IsCompact K → ∃ j, K ⊆ Set.range (c.ι.app j)) :
    IsColimit (((singularHomologyFunctor C n).obj R).mapCocone c) :=
  isColimitOfPreserves
    ((SSet.chainComplexFunctor C).obj R ⋙ HomologicalComplex.homologyFunctor C _ n)
    (isColimitMapCoconeToSSet c hc hK)

end Homology

section Module

variable {A : Type w} [Ring A] (M : ModuleCat.{w} A) (n : ℕ) {Y : TopCat.{w}} {J : Type}
  [Preorder J] [IsDirected J (· ≤ ·)] [Nonempty J] {U : J → Set Y} (hU : Monotone U)
  {V : Set Y} (hUV : ∀ j, U j ⊆ V) (hopen : ∀ j, IsOpen (Subtype.val ⁻¹' U j : Set V))
  (hcover : V ⊆ ⋃ j, U j)

include hopen hcover in
/-- **Vanishing of a homology class is detected in a member of an increasing open cover.** With
coefficients in a module, a singular homology class of one member `U i` of an increasing cover of
`V` by subsets open in `V` that vanishes in `V` already vanishes in some larger member `U j`. -/
theorem exists_singularHomologyMap_inclusion_eq_zero {i : J}
    (x : ((singularHomologyFunctor (ModuleCat.{w} A) n).obj M).obj (of (U i)))
    (hx : ((singularHomologyFunctor _ n).obj M).map (ofHom (ContinuousMap.inclusion (hUV i))) x =
      0) :
    ∃ j, ∃ hij : i ≤ j,
      ((singularHomologyFunctor _ n).obj M).map (ofHom (ContinuousMap.inclusion (hU hij))) x =
        0 := by
  have : PreservesFilteredColimitsOfSize.{0, 0} (forget (ModuleCat.{w} A)) :=
    preservesSmallestFilteredColimits_of_preservesFilteredColimits _
  -- The subspaces `U j` and their inclusions into `V` form a cocone of embeddings.
  let c : Cocone ({ obj j := of (U j)
                    map f := ofHom (ContinuousMap.inclusion (hU f.le)) } : J ⥤ TopCat.{w}) :=
    { pt := of V, ι := { app j := ofHom (ContinuousMap.inclusion (hUV j)) } }
  -- A compact subset of `V` is covered by finitely many of the `U j`, hence by one.
  have hK (K : Set c.pt) (hK : IsCompact K) : ∃ j, K ⊆ Set.range (c.ι.app j) := by
    obtain ⟨j, hj⟩ := hK.elim_directed_cover (fun j ↦ (Subtype.val ⁻¹' U j : Set V)) hopen
      (fun x _ ↦ Set.mem_iUnion.2 (Set.mem_iUnion.1 (hcover x.2) : ∃ j, x.1 ∈ U j))
      (Monotone.directed_le fun _ _ h ↦ Set.preimage_mono (hU h))
    exact ⟨j, fun x hx ↦ ⟨⟨x.1, hj hx⟩, rfl⟩⟩
  obtain ⟨j, f, g, hfg⟩ := Concrete.isColimit_exists_of_rep_eq (j := i) _
    (isColimitMapCoconeSingularHomology M n c (fun j ↦ IsEmbedding.inclusion (hUV j)) hK) x 0
    (by rw [map_zero]; exact hx)
  rw [map_zero] at hfg
  exact ⟨j, f.le, hfg⟩

end Module

end TauCeti

end
end

end _Consolidated_014

-- Source: TauCeti.AlgebraicTopology.Singular.Reduced
section _Consolidated_015

/-!
# Reduced singular homology

Reduced singular homology is the kernel of the augmentation in degree zero and ordinary singular
homology in positive degrees. The inclusion into ordinary homology is natural and reduced homology
is homotopy invariant. A chosen point splits zeroth homology as reduced homology plus the
coefficient object; the splitting commutes with maps preserving that point.

Coefficients lie in a preadditive category with coproducts, homology and kernels. The splitting
isomorphism additionally uses binary biproducts. No connectedness assumption is needed for the
splitting; for a path-connected space the reduced homology object in degree zero vanishes, and for
the empty space reduced homology vanishes in every degree.

In degree zero, a chosen point identifies reduced homology with the coproduct of copies of the
coefficient object indexed by the path components other than that of the point
(`TauCeti.reducedSingularHomology₀Iso`); the generator at the component of `y` is the class
`[y] - [x]`. This is the kernel of the codiagonal of Mathlib's `TopCat.singularHomology₀Iso`.

This follows Hatcher, *Algebraic Topology*, Section 2.1, using Mathlib's singular homology and
augmentation and `ShortComplex.Splitting.isoBinaryBiproduct`.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits AlgebraicTopology

universe w v u

namespace TauCeti

variable {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Preadditive C]
  [CategoryWithHomology C] (R : C)

/-- The augmentation of zeroth singular homology is natural in the space. -/
@[reassoc (attr := simp)]
lemma singularHomologyMap_singularHomology₀ε {X Y : TopCat.{w}} (f : X ⟶ Y) :
    ((singularHomologyFunctor C 0).obj R).map f ≫ Y.singularHomology₀ε R =
      X.singularHomology₀ε R :=
  SSet.homologyMap_homology₀ε R (TopCat.toSSet.map f)

/-- The class of a chosen point gives a section of the singular augmentation. -/
def singularHomology₀Section {X : TopCat.{w}} (x : X) :
    R ⟶ ((singularHomologyFunctor C 0).obj R).obj X :=
  SSet.ιHomology₀ R (TopCat.toSSetObj₀Equiv.symm x)

lemma singularHomology₀Section_def {X : TopCat.{w}} (x : X) :
    singularHomology₀Section R x = SSet.ιHomology₀ R (TopCat.toSSetObj₀Equiv.symm x) := (rfl)

/-- The class of a chosen point is a right inverse to the augmentation. -/
@[reassoc (attr := simp)]
lemma singularHomology₀Section_singularHomology₀ε {X : TopCat.{w}} (x : X) :
    singularHomology₀Section R x ≫ X.singularHomology₀ε R = 𝟙 R :=
  SSet.ιHomology₀_homology₀ε R _

/-- The section is natural in the chosen point under continuous maps. -/
@[reassoc (attr := simp)]
lemma singularHomology₀Section_naturality {X Y : TopCat.{w}} (f : X ⟶ Y) (x : X) :
    singularHomology₀Section R x ≫ ((singularHomologyFunctor C 0).obj R).map f =
      singularHomology₀Section R (f x) := by
  exact (SSet.ιHomology₀_homologyMap R (TopCat.toSSet.map f)
    (TopCat.toSSetObj₀Equiv.symm x)).trans
      (congrArg (SSet.ιHomology₀ R) (TopCat.toSSet_map_app_toSSetObj₀Equiv_symm f x))

/-- Mathlib's identification of zeroth homology with the coproduct over path components sends the
class of a point to the coproduct inclusion indexed by its path component. -/
@[reassoc (attr := simp)]
lemma singularHomology₀Section_singularHomology₀Iso_hom {X : TopCat.{w}} (x : X) :
    singularHomology₀Section R x ≫ (X.singularHomology₀Iso R).hom =
      Sigma.ι (fun _ : ZerothHomotopy X ↦ R) (ZerothHomotopy.mk x) := by
  -- `TopCat.singularHomology₀Iso` is stated on `singularHomologyFunctor`, which is by definition
  -- the homology of `TopCat.toSSet`; the statement is restated at that definitional unfolding so
  -- that the simplicial lemma `TauCeti.SSet.ιHomology₀_homology₀Iso_hom` applies.
  change SSet.ιHomology₀ R (TopCat.toSSetObj₀Equiv.symm x) ≫
    ((TopCat.toSSet.obj X).homology₀Iso R ≪≫
      (sigmaConst.obj R).mapIso TopCat.zerothHomotopyEquiv.toIso.symm).hom = _
  simp only [sigmaConst, Functor.mapIso_symm, Iso.trans_hom, Iso.symm_hom, Functor.mapIso_inv,
      SSet.ιHomology₀_homology₀Iso_hom_assoc, Sigma.ι_comp_map', Equiv.toIso_inv_hom_apply,
      TopCat.zerothHomotopyEquiv_symm_mk, Equiv.apply_symm_apply, Category.id_comp]

variable [HasKernels C]

/-- Reduced singular homology: the augmentation kernel in degree zero and ordinary singular
homology in positive degrees. -/
def reducedSingularHomologyFunctor : ℕ → TopCat.{w} ⥤ C
  | 0 =>
    { obj X := kernel (X.singularHomology₀ε R)
      map {X Y} f := kernel.map _ _ (((singularHomologyFunctor C 0).obj R).map f)
        (𝟙 R) (by simp)
      map_id X := by simp only [CategoryTheory.Functor.map_id, kernel.map_id]
      map_comp f g := by ext; simp }
  | n + 1 => (singularHomologyFunctor C (n + 1)).obj R

@[simp]
lemma reducedSingularHomologyFunctor_zero_obj (X : TopCat.{w}) :
    (reducedSingularHomologyFunctor R 0).obj X = kernel (X.singularHomology₀ε R) := (rfl)

@[simp]
lemma reducedSingularHomologyFunctor_succ (n : ℕ) :
    reducedSingularHomologyFunctor R (n + 1) =
      (singularHomologyFunctor C (n + 1)).obj R := (rfl)

/-- The canonical inclusion from reduced to ordinary singular homology. -/
def reducedSingularHomologyι : (n : ℕ) →
    reducedSingularHomologyFunctor R n ⟶ (singularHomologyFunctor C n).obj R
  | 0 =>
    { app X := kernel.ι (X.singularHomology₀ε R)
      naturality f := by simp [reducedSingularHomologyFunctor] }
  | _ + 1 => 𝟙 _

@[simp]
lemma reducedSingularHomologyι_zero_app (X : TopCat.{w}) :
    (reducedSingularHomologyι R 0).app X =
      eqToHom (reducedSingularHomologyFunctor_zero_obj R X) ≫
        kernel.ι (X.singularHomology₀ε R) := by
  exact (Category.id_comp (kernel.ι (X.singularHomology₀ε R))).symm

@[simp]
lemma reducedSingularHomologyι_succ_app (n : ℕ) (X : TopCat.{w}) :
    (reducedSingularHomologyι R (n + 1)).app X =
      eqToHom (Functor.congr_obj (reducedSingularHomologyFunctor_succ R n) X) := (rfl)

instance (n : ℕ) (X : TopCat.{w}) : Mono ((reducedSingularHomologyι R n).app X) := by
  cases n <;> simp only [reducedSingularHomologyι_zero_app,
    reducedSingularHomologyι_succ_app] <;> infer_instance

/-- Reduced and ordinary singular homology agree naturally in positive degrees. -/
def reducedSingularHomologySuccIso (n : ℕ) :
    reducedSingularHomologyFunctor R (n + 1) ≅
      (singularHomologyFunctor C (n + 1)).obj R :=
  eqToIso (reducedSingularHomologyFunctor_succ R n)

@[simp]
lemma reducedSingularHomologySuccIso_hom (n : ℕ) :
    (reducedSingularHomologySuccIso R n).hom = reducedSingularHomologyι R (n + 1) := (rfl)

/-- Homotopic continuous maps induce the same map on reduced singular homology. -/
lemma reducedSingularHomologyFunctor_map_eq_of_homotopy {X Y : TopCat.{w}} {f g : X ⟶ Y}
    (H : TopCat.Homotopy f g) (n : ℕ) :
    (reducedSingularHomologyFunctor R n).map f =
      (reducedSingularHomologyFunctor R n).map g := by
  apply (cancel_mono ((reducedSingularHomologyι R n).app Y)).1
  rw [(reducedSingularHomologyι R n).naturality,
    (reducedSingularHomologyι R n).naturality]
  exact congrArg (((reducedSingularHomologyι R n).app X) ≫ ·)
    (H.congr_homologyMap_singularChainComplexFunctor R n)

/-- A homotopy equivalence induces an isomorphism on reduced singular homology in every degree,
with inverse induced by the homotopy inverse. -/
def _root_.ContinuousMap.HomotopyEquiv.reducedSingularHomologyIso {X Y : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] (e : ContinuousMap.HomotopyEquiv X Y) (n : ℕ) :
    (reducedSingularHomologyFunctor R n).obj (TopCat.of X) ≅
      (reducedSingularHomologyFunctor R n).obj (TopCat.of Y) where
  hom := (reducedSingularHomologyFunctor R n).map (TopCat.ofHom e.toFun)
  inv := (reducedSingularHomologyFunctor R n).map (TopCat.ofHom e.invFun)
  hom_inv_id := by
    rw [← Functor.map_comp, ← CategoryTheory.Functor.map_id]
    exact reducedSingularHomologyFunctor_map_eq_of_homotopy R e.left_inv.some n
  inv_hom_id := by
    rw [← Functor.map_comp, ← CategoryTheory.Functor.map_id]
    exact reducedSingularHomologyFunctor_map_eq_of_homotopy R e.right_inv.some n

@[simp]
lemma _root_.ContinuousMap.HomotopyEquiv.reducedSingularHomologyIso_hom {X Y : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] (e : ContinuousMap.HomotopyEquiv X Y) (n : ℕ) :
    (e.reducedSingularHomologyIso R n).hom =
      (reducedSingularHomologyFunctor R n).map (TopCat.ofHom e.toFun) := (rfl)

@[simp]
lemma _root_.ContinuousMap.HomotopyEquiv.reducedSingularHomologyIso_inv {X Y : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] (e : ContinuousMap.HomotopyEquiv X Y) (n : ℕ) :
    (e.reducedSingularHomologyIso R n).inv =
      (reducedSingularHomologyFunctor R n).map (TopCat.ofHom e.invFun) := (rfl)

/-- The reduced zeroth homology of a path-connected space is zero. -/
lemma isZero_reducedSingularHomologyFunctor_zero (X : TopCat.{w}) [PathConnectedSpace X] :
    IsZero ((reducedSingularHomologyFunctor R 0).obj X) :=
  isZero_kernel_of_mono (X.singularHomology₀ε R)

/-- The reduced singular homology of the empty space vanishes in every degree. -/
lemma isZero_reducedSingularHomologyFunctor_of_isEmpty (X : TopCat.{w}) [IsEmpty X] (n : ℕ) :
    IsZero ((reducedSingularHomologyFunctor R n).obj X) := by
  cases n with
  | zero =>
    have hπ : IsEmpty (ZerothHomotopy X) :=
      ⟨fun c ↦ ZerothHomotopy.rec (motive := fun _ ↦ False) (fun x ↦ isEmptyElim x) c⟩
    have h₀ : IsZero (((singularHomologyFunctor C 0).obj R).obj X) :=
      ((IsZero.iff_id_eq_zero _).2 (Sigma.hom_ext _ _ fun c ↦ isEmptyElim c)).of_iso
        (X.singularHomology₀Iso R)
    rw [reducedSingularHomologyFunctor_zero_obj, IsZero.iff_id_eq_zero,
      ← cancel_mono (kernel.ι (X.singularHomology₀ε R))]
    exact h₀.eq_of_tgt _ _
  | succ n =>
    exact (isZero_singularHomologyFunctor_of_totallyDisconnectedSpace C (n + 1) R X
      n.succ_ne_zero).of_iso ((reducedSingularHomologySuccIso R n).app X)

/-- **Reduced homology in degree zero is free on the path components other than that of a
basepoint.**  A point `x` identifies the reduced zeroth singular homology of `X` with the
coproduct of copies of `R` indexed by the path components of `X` different from that of `x`.  The
generator at the component of `y` corresponds to the class `[y] - [x]`
(`TauCeti.ι_reducedSingularHomology₀Iso_inv_ι`). -/
def reducedSingularHomology₀Iso {X : TopCat.{w}} (x : X) :
    (reducedSingularHomologyFunctor R 0).obj X ≅
      ∐ fun _ : {c : ZerothHomotopy X // c ≠ ZerothHomotopy.mk x} ↦ R :=
  haveI := hasCoproducts_shrink.{0, w} (C := C)
  haveI : HasZeroObject C := ⟨_, initialIsInitial.isZero⟩
  eqToIso (reducedSingularHomologyFunctor_zero_obj R X) ≪≫
    kernelIsoOfEq (X.singularHomology₀Iso_sigma_desc_id R).symm ≪≫
    kernelIsIsoComp (X.singularHomology₀Iso R).hom (Sigma.desc fun _ ↦ 𝟙 R) ≪≫
    kernelSigmaDescIdIso R (ZerothHomotopy.mk x)

/-- The generator of `TauCeti.reducedSingularHomology₀Iso` at the path component of `y` is the
class `[y] - [x]` in ordinary zeroth homology. -/
-- Not a simp lemma: `reducedSingularHomologyι_zero_app` rewrites the degree-zero inclusion
-- inside the left-hand side first, so this would fail the `simpNF` linter.
@[reassoc]
lemma ι_reducedSingularHomology₀Iso_inv_ι {X : TopCat.{w}} (x y : X)
    (h : ZerothHomotopy.mk y ≠ ZerothHomotopy.mk x) :
    Sigma.ι (fun _ : {c : ZerothHomotopy X // c ≠ ZerothHomotopy.mk x} ↦ R) ⟨.mk y, h⟩ ≫
        (reducedSingularHomology₀Iso R x).inv ≫ (reducedSingularHomologyι R 0).app X =
      singularHomology₀Section R y - singularHomology₀Section R x := by
  simp only [ne_eq, reducedSingularHomology₀Iso, Iso.trans_inv, kernelIsIsoComp_inv,
      IsIso.Iso.inv_hom, Category.assoc, lift_comp_kernelIsoOfEq_inv, eqToIso.inv,
      reducedSingularHomologyι_zero_app, eqToHom_trans_assoc, eqToHom_refl, Category.id_comp,
      kernel.lift_ι, kernelSigmaDescIdIso_inv_ι_assoc, ι_sigmaιSubι_assoc,
      ← singularHomology₀Section_singularHomology₀Iso_hom, Preadditive.sub_comp, Iso.hom_inv_id,
      Category.comp_id]

/-- The augmentation sequence split by the class of a chosen point. -/
private def singularHomology₀Splitting {X : TopCat.{w}} (x : X) :
    (ShortComplex.mk (kernel.ι (X.singularHomology₀ε R)) (X.singularHomology₀ε R)
      (kernel.condition _)).Splitting where
  r := kernel.lift _ (𝟙 _ - X.singularHomology₀ε R ≫ singularHomology₀Section R x)
    (by simp [Preadditive.sub_comp])
  s := singularHomology₀Section R x
  f_r := by
    apply (cancel_mono (kernel.ι (X.singularHomology₀ε R))).1
    simp only [Category.assoc, kernel.lift_ι, Preadditive.comp_sub, Category.comp_id,
        kernel.condition_assoc, zero_comp, sub_zero, Category.id_comp]
  s_g := singularHomology₀Section_singularHomology₀ε R x
  id := by simp only [kernel.lift_ι, sub_add_cancel]

variable [HasBinaryBiproducts C]

/-- A basepoint splits ordinary zeroth singular homology into its reduced part and one copy of
the coefficient object. -/
def singularHomology₀SplitIso {X : TopCat.{w}} (x : X) :
    ((singularHomologyFunctor C 0).obj R).obj X ≅
      (reducedSingularHomologyFunctor R 0).obj X ⊞ R :=
  (singularHomology₀Splitting R x).isoBinaryBiproduct

/-- The reduced projection subtracts the chosen point class weighted by the augmentation. -/
@[reassoc (attr := simp)]
lemma singularHomology₀SplitIso_hom_fst {X : TopCat.{w}} (x : X) :
    (singularHomology₀SplitIso R x).hom ≫ biprod.fst =
      kernel.lift (X.singularHomology₀ε R)
        (𝟙 _ - X.singularHomology₀ε R ≫ singularHomology₀Section R x)
        (by simp [Preadditive.sub_comp]) ≫
        eqToHom (reducedSingularHomologyFunctor_zero_obj R X).symm := by
  exact (biprod.lift_fst _ _).trans (Category.comp_id _).symm

/-- The coefficient projection of the splitting is the augmentation. -/
@[reassoc (attr := simp)]
lemma singularHomology₀SplitIso_hom_snd {X : TopCat.{w}} (x : X) :
    (singularHomology₀SplitIso R x).hom ≫ biprod.snd = X.singularHomology₀ε R := by
  exact biprod.lift_snd _ _

/-- The reduced summand of the inverse splitting is the canonical reduced inclusion. -/
@[reassoc (attr := simp)]
lemma inl_singularHomology₀SplitIso_inv {X : TopCat.{w}} (x : X) :
    biprod.inl ≫ (singularHomology₀SplitIso R x).inv =
      (reducedSingularHomologyι R 0).app X := by
  exact biprod.inl_desc _ _

/-- The coefficient summand of the inverse splitting is the section at the chosen point. -/
@[reassoc (attr := simp)]
lemma inr_singularHomology₀SplitIso_inv {X : TopCat.{w}} (x : X) :
    biprod.inr ≫ (singularHomology₀SplitIso R x).inv = singularHomology₀Section R x := by
  exact biprod.inr_desc _ _

/-- The splitting of zeroth homology is natural in pointed maps. -/
@[reassoc]
lemma singularHomology₀SplitIso_inv_naturality {X Y : TopCat.{w}} (f : X ⟶ Y) (x : X) :
    biprod.map ((reducedSingularHomologyFunctor R 0).map f) (𝟙 R) ≫
        (singularHomology₀SplitIso R (f x)).inv =
      (singularHomology₀SplitIso R x).inv ≫ ((singularHomologyFunctor C 0).obj R).map f := by
  apply biprod.hom_ext'
  · simp only [biprod.inl_map_assoc, inl_singularHomology₀SplitIso_inv,
      inl_singularHomology₀SplitIso_inv_assoc, (reducedSingularHomologyι R 0).naturality]
  · simp only [biprod.inr_map_assoc, inr_singularHomology₀SplitIso_inv, Category.id_comp,
      inr_singularHomology₀SplitIso_inv_assoc, singularHomology₀Section_naturality]

end TauCeti

end
end

end _Consolidated_015

-- Source: TauCeti.AlgebraicTopology.Singular.Relative
section _Consolidated_016

/-!
# Relative singular chains

This file sends a topological pair to the corresponding pair of singular simplicial sets and
defines its relative singular chain complex.  The complex is the cokernel of the inclusion of the
singular chains of the subspace into those of the ambient space.  In an abelian coefficient
category this gives the short exact sequence of chain complexes used to construct the connecting
morphisms in relative singular homology.  A simplex of the singular pair restricted to a subcomplex
of the ambient simplicial set comes from the subspace exactly when its image lies in the subspace
(`TopPair.mem_range_restrict_hom_app_iff`).

The construction follows the quotient-chain presentation in Eilenberg--Steenrod, *Foundations of
Algebraic Topology*, Chapters I--III, and is implemented using Mathlib's `SSetPair` relative-chain
functor.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

noncomputable section

open CategoryTheory Limits

universe w v u

namespace TopPair

/-- The ambient component of the identity map of a topological pair is the identity. -/
@[simp]
lemma Hom.fst_id (P : TopPair.{w}) : Hom.fst (𝟙 P) = 𝟙 P.fst := rfl

/-- The ambient component of a composite map of topological pairs is the composite of the
ambient components. -/
@[simp]
lemma Hom.fst_comp {P Q S : TopPair.{w}} (f : P ⟶ Q) (g : Q ⟶ S) :
    Hom.fst (f ≫ g) = Hom.fst f ≫ Hom.fst g := rfl

/-- The inclusion of the subspace of a topological pair is a monomorphism, since an embedding is
injective. -/
instance (P : TopPair.{w}) : Mono P.map :=
  (TopCat.mono_iff_injective _).mpr P.isEmbedding_map.injective

/-- An embedding of topological spaces induces a monomorphism of singular simplicial sets. -/
instance (P : TopPair.{w}) : Mono (TopCat.toSSet.map P.map) := Functor.map_mono _ _

/-- The singular simplicial-set pair associated to a topological pair. -/
def toSSetPair : TopPair.{w} ⥤ SSetPair.{w} :=
  MorphismProperty.Comma.lift
    (MorphismProperty.Arrow.forget TopCat.isEmbedding ⊤ ⊤ ⋙ TopCat.toSSet.mapArrow)
    (fun P ↦ inferInstanceAs (Mono (TopCat.toSSet.map P.map)))
    (fun _ ↦ trivial) (fun _ ↦ trivial)

@[simp]
lemma toSSetPair_obj_left (P : TopPair.{w}) :
    (toSSetPair.obj P).left = TopCat.toSSet.obj P.snd := rfl

@[simp]
lemma toSSetPair_obj_right (P : TopPair.{w}) :
    (toSSetPair.obj P).right = TopCat.toSSet.obj P.fst := rfl

@[simp]
lemma toSSetPair_obj_hom (P : TopPair.{w}) :
    (toSSetPair.obj P).hom = TopCat.toSSet.map P.map := rfl

@[simp]
lemma toSSetPair_map_left {P P' : TopPair.{w}} (f : P ⟶ P') :
    (toSSetPair.map f).left = TopCat.toSSet.map (Hom.snd f) := rfl

@[simp]
lemma toSSetPair_map_right {P P' : TopPair.{w}} (f : P ⟶ P') :
    (toSSetPair.map f).right = TopCat.toSSet.map (Hom.fst f) := rfl

/-- A simplex of the singular pair of `P` restricted to a subcomplex `S` comes from the subspace
exactly when its image lies in the subspace. -/
lemma mem_range_restrict_hom_app_iff (P : TopPair.{w}) (S : (toSSetPair.obj P).right.Subcomplex)
    {n : SimplexCategoryᵒᵖ} (x : ((toSSetPair.obj P).restrict S).right.obj n) :
    x ∈ Set.range (((toSSetPair.obj P).restrict S).hom.app n) ↔
      Set.range (P.fst.toSSetObjEquiv n x.1) ⊆ Set.range P.map :=
  (SSetPair.mem_range_restrict_hom_app_iff _ _ x).trans
    (P.isEmbedding_map.isInducing.mem_range_toSSet_map_app_iff n x.1)

variable (C : Type u) [Category.{v} C] [HasCoproducts.{w} C] [Preadditive C]

/-- The relative singular chain complex functor on topological pairs. -/
@[no_expose]
noncomputable def singularChainComplexFunctor :
    C ⥤ TopPair.{w} ⥤ ChainComplex C ℕ :=
  SSetPair.chainComplexFunctor C ⋙
    (Functor.whiskeringLeft _ _ _).obj toSSetPair

variable {C} (P P' : TopPair.{w}) (f : P ⟶ P') (R : C)

/-- The relative singular chain complex of a topological pair. -/
noncomputable abbrev singularChainComplex : ChainComplex C ℕ :=
  (toSSetPair.obj P).chainComplex R

@[simp]
lemma singularChainComplexFunctor_obj_obj :
    ((singularChainComplexFunctor C).obj R).obj P = P.singularChainComplex R := by
  rw [singularChainComplexFunctor.eq_def, singularChainComplex.eq_def,
    SSetPair.chainComplex.eq_def, Functor.comp_obj, Functor.whiskeringLeft_obj_obj,
    Functor.comp_obj]

@[simp]
lemma singularChainComplexFunctor_map_app {R R' : C} (g : R ⟶ R') :
    ((singularChainComplexFunctor C).map g).app P =
      eqToHom (singularChainComplexFunctor_obj_obj (C := C) P R) ≫
        ((SSetPair.chainComplexFunctor C).map g).app (toSSetPair.obj P) ≫
          eqToHom (singularChainComplexFunctor_obj_obj (C := C) P R').symm := by
  apply (conj_eqToHom_iff_heq _ _ (singularChainComplexFunctor_obj_obj (C := C) P R)
    (singularChainComplexFunctor_obj_obj (C := C) P R')).2
  rw [singularChainComplexFunctor.eq_def, Functor.comp_map,
    Functor.whiskeringLeft_obj_map, Functor.whiskerLeft_app]

variable {P P'} in
/-- The chain map on relative singular chains induced by a map of topological pairs. -/
noncomputable abbrev singularChainComplexMap :
    P.singularChainComplex R ⟶ P'.singularChainComplex R :=
  SSetPair.chainComplexMap (toSSetPair.map f) R

@[simp]
lemma singularChainComplexFunctor_obj_map :
    ((singularChainComplexFunctor C).obj R).map f =
      eqToHom (singularChainComplexFunctor_obj_obj (C := C) P R) ≫
        singularChainComplexMap f R ≫
          eqToHom (singularChainComplexFunctor_obj_obj (C := C) P' R).symm := by
  apply (conj_eqToHom_iff_heq _ _ (singularChainComplexFunctor_obj_obj (C := C) P R)
    (singularChainComplexFunctor_obj_obj (C := C) P' R)).2
  rw [singularChainComplexFunctor.eq_def, Functor.comp_obj,
    Functor.whiskeringLeft_obj_obj, Functor.comp_map, singularChainComplexMap.eq_def]

/-- The quotient map from ambient singular chains to relative singular chains. -/
noncomputable abbrev singularChainComplexπ :
    (toSSetPair.obj P).right.chainComplex R ⟶ P.singularChainComplex R :=
  (toSSetPair.obj P).chainComplexπ R

/-- The quotient map from ambient to relative singular chains is natural in maps of pairs. -/
@[simp, reassoc]
lemma singularChainComplexπ_pair_naturality
    {P Q : TopPair.{w}} (f : P ⟶ Q) (M : C) :
    SSet.chainComplexMap (TopCat.toSSet.map (TopPair.Hom.fst f)) M ≫
        Q.singularChainComplexπ M =
      P.singularChainComplexπ M ≫ TopPair.singularChainComplexMap f M := by
  have h : SSet.chainComplexMap (TopPair.toSSetPair.map f).right M ≫
      Q.singularChainComplexπ M =
        P.singularChainComplexπ M ≫ TopPair.singularChainComplexMap f M :=
    ((SSetPair.chainComplexFunctorπ C).app M).naturality (TopPair.toSSetPair.map f)
  rwa [TopPair.toSSetPair_map_right] at h

/-- The quotient map from ambient to relative singular chains is natural in the coefficient
object. -/
@[reassoc]
lemma singularChainComplexπ_coefficient_naturality
    (P : TopPair.{w}) {M N : C} (φ : M ⟶ N) :
    ((AlgebraicTopology.singularChainComplexFunctor C).map φ).app P.fst ≫
        P.singularChainComplexπ N =
      P.singularChainComplexπ M ≫
        ((SSetPair.chainComplexFunctor C).map φ).app (TopPair.toSSetPair.obj P) := by
  rw [TauCeti.singularChainComplexFunctor_map_app]
  have h : ((SSet.chainComplexFunctor C).map φ).app (TopPair.toSSetPair.obj P).right ≫
      P.singularChainComplexπ N = P.singularChainComplexπ M ≫
        ((SSetPair.chainComplexFunctor C).map φ).app (TopPair.toSSetPair.obj P) :=
    congrArg (fun η ↦ η.app (TopPair.toSSetPair.obj P))
      ((SSetPair.chainComplexFunctorπ C).naturality φ)
  simp only [TopPair.toSSetPair_obj_right] at h
  exact h

@[simp]
lemma chainComplexMap_comp_singularChainComplexπ :
    SSet.chainComplexMap (TopCat.toSSet.map P.map) R ≫ P.singularChainComplexπ R = 0 := by
  rw [← toSSetPair_obj_hom]
  exact (toSSetPair.obj P).chainComplex_condition R

/-- The cokernel cofork presenting the relative singular chain complex as the quotient of the
ambient singular chains by the subspace singular chains. -/
noncomputable abbrev cokernelCoforkSingularChainComplex :
    CokernelCofork (SSet.chainComplexMap (toSSetPair.obj P).hom R) :=
  (toSSetPair.obj P).cokernelCoforkChainComplex R

/-- The relative singular chain complex is the cokernel of the map from the singular chains of
the subspace to those of the ambient space. -/
@[no_expose]
noncomputable def isColimitCokernelCoforkSingularChainComplex :
    IsColimit (P.cokernelCoforkSingularChainComplex R) :=
  (toSSetPair.obj P).isColimitCokernelCoforkChainComplex R

/-- The chain complex sequence of a topological pair: subspace chains, ambient chains, and
relative chains. -/
noncomputable abbrev singularChainComplexShortComplex : ShortComplex (ChainComplex C ℕ) :=
  (toSSetPair.obj P).chainComplexShortComplex R

section

variable {A : Type u} [Category.{v} A] [HasCoproducts.{w} A] [Abelian A]
  (P : TopPair.{w}) (R : A)

/-- The singular chain sequence of a topological pair is short exact. -/
lemma shortExact_singularChainComplexShortComplex :
    (P.singularChainComplexShortComplex R).ShortExact :=
  (toSSetPair.obj P).shortExact_chainComplexShortComplex R

end

section Homology

variable [CategoryWithHomology C]

/-- The relative singular homology of a topological pair in degree `n`. -/
protected noncomputable abbrev singularHomology (n : ℕ) : C :=
  (toSSetPair.obj P).homology R n

variable {P P'} in
/-- The map on relative singular homology induced by a map of topological pairs. -/
protected noncomputable abbrev singularHomologyMap (n : ℕ) :
    P.singularHomology R n ⟶ P'.singularHomology R n :=
  SSetPair.homologyMap (toSSetPair.map f) R n

/-- Relative singular homology sends the identity map of a pair to the identity. -/
@[simp]
lemma singularHomologyMap_id (n : ℕ) : P.singularHomologyMap (𝟙 P) R n = 𝟙 _ := by
  rw [TopPair.singularHomologyMap, CategoryTheory.Functor.map_id, SSetPair.homologyMap_id]

variable {P P'} in
/-- Relative singular homology sends a composite of maps of pairs to the composite of the induced
maps. -/
@[reassoc]
lemma singularHomologyMap_comp {P'' : TopPair.{w}} (g : P' ⟶ P'') (n : ℕ) :
    P.singularHomologyMap (f ≫ g) R n =
      P.singularHomologyMap f R n ≫ P'.singularHomologyMap g R n := by
  rw [TopPair.singularHomologyMap, Functor.map_comp, SSetPair.homologyMap_comp]

/-- Relative singular homology as a functor on topological pairs. -/
@[no_expose]
noncomputable def singularHomologyFunctor (n : ℕ) : TopPair.{w} ⥤ C :=
  toSSetPair ⋙ SSetPair.homologyFunctor R n

@[simp]
lemma singularHomologyFunctor_obj (n : ℕ) :
    (singularHomologyFunctor R n).obj P = P.singularHomology R n := by
  rw [singularHomologyFunctor.eq_def, singularHomology.eq_def, Functor.comp_obj,
    SSetPair.homologyFunctor_obj]

@[simp]
lemma singularHomologyFunctor_map (n : ℕ) :
    (singularHomologyFunctor R n).map f =
      eqToHom (singularHomologyFunctor_obj P R n) ≫
        P.singularHomologyMap f R n ≫
          eqToHom (singularHomologyFunctor_obj P' R n).symm := by
  apply (conj_eqToHom_iff_heq _ _ (singularHomologyFunctor_obj P R n)
    (singularHomologyFunctor_obj P' R n)).2
  rw [singularHomologyFunctor.eq_def, Functor.comp_map, singularHomologyMap.eq_def,
    SSetPair.homologyFunctor_map]

/-- Relative singular homology is the relative homology of the singular simplicial-set pair. -/
lemma singularHomologyFunctor_eq_toSSetPair_comp (n : ℕ) :
    singularHomologyFunctor R n = toSSetPair ⋙ SSetPair.homologyFunctor R n := by
  rw [singularHomologyFunctor.eq_def]

/-- The singular homology of the subspace of a topological pair is the homology of the source of
its singular simplicial-set pair. -/
lemma proj₂_comp_singularHomologyFunctor_obj_eq_toSSetPair_comp (n : ℕ) :
    proj₂ ⋙ (AlgebraicTopology.singularHomologyFunctor C n).obj R =
      toSSetPair.{w} ⋙ (SSetPair.forget ⋙ Arrow.leftFunc) ⋙ SSet.homologyFunctor R n :=
  rfl

/-- Relative singular homology is obtained by applying homology to the relative singular chain
complex functor. -/
lemma singularHomologyFunctor_eq_chainComplexFunctor (n : ℕ) :
    singularHomologyFunctor R n =
      (singularChainComplexFunctor C).obj R ⋙
        HomologicalComplex.homologyFunctor C (ComplexShape.down ℕ) n := by
  apply CategoryTheory.Functor.ext
  · intro Q Q' g
    simp only [Functor.comp_map]
    rw [singularChainComplexFunctor_obj_map]
    rw [Functor.map_comp, Functor.map_comp, eqToHom_map, eqToHom_map]
    simp only [HomologicalComplex.homologyFunctor_map]
    rw [singularHomologyFunctor_map]
    simp only [← Category.assoc, eqToHom_trans]
    apply eq_of_heq
    simp only [singularHomologyMap.eq_def, eqToHom_comp_heq_iff,
      comp_eqToHom_heq_iff, heq_eqToHom_comp_iff, heq_comp_eqToHom_iff]
    rfl
  · intro Q
    exact (singularHomologyFunctor_obj Q R n).trans <|
      (congrArg (fun K : ChainComplex C ℕ ↦ K.homology n)
        (singularChainComplexFunctor_obj_obj (C := C) Q R)).symm

/-- The map from ambient singular homology to relative singular homology. -/
noncomputable abbrev singularHomologyπ (n : ℕ) :
    (toSSetPair.obj P).right.homology R n ⟶ P.singularHomology R n :=
  (toSSetPair.obj P).homologyπ R n

@[simp]
lemma homologyMap_comp_singularHomologyπ (n : ℕ) :
    SSet.homologyMap (TopCat.toSSet.map P.map) R n ≫ P.singularHomologyπ R n = 0 := by
  rw [← toSSetPair_obj_hom]
  exact (toSSetPair.obj P).homologyMap_hom_homologyπ R n

end Homology

section LongExactSequence

variable {A : Type u} [Category.{v} A] [HasCoproducts.{w} A] [Abelian A]
  (P : TopPair.{w}) (R : A)

/-- The connecting morphism from relative singular homology in degree `n` to the singular homology
of the subspace in degree `m`, where `m + 1 = n`. -/
noncomputable abbrev singularHomologyδ (n m : ℕ) (h : m + 1 = n := by lia) :
    P.singularHomology R n ⟶ (toSSetPair.obj P).left.homology R m :=
  (toSSetPair.obj P).homologyδ R n m h

@[simp]
lemma singularHomologyδ_comp (n m : ℕ) (h : m + 1 = n := by lia) :
    P.singularHomologyδ R n m h ≫ SSet.homologyMap (TopCat.toSSet.map P.map) R m = 0 := by
  rw [← toSSetPair_obj_hom]
  exact (toSSetPair.obj P).homologyδ_comp R n m h

@[simp]
lemma singularHomologyπ_comp_singularHomologyδ
    (n m : ℕ) (h : m + 1 = n := by lia) :
    P.singularHomologyπ R n ≫ P.singularHomologyδ R n m h = 0 :=
  (toSSetPair.obj P).comp_homologyδ R n m h

/-- Exactness at subspace homology in the long exact sequence of a topological pair. -/
lemma singularHomology_exact_subspace (n m : ℕ) (h : m + 1 = n := by lia) :
    (ShortComplex.mk _ _ (P.singularHomologyδ_comp R n m h)).Exact :=
  (toSSetPair.obj P).homology_exact₁ R n m h

/-- Exactness at ambient homology in the long exact sequence of a topological pair. -/
lemma singularHomology_exact_space (n : ℕ) :
    (ShortComplex.mk _ _ (P.homologyMap_comp_singularHomologyπ R n)).Exact :=
  (toSSetPair.obj P).homology_exact₂ R n

/-- Exactness at relative homology in the long exact sequence of a topological pair. -/
lemma singularHomology_exact_relative (n m : ℕ) (h : m + 1 = n := by lia) :
    (ShortComplex.mk _ _ (P.singularHomologyπ_comp_singularHomologyδ R n m h)).Exact :=
  (toSSetPair.obj P).homology_exact₃ R n m h

/-- The connecting morphism of the long exact sequence of a topological pair is natural: for a
map of pairs `f : (X, A) ⟶ (X', A')`, following `Hₙ(X, A) ⟶ Hₘ(A)` by the map induced by `f` on
`Hₘ(A)` agrees with following the map induced by `f` on `Hₙ(X, A)` by `Hₙ(X', A') ⟶ Hₘ(A')`. -/
@[reassoc]
lemma singularHomologyδ_naturality {P P' : TopPair.{w}} (f : P ⟶ P') (n m : ℕ)
    (h : m + 1 = n := by lia) :
    P.singularHomologyδ R n m h ≫ SSet.homologyMap (TopCat.toSSet.map (Hom.snd f)) R m =
      TopPair.singularHomologyMap f R n ≫ P'.singularHomologyδ R n m h :=
  SSetPair.homologyδ_naturality (toSSetPair.map f) R n m h

/-- The map from ambient zeroth homology to relative zeroth homology is an epimorphism. -/
instance : Epi (P.singularHomologyπ R 0) := inferInstance

end LongExactSequence

end TopPair

end
end

end _Consolidated_016

-- Source: TauCeti.AlgebraicTopology.Singular.Homotopy.Basic
section _Consolidated_017

/-!
# Homotopies of maps of topological pairs on singular simplicial sets

A homotopy between maps of topological pairs induces a homotopy between the induced morphisms of
the corresponding pairs of singular simplicial sets, that is, an `SSetPair.Homotopy`.  It is given
on the subspace and on the ambient space by Mathlib's `TopCat.Homotopy.toSSet`, and the two agree
on the subspace because the homotopy is one of maps of pairs.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

noncomputable section

open CategoryTheory MonoidalCategory

universe w

namespace TopPair.Homotopy

variable {P P' : TopPair.{w}} {f g : P ⟶ P'} (H : Homotopy f g)

/-- The homotopy between the induced maps of pairs of singular simplicial sets. -/
@[no_expose]
def toSSetPair : SSetPair.Homotopy (TopPair.toSSetPair.map f) (TopPair.toSSetPair.map g) where
  left := H.snd.toSSet
  right := H.fst.toSSet
  w := by
    simp only [toSSetPair_obj_left, Functor.id_obj, toSSetPair_obj_right, toSSetPair_obj_hom,
        toSSetPair_map_right, TopCat.Homotopy.toSSet, ← whisker_exchange_assoc,
        Functor.LaxMonoidal.μ_natural_left_assoc, ← Functor.map_comp, H.w, toSSetPair_map_left,
        Category.assoc]

@[simp] lemma toSSetPair_left : H.toSSetPair.left = H.snd.toSSet := (rfl)

@[simp] lemma toSSetPair_right : H.toSSetPair.right = H.fst.toSSet := (rfl)

end TopPair.Homotopy

end
end

end _Consolidated_017

-- Source: TauCeti.AlgebraicTopology.Singular.Homotopy.Invariance
section _Consolidated_018

/-!
# Homotopy invariance of relative singular homology

A homotopy between maps of topological pairs induces a chain homotopy between the induced maps
of relative singular chain complexes, so homotopic maps of pairs induce the same map on relative
singular homology, and maps of pairs that are inverse to each other up to homotopy induce
isomorphisms on it.  This is the homotopy axiom of Eilenberg--Steenrod for the relative singular
theory.

The homotopy is transported to the singular simplicial sets of the two spaces, where the
compatibility of the two simplicial homotopies over the inclusion of the subspace descends the
chain homotopy to the relative chain complexes.  The absolute case is
`Mathlib/AlgebraicTopology/SingularHomology/HomotopyInvariance.lean` (F. Odermatt, J. Riou),
whose proof plan through `TopCat.Homotopy.toSSet` this file follows for pairs.

The source is Eilenberg--Steenrod, *Foundations of Algebraic Topology*, Chapter VII, where the
homotopy axiom is verified for the singular theory; see also Hatcher, *Algebraic Topology*, §2.1,
Theorem 2.10 and its relative form.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

noncomputable section

open CategoryTheory Limits

universe w v u

namespace TopPair.Homotopy

variable {P P' : TopPair.{w}} {f g : P ⟶ P'} (H : Homotopy f g)
  {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Preadditive C] (R : C)

/-- A homotopy between maps of topological pairs induces a chain homotopy between the induced
maps of relative singular chain complexes. -/
@[no_expose]
def singularChainComplexMap :
    _root_.Homotopy (P.singularChainComplexMap f R) (P.singularChainComplexMap g R) :=
  H.toSSetPair.chainComplexMap R

@[reassoc (attr := simp)]
lemma singularChainComplexMap_hom (p q : ℕ) :
    (P.singularChainComplexπ R).f p ≫ (H.singularChainComplexMap R).hom p q =
      (H.fst.toSSet.chainComplexMap R).hom p q ≫ (P'.singularChainComplexπ R).f q := by
  rw [← H.toSSetPair_right]
  exact H.toSSetPair.chainComplexMap_hom R p q

include H in
/-- Homotopic maps of topological pairs induce the same map on relative singular homology. -/
lemma congr_singularHomologyMap [CategoryWithHomology C] (n : ℕ) :
    P.singularHomologyMap f R n = P.singularHomologyMap g R n :=
  H.toSSetPair.congr_homologyMap R n

end TopPair.Homotopy

namespace TopPair

variable {P P' : TopPair.{w}} {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Preadditive C]
  [CategoryWithHomology C]

/-- Maps of topological pairs which are inverse to each other up to homotopy induce isomorphisms
on relative singular homology. -/
lemma isIso_singularHomologyMap (f : P ⟶ P') (f' : P' ⟶ P) (H : Homotopy (f ≫ f') (𝟙 P))
    (H' : Homotopy (f' ≫ f) (𝟙 P')) (R : C) (n : ℕ) :
    IsIso (P.singularHomologyMap f R n) := by
  refine SSetPair.isIso_homologyMap _ (toSSetPair.map f') ?_ ?_ R n
  · rw [← Functor.map_comp, ← CategoryTheory.Functor.map_id]
    exact H.toSSetPair
  · rw [← Functor.map_comp, ← CategoryTheory.Functor.map_id]
    exact H'.toSSetPair

end TopPair

end
end

end _Consolidated_018

-- Source: TauCeti.AlgebraicTopology.Singular.ReducedRelative
section _Consolidated_019

/-!
# Reduced connecting morphism for relative singular homology

For every topological pair `(X, A)`, the connecting morphism `Hₖ₊₁(X, A) ⟶ Hₖ(A)` of the long
exact sequence lands in the reduced homology of `A`. In degree zero, this follows because the
connecting morphism is killed by the map to `H₀(X)`, which commutes with augmentation.
The resulting morphism `TopPair.reducedSingularHomologyδ` is natural in maps of pairs and is an
isomorphism when the reduced homology of `X` vanishes in degrees `k` and `k + 1`.

Coefficients are an object of an abelian category with coproducts.

The construction follows Hatcher, *Algebraic Topology*, Section 2.1, on the reduced long exact
sequence of a pair.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits AlgebraicTopology

universe w v u

namespace TopPair

open TauCeti

variable {A : Type u} [Category.{v} A] [HasCoproducts.{w} A] [Abelian A] (P : TopPair.{w}) (R : A)

/-- The connecting morphism `Hₖ₊₁(X, A) ⟶ Hₖ(A)` of a topological pair, with its target written as
the singular homology of the subspace, the form in which reduced homology is defined. -/
private abbrev δ (k : ℕ) :
    P.singularHomology R (k + 1) ⟶ ((AlgebraicTopology.singularHomologyFunctor A k).obj R).obj
      P.snd :=
  P.singularHomologyδ R (k + 1) k

/-- The connecting morphism of a topological pair followed by the augmentation of the subspace
vanishes, since the augmentation of the subspace factors through the zeroth homology of the
ambient space. -/
private lemma δ_comp_singularHomology₀ε : δ P R 0 ≫ P.snd.singularHomology₀ε R = 0 := by
  rw [← singularHomologyMap_singularHomology₀ε R P.map, ← Category.assoc]
  exact (P.singularHomologyδ_comp R 1 0 =≫ _).trans zero_comp

/-- The connecting morphism `Hₖ₊₁(X, A) ⟶ H~ₖ(A)` of a topological pair `(X, A)`, into the reduced
singular homology of the subspace.  It lifts the connecting morphism of the long exact sequence
of the pair through the inclusion of reduced into ordinary homology
(`TopPair.reducedSingularHomologyδ_comp_ι`). -/
def reducedSingularHomologyδ : (k : ℕ) →
    P.singularHomology R (k + 1) ⟶ (reducedSingularHomologyFunctor R k).obj P.snd
  | 0 => kernel.lift _ (δ P R 0) (δ_comp_singularHomology₀ε P R) ≫
      eqToHom (reducedSingularHomologyFunctor_zero_obj R P.snd).symm
  | k + 1 => δ P R (k + 1) ≫ (reducedSingularHomologySuccIso R k).inv.app P.snd

/-- The reduced connecting morphism followed by the inclusion of reduced into ordinary homology
is the connecting morphism of the long exact sequence of the pair. -/
@[reassoc (attr := simp)]
lemma reducedSingularHomologyδ_comp_ι (k : ℕ) :
    P.reducedSingularHomologyδ R k ≫ (reducedSingularHomologyι R k).app P.snd =
      P.singularHomologyδ R (k + 1) k := by
  cases k with
  | zero => simp only [Nat.reduceAdd, reducedSingularHomologyδ, reducedSingularHomologyι_zero_app,
      Category.assoc, eqToHom_trans_assoc, eqToHom_refl, Category.id_comp, kernel.lift_ι]
  | succ k => simp only [reducedSingularHomologyδ, ← reducedSingularHomologySuccIso_hom,
      Category.assoc, Iso.inv_hom_id_app, Category.comp_id]

/-- **Naturality of the reduced connecting morphism** under maps of topological pairs. -/
@[reassoc]
lemma reducedSingularHomologyδ_naturality {P P' : TopPair.{w}} (f : P ⟶ P') (k : ℕ) :
    P.reducedSingularHomologyδ R k ≫ (reducedSingularHomologyFunctor R k).map (Hom.snd f) =
      TopPair.singularHomologyMap f R (k + 1) ≫ P'.reducedSingularHomologyδ R k := by
  rw [← cancel_mono ((reducedSingularHomologyι R k).app P'.snd), Category.assoc,
    (reducedSingularHomologyι R k).naturality, reducedSingularHomologyδ_comp_ι_assoc,
    Category.assoc, reducedSingularHomologyδ_comp_ι]
  exact P.singularHomologyδ_naturality R f (k + 1) k

/-- **The reduced connecting morphism is an isomorphism when the ambient space is acyclic in the
adjacent degrees**: if the reduced homology of `X` vanishes in degrees `k` and `k + 1`, then
`Hₖ₊₁(X, A) ⟶ H~ₖ(A)` is an isomorphism. -/
theorem isIso_reducedSingularHomologyδ {k : ℕ}
    (h₁ : IsZero ((reducedSingularHomologyFunctor R (k + 1)).obj P.fst))
    (h₀ : IsZero ((reducedSingularHomologyFunctor R k).obj P.fst)) :
    IsIso (P.reducedSingularHomologyδ R k) := by
  -- The long exact sequence `Hₖ₊₁(X) ⟶ Hₖ₊₁(X, A) ⟶ Hₖ(A) ⟶ Hₖ(X)` exhibits the connecting
  -- morphism as a monomorphism, and then as a kernel of `Hₖ(A) ⟶ Hₖ(X)`, through which the
  -- inclusion of the reduced homology of `A` factors.
  have hX : IsZero ((toSSetPair.obj P).right.homology R (k + 1)) :=
    h₁.of_iso ((reducedSingularHomologySuccIso R k).app P.fst).symm
  have : Mono (δ P R k) :=
    (P.singularHomology_exact_relative R (k + 1) k).mono_g (hX.eq_of_src _ _)
  have hι : (reducedSingularHomologyι R k).app P.snd ≫
      ((AlgebraicTopology.singularHomologyFunctor A k).obj R).map P.map = 0 := by
    rw [← (reducedSingularHomologyι R k).naturality, h₀.eq_of_tgt
      ((reducedSingularHomologyFunctor R k).map P.map) 0, zero_comp]
  have hS := P.singularHomology_exact_subspace R (k + 1) k
  -- The first map of the short complex `hS` is the connecting morphism, by definition.
  have : Mono (ShortComplex.mk _ _ (P.singularHomologyδ_comp R (k + 1) k)).f := this
  obtain ⟨m, hm⟩ := KernelFork.IsLimit.lift' hS.fIsKernel _ hι
  -- The inclusion of the kernel fork `KernelFork.ofι δ _` is `δ`, by definition.
  replace hm : m ≫ P.singularHomologyδ R (k + 1) k =
      (reducedSingularHomologyι R k).app P.snd := hm
  refine ⟨m, ?_, ?_⟩
  · rw [← cancel_mono (P.singularHomologyδ R (k + 1) k), Category.assoc, hm]
    exact (P.reducedSingularHomologyδ_comp_ι R k).trans (Category.id_comp _).symm
  · rw [← cancel_mono ((reducedSingularHomologyι R k).app P.snd), Category.assoc,
      reducedSingularHomologyδ_comp_ι]
    exact hm.trans (Category.id_comp _).symm

end TopPair

end
end

end _Consolidated_019

-- Source: TauCeti.AlgebraicTopology.Singular.Contractible
section _Consolidated_020

/-!
# Singular homology of contractible spaces

A contractible space has the singular homology of a point: its homology vanishes in every positive
degree, and its reduced homology vanishes in every degree. Consequently, the reduced connecting
morphism of a pair is an isomorphism whenever its ambient space is contractible. For
`TauCeti.diskBoundaryPair n`, this identifies the relative homology of a disk modulo its boundary
with the reduced homology of the boundary sphere.

Coefficients are an object `R` of an abelian category with coproducts, as everywhere in relative
singular homology.

The results follow Hatcher, *Algebraic Topology*, Section 2.1: the vanishing of reduced homology
for contractible spaces after Corollary 2.11 and Example 2.23 for the disk and its boundary sphere.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits AlgebraicTopology

universe w v u

namespace TauCeti

section Contractible

variable {C : Type u} [Category.{v} C] [HasCoproducts.{w} C] [Preadditive C]
  [CategoryWithHomology C] (R : C)

/-- **The positive-degree singular homology of a contractible space vanishes.**  The identity of
a contractible space is homotopic to a map factoring through a point, whose positive-degree
homology vanishes. -/
theorem isZero_singularHomologyFunctor_of_contractibleSpace (X : TopCat.{w})
    [ContractibleSpace X] {n : ℕ} (hn : n ≠ 0) :
    IsZero (((singularHomologyFunctor C n).obj R).obj X) := by
  obtain ⟨x, ⟨H⟩⟩ := id_nullhomotopic X
  let pt : TopCat.{w} := TopCat.of PUnit
  let p : X ⟶ pt := TopCat.ofHom (ContinuousMap.const X PUnit.unit)
  let s : pt ⟶ X := TopCat.ofHom (ContinuousMap.const pt x)
  have hpt : IsZero (((singularHomologyFunctor C n).obj R).obj pt) :=
    isZero_singularHomologyFunctor_of_totallyDisconnectedSpace C n R pt hn
  have hid : ((singularHomologyFunctor C n).obj R).map (p ≫ s) = 𝟙 _ := by
    rw [← CategoryTheory.Functor.map_id]
    -- The underlying continuous maps of `p ≫ s` and `𝟙 X` are `ContinuousMap.const X x` and
    -- `ContinuousMap.id X` by definition, so `H.symm` is a homotopy between them.
    exact TopCat.Homotopy.congr_homologyMap_singularChainComplexFunctor (f := p ≫ s) (g := 𝟙 X)
      H.symm R n
  rw [IsZero.iff_id_eq_zero, ← hid, CategoryTheory.Functor.map_comp, hpt.eq_of_src
    (((singularHomologyFunctor C n).obj R).map s) 0, comp_zero]

variable [HasKernels C]

/-- **The reduced singular homology of a contractible space vanishes in every degree.** -/
theorem isZero_reducedSingularHomologyFunctor_of_contractibleSpace (X : TopCat.{w})
    [ContractibleSpace X] (n : ℕ) :
    IsZero ((reducedSingularHomologyFunctor R n).obj X) := by
  cases n with
  | zero => exact isZero_reducedSingularHomologyFunctor_zero R X
  | succ n =>
    exact (isZero_singularHomologyFunctor_of_contractibleSpace R X n.succ_ne_zero).of_iso
      ((reducedSingularHomologySuccIso R n).app X)

end Contractible

end TauCeti

namespace TopPair

open TauCeti

variable {A : Type u} [Category.{v} A] [HasCoproducts.{w} A] [Abelian A] (P : TopPair.{w}) (R : A)

/-- The reduced connecting morphism of a pair with contractible ambient space is an isomorphism
in every degree. -/
instance isIso_reducedSingularHomologyδ_of_contractibleSpace [ContractibleSpace P.fst] (k : ℕ) :
    IsIso (P.reducedSingularHomologyδ R k) :=
  P.isIso_reducedSingularHomologyδ R
    (isZero_reducedSingularHomologyFunctor_of_contractibleSpace R P.fst (k + 1))
    (isZero_reducedSingularHomologyFunctor_of_contractibleSpace R P.fst k)

end TopPair

end
end

end _Consolidated_020

-- Source: TauCeti.AlgebraicTopology.Singular.Subdivision.Basic
section _Consolidated_021

/-!
# Barycentric subdivision of singular chains

The barycentric subdivision of the standard `n`-simplex `Δⁿ` has one `n`-simplex for each
permutation `π` of the vertices `{0, …, n}`: the affine simplex
`StdSimplex.continuousAffineMapMk (BarycentricSubdivision.vertex π)` whose `k`-th vertex is the
barycenter of the face of `Δⁿ` spanned by `π k, …, π n`. Its vertices are thus the barycenters
of a decreasing chain of faces, starting at the barycenter of `Δⁿ` itself.

The barycentric subdivision of a singular `n`-simplex `σ : Δⁿ → X` is the signed sum over `π` of
`sign π • σ ∘ StdSimplex.continuousAffineMapMk (vertex π)`. This is the closed form of Hatcher's
inductive definition `S σ = σ_♯ (b · S (∂ Δⁿ))`, where `b ·` is the cone from the barycenter `b`
of `Δⁿ`, placed as the first vertex. It is a morphism of singular chain complexes, natural in the
space.

## Main definitions and results

* `TauCeti.BarycentricSubdivision.sum_sign_boundary`: the boundary formula for the subdivision
  of the standard simplex. The faces of the subdivision simplices that meet the interior of `Δⁿ`
  cancel in pairs (exchanging two consecutive entries of `π`), and the remaining faces, which omit
  the barycenter of `Δⁿ`, are the subdivision simplices of the facets of `Δⁿ`, with the signs of
  the simplicial boundary (reindexing through Mathlib's `Equiv.Perm.decomposeFin'`).
* `TauCeti.singularSubdivisionX`: the subdivision of singular `n`-chains with coefficients in an
  object `R` of a preadditive category, computed on summands by
  `TauCeti.ιChainComplex_singularSubdivisionX`; it is the identity on `0`-chains
  (`TauCeti.singularSubdivisionX_zero`).
* `TauCeti.singularSubdivisionChainMap`: the subdivision is a chain map, `∂ S = S ∂`.
* `TauCeti.singularSubdivision`: the subdivision as a natural endomorphism of the singular chain
  complex functor `TopCat ⥤ ChainComplex C ℕ`.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.1, proof of Proposition 2.21, steps (2) and (3).

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits Convexity Simplicial Equiv AlgebraicTopology

universe w v u

namespace TauCeti

namespace BarycentricSubdivision

variable {n : ℕ}

/-- The `k`-th vertex of the simplex of the barycentric subdivision of the standard `n`-simplex
indexed by the permutation `π`: the barycenter of the face spanned by `π k, …, π n`. -/
def vertex (π : Perm (Fin (n + 1))) (k : Fin (n + 1)) : StdSimplex ℝ (Fin (n + 1)) :=
  StdSimplex.subBarycenter ((Finset.Ici k).map π.toEmbedding) Finset.nonempty_Ici.map

lemma vertex_def (π : Perm (Fin (n + 1))) (k : Fin (n + 1)) :
    vertex π k =
      StdSimplex.subBarycenter ((Finset.Ici k).map π.toEmbedding) Finset.nonempty_Ici.map :=
  (rfl)

/-- The vertices of a subdivision simplex other than the barycenter of the simplex are the
vertices of the subdivision simplex of a facet, pushed forward along the facet inclusion. -/
lemma vertex_decomposeFin'Symm_succ (j : Fin (n + 2)) (π : Perm (Fin (n + 1)))
    (k : Fin (n + 1)) :
    vertex (Perm.decomposeFin'Symm j π) k.succ = (vertex π k).map j.succAbove := by
  rw [vertex, vertex, ← Fin.coe_succAboveEmb, StdSimplex.map_subBarycenter]
  apply StdSimplex.subBarycenter_congr
  rw [← Fin.map_succEmb_Ici, Finset.map_map, Finset.map_map]
  congr 1

/-- Exchanging the entries `k` and `k + 1` of `π` does not change the vertices of the
subdivision simplex other than the `(k + 1)`-st one. -/
lemma vertex_mul_swap (π : Perm (Fin (n + 2))) (k : Fin (n + 1)) {t : Fin (n + 2)}
    (ht : t ≠ k.succ) :
    vertex (π * swap k.castSucc k.succ) t = vertex π t := by
  rw [vertex, vertex]
  apply StdSimplex.subBarycenter_congr
  rw [Perm.mul_def, Equiv.trans_toEmbedding, ← Finset.map_map]
  congr 1
  ext i
  simp only [Finset.mem_map_equiv, Finset.mem_Ici, symm_swap]
  rcases eq_or_ne i k.castSucc with rfl | h₁
  · rw [swap_apply_left]
    simp only [Fin.le_iff_val_le_val, Fin.val_succ, Fin.val_castSucc]
    have := Fin.val_ne_of_ne ht
    simp only [Fin.val_succ] at this
    omega
  rcases eq_or_ne i k.succ with rfl | h₂
  · rw [swap_apply_right]
    simp only [Fin.le_iff_val_le_val, Fin.val_succ, Fin.val_castSucc]
    have := Fin.val_ne_of_ne ht
    simp only [Fin.val_succ] at this
    omega
  · rw [swap_apply_of_ne_of_ne h₁ h₂]

variable {A : Type*} [AddCommGroup A]

/-- The faces of the subdivision simplices of `Δⁿ⁺¹` which contain the barycenter of `Δⁿ⁺¹`
cancel in pairs. -/
lemma sum_sign_face_succ_eq_zero (F : (Fin (n + 1) → StdSimplex ℝ (Fin (n + 2))) → A)
    (k : Fin (n + 1)) :
    ∑ π : Perm (Fin (n + 2)), π.sign • F (vertex π ∘ k.succ.succAbove) = 0 := by
  refine Finset.sum_involution (fun π _ ↦ π * swap k.castSucc k.succ) (fun π _ ↦ ?_)
    (fun π _ _ ↦ ?_) (fun _ _ ↦ Finset.mem_univ _) (fun π _ ↦ by simp [mul_assoc])
  · have hv : vertex (π * swap k.castSucc k.succ) ∘ k.succ.succAbove =
        vertex π ∘ k.succ.succAbove := by
      funext i
      exact vertex_mul_swap π k (Fin.succAbove_ne _ _)
    rw [hv, Perm.sign_mul, Perm.sign_swap k.castSucc_lt_succ.ne]
    simp only [mul_neg, mul_one, Units.neg_smul, add_neg_cancel]
  · rw [Ne, mul_eq_left, swap_eq_one_iff]
    exact k.castSucc_lt_succ.ne

/-- The faces of the subdivision simplices of `Δⁿ⁺¹` which omit the barycenter of `Δⁿ⁺¹` are the
subdivision simplices of the facets of `Δⁿ⁺¹`, with the signs of the simplicial boundary. -/
lemma sum_sign_face_zero (F : (Fin (n + 1) → StdSimplex ℝ (Fin (n + 2))) → A) :
    ∑ π : Perm (Fin (n + 2)), π.sign • F (vertex π ∘ Fin.succ) =
      ∑ j : Fin (n + 2), ((-1 : ℤ) ^ (j : ℕ)) •
        ∑ π : Perm (Fin (n + 1)), π.sign • F (StdSimplex.map j.succAbove ∘ vertex π) := by
  rw [← Perm.decomposeFin'.symm.sum_comp, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  rw [Finset.smul_sum]
  refine Finset.sum_congr rfl fun π _ ↦ ?_
  have hv : vertex (Perm.decomposeFin'Symm j π) ∘ Fin.succ =
      StdSimplex.map j.succAbove ∘ vertex π :=
    funext (vertex_decomposeFin'Symm_succ j π)
  rw [Perm.decomposeFin'_symm, hv, Perm.sign_decomposeFin'Symm, mul_smul]
  simp only [Units.smul_def, Units.val_pow_eq_pow_val, Units.val_neg, Units.val_one, Int.reduceNeg]

/-- **Boundary formula for the barycentric subdivision of the standard simplex.** The signed
sum of the faces of the subdivision simplices of `Δⁿ⁺¹` equals the signed sum, over the facets of
`Δⁿ⁺¹`, of the subdivision simplices of the facet. The simplices are recorded by their vertices,
and `F` is an arbitrary function of the vertices with values in an abelian group. -/
theorem sum_sign_boundary (F : (Fin (n + 1) → StdSimplex ℝ (Fin (n + 2))) → A) :
    ∑ π : Perm (Fin (n + 2)), π.sign •
        ∑ k : Fin (n + 2), ((-1 : ℤ) ^ (k : ℕ)) • F (vertex π ∘ k.succAbove) =
      ∑ j : Fin (n + 2), ((-1 : ℤ) ^ (j : ℕ)) •
        ∑ π : Perm (Fin (n + 1)), π.sign • F (StdSimplex.map j.succAbove ∘ vertex π) := by
  simp_rw [Finset.smul_sum]
  rw [Finset.sum_comm, Fin.sum_univ_succ]
  have h (k : Fin (n + 1)) : ∑ π : Perm (Fin (n + 2)),
      π.sign • ((-1 : ℤ) ^ (k.succ : ℕ)) • F (vertex π ∘ k.succ.succAbove) = 0 := by
    simp_rw [smul_comm (Perm.sign _) ((-1 : ℤ) ^ (k.succ : ℕ))]
    rw [← Finset.smul_sum, sum_sign_face_succ_eq_zero, smul_zero]
  simp only [h, Finset.sum_const_zero, add_zero, Fin.succAbove_zero, Fin.val_zero, pow_zero,
    one_smul]
  rw [sum_sign_face_zero]
  simp_rw [Finset.smul_sum]

end BarycentricSubdivision

open BarycentricSubdivision

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasCoproducts.{w} C]

variable (R : C) (X : TopCat.{w})

/-- The barycentric subdivision of singular `n`-chains of `X` with coefficients in `R`: the
summand of a singular simplex `σ` is sent to the signed sum over the permutations `π` of the
summands of the singular simplices `σ ∘ StdSimplex.continuousAffineMapMk (vertex π)`. -/
def singularSubdivisionX (n : ℕ) :
    ((TopCat.toSSet.obj X).chainComplex R).X n ⟶ ((TopCat.toSSet.obj X).chainComplex R).X n :=
  Cofan.IsColimit.desc ((TopCat.toSSet.obj X).isColimitChainComplexXCofan R n) fun σ ↦
    ∑ π : Perm (Fin (n + 1)), π.sign • (TopCat.toSSet.obj X).ιChainComplex
      ((X.toSSetObjEquiv _).symm
        ((X.toSSetObjEquiv _ σ).comp (StdSimplex.continuousAffineMapMk (vertex π))))

variable {R X} in
@[reassoc (attr := simp)]
lemma ιChainComplex_singularSubdivisionX {n : ℕ} (σ : TopCat.toSSet.obj X _⦋n⦌) :
    (TopCat.toSSet.obj X).ιChainComplex σ ≫ singularSubdivisionX R X n =
      ∑ π : Perm (Fin (n + 1)), π.sign • (TopCat.toSSet.obj X).ιChainComplex
        ((X.toSSetObjEquiv _).symm
          ((X.toSSetObjEquiv _ σ).comp (StdSimplex.continuousAffineMapMk (vertex π)))) :=
  Cofan.IsColimit.fac _ _ σ

/-- The barycentric subdivision is the identity on singular `0`-chains. -/
@[simp]
lemma singularSubdivisionX_zero : singularSubdivisionX R X 0 = 𝟙 _ := by
  ext σ
  have : Subsingleton (Perm (Fin (0 + 1))) :=
    ⟨fun _ _ ↦ Equiv.ext fun _ ↦ Subsingleton.elim (α := Fin 1) _ _⟩
  rw [ιChainComplex_singularSubdivisionX, Fintype.sum_subsingleton _ 1, Category.comp_id,
    Perm.sign_one, one_smul]
  congr 1
  apply (X.toSSetObjEquiv _).injective
  ext z
  simp only [Equiv.apply_symm_apply, ContinuousMap.comp_apply]
  congr 1
  subsingleton

/-- The barycentric subdivision of singular chains of `X` with coefficients in `R`, as an
endomorphism of the singular chain complex: the boundary formula `∂ S = S ∂`. -/
def singularSubdivisionChainMap :
    (TopCat.toSSet.obj X).chainComplex R ⟶ (TopCat.toSSet.obj X).chainComplex R where
  f n := singularSubdivisionX R X n
  comm' := by
    rintro _ n rfl
    ext σ
    simp only [ιChainComplex_singularSubdivisionX_assoc, SSet.ιChainComplex_d_assoc,
      SSet.ιChainComplex_d, Preadditive.sum_comp, Units.smul_def, Preadditive.zsmul_comp,
      ιChainComplex_singularSubdivisionX, TopCat.δ_toSSetObjEquiv_symm_comp_affineMapMk,
      TopCat.toSSetObjEquiv_symm_comp_affineMapMk_δ]
    simp only [← Units.smul_def]
    exact sum_sign_boundary fun v ↦ (TopCat.toSSet.obj X).ιChainComplex
      ((X.toSSetObjEquiv _).symm
        ((X.toSSetObjEquiv _ σ).comp (StdSimplex.continuousAffineMapMk v)))

@[simp]
lemma singularSubdivisionChainMap_f (n : ℕ) :
    (singularSubdivisionChainMap R X).f n = singularSubdivisionX R X n := (rfl)

/-- **Barycentric subdivision of singular chains.** The barycentric subdivision operator on the
singular chain complexes with coefficients in `R`, as a natural transformation of functors
`TopCat ⥤ ChainComplex C ℕ`. -/
def singularSubdivision :
    (singularChainComplexFunctor C).obj R ⟶ (singularChainComplexFunctor C).obj R where
  app X := singularSubdivisionChainMap R X
  naturality X Y f := by
    ext n : 1
    refine SSet.chainComplex_hom_ext (X := TopCat.toSSet.obj X) fun σ ↦ ?_
    simp only [singularChainComplexFunctor, Functor.comp_obj, Functor.whiskeringLeft_obj_obj,
        Functor.comp_map, HomologicalComplex.comp_f, singularSubdivisionChainMap_f,
        SSet.ι_chainComplexMap_f_assoc, ιChainComplex_singularSubdivisionX,
        TopCat.toSSetObjEquiv_toSSet_map_app, ContinuousMap.comp_assoc, Units.smul_def,
        ιChainComplex_singularSubdivisionX_assoc, Preadditive.sum_comp, Linear.smul_comp,
        SSet.ι_chainComplexMap_f, TopCat.toSSet_map_app_toSSetObjEquiv_symm]

@[simp]
lemma singularSubdivision_app (X : TopCat.{w}) :
    (singularSubdivision R).app X = singularSubdivisionChainMap R X := (rfl)

end TauCeti

end
end

end _Consolidated_021

-- Source: TauCeti.AlgebraicTopology.Singular.Subdivision.AffineChain
section _Consolidated_022

/-!
# Affine chains in convex spaces

An affine `k`-chain in a convex space `E` is a formal integral combination of `(k + 1)`-tuples of
points of `E`, the vertex tuples of affine `k`-simplices. This file equips affine chains with the
simplicial boundary, the push-forward along maps, the cone from a point and the barycentric
subdivision, and pushes affine chains of the standard simplex `Δᵐ` forward along a singular
`m`-simplex to singular chains with coefficients in an object of a preadditive category.

These are the linear chains of Hatcher's proof of excision: operators on singular chains, such as
the prism operator of barycentric subdivision, are defined on the standard simplex as affine
chains and transported to singular chains along singular simplices.

## Main definitions and results

* `TauCeti.AffineChain.boundary`: the boundary of affine chains, with
  `TauCeti.AffineChain.boundary_boundary`: `∂ ∂ = 0`.
* `TauCeti.AffineChain.map`: the push-forward along a map of vertices.
* `TauCeti.AffineChain.cone`: the cone from a point `b`, with
  `TauCeti.AffineChain.boundary_cone`: `∂ (b · c) = c - b · ∂ c` in positive degrees.
* `TauCeti.AffineChain.subdivision`: the barycentric subdivision, which commutes with the boundary
  (`TauCeti.AffineChain.boundary_subdivision`) and with affine maps
  (`TauCeti.AffineChain.map_subdivision`).
* `TauCeti.AffineChain.singularChain`: the push-forward of affine chains of `Δᵐ` along a singular
  `m`-simplex, compatible with the boundary, faces, subdivision and continuous maps.
* `TauCeti.AffineChain.singularChain_subdivision`: pushing forward commutes with subdivision.
* `TauCeti.AffineChain.singularChain_subdivision_iterate`: pushing forward commutes with iterated
  subdivision.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.1, proof of Proposition 2.21, step (1).

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits Convexity Simplicial Equiv AlgebraicTopology Finsupp

universe w v u

namespace TauCeti

namespace AffineChain

variable {E F G : Type*}

variable (E) in
/-- The simplicial boundary of formal integral combinations of `(k + 1)`-tuples of vertices: the
alternating sum of the tuples obtained by deleting one vertex. -/
def boundary (k : ℕ) : ((Fin (k + 2) → E) →₀ ℤ) →ₗ[ℤ] ((Fin (k + 1) → E) →₀ ℤ) :=
  linearCombination ℤ fun v ↦ ∑ i : Fin (k + 2), single (v ∘ i.succAbove) ((-1 : ℤ) ^ (i : ℕ))

@[simp]
lemma boundary_single {k : ℕ} (v : Fin (k + 2) → E) (a : ℤ) :
    boundary E k (single v a) =
      ∑ i : Fin (k + 2), single (v ∘ i.succAbove) (a * (-1 : ℤ) ^ (i : ℕ)) := by
  simp only [boundary, Int.reduceNeg, linearCombination_single, Finset.smul_sum, smul_single,
      Int.zsmul_eq_mul]

private lemma succ_succAbove_comp_succAbove {k : ℕ} {i j : Fin (k + 2)} (h : i ≤ j) :
    j.succ.succAbove ∘ i.succAbove = i.castSucc.succAbove ∘ j.succAbove :=
  congrArg (fun f ↦ ⇑(SimplexCategory.Hom.toOrderHom f))
    (SimplexCategory.δ_comp_δ h)

/-- The boundary of a boundary vanishes. -/
lemma boundary_boundary (k : ℕ) : boundary E k ∘ₗ boundary E (k + 1) = 0 := by
  refine lhom_ext' fun v ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.coe_comp, Function.comp_apply, lsingle_apply, boundary_single, map_sum,
    LinearMap.zero_apply, one_mul, Function.comp_assoc]
  -- The terms indexed by `(i, j)` with `j < i` cancel against those indexed by `(j, i - 1)`,
  -- by the simplicial identity `succ_succAbove_comp_succAbove`; `g` is this pairing.
  rw [← Finset.sum_product']
  let g : Fin (k + 3) × Fin (k + 2) → Fin (k + 3) × Fin (k + 2) := fun p ↦
    if h : p.2.castSucc < p.1 then (p.2.castSucc, p.1.pred (Fin.ne_zero_of_lt h))
    else (p.2.succ, p.1.castLT (by have := p.2.2; simp [Fin.lt_def] at h; omega))
  have hgg : ∀ p, g (g p) = p := by
    rintro ⟨a, b⟩
    by_cases h : b.castSucc < a
    · have h' : ¬ (a.pred (Fin.ne_zero_of_lt h)).castSucc < b.castSucc := by
        simp only [Fin.lt_def, Fin.val_castSucc, Fin.val_pred, not_lt] at h ⊢; omega
      simp only [h, ↓reduceDIte, h', Fin.succ_pred, Fin.castSucc_ne_last, not_false_eq_true,
          Fin.castLT_eq_castPred, Fin.castPred_castSucc, g]
    · have h' : (a.castLT (by have := b.2; simp [Fin.lt_def] at h; omega)).castSucc < b.succ := by
        simp [Fin.lt_def] at h ⊢; omega
      simp only [g, h, h', dite_true, dite_false]
      ext <;> simp
  have key : ∀ p : Fin (k + 3) × Fin (k + 2), p.2.castSucc < p.1 →
      single (v ∘ p.1.succAbove ∘ p.2.succAbove) ((-1 : ℤ) ^ (p.1 : ℕ) * (-1) ^ (p.2 : ℕ)) +
      single (v ∘ (g p).1.succAbove ∘ (g p).2.succAbove)
        ((-1 : ℤ) ^ ((g p).1 : ℕ) * (-1) ^ ((g p).2 : ℕ)) = 0 := by
    rintro ⟨a, b⟩ h
    obtain ⟨a, rfl⟩ := Fin.exists_succ_eq.2 (Fin.ne_zero_of_lt h)
    have hba : b ≤ a := Fin.castSucc_lt_succ_iff.1 h
    simp only [g, h, dite_true, Fin.pred_succ]
    rw [succ_succAbove_comp_succAbove hba, ← single_add, Fin.val_succ,
      Fin.val_castSucc, pow_succ]
    ring_nf
    exact single_zero _
  refine Finset.sum_involution (fun p _ ↦ g p) (fun p _ ↦ ?_) (fun p _ _ ↦ ?_)
    (fun _ _ ↦ Finset.mem_univ _) (fun p _ ↦ hgg p)
  · by_cases h : p.2.castSucc < p.1
    · exact key p h
    · have h' : (g p).2.castSucc < (g p).1 := by
        simp only [g, h, dite_false]; simp [Fin.lt_def] at h ⊢; omega
      have := key (g p) h'
      rw [hgg] at this
      exact (add_comm _ _).trans this
  · intro hp
    by_cases h : p.2.castSucc < p.1
    · have := congrArg Prod.fst hp
      simp only [g, h, dite_true] at this
      exact (this ▸ h).false
    · have := congrArg Prod.fst hp
      simp only [g, h, dite_false] at this
      exact h (this ▸ Fin.castSucc_lt_succ)

/-- The vertex tuples pushed forward along a map `f : E → F`. -/
def map (f : E → F) (k : ℕ) : ((Fin (k + 1) → E) →₀ ℤ) →ₗ[ℤ] ((Fin (k + 1) → F) →₀ ℤ) :=
  lmapDomain ℤ ℤ (f ∘ ·)

@[simp]
lemma map_single (f : E → F) {k : ℕ} (v : Fin (k + 1) → E) (a : ℤ) :
    map f k (single v a) = single (f ∘ v) a := by
  simp only [map, lmapDomain_apply, mapDomain_single]

lemma map_comp (g : F → G) (f : E → F) (k : ℕ) : map (g ∘ f) k = map g k ∘ₗ map f k := by
  ext v
  simp only [LinearMap.coe_comp, Function.comp_apply, lsingle_apply, map_single,
      Function.comp_assoc]

@[simp]
lemma map_id (k : ℕ) : map (id : E → E) k = LinearMap.id := by
  ext v
  simp only [LinearMap.coe_comp, Function.comp_apply, lsingle_apply, map_single,
      CompTriple.comp_eq, LinearMap.id_comp]

lemma map_boundary (f : E → F) {k : ℕ} (c : (Fin (k + 2) → E) →₀ ℤ) :
    map f k (boundary E k c) = boundary F k (map f (k + 1) c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add c d hc hd => simp only [map_add, hc, hd]
  | single v a => simp only [boundary_single, Int.reduceNeg, map_sum, map_single,
      Function.comp_assoc]

/-- The cone from a vertex `b`: the vertex `b` is put in front of every vertex tuple. -/
def cone (b : E) (k : ℕ) : ((Fin (k + 1) → E) →₀ ℤ) →ₗ[ℤ] ((Fin (k + 2) → E) →₀ ℤ) :=
  lmapDomain ℤ ℤ fun v : Fin (k + 1) → E ↦ (Fin.cons b v : Fin (k + 2) → E)

@[simp]
lemma cone_single (b : E) {k : ℕ} (v : Fin (k + 1) → E) (a : ℤ) :
    cone b k (single v a) = single (Fin.cons b v) a := by
  simp only [cone, lmapDomain_apply, mapDomain_single]

/-- The boundary of a cone of a chain of positive degree is the chain minus the cone of its
boundary. -/
lemma boundary_cone (b : E) (k : ℕ) (c : (Fin (k + 2) → E) →₀ ℤ) :
    boundary E (k + 1) (cone b (k + 1) c) = c - cone b k (boundary E k c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp only [map_zero, sub_self]
  | add c d hc hd => simp only [map_add, hc, hd]; abel
  | single v a =>
    have h (j : Fin (k + 2)) : j.removeNth v = v ∘ j.succAbove := funext (j.removeNth_apply v)
    rw [cone_single, boundary_single, Fin.sum_univ_succ, boundary_single]
    simp only [Fin.succAbove_zero, Fin.cons_comp_succ, Int.reduceNeg, Fin.coe_ofNat_eq_mod,
        Nat.zero_mod, pow_zero, mul_one, Fin.cons_comp_succ_succAbove, h, Fin.val_succ, pow_succ,
        mul_comm, neg_mul, one_mul, mul_neg, single_neg, Finset.sum_neg_distrib, map_sum,
        cone_single, sub_eq_add_neg]

section Subdivision

variable [ConvexSpace ℝ E] [ConvexSpace ℝ F]

variable (E) in
/-- The barycentric subdivision of chains of vertex tuples in a convex space: the tuple `v` is
replaced by the signed sum, over the permutations `π`, of the vertex tuples of the affine simplices
`StdSimplex.affineMapMk v ∘ BarycentricSubdivision.vertex π`. -/
def subdivision (k : ℕ) : ((Fin (k + 1) → E) →₀ ℤ) →ₗ[ℤ] ((Fin (k + 1) → E) →₀ ℤ) :=
  linearCombination ℤ fun v ↦ ∑ π : Perm (Fin (k + 1)),
    single (StdSimplex.affineMapMk (R := ℝ) v ∘ BarycentricSubdivision.vertex π) (π.sign : ℤ)

@[simp]
lemma subdivision_single {k : ℕ} (v : Fin (k + 1) → E) (a : ℤ) :
    subdivision E k (single v a) = ∑ π : Perm (Fin (k + 1)),
      single (StdSimplex.affineMapMk (R := ℝ) v ∘ BarycentricSubdivision.vertex π)
        (a * π.sign) := by
  simp only [subdivision, linearCombination_single, Finset.smul_sum, smul_single, Int.zsmul_eq_mul]

/-- The subdivision of `0`-chains is the identity. -/
@[simp]
lemma subdivision_zero : subdivision E 0 = LinearMap.id := by
  have : Subsingleton (Perm (Fin (0 + 1))) :=
    ⟨fun _ _ ↦ Equiv.ext fun _ ↦ Subsingleton.elim (α := Fin 1) _ _⟩
  ext v
  simp only [LinearMap.coe_comp, Function.comp_apply, lsingle_apply, subdivision_single,
    LinearMap.id_comp]
  rw [Fintype.sum_subsingleton _ 1, Perm.sign_one, Units.val_one, mul_one]
  have hv : ⇑(StdSimplex.affineMapMk (R := ℝ) v) ∘ BarycentricSubdivision.vertex 1 = v := by
    funext i
    rw [Function.comp_apply, Subsingleton.elim (BarycentricSubdivision.vertex 1 i) (.single i),
      StdSimplex.affineMapMk_single]
  rw [hv]

/-- The subdivision commutes with the boundary. -/
lemma boundary_subdivision (k : ℕ) :
    boundary E k ∘ₗ subdivision E (k + 1) = subdivision E k ∘ₗ boundary E k := by
  refine lhom_ext' fun v ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.coe_comp, Function.comp_apply, lsingle_apply, subdivision_single,
    boundary_single, map_sum, one_mul]
  have h := BarycentricSubdivision.sum_sign_boundary
    (fun w ↦ single (⇑(StdSimplex.affineMapMk (R := ℝ) v) ∘ w) (1 : ℤ))
  have hv (j : Fin (k + 2)) : ⇑(StdSimplex.affineMapMk (R := ℝ) (v ∘ j.succAbove)) =
      ⇑(StdSimplex.affineMapMk (R := ℝ) v) ∘ StdSimplex.map j.succAbove := by
    funext x
    simp only [StdSimplex.affineMapMk_apply, Function.comp_apply, iConvexComb_map]
  simp only [Finset.smul_sum, Units.smul_def, smul_single, smul_eq_mul, mul_one] at h
  simp only [hv, Function.comp_assoc]
  exact h

/-- The subdivision is natural under affine maps. -/
lemma map_subdivision (f : ConvexSpace.AffineMap ℝ E F) {k : ℕ} (c : (Fin (k + 1) → E) →₀ ℤ) :
    map f k (subdivision E k c) = subdivision F k (map f k c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add c d hc hd => simp only [map_add, hc, hd]
  | single v a => simp only [subdivision_single, map_sum, map_single, ← Function.comp_assoc,
      ← StdSimplex.comp_affineMapMk, ConvexSpace.AffineMap.coe_comp]

/-- The vertex tuple of the standard `k`-simplex, as an affine `k`-chain of the standard
`k`-simplex. -/
def simplex (k : ℕ) : (Fin (k + 1) → StdSimplex ℝ (Fin (k + 1))) →₀ ℤ :=
  single StdSimplex.single 1

lemma simplex_def (k : ℕ) : simplex k = single StdSimplex.single 1 := (rfl)

lemma map_affineMapMk_simplex {k : ℕ} (v : Fin (k + 1) → E) :
    map (StdSimplex.affineMapMk (R := ℝ) v) k (simplex k) = single v 1 := by
  rw [simplex, map_single]
  congr 1
  funext i
  simp only [Function.comp_apply, StdSimplex.affineMapMk_single]

end Subdivision

section Singular

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasCoproducts.{w} C] (R : C)
  {X Y : TopCat.{w}}

/-- The singular chains with coefficients in `R` of the affine chains of `Δᵐ` pushed forward
along a singular simplex `σ : Δᵐ → X`: a vertex tuple `v` is sent to the summand of the singular
simplex `σ ∘ StdSimplex.continuousAffineMapMk v`. -/
def singularChain {m : ℕ} (σ : C(StdSimplex ℝ (Fin (m + 1)), X)) (k : ℕ) :
    ((Fin (k + 1) → StdSimplex ℝ (Fin (m + 1))) →₀ ℤ) →ₗ[ℤ]
      (R ⟶ ((TopCat.toSSet.obj X).chainComplex R).X k) :=
  linearCombination ℤ fun v ↦ (TopCat.toSSet.obj X).ιChainComplex
    ((X.toSSetObjEquiv _).symm (σ.comp (StdSimplex.continuousAffineMapMk v)))

variable {R}

@[simp]
lemma singularChain_single {m : ℕ} (σ : C(StdSimplex ℝ (Fin (m + 1)), X)) {k : ℕ}
    (v : Fin (k + 1) → StdSimplex ℝ (Fin (m + 1))) (a : ℤ) :
    singularChain R σ k (single v a) = a • (TopCat.toSSet.obj X).ιChainComplex
      ((X.toSSetObjEquiv _).symm (σ.comp (StdSimplex.continuousAffineMapMk v))) := by
  simp only [singularChain, linearCombination_single]

/-- Pushing affine chains forward along a singular simplex commutes with the boundary. -/
lemma singularChain_boundary {m : ℕ} (σ : C(StdSimplex ℝ (Fin (m + 1)), X)) {k : ℕ}
    (c : (Fin (k + 2) → StdSimplex ℝ (Fin (m + 1))) →₀ ℤ) :
    singularChain R σ k (boundary _ k c) =
      singularChain R σ (k + 1) c ≫ ((TopCat.toSSet.obj X).chainComplex R).d (k + 1) k := by
  induction c using Finsupp.induction_linear with
  | zero => simp only [map_zero, zero_comp]
  | add c d hc hd => simp only [map_add, hc, hd, Preadditive.add_comp]
  | single v a =>
    simp only [boundary_single, Int.reduceNeg, map_sum, singularChain_single, mul_smul,
        Linear.smul_comp, SSet.ιChainComplex_d, TopCat.δ_toSSetObjEquiv_symm_comp_affineMapMk,
        Finset.smul_sum]

/-- Pushing an affine chain forward along a facet of a singular simplex is pushing its image
under the facet inclusion forward along the singular simplex. -/
lemma singularChain_δ {m : ℕ} (σ : TopCat.toSSet.obj X _⦋m + 1⦌) (j : Fin (m + 2)) {k : ℕ}
    (c : (Fin (k + 1) → StdSimplex ℝ (Fin (m + 1))) →₀ ℤ) :
    singularChain R (X.toSSetObjEquiv _ ((TopCat.toSSet.obj X).δ j σ)) k c =
      singularChain R (X.toSSetObjEquiv _ σ) k (map (StdSimplex.map j.succAbove) k c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add c d hc hd => simp only [map_add, hc, hd]
  | single v a =>
    simp only [singularChain_single, map_single]
    congr 1
    exact congrArg (TopCat.toSSet.obj X).ιChainComplex
      (TopCat.toSSetObjEquiv_symm_comp_affineMapMk_δ σ v j)

/-- Pushing the standard simplex forward along a singular simplex gives that singular simplex. -/
lemma singularChain_simplex {n : ℕ} (σ : TopCat.toSSet.obj X _⦋n⦌) :
    singularChain R (X.toSSetObjEquiv _ σ) n (simplex n) =
      (TopCat.toSSet.obj X).ιChainComplex σ := by
  rw [simplex, singularChain_single, one_smul]
  congr 1
  apply (X.toSSetObjEquiv _).injective
  ext z
  simp only [apply_symm_apply, ContinuousMap.comp_apply, StdSimplex.continuousAffineMapMk_apply,
      StdSimplex.affineMapMk_apply, StdSimplex.iConvexComb_single]

/-- Pushing the subdivision of an affine chain forward along a singular simplex gives the
barycentric subdivision of the pushed-forward chain. -/
lemma singularChain_subdivision {m : ℕ} (σ : C(StdSimplex ℝ (Fin (m + 1)), X)) {k : ℕ}
    (c : (Fin (k + 1) → StdSimplex ℝ (Fin (m + 1))) →₀ ℤ) :
    singularChain R σ k (subdivision _ k c) =
      singularChain R σ k c ≫ singularSubdivisionX R X k := by
  induction c using Finsupp.induction_linear with
  | zero => simp only [map_zero, zero_comp]
  | add c d hc hd => simp only [map_add, hc, hd, Preadditive.add_comp]
  | single v a =>
    have hv (π : Perm (Fin (k + 1))) :
        StdSimplex.continuousAffineMapMk (R := ℝ)
            (StdSimplex.affineMapMk (R := ℝ) v ∘ BarycentricSubdivision.vertex π) =
          (StdSimplex.continuousAffineMapMk v).comp
            (StdSimplex.continuousAffineMapMk (BarycentricSubdivision.vertex π)) := by
      ext x : 1
      simp only [StdSimplex.continuousAffineMapMk_apply, ← StdSimplex.comp_affineMapMk,
          ConvexSpace.AffineMap.comp_apply, Function.comp_apply, ContinuousMap.comp_apply]
    simp only [subdivision_single, map_sum, singularChain_single, hv, mul_smul, Linear.smul_comp,
        ιChainComplex_singularSubdivisionX, apply_symm_apply, ContinuousMap.comp_assoc,
        Units.smul_def, Finset.smul_sum]

/-- Pushing an iterated barycentric subdivision of an affine chain forward along a singular
simplex is the corresponding iterate of the singular subdivision operator. -/
lemma singularChain_subdivision_iterate {m k n : ℕ}
    (σ : C(StdSimplex ℝ (Fin (m + 1)), X))
    (c : (Fin (k + 1) → StdSimplex ℝ (Fin (m + 1))) →₀ ℤ) :
    singularChain R σ k ((subdivision _ k)^[n] c) =
      singularChain R σ k c ≫
        ((CategoryTheory.End.of (singularSubdivisionChainMap R X)) ^ n).asHom.f k := by
  induction n with
  | zero => simp only [Function.iterate_zero, id_eq, pow_zero, End.one_asHom,
      HomologicalComplex.id_f, Category.comp_id]
  | succ n ih =>
    rw [Function.iterate_succ_apply', singularChain_subdivision, ih, pow_succ']
    simp only [Category.assoc, End.mul_asHom, HomologicalComplex.comp_f,
        singularSubdivisionChainMap_f]

/-- Pushing the subdivision of the standard simplex forward along a singular simplex gives the
barycentric subdivision of that singular simplex. -/
lemma singularChain_subdivision_simplex {n : ℕ} (σ : TopCat.toSSet.obj X _⦋n⦌) :
    singularChain R (X.toSSetObjEquiv _ σ) n (subdivision _ n (simplex n)) =
      (TopCat.toSSet.obj X).ιChainComplex σ ≫ singularSubdivisionX R X n := by
  rw [singularChain_subdivision, singularChain_simplex]

/-- Pushing affine chains forward along a singular simplex commutes with continuous maps. -/
lemma singularChain_comp_map {m : ℕ} (σ : C(StdSimplex ℝ (Fin (m + 1)), X)) (f : X ⟶ Y) {k : ℕ}
    (c : (Fin (k + 1) → StdSimplex ℝ (Fin (m + 1))) →₀ ℤ) :
    singularChain R σ k c ≫ (SSet.chainComplexMap (TopCat.toSSet.map f) R).f k =
      singularChain R ((ConcreteCategory.hom f).comp σ) k c := by
  induction c using Finsupp.induction_linear with
  | zero => simp only [map_zero, zero_comp]
  | add c d hc hd => simp only [map_add, Preadditive.add_comp, hc, hd]
  | single v a => simp only [singularChain_single, Linear.smul_comp, SSet.ι_chainComplexMap_f,
      TopCat.toSSet_map_app_toSSetObjEquiv_symm, ContinuousMap.comp_assoc]

end Singular

end AffineChain

end TauCeti

end
end

end _Consolidated_022

-- Source: TauCeti.AlgebraicTopology.Singular.Subdivision.Homotopy
section _Consolidated_023

/-!
# Barycentric subdivision is chain homotopic to the identity

This file constructs the prism operator `P` of barycentric subdivision `S` and proves the chain
homotopy formula `∂ P + P ∂ = 1 - S`, first on affine chains and then on singular chains with
coefficients in an object `R` of a preadditive category with coproducts. On the standard simplex
`Δᵏ`, the operator is given by Hatcher's recursion `P Δᵏ = b · (Δᵏ - S Δᵏ - P ∂Δᵏ)`, where `b` is
the cone from the barycenter of `Δᵏ`; it is extended to all affine chains, and to singular chains,
by naturality. Consequently barycentric subdivision induces the identity on singular homology.
This is the step of the small-chains theorem that replaces a singular chain by its iterated
subdivision without changing its homology class.

## Main definitions and results

* `TauCeti.AffineChain.prism`: the prism operator on affine chains in a convex space, with
  `TauCeti.AffineChain.boundary_prism_add_prism_boundary`: `∂ (P c) + P (∂ c) = c - S c`.
* `TauCeti.singularPrismX`: the prism operator on singular chains, natural in the space
  (`TauCeti.singularPrismX_naturality`).
* `TauCeti.singularSubdivisionHomotopy`: the chain homotopy from the identity of the singular chain
  complex to its barycentric subdivision.
* `TauCeti.homologyMap_singularSubdivisionChainMap`: barycentric subdivision induces the identity
  on singular homology.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.1, proof of Proposition 2.21, step (2).

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits Convexity Simplicial Equiv AlgebraicTopology Finsupp

universe w v u

namespace TauCeti

namespace AffineChain

variable {E F : Type*}

section Prism

variable [ConvexSpace ℝ E] [ConvexSpace ℝ F]

/-- The prism operator on the standard simplex, defined by Hatcher's recursion
`P Δᵏ = b · (Δᵏ - S Δᵏ - P ∂Δᵏ)`, where `b` is the barycenter of `Δᵏ`, `S` is the barycentric
subdivision and `P ∂Δᵏ` is computed from `P Δᵏ⁻¹` through the facet inclusions. -/
def prismModel (k : ℕ) : (Fin (k + 2) → StdSimplex ℝ (Fin (k + 1))) →₀ ℤ :=
  match k with
  | 0 => 0
  | k + 1 => cone StdSimplex.barycenter (k + 1) (simplex (k + 1) -
      subdivision _ (k + 1) (simplex (k + 1)) -
      ∑ j : Fin (k + 2), ((-1 : ℤ) ^ (j : ℕ)) • map (StdSimplex.map j.succAbove) (k + 1)
        (prismModel k))

variable (E) in
/-- The prism operator on affine chains: a vertex tuple `v` is sent to the image of the prism
operator of the standard simplex under the affine map with vertices `v`. It is a chain homotopy
between the identity and the barycentric subdivision
(`TauCeti.AffineChain.boundary_prism_add_prism_boundary`). -/
def prism (k : ℕ) : ((Fin (k + 1) → E) →₀ ℤ) →ₗ[ℤ] ((Fin (k + 2) → E) →₀ ℤ) :=
  linearCombination ℤ fun v ↦ map (StdSimplex.affineMapMk (R := ℝ) v) (k + 1) (prismModel k)

@[simp]
lemma prism_single {k : ℕ} (v : Fin (k + 1) → E) (a : ℤ) :
    prism E k (single v a) =
      a • map (StdSimplex.affineMapMk (R := ℝ) v) (k + 1) (prismModel k) := by
  simp only [prism, linearCombination_single]

lemma prism_simplex (k : ℕ) : prism _ k (simplex k) = prismModel k := by
  have : ⇑(StdSimplex.affineMapMk (R := ℝ) (StdSimplex.single : Fin (k + 1) → _)) = id := by
    funext x
    simp only [StdSimplex.affineMapMk_apply, StdSimplex.iConvexComb_single, id_eq]
  rw [simplex_def, prism_single, this, map_id, one_smul, LinearMap.id_apply]

lemma prism_boundary_simplex (k : ℕ) :
    prism _ k (boundary _ k (simplex (k + 1))) = ∑ j : Fin (k + 2),
      ((-1 : ℤ) ^ (j : ℕ)) • map (StdSimplex.map j.succAbove) (k + 1) (prismModel k) := by
  rw [simplex_def, boundary_single, map_sum]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  have : ⇑(StdSimplex.affineMapMk (R := ℝ)
      ((StdSimplex.single : Fin (k + 2) → _) ∘ j.succAbove)) = StdSimplex.map j.succAbove := by
    funext x
    rw [StdSimplex.affineMapMk_apply, ← StdSimplex.iConvexComb_single (StdSimplex.map _ x),
      iConvexComb_map]
    rfl
  rw [one_mul, prism_single, this]

/-- The prism operator is natural under affine maps. -/
lemma map_prism (f : ConvexSpace.AffineMap ℝ E F) {k : ℕ} (c : (Fin (k + 1) → E) →₀ ℤ) :
    map f (k + 1) (prism E k c) = prism F k (map f k c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add c d hc hd => simp only [map_add, hc, hd]
  | single v a =>
    simp only [prism_single, map_single, map_zsmul, ← LinearMap.comp_apply, ← map_comp,
      ← StdSimplex.comp_affineMapMk]
    rfl

@[simp]
lemma prism_zero : prism E 0 = 0 := by
  refine lhom_ext' fun v ↦ LinearMap.ext_ring ?_
  simp only [Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, lsingle_apply, prism_single,
      prismModel, map_zero, smul_zero, LinearMap.zero_comp, LinearMap.zero_apply]

@[simp]
lemma prismModel_zero : prismModel 0 = 0 := by
  rw [prismModel]

lemma prismModel_succ (k : ℕ) : prismModel (k + 1) = cone StdSimplex.barycenter (k + 1)
    (simplex (k + 1) - subdivision _ (k + 1) (simplex (k + 1)) -
      prism _ k (boundary _ k (simplex (k + 1)))) := by
  rw [prism_boundary_simplex, prismModel]

/-- The chain homotopy formula on the standard simplex, assuming it in the degree below. -/
private lemma boundary_prism_add_prism_boundary_simplex_of (k : ℕ)
    (hk : boundary _ k (prism _ k (boundary _ k (simplex (k + 1)))) =
      boundary _ k (simplex (k + 1)) - subdivision _ k (boundary _ k (simplex (k + 1)))) :
    boundary _ (k + 1) (prism _ (k + 1) (simplex (k + 1))) +
        prism _ k (boundary _ k (simplex (k + 1))) =
      simplex (k + 1) - subdivision _ (k + 1) (simplex (k + 1)) := by
  have hc : boundary _ k (simplex (k + 1) - subdivision _ (k + 1) (simplex (k + 1)) -
      prism _ k (boundary _ k (simplex (k + 1)))) = 0 := by
    rw [map_sub, map_sub, hk, ← LinearMap.comp_apply (boundary _ k) (subdivision _ (k + 1)),
      boundary_subdivision, LinearMap.comp_apply, sub_self]
  rw [prism_simplex, prismModel_succ, boundary_cone, hc, map_zero, sub_zero, sub_add_cancel]

/-- The chain homotopy formula for all affine chains follows from the case of the standard
simplex by naturality under affine maps. -/
private lemma boundary_prism_add_prism_boundary_of (k : ℕ)
    (h : boundary _ (k + 1) (prism _ (k + 1) (simplex (k + 1))) +
        prism _ k (boundary _ k (simplex (k + 1))) =
      simplex (k + 1) - subdivision _ (k + 1) (simplex (k + 1)))
    (c : (Fin (k + 2) → E) →₀ ℤ) :
    boundary E (k + 1) (prism E (k + 1) c) + prism E k (boundary E k c) =
      c - subdivision E (k + 1) c := by
  induction c using Finsupp.induction_linear with
  | zero => simp only [map_zero, add_zero, sub_self]
  | add c d hc hd => simp only [map_add]; rw [← sub_add_sub_comm, ← hc, ← hd]; abel
  | single v a =>
    rw [← smul_single_one, map_zsmul, map_zsmul, map_zsmul, map_zsmul, map_zsmul, ← smul_add,
      ← smul_sub, ← map_affineMapMk_simplex, ← map_prism, ← map_boundary,
      ← map_boundary, ← map_prism, ← map_subdivision, ← map_add, ← map_sub, h]

/-- The chain homotopy formula on the standard simplex, by induction on the degree. -/
private lemma boundary_prism_add_prism_boundary_simplex (k : ℕ) :
    boundary _ (k + 1) (prism _ (k + 1) (simplex (k + 1))) +
        prism _ k (boundary _ k (simplex (k + 1))) =
      simplex (k + 1) - subdivision _ (k + 1) (simplex (k + 1)) := by
  induction k with
  | zero =>
    refine boundary_prism_add_prism_boundary_simplex_of 0 ?_
    simp only [Nat.reduceAdd, prism_zero, LinearMap.zero_apply, map_zero, subdivision_zero,
        LinearMap.id_coe, id_eq, sub_self]
  | succ k ih =>
    refine boundary_prism_add_prism_boundary_simplex_of (k + 1) ?_
    have := boundary_prism_add_prism_boundary_of k ih (boundary _ (k + 1) (simplex (k + 2)))
    rw [← LinearMap.comp_apply (boundary _ k) (boundary _ (k + 1)), boundary_boundary,
      LinearMap.zero_apply, map_zero, add_zero] at this
    exact this

/-- **The prism operator is a chain homotopy from the identity to the barycentric subdivision.**
For an affine chain `c` of positive degree, `∂ (P c) + P (∂ c) = c - S c`. -/
theorem boundary_prism_add_prism_boundary (k : ℕ) (c : (Fin (k + 2) → E) →₀ ℤ) :
    boundary E (k + 1) (prism E (k + 1) c) + prism E k (boundary E k c) =
      c - subdivision E (k + 1) c :=
  boundary_prism_add_prism_boundary_of k (boundary_prism_add_prism_boundary_simplex k) c

end Prism

end AffineChain


open AffineChain

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasCoproducts.{w} C] (R : C)
  (X : TopCat.{w})

/-- The prism operator on singular `n`-chains of `X` with coefficients in `R`: the summand of a
singular simplex `σ` is sent to the push-forward along `σ` of the prism operator of the standard
simplex. -/
def singularPrismX (n : ℕ) :
    ((TopCat.toSSet.obj X).chainComplex R).X n ⟶ ((TopCat.toSSet.obj X).chainComplex R).X (n + 1) :=
  Cofan.IsColimit.desc ((TopCat.toSSet.obj X).isColimitChainComplexXCofan R n) fun σ ↦
    singularChain R (X.toSSetObjEquiv _ σ) (n + 1) (prismModel n)

variable {R X} in
@[reassoc (attr := simp)]
lemma ιChainComplex_singularPrismX {n : ℕ} (σ : TopCat.toSSet.obj X _⦋n⦌) :
    (TopCat.toSSet.obj X).ιChainComplex σ ≫ singularPrismX R X n =
      singularChain R (X.toSSetObjEquiv _ σ) (n + 1) (prismModel n) :=
  Cofan.IsColimit.fac _ _ σ

/-- The singular prism operator vanishes on `0`-chains. -/
@[simp]
lemma singularPrismX_zero : singularPrismX R X 0 = 0 := by
  ext σ
  simp only [Nat.reduceAdd, ιChainComplex_singularPrismX, prismModel_zero, map_zero, comp_zero]

/-- The prism operator is natural in the space. -/
@[reassoc]
lemma singularPrismX_naturality {Y : TopCat.{w}} (f : X ⟶ Y) (n : ℕ) :
    (SSet.chainComplexMap (TopCat.toSSet.map f) R).f n ≫ singularPrismX R Y n =
      singularPrismX R X n ≫ (SSet.chainComplexMap (TopCat.toSSet.map f) R).f (n + 1) := by
  ext σ
  simp only [SSet.ι_chainComplexMap_f_assoc, ιChainComplex_singularPrismX,
      TopCat.toSSetObjEquiv_toSSet_map_app, ιChainComplex_singularPrismX_assoc,
      singularChain_comp_map]

/-- The chain homotopy formula for the singular prism operator in positive degrees:
`∂ P + P ∂ = 1 - S`. -/
lemma singularPrismX_boundary_add_boundary_singularPrismX (n : ℕ) :
    ((TopCat.toSSet.obj X).chainComplex R).d (n + 1) n ≫ singularPrismX R X n +
        singularPrismX R X (n + 1) ≫ ((TopCat.toSSet.obj X).chainComplex R).d (n + 2) (n + 1) =
      𝟙 _ - singularSubdivisionX R X (n + 1) := by
  ext σ
  have h := congrArg (singularChain R (X.toSSetObjEquiv _ σ) (n + 1))
    (boundary_prism_add_prism_boundary (E := StdSimplex ℝ (Fin (n + 2))) n (simplex (n + 1)))
  rw [map_add, map_sub, singularChain_boundary, prism_simplex, singularChain_simplex,
    singularChain_subdivision_simplex, prism_boundary_simplex] at h
  simp only [Preadditive.comp_add, Preadditive.comp_sub, Category.comp_id,
    ιChainComplex_singularPrismX_assoc, SSet.ιChainComplex_d_assoc, Preadditive.sum_comp,
    Preadditive.zsmul_comp, ιChainComplex_singularPrismX, singularChain_δ]
  rw [← h, map_sum]
  simp only [map_zsmul]
  exact add_comm _ _

/-- **Barycentric subdivision is chain homotopic to the identity.** The singular prism operator
is a chain homotopy from the identity of the singular chain complex of `X` with coefficients in
`R` to its barycentric subdivision. -/
def singularSubdivisionHomotopy : Homotopy (𝟙 _) (singularSubdivisionChainMap R X) :=
  Homotopy.equivSubZero.symm <| Homotopy.mkChainComplex _ (singularPrismX R X) (by simp)
    fun n ↦ by simp only [HomologicalComplex.sub_f_apply, HomologicalComplex.id_f,
        singularSubdivisionChainMap_f, singularPrismX_boundary_add_boundary_singularPrismX]

@[simp]
lemma singularSubdivisionHomotopy_hom (n : ℕ) :
    (singularSubdivisionHomotopy R X).hom n (n + 1) = singularPrismX R X n :=
  Homotopy.mkChainComplex_hom_succ _ _ _ _ n

/-- Barycentric subdivision induces the identity on singular homology. -/
@[simp]
lemma homologyMap_singularSubdivisionChainMap [CategoryWithHomology C] (n : ℕ) :
    HomologicalComplex.homologyMap (singularSubdivisionChainMap R X) n = 𝟙 _ := by
  rw [← (singularSubdivisionHomotopy R X).homologyMap_eq n, HomologicalComplex.homologyMap_id]

end TauCeti

end
end

end _Consolidated_023

-- Source: TauCeti.AlgebraicTopology.Singular.Subdivision.Small.Basic
section _Consolidated_024

/-!
# Iterated barycentric subdivision produces small simplices

Points of the standard simplex `StdSimplex ℝ N` on a finite type `N` are measured by their weight
vectors `⇑w.weights : N → ℝ` with the sup metric, which induces the topology of the simplex. If the
vertices of an affine `k`-simplex are pairwise at distance at most `d`, then the vertices of each
simplex of its barycentric subdivision are pairwise at distance at most `k / (k + 1) * d`: they
are the barycenters of a decreasing chain of faces, and the barycenter of a face with at most
`k + 1` vertices lies within `k / (k + 1) * d` of each of its vertices. Since all points of the
simplex are at distance at most `1`, the vertex tuples of the `n`-fold iterated subdivision of any
affine `k`-chain are pairwise at distance at most `(k / (k + 1)) ^ n`.

Combined with the Lebesgue number lemma, this shows that for every open cover `U` of a space `X`
and every singular simplex `σ : Δᵐ → X`, all affine simplices of a sufficiently fine iterated
subdivision are carried by `σ` into a single member of `U`. Since pushing affine chains forward
along `σ` intertwines their subdivision with the barycentric subdivision of singular chains
(`TauCeti.AffineChain.singularChain_subdivision`), this is the statement that every singular
simplex becomes subordinate to `U` after sufficiently many barycentric subdivisions.

## Main results

* `TauCeti.BarycentricSubdivision.dist_weights_affineMapMk_vertex_le_of_le`: vertices indexed by
  `i ≤ j` satisfy the finer bound `(j - i) / (k + 1 - i) * d`.
* `TauCeti.BarycentricSubdivision.dist_weights_affineMapMk_vertex_le`: subdivision shrinks the
  distances between the vertices of an affine simplex by the factor `k / (k + 1)`.
* `TauCeti.AffineChain.dist_weights_le_of_mem_support_subdivision_iterate`: the vertex tuples of the
  `n`-fold subdivision of an affine `k`-chain are pairwise at distance at most `(k / (k + 1)) ^ n`.
* `ContinuousMap.exists_pos_forall_range_subset_of_dist_weights_lt`: a Lebesgue number for an
  open cover pulled back along a singular simplex, bounding the distances between vertices.
* `ContinuousMap.exists_forall_mem_support_subdivision_iterate_range_subset`: every affine
  simplex of a sufficiently fine iterated subdivision is carried into a member of the cover.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.1, proof of Proposition 2.21, steps (2) and (4).

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open Convexity Equiv Finset Metric

namespace TauCeti

variable {N : Type*} [Fintype N]

namespace BarycentricSubdivision

/-- The distance between subdivision vertices indexed by `i ≤ j` is bounded by
`(j - i) / (k + 1 - i)` times the original diameter bound. -/
theorem dist_weights_affineMapMk_vertex_le_of_le {k : ℕ}
    (v : Fin (k + 1) → StdSimplex ℝ N) {d : ℝ}
    (hd : ∀ i j, dist ⇑(v i).weights ⇑(v j).weights ≤ d) (π : Perm (Fin (k + 1)))
    {i j : Fin (k + 1)} (hij : i ≤ j) :
    dist ⇑(StdSimplex.affineMapMk (R := ℝ) v (vertex π j)).weights
        ⇑(StdSimplex.affineMapMk (R := ℝ) v (vertex π i)).weights ≤
      ((j : ℝ) - i) / (k + 1 - i) * d := by
  -- These vertices are centroids of faces of sizes `k + 1 - j` and `k + 1 - i`.
  rw [vertex_def, vertex_def, StdSimplex.weights_affineMapMk_subBarycenter,
    StdSimplex.weights_affineMapMk_subBarycenter]
  have h := dist_centroid_centroid_le_of_subset (fun a _ b _ ↦ hd a b)
    (map_subset_map.2 (Ici_subset_Ici.2 hij)) (nonempty_Ici.map (f := π.toEmbedding))
  simp only [card_map, Fin.card_Ici, Nat.cast_sub (Nat.le_of_lt i.is_lt),
    Nat.cast_sub (Nat.le_of_lt j.is_lt), Nat.cast_add, Nat.cast_one] at h
  have hpos : (0 : ℝ) < k + 1 - i := sub_pos.mpr (by exact_mod_cast i.is_lt)
  have heq : (1 : ℝ) - (k + 1 - j) / (k + 1 - i) = (j - i) / (k + 1 - i) := by
    field_simp
    ring
  rwa [heq] at h

/-- **Barycentric subdivision shrinks simplices.** If the vertices of an affine `k`-simplex in a
standard simplex are pairwise at distance at most `d`, then so are the vertices of each simplex of
its barycentric subdivision, up to the factor `k / (k + 1)`. -/
theorem dist_weights_affineMapMk_vertex_le {k : ℕ} (v : Fin (k + 1) → StdSimplex ℝ N) {d : ℝ}
    (hd : ∀ i j, dist ⇑(v i).weights ⇑(v j).weights ≤ d) (π : Perm (Fin (k + 1)))
    (i j : Fin (k + 1)) :
    dist ⇑(StdSimplex.affineMapMk (R := ℝ) v (vertex π i)).weights
        ⇑(StdSimplex.affineMapMk (R := ℝ) v (vertex π j)).weights ≤ k / (k + 1) * d := by
  have hd₀ : 0 ≤ d := (dist_nonneg).trans (hd 0 0)
  -- The vertices are barycenters of the decreasing chain of faces `π '' [i, k]`.
  have key {i j : Fin (k + 1)} (hij : i ≤ j) :
      dist ⇑(StdSimplex.affineMapMk (R := ℝ) v (vertex π j)).weights
          ⇑(StdSimplex.affineMapMk (R := ℝ) v (vertex π i)).weights ≤ k / (k + 1) * d := by
    refine (dist_weights_affineMapMk_vertex_le_of_le v hd π hij).trans ?_
    apply mul_le_mul_of_nonneg_right _ hd₀
    have hi : (i : ℝ) < k + 1 := by exact_mod_cast i.is_lt
    have hj : (j : ℝ) ≤ k := by exact_mod_cast j.is_le
    have hi₀ : (0 : ℝ) ≤ i := by positivity
    apply (div_le_div_iff₀ (sub_pos.mpr hi) (by positivity)).mpr
    nlinarith [mul_nonneg (sub_nonneg.mpr hj) (show (0 : ℝ) ≤ k + 1 by positivity)]
  rcases le_total i j with h | h
  · rw [dist_comm]
    exact key h
  · exact key h

end BarycentricSubdivision

namespace AffineChain

/-- If the vertex tuples in the support of an affine `k`-chain are pairwise at distance at most
`d`, then those of its barycentric subdivision are pairwise at distance at most
`k / (k + 1) * d`. -/
theorem dist_weights_le_of_mem_support_subdivision {k : ℕ}
    {c : (Fin (k + 1) → StdSimplex ℝ N) →₀ ℤ} {d : ℝ}
    (hc : ∀ v ∈ c.support, ∀ i j, dist ⇑(v i).weights ⇑(v j).weights ≤ d)
    {u : Fin (k + 1) → StdSimplex ℝ N} (hu : u ∈ (subdivision _ k c).support) (i j : Fin (k + 1)) :
    dist ⇑(u i).weights ⇑(u j).weights ≤ k / (k + 1) * d := by
  classical
  rw [← c.sum_single, map_finsuppSum] at hu
  obtain ⟨v, hv, hu⟩ := mem_biUnion.1 (Finsupp.support_sum hu)
  rw [subdivision_single] at hu
  obtain ⟨π, -, hπ⟩ := mem_biUnion.1 (Finsupp.support_finsetSum hu)
  obtain rfl := mem_singleton.1 (Finsupp.support_single_subset hπ)
  exact BarycentricSubdivision.dist_weights_affineMapMk_vertex_le v (hc v hv) π i j

/-- The vertex tuples of the `n`-fold barycentric subdivision of an affine `k`-chain in a standard
simplex are pairwise at distance at most `(k / (k + 1)) ^ n`. -/
theorem dist_weights_le_of_mem_support_subdivision_iterate {k n : ℕ}
    {c : (Fin (k + 1) → StdSimplex ℝ N) →₀ ℤ} {u : Fin (k + 1) → StdSimplex ℝ N}
    (hu : u ∈ ((subdivision _ k)^[n] c).support) (i j : Fin (k + 1)) :
    dist ⇑(u i).weights ⇑(u j).weights ≤ ((k : ℝ) / (k + 1)) ^ n := by
  induction n generalizing u i j with
  | zero =>
    rw [pow_zero]
    exact (dist_le_diam_of_mem (StdSimplex.isBounded_range_toFun_comp_weights N)
      ⟨u i, rfl⟩ ⟨u j, rfl⟩).trans (StdSimplex.diam_range_toFun_comp_weights_subset_closedBall N)
  | succ n ih =>
    rw [Function.iterate_succ_apply'] at hu
    rw [pow_succ']
    exact dist_weights_le_of_mem_support_subdivision (fun v hv ↦ ih hv) hu i j

end AffineChain

end TauCeti

namespace ContinuousMap

variable {N : Type*} [Fintype N] {X : Type*} [TopologicalSpace X]

/-- **Lebesgue number of a singular simplex.** For an open cover `U` of `X` and a singular
simplex `σ : StdSimplex ℝ N → X`, there is `δ > 0` such that every affine simplex whose vertices
are pairwise at distance less than `δ` is carried by `σ` into a single member of `U`. -/
theorem exists_pos_forall_range_subset_of_dist_weights_lt (σ : C(StdSimplex ℝ N, X))
    {ι : Type*} {U : ι → Set X} (hU : ∀ i, IsOpen (U i)) (hcov : ⋃ i, U i = Set.univ) :
    ∃ δ > 0, ∀ {k : ℕ} (v : Fin (k + 1) → StdSimplex ℝ N),
      (∀ i j, dist ⇑(v i).weights ⇑(v j).weights < δ) →
        ∃ i, Set.range (σ.comp (StdSimplex.continuousAffineMapMk v)) ⊆ U i := by
  have hemb := StdSimplex.isEmbedding_toFun_comp_weights ℝ N
  -- Extend the pulled-back cover of the simplex to an open cover of its image in `N → ℝ`.
  choose V hV hσV using fun i ↦ hemb.isInducing.isOpen_iff.1 ((hU i).preimage σ.continuous)
  have hcover : Set.range (fun w : StdSimplex ℝ N ↦ ⇑w.weights) ⊆ ⋃ i, V i := by
    rintro _ ⟨w, rfl⟩
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (hcov.symm ▸ Set.mem_univ (σ w))
    have hw : w ∈ (fun t : StdSimplex ℝ N ↦ ⇑t.weights) ⁻¹' V i := by
      rw [hσV i]
      exact hi
    exact Set.mem_iUnion.2 ⟨i, hw⟩
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric (isCompact_range hemb.continuous) hV
    hcover
  refine ⟨δ, hδ, fun {k} v hv ↦ ?_⟩
  obtain ⟨i, hi⟩ := hball _ ⟨v 0, rfl⟩
  refine ⟨i, ?_⟩
  rintro _ ⟨w, rfl⟩
  -- Every point of the affine simplex lies within the largest distance to the vertex `v 0`.
  have hr : univ.sup' univ_nonempty (fun m ↦ dist ⇑(v m).weights ⇑(v 0).weights) < δ :=
    (sup'_lt_iff _).2 fun m _ ↦ hv m 0
  have hw : StdSimplex.affineMapMk (R := ℝ) v w ∈ σ ⁻¹' U i := by
    rw [← hσV i]
    exact hi (mem_ball.2 ((StdSimplex.dist_weights_affineMapMk_le v
      (fun m ↦ le_sup' (fun m ↦ dist ⇑(v m).weights ⇑(v 0).weights) (mem_univ m)) w).trans_lt hr))
  simpa only [comp_apply, StdSimplex.continuousAffineMapMk_apply, Set.mem_preimage] using hw

end ContinuousMap

namespace ContinuousMap

open TauCeti.AffineChain

variable {N : Type*} [Finite N] {X : Type*} [TopologicalSpace X]

/-- **Iterated subdivision is eventually subordinate to an open cover.** For an open cover `U` of
`X`, a singular simplex `σ : StdSimplex ℝ N → X` and a dimension `k`, there is `n₀` such that for
all `n ≥ n₀` and every affine `k`-chain `c`, each affine simplex of the `n`-fold barycentric
subdivision of `c` is carried by `σ` into a single member of `U`. -/
theorem exists_forall_mem_support_subdivision_iterate_range_subset (σ : C(StdSimplex ℝ N, X))
    {ι : Type*} {U : ι → Set X} (hU : ∀ i, IsOpen (U i)) (hcov : ⋃ i, U i = Set.univ) (k : ℕ) :
    ∃ n₀, ∀ n ≥ n₀, ∀ (c : (Fin (k + 1) → StdSimplex ℝ N) →₀ ℤ),
      ∀ u ∈ ((subdivision _ k)^[n] c).support,
        ∃ i, Set.range (σ.comp (StdSimplex.continuousAffineMapMk u)) ⊆ U i := by
  have := Fintype.ofFinite N
  obtain ⟨δ, hδ, hsmall⟩ := σ.exists_pos_forall_range_subset_of_dist_weights_lt hU hcov
  have hq₀ : (0 : ℝ) ≤ k / (k + 1) := by positivity
  have hq₁ : (k : ℝ) / (k + 1) < 1 := (div_lt_one (by positivity)).2 (lt_add_one _)
  obtain ⟨n₀, hn₀⟩ := exists_pow_lt_of_lt_one hδ hq₁
  refine ⟨n₀, fun n hn c u hu ↦ hsmall u fun i j ↦ ?_⟩
  exact ((dist_weights_le_of_mem_support_subdivision_iterate hu i j).trans
    (pow_le_pow_of_le_one hq₀ hq₁.le hn)).trans_lt hn₀

end ContinuousMap

end
end

end _Consolidated_024

-- Source: TauCeti.AlgebraicTopology.Singular.Subdivision.Small.Chains
section _Consolidated_025

/-!
# Singular chains subordinate to an open cover

A singular simplex is *small* for a family of subsets when its image is contained in one member
of the family. Small simplices form a subcomplex of the singular simplicial set: every face and
degeneracy of a small simplex is still small. Applying Mathlib's simplicial chain-complex functor
therefore gives the complex of chains subordinate to the family, together with its canonical
inclusion into singular chains.

For an open cover, sufficiently fine barycentric subdivision of each singular simplex factors
through this inclusion. This is the chain-level smallness statement used to construct the
small-chain equivalence and prove excision.

## Main definitions and results

* `TopCat.smallSingularSubcomplex`: the subcomplex of singular simplices whose image lies in one
  member of a family of subsets.
* `TopCat.smallSingularSubcomplexMap`: a covered map restricts to the small subcomplexes.
* `TopCat.preimage_smallSingularSubcomplex`: the preimage of a small subcomplex along a map is
  the small subcomplex of the preimage family.
* `TopCat.toSmallSingularSubcomplex`: the singular simplicial set of a subset of a member of the
  family maps into the small subcomplex.
* `TauCeti.AffineChain.smallSingularChain`: push affine chains forward along a small simplex
  with values in the small-chain complex.
* `TauCeti.AffineChain.exists_singularChain_small_factor`: a pushed-forward affine chain supported
  on small simplices factors through the small-chain complex.
* `TauCeti.exists_iterate_singularSubdivision_factor_small`: a sufficiently fine subdivision of
  any singular simplex factors through the small-chain inclusion.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.1, proof of Proposition 2.21, step (4).

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits Convexity Simplicial AlgebraicTopology Finsupp

universe w v u

namespace TopCat

variable (X : TopCat.{w}) {ι : Type*}

/-- The subcomplex of the singular simplicial set consisting of the simplices whose image is
contained in one member of the family `U`. No covering or openness hypothesis is needed for the
definition. -/
def smallSingularSubcomplex (U : ι → Set X) : (TopCat.toSSet.obj X).Subcomplex where
  obj n := {σ | ∃ i, Set.range (X.toSSetObjEquiv n σ) ⊆ U i}
  map f σ := by
    rintro ⟨i, hi⟩
    refine ⟨i, ?_⟩
    rintro _ ⟨z, rfl⟩
    exact hi ⟨StdSimplex.map f.unop z,
      (TopCat.toSSetObjEquiv_naturality_apply f.unop σ z).symm⟩

@[simp]
lemma mem_smallSingularSubcomplex_iff (U : ι → Set X) {n : SimplexCategoryᵒᵖ}
    (σ : (TopCat.toSSet.obj X).obj n) :
    σ ∈ (X.smallSingularSubcomplex U).obj n ↔
      ∃ i, Set.range (X.toSSetObjEquiv n σ) ⊆ U i :=
  Iff.rfl

variable {X} {κ : Type*} {Y : TopCat.{w}} (U : ι → Set X) (V : κ → Set Y)

/-- A map carrying each member of one family into a member of another restricts to a map of the
corresponding small singular subcomplexes. -/
def smallSingularSubcomplexMap (f : X ⟶ Y) (r : ι → κ)
    (hf : ∀ i, Set.MapsTo f (U i) (V (r i))) :
    (X.smallSingularSubcomplex U : SSet) ⟶ (Y.smallSingularSubcomplex V : SSet) :=
  SSet.Subcomplex.lift
    ((X.smallSingularSubcomplex U).ι ≫ TopCat.toSSet.map f) (by
      rintro n _ ⟨σ, rfl⟩
      rw [mem_smallSingularSubcomplex_iff]
      obtain ⟨i, hi⟩ := σ.property
      refine ⟨r i, ?_⟩
      rintro _ ⟨z, rfl⟩
      exact hf i (hi ⟨z, rfl⟩))

@[reassoc (attr := simp)]
lemma smallSingularSubcomplexMap_ι (f : X ⟶ Y) (r : ι → κ)
    (hf : ∀ i, Set.MapsTo f (U i) (V (r i))) :
    X.smallSingularSubcomplexMap U V f r hf ≫ (Y.smallSingularSubcomplex V).ι =
      (X.smallSingularSubcomplex U).ι ≫ TopCat.toSSet.map f :=
  SSet.Subcomplex.lift_ι _ _

@[simp]
lemma smallSingularSubcomplexMap_id :
    X.smallSingularSubcomplexMap U U (𝟙 X) id (fun i ↦ Set.mapsTo_id (U i)) = 𝟙 _ := by
  ext n σ
  rfl

/-- The preimage of the small singular subcomplex of a family along a continuous map is the small
singular subcomplex of the preimage family. -/
@[simp]
lemma preimage_smallSingularSubcomplex (f : Y ⟶ X) :
    (X.smallSingularSubcomplex U).preimage (TopCat.toSSet.map f) =
      Y.smallSingularSubcomplex (fun i ↦ f ⁻¹' U i) := by
  ext n σ
  simp only [SSet.Subcomplex.preimage_obj, Set.mem_preimage, mem_smallSingularSubcomplex_iff,
      TauCeti.TopCat.toSSetObjEquiv_toSSet_map_app, ContinuousMap.coe_comp, Set.range_comp,
      Set.image_subset_iff]

/-- The singular simplicial set of a subset `S` contained in a member `U i` of the family maps into
the small singular subcomplex of the family: every singular simplex of `S` is small. -/
def toSmallSingularSubcomplex {S : Set X} {i : ι} (h : S ⊆ U i) :
    TopCat.toSSet.obj (TopCat.of S) ⟶ (X.smallSingularSubcomplex U : SSet) :=
  SSet.Subcomplex.lift (TopCat.toSSet.map (TopCat.ofHom (ContinuousMap.subtypeVal S))) (by
    rintro n _ ⟨σ, rfl⟩
    rw [mem_smallSingularSubcomplex_iff, TauCeti.TopCat.toSSetObjEquiv_toSSet_map_app,
      ContinuousMap.coe_comp, Set.range_comp]
    exact ⟨i, (Set.image_subset_range _ _).trans fun _ ⟨x, hx⟩ ↦ hx ▸ h x.2⟩)

@[reassoc (attr := simp)]
lemma toSmallSingularSubcomplex_ι {S : Set X} {i : ι} (h : S ⊆ U i) :
    toSmallSingularSubcomplex U h ≫ (X.smallSingularSubcomplex U).ι =
      TopCat.toSSet.map (TopCat.ofHom (ContinuousMap.subtypeVal S)) :=
  SSet.Subcomplex.lift_ι _ _

@[simp]
lemma toSmallSingularSubcomplex_app_coe {S : Set X} {i : ι} (h : S ⊆ U i) {n : SimplexCategoryᵒᵖ}
    (σ : (TopCat.toSSet.obj (TopCat.of S)).obj n) :
    dsimp% ((toSmallSingularSubcomplex U h).app n σ).val =
      (TopCat.toSSet.map (TopCat.ofHom (ContinuousMap.subtypeVal S))).app n σ :=
  SSet.Subcomplex.lift_app_coe _ _ _

variable {μ : Type*} {Z : TopCat.{w}} (W : μ → Set Z)

/-- Restriction of covered maps to small singular subcomplexes respects composition. -/
lemma smallSingularSubcomplexMap_comp (f : X ⟶ Y) (g : Y ⟶ Z) (r : ι → κ) (s : κ → μ)
    (hf : ∀ i, Set.MapsTo f (U i) (V (r i)))
    (hg : ∀ j, Set.MapsTo g (V j) (W (s j))) :
    X.smallSingularSubcomplexMap U W (f ≫ g) (s ∘ r) (fun i ↦ (hg (r i)).comp (hf i)) =
      X.smallSingularSubcomplexMap U V f r hf ≫
        Y.smallSingularSubcomplexMap V W g s hg := by
  ext n σ
  rfl

end TopCat

namespace TauCeti

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasCoproducts.{w} C] (R : C)
  {X : TopCat.{w}} {ι : Type*} (U : ι → Set X)

namespace AffineChain

/-- Pushing forward an affine chain supported on simplices subordinate to `U` factors through
the chain complex of the small singular subcomplex. -/
theorem exists_singularChain_small_factor {m k : ℕ}
    (σ : C(StdSimplex ℝ (Fin (m + 1)), X))
    (c : (Fin (k + 1) → StdSimplex ℝ (Fin (m + 1))) →₀ ℤ)
    (hc : ∀ v ∈ c.support, ∃ i,
      Set.range (σ.comp (StdSimplex.continuousAffineMapMk v)) ⊆ U i) :
    ∃ f : R ⟶ ((X.smallSingularSubcomplex U : SSet).chainComplex R).X k,
      f ≫ (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f k =
        singularChain R σ k c := by
  classical
  have hsing : singularChain R σ k c =
      ∑ v : {v // v ∈ c.support}, c v • (TopCat.toSSet.obj X).ιChainComplex
        ((X.toSSetObjEquiv _).symm (σ.comp (StdSimplex.continuousAffineMapMk v))) := by
    calc
      _ = singularChain R σ k (c.sum fun v a ↦ single v a) := by rw [c.sum_single]
      _ = c.sum fun v a ↦ a • (TopCat.toSSet.obj X).ιChainComplex
          ((X.toSSetObjEquiv _).symm (σ.comp (StdSimplex.continuousAffineMapMk v))) := by
        rw [map_finsuppSum]
        simp only [singularChain_single]
      _ = _ := by
        rw [Finsupp.sum, ← Finset.sum_attach, Finset.attach_eq_univ]
  let smallSimplex (v : Fin (k + 1) → StdSimplex ℝ (Fin (m + 1))) (hv : v ∈ c.support) :
      (X.smallSingularSubcomplex U : SSet) _⦋k⦌ :=
    ⟨(X.toSSetObjEquiv _).symm (σ.comp (StdSimplex.continuousAffineMapMk v)), by
      rw [TopCat.mem_smallSingularSubcomplex_iff]
      exact hc v hv⟩
  let f : R ⟶ ((X.smallSingularSubcomplex U : SSet).chainComplex R).X k :=
    ∑ v : {v // v ∈ c.support}, c v •
      (X.smallSingularSubcomplex U : SSet).ιChainComplex (smallSimplex v v.property)
  refine ⟨f, ?_⟩
  rw [hsing]
  simp only [f, Preadditive.sum_comp, Preadditive.zsmul_comp,
    SSet.ι_chainComplexMap_f]
  rfl

/-- Push an affine chain forward along a small singular simplex, with values in the
small-chain complex. Every resulting simplex has image inside the original simplex. -/
def smallSingularChain {m : ℕ} (σ : (X.smallSingularSubcomplex U : SSet) _⦋m⦌) (k : ℕ) :
    ((Fin (k + 1) → StdSimplex ℝ (Fin (m + 1))) →₀ ℤ) →ₗ[ℤ]
      (R ⟶ ((X.smallSingularSubcomplex U : SSet).chainComplex R).X k) :=
  linearCombination ℤ fun v ↦ (X.smallSingularSubcomplex U : SSet).ιChainComplex
    ⟨(X.toSSetObjEquiv _).symm
      ((X.toSSetObjEquiv _ σ.val).comp (StdSimplex.continuousAffineMapMk v)), by
      obtain ⟨i, hi⟩ := σ.property
      exact ⟨i, fun _ ⟨z, hz⟩ ↦ hi ⟨StdSimplex.continuousAffineMapMk v z, hz⟩⟩⟩

@[simp]
lemma smallSingularChain_single {m k : ℕ}
    (σ : (X.smallSingularSubcomplex U : SSet) _⦋m⦌)
    (v : Fin (k + 1) → StdSimplex ℝ (Fin (m + 1))) (a : ℤ) :
    smallSingularChain R U σ k (single v a) = a •
      (X.smallSingularSubcomplex U : SSet).ιChainComplex
        ⟨(X.toSSetObjEquiv _).symm
          ((X.toSSetObjEquiv _ σ.val).comp (StdSimplex.continuousAffineMapMk v)), by
          obtain ⟨i, hi⟩ := σ.property
          exact ⟨i, fun _ ⟨z, hz⟩ ↦ hi ⟨StdSimplex.continuousAffineMapMk v z, hz⟩⟩⟩ := by
  simp only [smallSingularChain, linearCombination_single]

/-- The small-chain push-forward agrees with the ordinary push-forward after inclusion. -/
@[reassoc (attr := simp)]
lemma smallSingularChain_ι {m k : ℕ}
    (σ : (X.smallSingularSubcomplex U : SSet) _⦋m⦌)
    (c : (Fin (k + 1) → StdSimplex ℝ (Fin (m + 1))) →₀ ℤ) :
    smallSingularChain R U σ k c ≫
        (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f k =
      singularChain R (X.toSSetObjEquiv _ σ.val) k c := by
  induction c using Finsupp.induction_linear with
  | zero => simp only [map_zero, zero_comp]
  | add c d hc hd => simp only [map_add, Preadditive.add_comp, hc, hd]
  | single v a => simp only [smallSingularChain_single, Linear.smul_comp, SSet.ι_chainComplexMap_f,
      Subfunctor.ι_app, Subfunctor.toFunctor_obj, TypeCat.hom_ofHom, TypeCat.Fun.coe_mk,
      singularChain_single]

end AffineChain

open AffineChain

/-- For an open cover, a sufficiently fine iterated barycentric subdivision of every singular
simplex factors through the inclusion of the complex of chains subordinate to the cover. -/
theorem exists_iterate_singularSubdivision_factor_small (hU : ∀ i, IsOpen (U i))
    (hcov : ⋃ i, U i = Set.univ) {k : ℕ} (σ : TopCat.toSSet.obj X _⦋k⦌) :
    ∃ n₀, ∀ n ≥ n₀,
      ∃ f : R ⟶ ((X.smallSingularSubcomplex U : SSet).chainComplex R).X k,
        f ≫ (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f k =
          (TopCat.toSSet.obj X).ιChainComplex σ ≫
            ((CategoryTheory.End.of (singularSubdivisionChainMap R X)) ^ n).asHom.f k := by
  obtain ⟨n₀, hn₀⟩ := ContinuousMap.exists_forall_mem_support_subdivision_iterate_range_subset
    (X.toSSetObjEquiv _ σ) hU hcov k
  refine ⟨n₀, fun n hn ↦ ?_⟩
  obtain ⟨f, hf⟩ := exists_singularChain_small_factor R U (X.toSSetObjEquiv _ σ)
    ((subdivision _ k)^[n] (simplex k)) (hn₀ n hn (simplex k))
  refine ⟨f, hf.trans ?_⟩
  rw [singularChain_subdivision_iterate, singularChain_simplex]

end TauCeti

end
end

end _Consolidated_025

-- Source: TauCeti.AlgebraicTopology.Singular.Subdivision.Small.Homotopy
section _Consolidated_026

/-!
# Subdivision and its homotopy on small singular chains

Barycentric subdivision and its prism operator preserve chains subordinate to any family of
subsets: every simplex they produce factors through the original singular simplex. This file
restricts both operators to the small-chain complex and proves the homotopy formula there.
Thus subdivision induces the identity on small-chain homology as well as ordinary homology.
This is needed when replacing a bounding chain by a sufficiently fine subdivision while
keeping the correction to its already-small boundary inside the small-chain complex.

The restricted operators commute with the inclusion and with maps of covered spaces.
No openness or covering hypothesis is needed for these preservation statements.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.1, proof of Proposition 2.21, steps (2) and (4).

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits Convexity Simplicial AlgebraicTopology

universe w v u

namespace TauCeti

open AffineChain

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasCoproducts.{w} C] (R : C)
  {X : TopCat.{w}} {ι : Type*} (U : ι → Set X)

-- The chain inclusion is the coproduct map induced by an injective map of simplices.
local instance (n : ℕ) :
    Mono ((SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f n) :=
  inferInstanceAs (Mono ((sigmaConst.obj R).map
    ((X.smallSingularSubcomplex U).ι.app (Opposite.op ⦋n⦌))))

/-- Barycentric subdivision restricted to small singular chains in degree `n`. -/
def smallSingularSubdivisionX (n : ℕ) :
    ((X.smallSingularSubcomplex U : SSet).chainComplex R).X n ⟶
      ((X.smallSingularSubcomplex U : SSet).chainComplex R).X n :=
  Cofan.IsColimit.desc ((X.smallSingularSubcomplex U : SSet).isColimitChainComplexXCofan R n)
    fun σ ↦ smallSingularChain R U σ n (subdivision _ n (simplex n))

@[reassoc (attr := simp)]
lemma ιChainComplex_smallSingularSubdivisionX {n : ℕ}
    (σ : (X.smallSingularSubcomplex U : SSet) _⦋n⦌) :
    (X.smallSingularSubcomplex U : SSet).ιChainComplex σ ≫ smallSingularSubdivisionX R U n =
      smallSingularChain R U σ n (subdivision _ n (simplex n)) :=
  Cofan.IsColimit.fac _ _ σ

/-- Inclusion intertwines the restricted and ordinary subdivision operators. -/
@[reassoc (attr := simp)]
lemma smallSingularSubdivisionX_ι (n : ℕ) :
    smallSingularSubdivisionX R U n ≫
        (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f n =
      (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f n ≫
        singularSubdivisionX R X n := by
  ext σ
  simp only [ιChainComplex_smallSingularSubdivisionX_assoc, smallSingularChain_ι,
      singularChain_subdivision_simplex, ιChainComplex_singularSubdivisionX,
      SSet.ι_chainComplexMap_f_assoc, Subfunctor.ι_app, Subfunctor.toFunctor_obj,
      TypeCat.hom_ofHom, TypeCat.Fun.coe_mk]

/-- Barycentric subdivision as an endomorphism of the small-chain complex. -/
def smallSingularSubdivisionChainMap :
    (X.smallSingularSubcomplex U : SSet).chainComplex R ⟶
      (X.smallSingularSubcomplex U : SSet).chainComplex R where
  f n := smallSingularSubdivisionX R U n
  comm' i j hij := by
    apply (cancel_mono ((SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f j)).1
    simp only [Category.assoc, ← HomologicalComplex.Hom.comm,
      ← HomologicalComplex.Hom.comm_assoc, smallSingularSubdivisionX_ι_assoc,
      smallSingularSubdivisionX_ι]
    simpa only [singularSubdivisionChainMap_f, Category.assoc] using
      congrArg ((SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f i ≫ ·)
        ((singularSubdivisionChainMap R X).comm i j)

@[simp]
lemma smallSingularSubdivisionChainMap_f (n : ℕ) :
    (smallSingularSubdivisionChainMap R U).f n = smallSingularSubdivisionX R U n := (rfl)

/-- The restricted chain map commutes with the inclusion of small chains. -/
@[reassoc (attr := simp)]
lemma smallSingularSubdivisionChainMap_ι :
    smallSingularSubdivisionChainMap R U ≫
        SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R =
      SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R ≫
        singularSubdivisionChainMap R X := by
  ext n : 1
  simp only [HomologicalComplex.comp_f, smallSingularSubdivisionChainMap_f,
      smallSingularSubdivisionX_ι, singularSubdivisionChainMap_f]

/-- The prism operator of subdivision restricted to small singular chains. -/
def smallSingularPrismX (n : ℕ) :
    ((X.smallSingularSubcomplex U : SSet).chainComplex R).X n ⟶
      ((X.smallSingularSubcomplex U : SSet).chainComplex R).X (n + 1) :=
  Cofan.IsColimit.desc ((X.smallSingularSubcomplex U : SSet).isColimitChainComplexXCofan R n)
    fun σ ↦ smallSingularChain R U σ (n + 1) (prismModel n)

@[reassoc (attr := simp)]
lemma ιChainComplex_smallSingularPrismX {n : ℕ}
    (σ : (X.smallSingularSubcomplex U : SSet) _⦋n⦌) :
    (X.smallSingularSubcomplex U : SSet).ιChainComplex σ ≫ smallSingularPrismX R U n =
      smallSingularChain R U σ (n + 1) (prismModel n) :=
  Cofan.IsColimit.fac _ _ σ

/-- Inclusion intertwines the restricted and ordinary prism operators. -/
@[reassoc (attr := simp)]
lemma smallSingularPrismX_ι (n : ℕ) :
    smallSingularPrismX R U n ≫
        (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f (n + 1) =
      (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f n ≫ singularPrismX R X n := by
  ext σ
  simp only [ιChainComplex_smallSingularPrismX_assoc, smallSingularChain_ι,
      SSet.ι_chainComplexMap_f_assoc, Subfunctor.ι_app, Subfunctor.toFunctor_obj,
      TypeCat.hom_ofHom, TypeCat.Fun.coe_mk, ιChainComplex_singularPrismX]

@[simp]
lemma smallSingularPrismX_zero : smallSingularPrismX R U 0 = 0 := by
  ext σ
  simp only [Nat.reduceAdd, ιChainComplex_smallSingularPrismX, prismModel_zero, map_zero, comp_zero]

@[simp]
lemma smallSingularSubdivisionX_zero : smallSingularSubdivisionX R U 0 = 𝟙 _ := by
  apply (cancel_mono ((SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f 0)).1
  simp only [smallSingularSubdivisionX_ι, singularSubdivisionX_zero, Category.comp_id,
      Category.id_comp]

/-- The prism homotopy formula holds inside the small-chain complex. -/
lemma smallSingularPrismX_boundary_add_boundary_smallSingularPrismX (n : ℕ) :
    ((X.smallSingularSubcomplex U : SSet).chainComplex R).d (n + 1) n ≫
        smallSingularPrismX R U n + smallSingularPrismX R U (n + 1) ≫
        ((X.smallSingularSubcomplex U : SSet).chainComplex R).d (n + 2) (n + 1) =
      𝟙 _ - smallSingularSubdivisionX R U (n + 1) := by
  apply (cancel_mono ((SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f (n + 1))).1
  simp only [Preadditive.add_comp, Preadditive.sub_comp, Category.assoc,
    ← HomologicalComplex.Hom.comm, ← HomologicalComplex.Hom.comm_assoc,
    smallSingularPrismX_ι_assoc, smallSingularPrismX_ι,
    smallSingularSubdivisionX_ι, Category.id_comp]
  simpa only [Preadditive.comp_add, Preadditive.comp_sub, Category.comp_id, Category.assoc] using
    congrArg ((SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f (n + 1) ≫ ·)
      (singularPrismX_boundary_add_boundary_singularPrismX R X n)

/-- Subdivision of small singular chains is chain homotopic to their identity map. -/
def smallSingularSubdivisionHomotopy : Homotopy (𝟙 _) (smallSingularSubdivisionChainMap R U) :=
  Homotopy.equivSubZero.symm <| Homotopy.mkChainComplex _ (smallSingularPrismX R U) (by simp)
    fun n ↦ by simp only [HomologicalComplex.sub_f_apply, HomologicalComplex.id_f,
        smallSingularSubdivisionChainMap_f,
        smallSingularPrismX_boundary_add_boundary_smallSingularPrismX]

@[simp]
lemma smallSingularSubdivisionHomotopy_hom (n : ℕ) :
    (smallSingularSubdivisionHomotopy R U).hom n (n + 1) = smallSingularPrismX R U n :=
  Homotopy.mkChainComplex_hom_succ _ _ _ _ n

variable {κ : Type*} {Y : TopCat.{w}} (V : κ → Set Y)
  (f : X ⟶ Y) (r : ι → κ) (hf : ∀ i, Set.MapsTo f (U i) (V (r i)))

/-- The restricted subdivision commutes with maps carrying cover members into cover members. -/
@[reassoc]
lemma smallSingularSubdivisionChainMap_naturality :
    SSet.chainComplexMap (X.smallSingularSubcomplexMap U V f r hf) R ≫
        smallSingularSubdivisionChainMap R V =
      smallSingularSubdivisionChainMap R U ≫
        SSet.chainComplexMap (X.smallSingularSubcomplexMap U V f r hf) R := by
  have hι : SSet.chainComplexMap (X.smallSingularSubcomplexMap U V f r hf) R ≫
      SSet.chainComplexMap (Y.smallSingularSubcomplex V).ι R =
      SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R ≫
        SSet.chainComplexMap (TopCat.toSSet.map f) R := by
    simp only [← Functor.map_comp, TopCat.smallSingularSubcomplexMap_ι]
  have : Mono (SSet.chainComplexMap (Y.smallSingularSubcomplex V).ι R) :=
    HomologicalComplex.mono_of_mono_f _ inferInstance
  apply (cancel_mono (SSet.chainComplexMap (Y.smallSingularSubcomplex V).ι R)).1
  simp only [Category.assoc, smallSingularSubdivisionChainMap_ι, hι, reassoc_of% hι,
    smallSingularSubdivisionChainMap_ι_assoc]
  -- Express the singular-chain functor through its defining simplicial-chain functor.
  simpa [singularChainComplexFunctor] using
    congrArg (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R ≫ ·)
      ((singularSubdivision R).naturality f)

/-- The restricted prism commutes with maps carrying cover members into cover members. -/
@[reassoc]
lemma smallSingularPrismX_naturality (n : ℕ) :
    (SSet.chainComplexMap (X.smallSingularSubcomplexMap U V f r hf) R).f n ≫
        smallSingularPrismX R V n =
      smallSingularPrismX R U n ≫
        (SSet.chainComplexMap (X.smallSingularSubcomplexMap U V f r hf) R).f (n + 1) := by
  have hι (k : ℕ) : (SSet.chainComplexMap (X.smallSingularSubcomplexMap U V f r hf) R).f k ≫
      (SSet.chainComplexMap (Y.smallSingularSubcomplex V).ι R).f k =
      (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f k ≫
        (SSet.chainComplexMap (TopCat.toSSet.map f) R).f k := by
    simp only [← HomologicalComplex.comp_f, ← Functor.map_comp,
      TopCat.smallSingularSubcomplexMap_ι]
  apply (cancel_mono ((SSet.chainComplexMap (Y.smallSingularSubcomplex V).ι R).f (n + 1))).1
  simp only [Category.assoc, smallSingularPrismX_ι, hι, reassoc_of% hι n,
    smallSingularPrismX_ι_assoc]
  exact congrArg ((SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f n ≫ ·)
    (singularPrismX_naturality R X f n)

/-- Subdivision acts as the identity on small-chain homology. -/
@[simp]
lemma homologyMap_smallSingularSubdivisionChainMap [CategoryWithHomology C] (n : ℕ) :
    HomologicalComplex.homologyMap (smallSingularSubdivisionChainMap R U) n = 𝟙 _ := by
  rw [← (smallSingularSubdivisionHomotopy R U).homologyMap_eq n,
    HomologicalComplex.homologyMap_id]

end TauCeti

end
end

end _Consolidated_026

-- Source: TauCeti.AlgebraicTopology.Singular.Subdivision.Small.Equiv
section _Consolidated_027

/-!
# Chains subordinate to a cover are a deformation retract of all singular chains

For an open cover `U` of a space `X`, the singular chains subordinate to `U` — those supported on
simplices whose image lies in a single member of `U` — include into all singular chains by a chain
homotopy equivalence.  This is the small-chain theorem, the analytic heart of excision: it lets
every singular chain be replaced, without changing its homology class, by one assembled from
simplices small enough to be seen inside a single member of the cover.

The construction is Hatcher's.  Barycentric subdivision `S` is chain homotopic to the identity
through the prism operator `P`, so the `m`-fold subdivision `Sᵐ` is chain homotopic to the identity
through `∑_{k < m} Sᵏ ≫ P`.  A singular simplex `σ` becomes subordinate to `U` after enough
subdivisions; taking for each `σ` a number `singularSubdivisionDepth` of subdivisions that works
simultaneously for `σ` and all of its iterated faces produces a chain-homotopy operator `D` whose
associated map `ρ = 1 - ∂D - D∂` is a chain map landing in the chains subordinate to `U`.  Since
`D` vanishes on subordinate simplices, `ρ` restricts to the identity there, so the inclusion is a
deformation retract in the chain-level sense: it has a strict retraction which is a homotopy
inverse.

The number of subdivisions depends on the simplex, so `ρ` and the resulting retraction are not
natural in the space.  The inclusion itself is natural, hence so is the induced isomorphism
`smallSingularHomologyIso` on homology.

## Main definitions and results

* `TauCeti.smallSingularChains`: the subgroup of singular chains factoring through the chains
  subordinate to `U`.
* `TauCeti.singularSubdivisionDepth`: a number of barycentric subdivisions making a singular
  simplex and all of its iterated faces subordinate to `U`, monotone under passing to a face.
* `TauCeti.singularSmallApprox`: the chain endomorphism `ρ`, with
  `TauCeti.singularSmallApproxHomotopy` the chain homotopy to the identity and
  `TauCeti.mem_smallSingularChains_ιChainComplex_comp_singularSmallApprox` the statement that it
  lands in the chains subordinate to `U`.
* `TauCeti.smallSingularRetraction`: the resulting retraction of singular chains onto the chains
  subordinate to `U`.
* `TauCeti.smallSingularChainHomotopyEquiv`: the small-chain inclusion is a chain homotopy
  equivalence, and `TauCeti.smallSingularHomologyIso` the induced isomorphism on homology.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.1, Proposition 2.21.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits Convexity Simplicial AlgebraicTopology

universe w v u

namespace TauCeti

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasCoproducts.{w} C] (R : C)
  {X : TopCat.{w}} {ι : Type*} (U : ι → Set X)

-- The chain inclusion is the coproduct map induced by an injective map of simplices.
local instance (n : ℕ) :
    Mono ((SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f n) :=
  inferInstanceAs (Mono ((sigmaConst.obj R).map
    ((X.smallSingularSubcomplex U).ι.app (Opposite.op ⦋n⦌))))

/-- The subgroup of the singular `n`-chains of `X` with coefficients in `R` consisting of the
chains that factor through the chains subordinate to the family `U`. -/
def smallSingularChains (n : ℕ) :
    AddSubgroup (R ⟶ ((TopCat.toSSet.obj X).chainComplex R).X n) :=
  (Preadditive.rightComp R
    ((SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f n)).range

variable {R U}

lemma mem_smallSingularChains_iff {n : ℕ}
    (f : R ⟶ ((TopCat.toSSet.obj X).chainComplex R).X n) :
    f ∈ smallSingularChains R U n ↔
      ∃ g : R ⟶ ((X.smallSingularSubcomplex U : SSet).chainComplex R).X n,
        g ≫ (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f n = f :=
  AddMonoidHom.mem_range

/-- The summand of a simplex subordinate to `U` is a chain subordinate to `U`. -/
lemma ιChainComplex_mem_smallSingularChains {n : ℕ}
    (σ : (X.smallSingularSubcomplex U : SSet) _⦋n⦌) :
    (TopCat.toSSet.obj X).ιChainComplex σ.1 ∈ smallSingularChains R U n :=
  (mem_smallSingularChains_iff _).2
    ⟨(X.smallSingularSubcomplex U : SSet).ιChainComplex σ, by simp⟩

/-- The prism operator of barycentric subdivision preserves chains subordinate to `U`. -/
lemma smallSingularChains.comp_singularPrismX {n : ℕ}
    {f : R ⟶ ((TopCat.toSSet.obj X).chainComplex R).X n}
    (hf : f ∈ smallSingularChains R U n) :
    f ≫ singularPrismX R X n ∈ smallSingularChains R U (n + 1) := by
  obtain ⟨g, rfl⟩ := (mem_smallSingularChains_iff _).1 hf
  exact (mem_smallSingularChains_iff _).2
    ⟨g ≫ smallSingularPrismX R U n, by simp⟩

/-- Barycentric subdivision preserves chains subordinate to `U`. -/
lemma smallSingularChains.comp_singularSubdivisionX {n : ℕ}
    {f : R ⟶ ((TopCat.toSSet.obj X).chainComplex R).X n}
    (hf : f ∈ smallSingularChains R U n) :
    f ≫ singularSubdivisionX R X n ∈ smallSingularChains R U n := by
  obtain ⟨g, rfl⟩ := (mem_smallSingularChains_iff _).1 hf
  exact (mem_smallSingularChains_iff _).2
    ⟨g ≫ smallSingularSubdivisionX R U n, by simp⟩

/-- Once a chain has become subordinate to `U` after `m` subdivisions, it stays subordinate
after any larger number of subdivisions. -/
lemma smallSingularChains.comp_singularSubdivisionChainMap_pow_of_le {n m m' : ℕ} (hm : m ≤ m')
    {f : R ⟶ ((TopCat.toSSet.obj X).chainComplex R).X n}
    (hf : f ≫ (End.of (singularSubdivisionChainMap R X) ^ m).asHom.f n ∈ smallSingularChains R U n) :
    f ≫ (End.of (singularSubdivisionChainMap R X) ^ m').asHom.f n ∈ smallSingularChains R U n := by
  induction m', hm using Nat.le_induction with
  | base => exact hf
  | succ m' _ ih =>
    rw [HomologicalComplex.pow_f_succ, singularSubdivisionChainMap_f, ← Category.assoc]
    exact smallSingularChains.comp_singularSubdivisionX ih

variable (R U)

/-- The least number of barycentric subdivisions after which a singular simplex becomes a chain
subordinate to the family `U`. -/
def singularSubdivisionOrder {n : ℕ} (σ : TopCat.toSSet.obj X _⦋n⦌) : ℕ :=
  sInf {m | (TopCat.toSSet.obj X).ιChainComplex σ ≫
    (End.of (singularSubdivisionChainMap R X) ^ m).asHom.f n ∈ smallSingularChains R U n}

/-- The subdivision order is at most any number of subdivisions that makes the simplex
subordinate to `U`. -/
lemma singularSubdivisionOrder_le {n m : ℕ} {σ : TopCat.toSSet.obj X _⦋n⦌}
    (hσ : (TopCat.toSSet.obj X).ιChainComplex σ ≫
      (End.of (singularSubdivisionChainMap R X) ^ m).asHom.f n ∈ smallSingularChains R U n) :
    singularSubdivisionOrder R U σ ≤ m :=
  Nat.sInf_le hσ

/-- After `singularSubdivisionOrder` subdivisions, or any larger number, a singular simplex is a
chain subordinate to the open cover `U`. -/
theorem mem_smallSingularChains_ιChainComplex_comp_pow (hU : ∀ i, IsOpen (U i))
    (hcov : ⋃ i, U i = Set.univ) {n : ℕ} (σ : TopCat.toSSet.obj X _⦋n⦌) {m : ℕ}
    (hm : singularSubdivisionOrder R U σ ≤ m) :
    (TopCat.toSSet.obj X).ιChainComplex σ ≫
      (End.of (singularSubdivisionChainMap R X) ^ m).asHom.f n ∈ smallSingularChains R U n := by
  obtain ⟨n₀, hn₀⟩ := exists_iterate_singularSubdivision_factor_small R U hU hcov σ
  exact smallSingularChains.comp_singularSubdivisionChainMap_pow_of_le hm
    (Nat.sInf_mem (s := {m | (TopCat.toSSet.obj X).ιChainComplex σ ≫
        (End.of (singularSubdivisionChainMap R X) ^ m).asHom.f n ∈ smallSingularChains R U n})
      ⟨n₀, (mem_smallSingularChains_iff _).2 (hn₀ n₀ le_rfl)⟩)

/-- A simplex already subordinate to `U` needs no subdivision. -/
@[simp]
lemma singularSubdivisionOrder_eq_zero {n : ℕ} {σ : TopCat.toSSet.obj X _⦋n⦌}
    (hσ : σ ∈ (X.smallSingularSubcomplex U).obj (Opposite.op ⦋n⦌)) :
    singularSubdivisionOrder R U σ = 0 :=
  Nat.le_zero.1 (Nat.sInf_le (by
    simpa using ιChainComplex_mem_smallSingularChains (R := R) ⟨σ, hσ⟩))

/-- The subdivision depth of a singular simplex: a number of barycentric subdivisions after which
the simplex and all of its iterated faces are subordinate to the family `U`.  Unlike the order, it
is monotone under passing to a face, which is what makes the operator
`TauCeti.singularSmallApproxHom` below land in the chains subordinate to `U`. -/
def singularSubdivisionDepth (n : ℕ) (σ : TopCat.toSSet.obj X _⦋n⦌) : ℕ :=
  match n, σ with
  | 0, σ => singularSubdivisionOrder R U σ
  | n + 1, σ => max (singularSubdivisionOrder R U σ)
      (Finset.univ.sup fun j : Fin (n + 2) ↦
        singularSubdivisionDepth n ((TopCat.toSSet.obj X).δ j σ))

lemma singularSubdivisionOrder_le_singularSubdivisionDepth (n : ℕ)
    (σ : TopCat.toSSet.obj X _⦋n⦌) :
    singularSubdivisionOrder R U σ ≤ singularSubdivisionDepth R U n σ := by
  cases n with
  | zero => exact le_rfl
  | succ n => exact le_max_left _ _

lemma singularSubdivisionDepth_δ_le (n : ℕ) (σ : TopCat.toSSet.obj X _⦋n + 1⦌)
    (j : Fin (n + 2)) :
    singularSubdivisionDepth R U n ((TopCat.toSSet.obj X).δ j σ) ≤
      singularSubdivisionDepth R U (n + 1) σ := by
  rw [singularSubdivisionDepth]
  exact le_max_of_le_right (Finset.le_sup (f := fun j : Fin (n + 2) ↦
    singularSubdivisionDepth R U n ((TopCat.toSSet.obj X).δ j σ)) (Finset.mem_univ j))

@[simp]
lemma singularSubdivisionDepth_eq_zero : ∀ (n : ℕ) (σ : TopCat.toSSet.obj X _⦋n⦌),
    σ ∈ (X.smallSingularSubcomplex U).obj (Opposite.op ⦋n⦌) →
      singularSubdivisionDepth R U n σ = 0 := by
  intro n
  induction n with
  | zero => exact fun σ hσ ↦ singularSubdivisionOrder_eq_zero R U hσ
  | succ n ih =>
    intro σ hσ
    rw [singularSubdivisionDepth, singularSubdivisionOrder_eq_zero R U hσ,
      Nat.max_eq_right (Nat.zero_le _)]
    exact Nat.le_zero.1 (Finset.sup_le fun j _ ↦
      (ih _ ((X.smallSingularSubcomplex U).map (SimplexCategory.δ j).op hσ)).le)

/-! ### The small-chain approximation -/

/-- The chain-homotopy operator of the small-chain approximation.  On the summand of a singular
simplex `σ` it is the iterated prism operator of the chain homotopy from the identity to the
`singularSubdivisionDepth`-fold barycentric subdivision. -/
def singularSmallApproxHom (i j : ℕ) :
    ((TopCat.toSSet.obj X).chainComplex R).X i ⟶ ((TopCat.toSSet.obj X).chainComplex R).X j :=
  Cofan.IsColimit.desc ((TopCat.toSSet.obj X).isColimitChainComplexXCofan R i) fun σ ↦
    (TopCat.toSSet.obj X).ιChainComplex σ ≫
      ((singularSubdivisionHomotopy R X).idPow (singularSubdivisionDepth R U i σ)).hom i j

@[reassoc (attr := simp)]
lemma ιChainComplex_singularSmallApproxHom {i j : ℕ} (σ : TopCat.toSSet.obj X _⦋i⦌) :
    (TopCat.toSSet.obj X).ιChainComplex σ ≫ singularSmallApproxHom R U i j =
      (TopCat.toSSet.obj X).ιChainComplex σ ≫
        ((singularSubdivisionHomotopy R X).idPow (singularSubdivisionDepth R U i σ)).hom i j :=
  Cofan.IsColimit.fac _ _ σ

lemma singularSmallApproxHom_eq_zero (i j : ℕ) (hij : ¬ (ComplexShape.down ℕ).Rel j i) :
    singularSmallApproxHom R U i j = 0 := by
  ext σ
  rw [ιChainComplex_singularSmallApproxHom,
    ((singularSubdivisionHomotopy R X).idPow (singularSubdivisionDepth R U i σ)).zero i j hij]

/-- The small-chain approximation of the singular chain complex: a chain endomorphism homotopic
to the identity all of whose values are chains subordinate to `U`.  It is Hatcher's operator
`ρ = 1 - ∂D - D∂`, where `D` is `TauCeti.singularSmallApproxHom`. -/
def singularSmallApprox :
    (TopCat.toSSet.obj X).chainComplex R ⟶ (TopCat.toSSet.obj X).chainComplex R :=
  𝟙 _ - Homotopy.nullHomotopicMap (singularSmallApproxHom R U)

lemma singularSmallApprox_f (n : ℕ) :
    (singularSmallApprox R U).f n = 𝟙 _ -
      (dNext n (singularSmallApproxHom R U) + prevD n (singularSmallApproxHom R U)) := by
  rw [singularSmallApprox, HomologicalComplex.sub_f_apply, HomologicalComplex.id_f,
    (Homotopy.nullHomotopy _ (singularSmallApproxHom_eq_zero R U)).comm n]
  simp only [Homotopy.nullHomotopy, dNext_eq_dFrom_fromNext, prevD_eq_toPrev_dTo,
      HomologicalComplex.zero_f, add_zero]

/-- The small-chain approximation is chain homotopic to the identity. -/
def singularSmallApproxHomotopy : Homotopy (𝟙 _) (singularSmallApprox R U) where
  hom := singularSmallApproxHom R U
  zero := singularSmallApproxHom_eq_zero R U
  comm n := by
    rw [singularSmallApprox_f]
    abel

/-- The approximation operator kills the chains that are already subordinate to `U`. -/
lemma ι_comp_singularSmallApproxHom (i j : ℕ) :
    (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f i ≫
      singularSmallApproxHom R U i j = 0 := by
  ext τ
  rw [← Category.assoc, SSet.ι_chainComplexMap_f]
  simp only [Subfunctor.ι_app, Subfunctor.toFunctor_obj, TypeCat.hom_ofHom, TypeCat.Fun.coe_mk,
      ιChainComplex_singularSmallApproxHom, Homotopy.idPow_hom, Subtype.coe_prop,
      singularSubdivisionDepth_eq_zero, Finset.range_zero, Finset.sum_empty, comp_zero]

/-- The approximation restricts to the identity on the chains subordinate to `U`. -/
@[reassoc (attr := simp)]
lemma ι_comp_singularSmallApprox :
    SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R ≫ singularSmallApprox R U =
      SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R := by
  ext n : 1
  have hd : (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f n ≫
      dNext n (singularSmallApproxHom R U) = 0 := by
    rw [dNext, AddMonoidHom.mk'_apply, ← Category.assoc, HomologicalComplex.Hom.comm,
      Category.assoc, ι_comp_singularSmallApproxHom, comp_zero]
  have hp : (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f n ≫
      prevD n (singularSmallApproxHom R U) = 0 := by
    rw [prevD, AddMonoidHom.mk'_apply, ← Category.assoc, ι_comp_singularSmallApproxHom, zero_comp]
  rw [HomologicalComplex.comp_f, singularSmallApprox_f, Preadditive.comp_sub, Category.comp_id,
    Preadditive.comp_add, hd, hp, add_zero, sub_zero]

variable (hU : ∀ i, IsOpen (U i)) (hcov : ⋃ i, U i = Set.univ)

include hU hcov

/-- Enlarging the number of subdivisions in the iterated prism operator changes it by a chain
subordinate to `U`, provided the simplex is already subordinate after the smaller number. -/
lemma mem_smallSingularChains_ιChainComplex_comp_idPow_hom_sub {n : ℕ}
    (σ : TopCat.toSSet.obj X _⦋n⦌) {m m' : ℕ} (hm' : singularSubdivisionOrder R U σ ≤ m')
    (hmm : m' ≤ m) :
    (TopCat.toSSet.obj X).ιChainComplex σ ≫
        (((singularSubdivisionHomotopy R X).idPow m).hom n (n + 1) -
          ((singularSubdivisionHomotopy R X).idPow m').hom n (n + 1)) ∈
      smallSingularChains R U (n + 1) := by
  have hsum : ((singularSubdivisionHomotopy R X).idPow m).hom n (n + 1) -
      ((singularSubdivisionHomotopy R X).idPow m').hom n (n + 1) =
      ∑ k ∈ Finset.Ico m' m,
        (End.of (singularSubdivisionChainMap R X) ^ k).asHom.f n ≫ singularPrismX R X n := by
    rw [Finset.sum_Ico_eq_sub _ hmm]
    simp only [Homotopy.idPow_hom, singularSubdivisionHomotopy_hom]
  rw [hsum, Preadditive.comp_sum]
  refine AddSubgroup.sum_mem _ fun k hk ↦ ?_
  rw [← Category.assoc]
  exact smallSingularChains.comp_singularPrismX
    (mem_smallSingularChains_ιChainComplex_comp_pow R U hU hcov σ
      (hm'.trans (Finset.mem_Ico.1 hk).1))

/-- **The small-chain approximation lands in the chains subordinate to the cover.** -/
theorem mem_smallSingularChains_ιChainComplex_comp_singularSmallApprox {n : ℕ}
    (σ : TopCat.toSSet.obj X _⦋n⦌) :
    (TopCat.toSSet.obj X).ιChainComplex σ ≫ (singularSmallApprox R U).f n ∈
      smallSingularChains R U n := by
  set m := singularSubdivisionDepth R U n σ
  -- The two prism operators agree on the summand of `σ` in the `prevD` direction.
  have hprev : (TopCat.toSSet.obj X).ιChainComplex σ ≫
      (prevD n ((singularSubdivisionHomotopy R X).idPow m).hom -
        prevD n (singularSmallApproxHom R U)) = 0 := by
    rw [Preadditive.comp_sub, Homotopy.prevD_chainComplex, Homotopy.prevD_chainComplex,
      ← Category.assoc, ← Category.assoc, ιChainComplex_singularSmallApproxHom, sub_self]
  -- In the `dNext` direction they differ by a chain subordinate to `U`, because the depth of a
  -- face of `σ` is at most the depth of `σ`.
  have hdnext : (TopCat.toSSet.obj X).ιChainComplex σ ≫
      (dNext n ((singularSubdivisionHomotopy R X).idPow m).hom -
        dNext n (singularSmallApproxHom R U)) ∈ smallSingularChains R U n := by
    cases n with
    | zero => simp only [dNext_eq_dFrom_fromNext, ChainComplex.next_nat_zero,
        ComplexShape.down_Rel, zero_add, one_ne_zero, not_false_eq_true, HomologicalComplex.shape,
        zero_comp, sub_self, comp_zero, zero_mem]
    | succ k =>
      rw [Preadditive.comp_sub, Homotopy.dNext_succ_chainComplex,
        Homotopy.dNext_succ_chainComplex, ← Category.assoc, ← Category.assoc,
        SSet.ιChainComplex_d, Preadditive.sum_comp, Preadditive.sum_comp,
        ← Finset.sum_sub_distrib]
      refine AddSubgroup.sum_mem _ fun j _ ↦ ?_
      rw [Preadditive.zsmul_comp, Preadditive.zsmul_comp, ← smul_sub, ← Preadditive.comp_sub,
        Preadditive.comp_sub, ιChainComplex_singularSmallApproxHom, ← Preadditive.comp_sub]
      exact AddSubgroup.zsmul_mem _
        (mem_smallSingularChains_ιChainComplex_comp_idPow_hom_sub R U hU hcov _
          (singularSubdivisionOrder_le_singularSubdivisionDepth R U k _)
          (singularSubdivisionDepth_δ_le R U k σ j)) _
  have hf : (TopCat.toSSet.obj X).ιChainComplex σ ≫ (singularSmallApprox R U).f n =
      (TopCat.toSSet.obj X).ιChainComplex σ ≫
          (End.of (singularSubdivisionChainMap R X) ^ m).asHom.f n +
        (TopCat.toSSet.obj X).ιChainComplex σ ≫
          (dNext n ((singularSubdivisionHomotopy R X).idPow m).hom -
            dNext n (singularSmallApproxHom R U)) := by
    have hsplit : (singularSmallApprox R U).f n =
        (End.of (singularSubdivisionChainMap R X) ^ m).asHom.f n +
          (dNext n ((singularSubdivisionHomotopy R X).idPow m).hom -
            dNext n (singularSmallApproxHom R U)) +
          (prevD n ((singularSubdivisionHomotopy R X).idPow m).hom -
            prevD n (singularSmallApproxHom R U)) := by
      rw [singularSmallApprox_f, ← HomologicalComplex.id_f,
        ((singularSubdivisionHomotopy R X).idPow m).comm n]
      abel
    rw [hsplit, Preadditive.comp_add, Preadditive.comp_add, hprev, add_zero]
  rw [hf]
  exact AddSubgroup.add_mem _ (mem_smallSingularChains_ιChainComplex_comp_pow R U hU hcov σ
    (singularSubdivisionOrder_le_singularSubdivisionDepth R U n σ)) hdnext

/-! ### The retraction onto the chains subordinate to the cover -/

private theorem exists_comp_eq_ιChainComplex_comp_singularSmallApprox {n : ℕ}
    (σ : TopCat.toSSet.obj X _⦋n⦌) :
    ∃ g : R ⟶ ((X.smallSingularSubcomplex U : SSet).chainComplex R).X n,
      g ≫ (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f n =
        (TopCat.toSSet.obj X).ιChainComplex σ ≫ (singularSmallApprox R U).f n :=
  (mem_smallSingularChains_iff _).1
    (mem_smallSingularChains_ιChainComplex_comp_singularSmallApprox R U hU hcov σ)

/-- The degreewise factorisation of the small-chain approximation through the chains subordinate
to `U`, obtained by choosing a factorisation on each summand. -/
private def smallSingularRetractionX (n : ℕ) :
    ((TopCat.toSSet.obj X).chainComplex R).X n ⟶
      ((X.smallSingularSubcomplex U : SSet).chainComplex R).X n :=
  Cofan.IsColimit.desc ((TopCat.toSSet.obj X).isColimitChainComplexXCofan R n) fun σ ↦
    (exists_comp_eq_ιChainComplex_comp_singularSmallApprox R U hU hcov σ).choose

@[reassoc]
private lemma ιChainComplex_smallSingularRetractionX {n : ℕ} (σ : TopCat.toSSet.obj X _⦋n⦌) :
    (TopCat.toSSet.obj X).ιChainComplex σ ≫ smallSingularRetractionX R U hU hcov n =
      (exists_comp_eq_ιChainComplex_comp_singularSmallApprox R U hU hcov σ).choose :=
  Cofan.IsColimit.fac _ _ σ

@[reassoc (attr := simp)]
private lemma smallSingularRetractionX_comp_ι (n : ℕ) :
    smallSingularRetractionX R U hU hcov n ≫
        (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f n =
      (singularSmallApprox R U).f n := by
  ext σ
  rw [← Category.assoc, ιChainComplex_smallSingularRetractionX]
  exact (exists_comp_eq_ιChainComplex_comp_singularSmallApprox R U hU hcov σ).choose_spec

/-- **The retraction of singular chains onto the chains subordinate to an open cover.** -/
def smallSingularRetraction :
    (TopCat.toSSet.obj X).chainComplex R ⟶
      (X.smallSingularSubcomplex U : SSet).chainComplex R where
  f := smallSingularRetractionX R U hU hcov
  comm' i j hij := by
    apply (cancel_mono ((SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R).f j)).1
    rw [Category.assoc, ← HomologicalComplex.Hom.comm, ← Category.assoc,
      smallSingularRetractionX_comp_ι, Category.assoc, smallSingularRetractionX_comp_ι,
      HomologicalComplex.Hom.comm]

@[simp]
private lemma smallSingularRetraction_f (n : ℕ) :
    (smallSingularRetraction R U hU hcov).f n = smallSingularRetractionX R U hU hcov n := (rfl)

@[reassoc (attr := simp)]
lemma smallSingularRetraction_comp_ι :
    smallSingularRetraction R U hU hcov ≫
        SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R = singularSmallApprox R U := by
  ext n : 1
  exact smallSingularRetractionX_comp_ι R U hU hcov n

/-! ### The inclusion is a chain homotopy equivalence -/

@[reassoc (attr := simp)]
lemma ι_comp_smallSingularRetraction :
    SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R ≫
      smallSingularRetraction R U hU hcov = 𝟙 _ := by
  have : Mono (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R) :=
    HomologicalComplex.mono_of_mono_f _ inferInstance
  apply (cancel_mono (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R)).1
  rw [Category.assoc, smallSingularRetraction_comp_ι, ι_comp_singularSmallApprox,
    Category.id_comp]

/-- **Chains subordinate to an open cover are a deformation retract of all singular chains.**
The inclusion of the chains subordinate to an open cover `U` into the singular chain complex is a
chain homotopy equivalence, whose homotopy inverse `TauCeti.smallSingularRetraction` is even a
strict retraction. -/
def smallSingularChainHomotopyEquiv :
    HomotopyEquiv ((X.smallSingularSubcomplex U : SSet).chainComplex R)
      ((TopCat.toSSet.obj X).chainComplex R) where
  hom := SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R
  inv := smallSingularRetraction R U hU hcov
  homotopyHomInvId := Homotopy.ofEq (ι_comp_smallSingularRetraction R U hU hcov)
  homotopyInvHomId := (Homotopy.ofEq (smallSingularRetraction_comp_ι R U hU hcov)).trans
    (singularSmallApproxHomotopy R U).symm

/-- The isomorphism on homology induced by the inclusion of the chains subordinate to an open
cover.  Since the inclusion is natural in the covered space, so is this isomorphism, whereas the
homotopy inverse underlying it is not. -/
def smallSingularHomologyIso [CategoryWithHomology C] (n : ℕ) :
    ((X.smallSingularSubcomplex U : SSet).chainComplex R).homology n ≅
      ((TopCat.toSSet.obj X).chainComplex R).homology n :=
  (smallSingularChainHomotopyEquiv R U hU hcov).toHomologyIso n

@[simp]
lemma smallSingularHomologyIso_hom [CategoryWithHomology C] (n : ℕ) :
    (smallSingularHomologyIso R U hU hcov n).hom = HomologicalComplex.homologyMap
      (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R) n := (rfl)

/-- The small-chain homology isomorphism is natural under maps carrying members of one cover
into members of another. -/
lemma smallSingularHomologyIso_naturality [CategoryWithHomology C]
    {κ : Type*} {Y : TopCat.{w}} (V : κ → Set Y) (f : X ⟶ Y) (r : ι → κ)
    (hf : ∀ i, Set.MapsTo f (U i) (V (r i))) (hV : ∀ j, IsOpen (V j))
    (hcovV : ⋃ j, V j = Set.univ) (n : ℕ) :
    (smallSingularHomologyIso R U hU hcov n).hom ≫
        HomologicalComplex.homologyMap
          (SSet.chainComplexMap (TopCat.toSSet.map f) R) n =
      HomologicalComplex.homologyMap
          (SSet.chainComplexMap (X.smallSingularSubcomplexMap U V f r hf) R) n ≫
        (smallSingularHomologyIso R V hV hcovV n).hom := by
  rw [smallSingularHomologyIso_hom, smallSingularHomologyIso_hom,
    ← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp,
    ← Functor.map_comp, ← Functor.map_comp, TopCat.smallSingularSubcomplexMap_ι]

/-- The inclusion of the chains subordinate to an open cover induces an isomorphism on homology
in every degree. -/
theorem isIso_homologyMap_smallSingularChainι [CategoryWithHomology C] (n : ℕ) :
    IsIso (HomologicalComplex.homologyMap
      (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R) n) := by
  rw [← smallSingularHomologyIso_hom R U hU hcov n]
  infer_instance

/-- The inclusion of the chains subordinate to an open cover is a quasi-isomorphism. -/
theorem quasiIso_chainComplexMap_smallSingularSubcomplex_ι [CategoryWithHomology C] :
    QuasiIso (SSet.chainComplexMap (X.smallSingularSubcomplex U).ι R) := by
  rw [quasiIso_iff]
  intro n
  rw [quasiIsoAt_iff_isIso_homologyMap]
  exact isIso_homologyMap_smallSingularChainι R U hU hcov n

end TauCeti

end
end

end _Consolidated_027

-- Source: TauCeti.AlgebraicTopology.Singular.Subdivision.Small.Relative
section _Consolidated_028

/-!
# The relative small-chain theorem

Let `P` be a topological pair and `U` a family of subsets of its ambient space.  The singular
simplices of the ambient space whose image lies in a member of `U` form a subcomplex
`TopPair.smallSingularSubcomplex P U` of the ambient simplicial set of the singular pair of `P`,
to which the singular pair restricts.  Its preimage in the singular simplicial set of the subspace
is the small subcomplex of the subspace for the pulled-back family
(`TopPair.smallSingularSubcomplex_preimage_hom`), and a map of pairs carries the simplices small
for the pulled-back family into the simplices small for the family
(`TopPair.smallSingularSubcomplex_le_preimage`).

The main result is the relative form of the small-chain theorem: when `U` is an open cover, the
inclusion of the restricted pair induces isomorphisms on relative singular homology in every degree
(`TopPair.isIso_homologyMap_restrictι_smallSingularSubcomplex`).  It identifies the relative
homology of a topological pair with that of its singular pair restricted to the simplices
subordinate to any open cover of the ambient space, and is the input from the small-chain theorem
to excision for relative singular homology.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.1, Proposition 2.21.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits Topology

universe w v u

namespace TopPair

variable {A : Type u} [Category.{v} A] [HasCoproducts.{w} A] [Abelian A] (R : A)
  (P : TopPair.{w}) {ι : Type*} (U : ι → Set P.fst)

/-- The singular simplices of the ambient space of a topological pair whose image lies in a member
of the family `U`, as a subcomplex of the ambient simplicial set of the singular pair of `P`.  It is
`TopCat.smallSingularSubcomplex` of the ambient space, typed so that the singular pair can be
restricted to it. -/
def smallSingularSubcomplex : (toSSetPair.obj P).right.Subcomplex :=
  P.fst.smallSingularSubcomplex U

@[simp]
lemma mem_smallSingularSubcomplex_iff {n : SimplexCategoryᵒᵖ}
    (σ : (toSSetPair.obj P).right.obj n) :
    σ ∈ (P.smallSingularSubcomplex U).obj n ↔
      ∃ i, Set.range (P.fst.toSSetObjEquiv n σ) ⊆ U i :=
  TopCat.mem_smallSingularSubcomplex_iff P.fst U σ

/-- The preimage of the small subcomplex of a pair in the singular simplicial set of its subspace
is the small subcomplex of the subspace for the restricted family. -/
lemma smallSingularSubcomplex_preimage_hom :
    (P.smallSingularSubcomplex U).preimage (toSSetPair.obj P).hom =
      P.snd.smallSingularSubcomplex (fun i ↦ P.map ⁻¹' U i) :=
  TopCat.preimage_smallSingularSubcomplex U P.map

variable (hU : ∀ i, IsOpen (U i)) (hcov : ⋃ i, U i = Set.univ)

include hU hcov in
/-- **The relative small-chain theorem.** Restricting the singular pair of a topological pair to
the simplices subordinate to an open cover of the ambient space does not change relative
homology. -/
theorem isIso_homologyMap_restrictι_smallSingularSubcomplex (n : ℕ) :
    IsIso (SSetPair.homologyMap
      ((toSSetPair.obj P).restrictι (P.smallSingularSubcomplex U)) R n) := by
  refine SSetPair.isIso_homologyMap_restrictι R ?_ ?_ n
  · exact (congrArg (fun T : (toSSetPair.obj P).left.Subcomplex ↦
        QuasiIso (SSet.chainComplexMap T.ι R))
      (P.smallSingularSubcomplex_preimage_hom U)).mpr
      (TauCeti.quasiIso_chainComplexMap_smallSingularSubcomplex_ι R (fun i ↦ P.map ⁻¹' U i)
        (fun i ↦ (hU i).preimage P.map.hom.continuous)
        (by rw [← Set.preimage_iUnion, hcov, Set.preimage_univ]))
  · exact TauCeti.quasiIso_chainComplexMap_smallSingularSubcomplex_ι R U hU hcov

variable {P} {P' : TopPair.{w}} (f : P ⟶ P') (U : ι → Set P'.fst)

/-- A map of pairs carries the simplices small for the pulled-back family into the simplices small
for the family.  This is `TopCat.preimage_smallSingularSubcomplex` at the pair-level types
required to restrict the map of singular pairs (`SSetPair.restrictMap`). -/
lemma smallSingularSubcomplex_le_preimage :
    P.smallSingularSubcomplex (fun i ↦ Hom.fst f ⁻¹' U i) ≤
      (P'.smallSingularSubcomplex U).preimage (toSSetPair.map f).right :=
  (TopCat.preimage_smallSingularSubcomplex U (Hom.fst f)).ge

end TopPair

end
end

end _Consolidated_028

-- Source: TauCeti.AlgebraicTopology.Singular.Excision
section _Consolidated_029

/-!
# Excision for relative singular homology

Let `(X, B)` be a topological pair and `A ⊆ X` a subset such that the interiors of `A` and `B`
cover `X`.  The inclusion of pairs `(A, A ∩ B) ⟶ (X, B)` induces an isomorphism on relative
singular homology in every degree, with coefficients in any object of an abelian category with
coproducts (`TopPair.isIso_singularHomologyMap_excisionMap`).  Equivalently, excising a set `Z`
whose closure lies in the interior of `B` does not change relative homology
(`TopPair.isIso_singularHomologyMap_excisionMap_compl`).

Both follow from a statement about an arbitrary map of topological pairs `f : P ⟶ P'` whose map
on ambient spaces is an embedding and whose subspace is the full preimage of the subspace of `P'`:
if the ambient space of `P'` has an open cover each of whose members lies in the subspace of `P'`
or in the image of `f`, then `f` induces isomorphisms on relative singular homology
(`TopPair.isIso_singularHomologyMap_of_open_cover`).

Two intermediate results are available on their own.  The relative small-chain theorem
(`TopPair.isIso_homologyMap_restrictι_smallSingularSubcomplex`) identifies the relative homology
of a topological pair with that of its singular pair restricted to the simplices subordinate to
any open cover of the ambient space.  Under the hypotheses of
`TopPair.isIso_singularHomologyMap_of_open_cover`, the map `f` puts the simplices subordinate to
the pulled-back cover which do not lie in the subspace of `P` in bijection with the simplices
subordinate to the cover which do not lie in the subspace of `P'`
(`TopPair.relativeSimplex_restrictMap_bijective`); this is the form in which the hypotheses on `f`
and the cover enter, and it feeds the complementary-simplex criterion of simplicial excision.

A continuous map `g : X ⟶ Y` carrying `A` into `A'` and `B` into `B'` is a map of excision data:
it induces a map of pairs `TopPair.interPairMap g hA hB : (A, A ∩ B) ⟶ (A', A' ∩ B')`, functorial
in `g`, which together with `TopPair.ofSubsetMap g hB : (X, B) ⟶ (Y, B')` forms a commutative
square with the excision maps (`TopPair.interPairMap_comp_excisionMap`), so the excision
isomorphisms are natural in the data.
Compatibility with the connecting morphism of the pair is `TopPair.singularHomologyδ_naturality`
applied to the excision map.

## References

* A. Hatcher, *Algebraic Topology*, Section 2.1, Theorem 2.20 and Proposition 2.21.
* S. Eilenberg and N. Steenrod, *Foundations of Algebraic Topology*, Chapter VII.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

noncomputable section

open CategoryTheory Limits Topology

universe w v u

namespace TopPair

variable {A : Type u} [Category.{v} A] [HasCoproducts.{w} A] [Abelian A] (R : A)

section Excision

variable {P P' : TopPair.{w}} (f : P ⟶ P') (hf : IsEmbedding (Hom.fst f))
  (hsnd : ∀ x, Hom.fst f x ∈ Set.range P'.map → x ∈ Set.range P.map)
  {ι : Type*} (U : ι → Set P'.fst) (hU : ∀ i, IsOpen (U i)) (hcov : ⋃ i, U i = Set.univ)
  (hUf : ∀ i, U i ⊆ Set.range P'.map ∨ U i ⊆ Set.range (Hom.fst f))

include hsnd in
/-- If the subspace of `P` is the full preimage of the subspace of `P'`, then a map of pairs sends
small simplices not lying in the subspace of `P` to small simplices not lying in the subspace of
`P'`. -/
lemma mem_relativeSimplex_restrictMap_right_app (n : ℕ)
    (x : ((toSSetPair.obj P).restrict
        (P.smallSingularSubcomplex (fun i ↦ Hom.fst f ⁻¹' U i))).RelativeSimplex n) :
    (SSetPair.restrictMap (toSSetPair.map f)
        (smallSingularSubcomplex_le_preimage f U)).right.app _ x.1 ∈
      ((toSSetPair.obj P').restrict (P'.smallSingularSubcomplex U)).RelativeSimplex n := by
  intro hx
  obtain ⟨a, ha⟩ := (SSetPair.mem_range_restrict_hom_app_iff _ _ _).mp hx
  have hx' := (P'.isEmbedding_map.isInducing.mem_range_toSSet_map_app_iff _ _).mp
    ⟨a, ha.trans (SSetPair.restrictMap_right_app_coe _ _ x.1)⟩
  refine x.2 ((mem_range_restrict_hom_app_iff P _ _).mpr ?_)
  rintro _ ⟨t, rfl⟩
  apply hsnd
  apply hx'
  exact ⟨t, rfl⟩

include hf hsnd hUf in
/-- **Complementary small simplices correspond.** For a map of pairs which is an embedding on
ambient spaces, whose subspace is the full preimage of the subspace of the target, and an open
cover of the target each of whose members lies in the subspace or in the image, the simplices small
for the pulled-back cover not lying in the subspace correspond bijectively to the simplices small
for the cover not lying in the subspace of the target. -/
lemma relativeSimplex_restrictMap_bijective (n : ℕ) :
    Function.Bijective (fun x : ((toSSetPair.obj P).restrict
        (P.smallSingularSubcomplex (fun i ↦ Hom.fst f ⁻¹' U i))).RelativeSimplex n ↦
      (⟨_, mem_relativeSimplex_restrictMap_right_app f hsnd U n x⟩ :
        ((toSSetPair.obj P').restrict (P'.smallSingularSubcomplex U)).RelativeSimplex n)) := by
  have : Mono (Hom.fst f) := (TopCat.mono_iff_injective _).mpr hf.injective
  constructor
  · intro x y hxy
    have h1 := congrArg (fun z : ((toSSetPair.obj P').restrict
        (P'.smallSingularSubcomplex U)).RelativeSimplex n ↦ z.1.1) hxy
    have h2 := (SSetPair.restrictMap_right_app_coe _ _ x.1).symm.trans
      (h1.trans (SSetPair.restrictMap_right_app_coe _ _ y.1))
    exact Subtype.ext (Subtype.ext (injective_of_mono ((TopCat.toSSet.map (Hom.fst f)).app _) h2))
  · intro y
    obtain ⟨i, hi⟩ := (P'.mem_smallSingularSubcomplex_iff U _).mp y.1.2
    have hy : ¬ Set.range (P'.fst.toSSetObjEquiv _ y.1.1) ⊆ Set.range P'.map := fun h ↦
      y.2 ((mem_range_restrict_hom_app_iff P' _ _).mpr h)
    -- The simplex lies in a member of the cover, which lies in the image of `f` since the simplex
    -- does not lie in the subspace; as `f` is an embedding, the simplex is induced from `P`.
    have hsub : Set.range (P'.fst.toSSetObjEquiv _ y.1.1) ⊆ Set.range (Hom.fst f) := by
      rcases hUf i with h | h
      · exact (hy (hi.trans h)).elim
      · exact hi.trans h
    obtain ⟨σ, hσ⟩ := (hf.isInducing.mem_range_toSSet_map_app_iff _ _).mpr hsub
    have hσ' : (ConcreteCategory.hom (Hom.fst f)).comp (P.fst.toSSetObjEquiv _ σ) =
        P'.fst.toSSetObjEquiv _ y.1.1 := by
      rw [← TauCeti.TopCat.toSSetObjEquiv_toSSet_map_app, hσ]
    rw [← hσ', ContinuousMap.coe_comp, Set.range_comp, Set.image_subset_iff] at hi
    have hσS : σ ∈ (P.smallSingularSubcomplex (fun i ↦ Hom.fst f ⁻¹' U i)).obj _ :=
      (P.mem_smallSingularSubcomplex_iff _ _).mpr ⟨i, hi⟩
    refine ⟨⟨⟨σ, hσS⟩, ?_⟩, ?_⟩
    · intro hσA
      have hσA' := (mem_range_restrict_hom_app_iff P _ _).mp hσA
      apply hy
      rw [← hσ', ContinuousMap.coe_comp, Set.range_comp]
      rintro _ ⟨a, ha, rfl⟩
      obtain ⟨b, rfl⟩ := hσA' ha
      exact ⟨Hom.snd f b, Hom.w_apply f b⟩
    · apply Subtype.ext
      apply Subtype.ext
      exact (SSetPair.restrictMap_right_app_coe _ _ _).trans hσ

include hf hsnd hU hcov hUf in
/-- **Excision for relative singular homology.** Let `f : P ⟶ P'` be a map of topological pairs
which is an embedding on ambient spaces and whose subspace is the full preimage of the subspace of
`P'`.  If the ambient space of `P'` has an open cover each of whose members lies in the subspace of
`P'` or in the image of `f`, then `f` induces isomorphisms on relative singular homology. -/
theorem isIso_singularHomologyMap_of_open_cover (n : ℕ) :
    IsIso (TopPair.singularHomologyMap f R n) := by
  have h₁ := isIso_homologyMap_restrictι_smallSingularSubcomplex R P' U hU hcov n
  have h₂ := isIso_homologyMap_restrictι_smallSingularSubcomplex R P
    (fun i ↦ Hom.fst f ⁻¹' U i) (fun i ↦ (hU i).preimage (Hom.fst f).hom.continuous)
    (by rw [← Set.preimage_iUnion, hcov, Set.preimage_univ]) n
  have h₃ : IsIso (SSetPair.homologyMap (SSetPair.restrictMap (toSSetPair.map f)
      (smallSingularSubcomplex_le_preimage f U)) R n) :=
    SSetPair.isIso_homologyMap_of_relativeSimplex_equiv _ R
      (fun m ↦ Equiv.ofBijective _ (relativeSimplex_restrictMap_bijective f hf hsnd U hUf m))
      (fun _ _ ↦ rfl) n
  have hsq := SSetPair.restrictMap_comp_restrictι (toSSetPair.map f)
    (smallSingularSubcomplex_le_preimage f U)
  have : IsIso (SSetPair.homologyMap ((toSSetPair.obj P).restrictι
      (P.smallSingularSubcomplex (fun i ↦ Hom.fst f ⁻¹' U i))) R n ≫
      TopPair.singularHomologyMap f R n) := by
    rw [← SSetPair.homologyMap_comp, ← hsq, SSetPair.homologyMap_comp]
    infer_instance
  exact IsIso.of_isIso_comp_left (SSetPair.homologyMap ((toSSetPair.obj P).restrictι
    (P.smallSingularSubcomplex (fun i ↦ Hom.fst f ⁻¹' U i))) R n) _

end Excision

section Subsets

variable {X : TopCat.{w}} (A B : Set X)

/-- The topological pair `(A, A ∩ B)`, with `A ∩ B` realised as the preimage of `B` in the
subspace `A`. -/
abbrev interPair : TopPair.{w} := TopPair.ofSubset (X := TopCat.of A) (Subtype.val ⁻¹' B)

/-- The inclusion of pairs `(A, A ∩ B) ⟶ (X, B)`. -/
def excisionMap : interPair A B ⟶ ofSubset B :=
  TopPair.ofHom (TopCat.ofHom ⟨Subtype.val, continuous_subtypeVal⟩)
    (TopCat.ofHom ⟨B.restrictPreimage Subtype.val, continuous_subtypeVal.restrictPreimage⟩)

@[simp]
lemma excisionMap_fst_apply (x : (interPair A B).fst) : Hom.fst (excisionMap A B) x = x.1 := (rfl)

@[simp]
lemma excisionMap_snd_apply (x : (interPair A B).snd) :
    (Hom.snd (excisionMap A B) x).1 = x.1.1 := (rfl)

/-- **Excision.** If the interiors of `A` and `B` cover `X`, the inclusion of pairs
`(A, A ∩ B) ⟶ (X, B)` induces isomorphisms on relative singular homology. -/
theorem isIso_singularHomologyMap_excisionMap (h : interior A ∪ interior B = Set.univ)
    (n : ℕ) : IsIso (TopPair.singularHomologyMap (excisionMap A B) R n) := by
  refine isIso_singularHomologyMap_of_open_cover R (excisionMap A B) IsEmbedding.subtypeVal ?_
    (fun b : Bool ↦ bif b then interior A else interior B)
    (fun b ↦ by cases b <;> exact isOpen_interior) ?_ ?_ n
  · rintro x ⟨y, hy⟩
    have hy' : y.1 = x.1 := hy
    exact ⟨⟨x, (hy' ▸ y.2 : x.1 ∈ B)⟩, rfl⟩
  · rw [← Set.union_eq_iUnion]
    exact h
  · intro b
    cases b
    · exact Or.inl (interior_subset.trans fun x hx ↦ ⟨⟨x, hx⟩, rfl⟩)
    · exact Or.inr (interior_subset.trans fun x hx ↦ ⟨⟨x, hx⟩, rfl⟩)

/-- **Excision of a set with closure in the interior of the subspace.** If `closure Z ⊆ interior B`,
the inclusion of pairs `(X ∖ Z, B ∖ Z) ⟶ (X, B)` induces isomorphisms on relative singular
homology. -/
theorem isIso_singularHomologyMap_excisionMap_compl (Z : Set X) (h : closure Z ⊆ interior B)
    (n : ℕ) : IsIso (TopPair.singularHomologyMap (excisionMap Zᶜ B) R n) := by
  refine isIso_singularHomologyMap_excisionMap R Zᶜ B ?_ n
  rw [interior_compl, Set.eq_univ_iff_forall]
  intro x
  by_cases hx : x ∈ closure Z
  · exact Or.inr (h hx)
  · exact Or.inl hx

variable {A B} {Y : TopCat.{w}} (g : X ⟶ Y) {A' B' : Set Y}
  (hA : Set.MapsTo g A A') (hB : Set.MapsTo g B B')

/-- A map of excision data: a continuous map `g : X ⟶ Y` carrying `A` into `A'` and `B` into `B'`
induces a map of pairs `(A, A ∩ B) ⟶ (A', A' ∩ B')`. -/
def interPairMap : interPair A B ⟶ interPair A' B' :=
  ofSubsetMap (TopCat.ofHom ⟨hA.restrict, g.hom.continuous.restrict hA⟩)
    (fun _ hx ↦ hB hx)

@[simp]
lemma interPairMap_fst_apply (x : (interPair A B).fst) :
    (Hom.fst (interPairMap g hA hB) x).1 = g x.1 :=
  congrArg Subtype.val (ofSubsetMap_fst_apply
    (TopCat.ofHom ⟨hA.restrict, g.hom.continuous.restrict hA⟩) (fun _ hx ↦ hB hx) x)

@[simp]
lemma interPairMap_snd_apply (x : (interPair A B).snd) :
    (Hom.snd (interPairMap g hA hB) x).1.1 = g x.1.1 :=
  congrArg Subtype.val (ofSubsetMap_snd_apply
    (TopCat.ofHom ⟨hA.restrict, g.hom.continuous.restrict hA⟩) (fun _ hx ↦ hB hx) x)

@[simp]
lemma interPairMap_id (hA : Set.MapsTo (𝟙 X) A A) (hB : Set.MapsTo (𝟙 X) B B) :
    interPairMap (𝟙 X) hA hB = 𝟙 (interPair A B) := by
  ext : 2
  · exact Subtype.ext (Subtype.ext (interPairMap_snd_apply _ _ _ _))
  · exact Subtype.ext (interPairMap_fst_apply _ _ _ _)

@[reassoc]
lemma interPairMap_comp {Z : TopCat.{w}} (g' : Y ⟶ Z) {A'' B'' : Set Z}
    (hA' : Set.MapsTo g' A' A'') (hB' : Set.MapsTo g' B' B'')
    (hA'' : Set.MapsTo (g ≫ g') A A'') (hB'' : Set.MapsTo (g ≫ g') B B'') :
    interPairMap (g ≫ g') hA'' hB'' = interPairMap g hA hB ≫ interPairMap g' hA' hB' := by
  ext : 2
  · exact Subtype.ext (Subtype.ext (by simp))
  · exact Subtype.ext (by simp)

/-- The excision maps are natural in the excision data. -/
@[reassoc]
lemma interPairMap_comp_excisionMap :
    interPairMap g hA hB ≫ excisionMap A' B' = excisionMap A B ≫ ofSubsetMap g hB := by
  ext : 2
  · exact Subtype.ext (by simp)
  · exact (interPairMap_fst_apply g hA hB _).trans (ofSubsetMap_fst_apply g hB _).symm

end Subsets

end TopPair

end
end

end _Consolidated_029

-- Source: TauCeti.AlgebraicTopology.Singular.Subspace
section _Consolidated_030

/-!
# Singular simplices of subspaces

The singular simplices of a subspace are characterized by the image of their underlying maps.
This identifies the range subcomplex of a subspace inclusion in a singular simplicial set.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open CategoryTheory Limits Topology

universe u

namespace TopCat

variable {X : TopCat.{u}}

/-- A singular simplex belongs to the range of a subspace inclusion exactly when its image is
contained in the subspace. -/
lemma mem_range_toSSet_subtypeVal_iff (S : Set X) (n : SimplexCategoryᵒᵖ)
    (σ : (toSSet.obj X).obj n) :
    σ ∈ (SSet.Subcomplex.range
      (toSSet.map (ofHom (ContinuousMap.subtypeVal S)))).obj n ↔
      Set.range (X.toSSetObjEquiv n σ) ⊆ S := by
  rw [Subfunctor.range_obj,
    (IsInducing.subtypeVal : IsInducing
      (ofHom (ContinuousMap.subtypeVal S))).mem_range_toSSet_map_app_iff n σ]
  rw [ConcreteCategory.hom_ofHom,
    show Set.range (⇑(ContinuousMap.subtypeVal S)) = S from Subtype.range_coe]

end TopCat

end

end _Consolidated_030
