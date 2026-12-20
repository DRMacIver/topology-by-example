/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KleinHigman
public import TopologyByExample.Spaces.CWDegree
public import TopologyByExample.Spaces.CWFixedPrism
public import TopologyByExample.Spaces.HigmanProducts

/-!
# Fixed-point examples with torsion in homology and torsion-free fundamental group

The Klein bottle and torus attachments are rationally acyclic and aspherical.
A product with the suspended real projective plane introduces higher homotopy.
A product with the complex projective plane introduces rational homology as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology
open scoped unitInterval

namespace TopologyByExample.TorsionPrisms

open CWComplexes CWManifolds CWGadgetVariants ComplexPlane ComplexPlaneWitnesses
  AcyclicProducts CWProducts

local notation "K" => KleinHigman.Space
local notation "D" => CWDegree.Space

attribute [local instance] KleinHigman.cw KleinHigman.compact KleinHigman.pathConnected
  KleinHigman.nontrivial KleinHigman.rational CWDegree.cw CWDegree.compact
  CWDegree.pathConnected CWDegree.nontrivial plane_cw plane_compact plane_path plane_t2
  plane_simplyConnected plane_homogeneous SuspendedPlane.cwComplexSpace
  SuspendedPlane.simply RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  realProjectivePlane_cwComplexSpace unitInterval_cwComplexSpace
  PolishSpaces.unitInterval_contractible

local instance : T2Space K := KleinHigman.cw.t2
local instance : T2Space D := CWDegree.cw.t2
local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected
local instance {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CWComplexSpace X]
    [CompactSpace X] [T2Space X] [CWComplexSpace Y] : CWComplexSpace (X × Y) :=
  prod_cwComplex_of_locallyCompact_left

/-- The two attachments and two products. -/
inductive Model
  /-- The Klein bottle attachment. -/
  | klein
  /-- The torus attachment. -/
  | torus
  /-- Product of the Klein bottle attachment with the suspended real projective plane. -/
  | suspension
  /-- Product of the Klein bottle attachment with the complex projective plane. -/
  | plane
  deriving DecidableEq

/-- The data needed to transfer the invariants through a prism. -/
structure Base (m : Model) where
  /-- The complex before taking the prism. -/
  X : Type
  /-- Its topology. -/
  [top : TopologicalSpace X]
  /-- Both orbit variants of the prism over the chosen base. -/
  make : ∀ o, FixedPrism.Example X o
  asph : AsphericalSpace X ↔ m = .klein ∨ m = .torus
  first : TrivialFirstHomologySpace X ↔ m = .torus
  rational : RationallyAcyclicSpace X ↔ m ≠ .plane
  nonabelian : ¬AbelianFundamentalGroupSpace X
  torsionFree : TorsionFreeFundamentalGroupSpace X
  homology : ¬TorsionFreeHomologySpace X
  euler : ¬EulerCharacteristicZeroSpace X

/-- Rational acyclicity of the suspension product follows from the cone decomposition. -/
theorem susp_rat : RationallyAcyclicSpace (K × SuspendedPlane) := by
  have := RationalProducts.rp2_prod_rationallyAcyclic K
  apply (rationallyAcyclicSpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm K SuspendedPlane).toHomotopyEquiv).mpr
  exact RationalProducts.suspension_prod_rationallyAcyclic RealProjectivePlane K

/-- Regroup the prism to apply the projective plane Lefschetz computation. -/
theorem plane_fixed : FixedPointProperty ((K × Plane) × I) := by
  have : RationallyAcyclicSpace (K × I) :=
    (rationallyAcyclicSpace_iff_of_homotopyEquiv
      prodHomotopyEquivOfContractibleRight).mpr KleinHigman.rational
  have := plane_prod_fixedPoint (K × I)
  let e := ((Homeomorph.prodComm K Plane).prodCongr (Homeomorph.refl I)).trans
    (Homeomorph.prodAssoc Plane K I)
  exact TopologyByExample.Homeomorph.fixedPointProperty_of_homeomorph e.symm

/-- A simply connected second factor does not change torsion-freeness. -/
theorem product_tf (X : Type) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TorsionFreeFundamentalGroupSpace (K × X) :=
  prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨KleinHigman.torsionFree, simplyConnected_torsionFreeFundamentalGroup⟩

