/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# Singular homology of totally path disconnected spaces

Every singular simplex is constant since its domain is path connected. The singular
simplicial set is therefore constant, and the boundary maps alternate between zero and
the identity. This computes singular homology without assuming total disconnectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory Limits AlgebraicTopology Convexity

namespace TopologyByExample.TotallyPathDisconnectedSpace

universe u

variable (X : Type u) [TopologicalSpace X] [TotallyPathDisconnectedSpace X]

/-- Continuous maps from a path connected space to a totally path disconnected space
are precisely the constant maps. -/
def constantMapEquiv (Y : Type*) [TopologicalSpace Y] [PathConnectedSpace Y] :
    X ≃ C(Y, X) where
  toFun := ContinuousMap.const Y
  invFun f := f (Classical.arbitrary Y)
  left_inv _ := rfl
  right_inv f := ContinuousMap.ext fun y ↦ eq_of_joined _ _
    ((PathConnectedSpace.joined (Classical.arbitrary Y) y).map f.continuous)

/-- Constant simplices identify the constant simplicial set on the points with the
singular simplicial set. -/
def constantSingularIso :
    (Functor.const SimplexCategoryᵒᵖ).obj X ≅ TopCat.toSSet.obj (TopCat.of X) :=
  NatIso.ofComponents (fun n ↦ Equiv.toIso
    ((constantMapEquiv X (StdSimplex ℝ (Fin (n.unop.len + 1)))).trans
      ((TopCat.of X).toSSetObjEquiv n).symm))

/-- In the singular chain complex, each degree has one generator per point and
the differentials alternate between zero and the identity. -/
def singularChainsIso (R : Type) [CommRing R] :
    ((singularChainComplexFunctor (ModuleCat.{u} R)).obj
      (ModuleCat.of R (ULift.{u} R))).obj (TopCat.of X) ≅
    ChainComplex.alternatingConst.obj (∐ fun _ : X ↦ ModuleCat.of R (ULift.{u} R)) :=
  ((SSet.chainComplexFunctor (ModuleCat.{u} R)).obj
    (ModuleCat.of R (ULift.{u} R))).mapIso (constantSingularIso X).symm ≪≫
      (alternatingFaceMapComplex _).mapIso (Functor.constComp _ _ _) ≪≫
      alternatingFaceMapComplexConst.app _

variable {X}

/-- All positive singular homology groups of a totally path disconnected space vanish. -/
theorem singularHomology_subsingleton (R : Type) [CommRing R] {n : ℕ} (hn : n ≠ 0) :
    Subsingleton (SingularHomology R X n) := by
  have h := HomologicalComplex.ExactAt.of_iso
    (ChainComplex.alternatingConst_exactAt _ n hn) (singularChainsIso X R).symm
  exact ModuleCat.isZero_iff_subsingleton.mp h.isZero_homology

/-- Every totally path disconnected space has trivial first integral homology. -/
theorem trivialFirstHomologySpace : TrivialFirstHomologySpace X :=
  ⟨singularHomology_subsingleton ℤ one_ne_zero⟩

end TopologyByExample.TotallyPathDisconnectedSpace
