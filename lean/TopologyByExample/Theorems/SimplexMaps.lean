/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyBase
public import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Geometry.Convex.ConvexSpace.PathConnectedSpaceStdSimplex
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# Singular homology of maps continuous on singular simplices

To act on the singular simplicial set, a map need only be continuous
after precomposition with singular simplices. The resulting action on
homology is functorial and invariant under homotopies with the analogous
continuity on each prism. For the latter, map into a path space and apply
ordinary homotopy invariance to evaluation at the two ends.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory AlgebraicTopology Convexity Topology Set
open scoped unitInterval

namespace TopologyByExample.SimplexMaps

universe u

/-- The family of ordinary topological simplices used for singular homology. -/
abbrev Simplex (n : ℕ) := StdSimplex ℝ (Fin (n + 1))

/-- Each singular simplex has locally path connected domain. -/
theorem locallyPathConnected (n : ℕ) : LocallyPathConnectedSpace (Simplex n) := by
  let p : Simplex n → Fin (n + 1) → ℝ := fun x ↦ x.weights
  have h : IsEmbedding p := StdSimplex.isEmbedding_toFun_comp_weights ℝ _
  have hc : Convex ℝ (range p) := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ a b ha hb hab
    refine ⟨convexCombPair a b ha hb hab x y, ?_⟩
    funext i
    simp [p, StdSimplex.weights_convexCombPair]
  have : LocallyPathConnectedSpace (range p) := hc.locallyPathConnectedSpace
  exact h.toHomeomorph.symm.isQuotientMap.locallyPathConnectedSpace

variable {X Y Z : Type u} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {f : X → Y} {g : Y → Z}

/-- Postcomposition by a map which is continuous when tested against
all singular simplices. -/
def singularMap (hf : ContinuousGeneratedBy Simplex f) :
    TopCat.toSSet.obj (TopCat.of X) ⟶ TopCat.toSSet.obj (TopCat.of Y) where
  app n := TypeCat.ofHom fun p ↦
    ((TopCat.of Y).toSSetObjEquiv n).symm ⟨_, hf (((TopCat.of X).toSSetObjEquiv n) p)⟩
  naturality _ _ _ := rfl

variable (R : Type) [CommRing R]

/-- The map on singular homology defined even for maps which are only
known to be continuous after precomposition by singular simplices. -/
def homologyMap (hf : ContinuousGeneratedBy Simplex f) (n : ℕ) :
    SingularHomology R X n ⟶ SingularHomology R Y n :=
  HomologicalComplex.homologyMap
    (((SSet.chainComplexFunctor (ModuleCat.{u} R)).obj
      (ModuleCat.of R (ULift.{u} R))).map (singularMap hf)) n

/-- For a continuous map this agrees with the ordinary induced map. -/
theorem homologyMap_continuous (p : C(X, Y)) (n : ℕ) :
    homologyMap R p.continuous.continuousGeneratedBy n = singularHomologyMap R p n := rfl

/-- The identity acts as the identity on singular homology. -/
theorem homologyMap_id (n : ℕ) :
    homologyMap R (f := id (α := X)) ContinuousGeneratedBy.id n = 𝟙 _ :=
  singularHomologyMap_id R n

/-- Functoriality for maps continuous on singular simplices. -/
theorem homologyMap_comp (hg : ContinuousGeneratedBy Simplex g)
    (hf : ContinuousGeneratedBy Simplex f) (n : ℕ) :
    homologyMap R (hg.comp hf) n = homologyMap R hf n ≫ homologyMap R hg n := by
  have he : singularMap (hg.comp hf) = singularMap hf ≫ singularMap hg := rfl
  unfold homologyMap
  rw [he, Functor.map_comp, HomologicalComplex.homologyMap_comp]
  rfl

/-- Evaluating a family of paths at either endpoint gives the same map
on homology whenever the path family is continuous on singular simplices. -/
theorem homologyMap_eval {p : X → C(I, Y)} (hp : ContinuousGeneratedBy Simplex p) (n : ℕ) :
    homologyMap R ((continuous_eval_const (0 : I)).continuousGeneratedBy.comp hp) n =
      homologyMap R ((continuous_eval_const (1 : I)).continuousGeneratedBy.comp hp) n := by
  let e (t : I) : C(C(I, Y), Y) := ⟨fun γ ↦ γ t, continuous_eval_const t⟩
  have he : (e 0).Homotopic (e 1) := ⟨{
    toFun := fun x ↦ x.2 x.1
    continuous_toFun := continuous_eval.comp continuous_swap
    map_zero_left := fun _ ↦ rfl
    map_one_left := fun _ ↦ rfl }⟩
  refine (homologyMap_comp R (e 0).continuous.continuousGeneratedBy hp n).trans ?_
  refine Eq.trans ?_ (homologyMap_comp R (e 1).continuous.continuousGeneratedBy hp n).symm
  exact congrArg (fun h ↦ homologyMap R hp n ≫ h)
    (singularHomologyMap_congr_homotopic R he n)

/-- A homotopy need only be continuous on the prisms over the singular
simplices to give equal maps on singular homology. -/
theorem homologyMap_homotopy {f g : X → Y} (hf : ContinuousGeneratedBy Simplex f)
    (hg : ContinuousGeneratedBy Simplex g) (H : I × X → Y)
    (hH : ∀ (m : ℕ) (c : C(Simplex m, X)), Continuous (fun p : I × Simplex m ↦ H (p.1, c p.2)))
    (h₀ : ∀ x, H (0, x) = f x) (h₁ : ∀ x, H (1, x) = g x) (n : ℕ) :
    homologyMap R hf n = homologyMap R hg n := by
  have ht (x : X) : Continuous (fun t ↦ H (t, x)) :=
    (hH 0 (ContinuousMap.const _ x)).comp
      (continuous_id.prodMk (continuous_const (y := StdSimplex.single (0 : Fin 1))))
  let p (x : X) : C(I, Y) := ⟨_, ht x⟩
  have hp : ContinuousGeneratedBy Simplex p := by
    intro m c
    exact ContinuousMap.continuous_of_continuous_uncurry _ ((hH m c).comp continuous_swap)
  have ef : f = fun x ↦ H (0, x) := (funext h₀).symm
  have eg : g = fun x ↦ H (1, x) := (funext h₁).symm
  subst f g
  exact homologyMap_eval R hp n

end TopologyByExample.SimplexMaps