/-- Give the four complexes with their orbit modifications. -/
def realize : (m : Model) → Base m
  | .klein =>
    { X := K
      make := FixedPrism.rational KleinHigman.rational KleinHigman.reps.finitelyManyOrbits
      asph := iff_of_true KleinHigman.asph (by decide)
      first := iff_of_false KleinHigman.first (by decide)
      rational := iff_of_true KleinHigman.rational (by decide)
      nonabelian := KleinHigman.nonabelian
      torsionFree := KleinHigman.torsionFree
      homology := KleinHigman.torsion
      euler := rationallyAcyclic_not_eulerCharacteristicZero }
  | .torus =>
    { X := D
      make := FixedPrism.rational CWDegree.rational CWDegree.reps.finitelyManyOrbits
      asph := iff_of_true CWDegree.asph (by decide)
      first := iff_of_true CWDegree.trivialFirst rfl
      rational := iff_of_true CWDegree.rational (by decide)
      nonabelian := CWDegree.nonabelian
      torsionFree := CWDegree.torsionFree
      homology := CWDegree.homology
      euler := rationallyAcyclic_not_eulerCharacteristicZero (h := CWDegree.rational) }
  | .suspension => by
    have := KleinHigman.reps.finitelyManyOrbits
    have := SuspendedPlane.orbits
    exact
      { X := K × SuspendedPlane
        make := FixedPrism.rational susp_rat HomeoGroups.prod_finitelyManyOrbits
        asph := iff_of_false (fun h ↦ SuspendedPlane.torsion (acyclic_torsionFreeHomology
          (h := acyclic_of_simplyConnected_aspherical (prod_aspherical_iff.mp h).2))) (by decide)
        first := iff_of_false (fun h ↦ KleinHigman.first
          (prod_trivialFirstHomology_reflect.1 h)) (by decide)
        rational := iff_of_true susp_rat (by decide)
        nonabelian h := KleinHigman.nonabelian (prod_abelianFundamentalGroup_iff.mp h).1
        torsionFree := product_tf _
        homology h := KleinHigman.torsion (prod_torsionFreeHomology_reflect.1 h)
        euler := rationallyAcyclic_not_eulerCharacteristicZero (h := susp_rat) }
  | .plane => by
    have := KleinHigman.reps.finitelyManyOrbits
    have := HomeoGroups.homogeneous_finitelyManyOrbits (X := Plane)
    exact
      { X := K × Plane
        make := FixedPrism.make HomeoGroups.prod_finitelyManyOrbits plane_fixed
        asph := iff_of_false (fun h ↦ plane_not_aspherical
          (prod_aspherical_iff.mp h).2) (by decide)
        first := iff_of_false (fun h ↦ KleinHigman.first
          (prod_trivialFirstHomology_reflect.1 h)) (by decide)
        rational := iff_of_false (fun h ↦ plane_not_acyclic
          (prod_rationallyAcyclic_reflect.2 h)) (by decide)
        nonabelian h := KleinHigman.nonabelian (prod_abelianFundamentalGroup_iff.mp h).1
        torsionFree := product_tf _
        homology h := KleinHigman.torsion (prod_torsionFreeHomology_reflect.1 h)
        euler h := plane_not_euler_zero (((prod_euler_iff K Plane).mp h).resolve_left
          rationallyAcyclic_not_eulerCharacteristicZero) }

attribute [local instance] Base.top FixedPrism.Example.top

variable (m : Model) (o : Bool)

/-- Use the prism alone when o is true, and add one oscillating cylinder otherwise. -/
def Space := ((realize m).make o).Y

instance : TopologicalSpace (Space m o) := ((realize m).make o).top

/-- The prism and any attachment are finite complexes. -/
theorem cw : CWComplexSpace (Space m o) := ((realize m).make o).cw

/-- There are only finitely many closed cells. -/
theorem compact : CompactSpace (Space m o) := ((realize m).make o).compact

/-- All pieces are connected. -/
theorem connected : PreconnectedSpace (Space m o) := ((realize m).make o).connected

/-- The prism breaks homogeneity, as does an attachment point. -/
theorem nonhomogeneous : ¬HomogeneousSpace (Space m o) := ((realize m).make o).notHomogeneous

/-- The oscillating cylinder gives infinitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace (Space m o) ↔ o := ((realize m).make o).orbits

/-- The prism has the fixed-point property and so does any attached cylinder. -/
theorem fpp : FixedPointProperty (Space m o) := ((realize m).make o).fixed

/-- Both additional factors destroy asphericity. -/
theorem asph : AsphericalSpace (Space m o) ↔ m = .klein ∨ m = .torus :=
  (asphericalSpace_iff_of_homotopyEquiv ((realize m).make o).equiv).trans (realize m).asph

/-- The torus construction places all positive homology above dimension one. -/
theorem first : TrivialFirstHomologySpace (Space m o) ↔ m = .torus :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv
    ((realize m).make o).equiv).trans (realize m).first

/-- Only the complex projective plane contributes positive rational homology. -/
theorem rational : RationallyAcyclicSpace (Space m o) ↔ m ≠ .plane :=
  (rationallyAcyclicSpace_iff_of_homotopyEquiv
    ((realize m).make o).equiv).trans (realize m).rational

/-- The fundamental group of the attachment remains nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace (Space m o) :=
  mt (abelianFundamentalGroupSpace_iff_of_homotopyEquiv
    ((realize m).make o).equiv).mp (realize m).nonabelian

/-- Fundamental groups of the aspherical complexes are unchanged. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace (Space m o) :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv
    ((realize m).make o).equiv).mpr (realize m).torsionFree

/-- Integral homology retains torsion. -/
theorem homology : ¬TorsionFreeHomologySpace (Space m o) :=
  mt (torsionFreeHomologySpace_iff_of_homotopyEquiv
    ((realize m).make o).equiv).mp (realize m).homology

/-- The Euler characteristic is nonzero in each case. -/
theorem euler : ¬EulerCharacteristicZeroSpace (Space m o) :=
  mt (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    ((realize m).make o).equiv).mp (realize m).euler

end TopologyByExample.TorsionPrisms
