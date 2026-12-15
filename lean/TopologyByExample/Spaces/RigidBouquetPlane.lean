/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointProduct
public import TopologyByExample.Theorems.BinaryHomotopy
public import TopologyByExample.Theorems.RigidRetraction
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# Fundamental groups of retracts and a rigid example

A rigid extension of the sum of a figure-eight and a real projective plane
retains the homotopy obstructions of both summands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open TopologicalSpace Function

namespace TopologyByExample

/-- A left inverse on spaces induces one on fundamental groups. -/
private theorem fundamental_leftInverse {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (i : C(X, Y)) (r : C(Y, X)) (hri : LeftInverse r i) (x : X) :
    LeftInverse (FundamentalGroup.mapOfEq r (hri x))
      (FundamentalGroup.mapOfEq i (rfl : i x = i x)) := by
  intro a
  rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
  rcases a with ⟨p⟩
  refine Quotient.inductionOn p fun γ ↦ ?_
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (hri (γ t)).symm) rfl⟩

/-- A retract of a space with abelian fundamental groups has abelian fundamental groups. -/
theorem abelianFundamentalGroupSpace_of_retract {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (i : C(X, Y)) (r : C(Y, X))
    (hri : LeftInverse r i) [h : AbelianFundamentalGroupSpace Y] :
    AbelianFundamentalGroupSpace X := by
  refine ⟨fun x a b ↦ (fundamental_leftInverse i r hri x).injective ?_⟩
  rw [map_mul, map_mul, h.out]

namespace RigidBouquetPlane

/-- Start with two components with different homotopy obstructions. -/
abbrev Base := FigureEight ⊕ RealProjectivePlane

private theorem separable : SeparableSpace Base := by
  have : SeparableSpace FigureEight := FigureEight.separableSpace
  have : SecondCountableTopology RealProjectivePlane :=
    RealProjectivePlane.isClosedEmbedding_proj.isEmbedding.secondCountableTopology
  infer_instance

private theorem hausdorff : T2Space Base := by
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  infer_instance

private theorem nonabelian : ¬AbelianFundamentalGroupSpace Base :=
  fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
    (CWComplexes.sum_abelianFundamentalGroup_iff.mp h).1

private theorem torsion : ¬TorsionFreeFundamentalGroupSpace Base :=
  fun h ↦ CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup
    (CWComplexes.sum_torsionFreeFundamentalGroup_iff.mp h).2

private theorem higher : ¬AsphericalSpace Base :=
  fun h ↦ CWManifolds.realProjectivePlane_not_aspherical
    (CWComplexes.sum_aspherical_iff.mp h).2

attribute [local instance] separable hausdorff

/-- Attach a chain of each positive finite length along a dense sequence in the sum. -/
def Space := RigidRetraction.Space Base

instance : TopologicalSpace Space := by
  letI : SeparableSpace FigureEight := FigureEight.separableSpace
  letI : SecondCountableTopology RealProjectivePlane :=
    RealProjectivePlane.isClosedEmbedding_proj.isEmbedding.secondCountableTopology
  exact RigidRetraction.instTopologicalSpaceSpace (X := Base)

instance : Nonempty Space := inferInstanceAs (Nonempty (RigidRetraction.Space Base))

private def sectionMap : C(Base, Space) :=
  ⟨RigidRetraction.includeBase, RigidRetraction.continuous_includeBase⟩

private def collapse : C(Space, Base) :=
  ⟨RigidRetraction.retract, RigidRetraction.continuous_retract⟩

private theorem left_inverse : LeftInverse collapse sectionMap := RigidRetraction.leftInverse

/-- The distinct chains determine the original points by density. -/
theorem rigid : RigidSpace Space := RigidRetraction.rigid (X := Base)

/-- The maxima of the chains form a countable dense set of isolated points. -/
theorem countablePiWeight : CountablePiWeight Space :=
  RigidRetraction.countablePiWeight (X := Base)

/-- Each chain point specializes to its attachment point. -/
theorem not_t1Space : ¬T1Space Space := RigidRetraction.not_t1Space (X := Base)

/-- Retraction to the sum preserves the obstruction from the bouquet. -/
theorem not_abelian : ¬AbelianFundamentalGroupSpace Space :=
  fun _ ↦ nonabelian (abelianFundamentalGroupSpace_of_retract sectionMap collapse left_inverse)

/-- The projective plane supplies torsion. -/
theorem not_torsionFree : ¬TorsionFreeFundamentalGroupSpace Space :=
  fun _ ↦ torsion (torsionFreeFundamentalGroupSpace_of_retract sectionMap collapse left_inverse)

/-- The second summand also obstructs asphericity. -/
theorem not_aspherical : ¬AsphericalSpace Space :=
  fun _ ↦ higher (asphericalSpace_of_retract sectionMap collapse left_inverse)

end RigidBouquetPlane

end TopologyByExample
