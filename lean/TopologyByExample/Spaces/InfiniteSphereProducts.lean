/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HigmanProducts
public import TopologyByExample.Spaces.TorsionOrderBases

/-!
# Sphere products with infinite fundamental group and nonzero Euler characteristic

The four bases are a circle wedged with a two-sphere, its product with the
suspended real projective plane, a complex with fundamental group ℤ × ℤ/2,
and a wedge with the binary icosahedral complex. After taking the product with
a two-sphere, all four combinations of orbit finiteness and the homeomorphism
fixed-point property are available.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.InfiniteSphereProducts

open CWProducts CWComplexes CWManifolds GraphStick CWGadgetVariants SphereGadgets
  IcosahedralSpheres SuspensionSpheres AcyclicProductGadgets AbelianOrderBases

local notation "S" => EuclSphere 2
local notation "T" => SuspendedPlane
local notation "F" => AbelianOrderBases.Free.Space

attribute [local instance] sphere_cwComplexSpace Sphere.compactSpace sphere_simplyConnected
  Mixed.cw Mixed.compact Mixed.pathConnected Mixed.nontrivial
  Free.cw Free.compact Free.pathConnected Free.nontrivial
  TorsionOrderBases.cw TorsionOrderBases.compact TorsionOrderBases.pathConnected
  TorsionOrderBases.nontrivial SuspendedPlane.cwComplexSpace SuspendedPlane.simply
  RealProjectivePlane.compactSpace RealProjectivePlane.t2Space RealProjectivePlane.nontrivial
  realProjectivePlane_homogeneous realProjectivePlane_cwComplexSpace

local instance : T2Space Mixed.Space := Mixed.cw.t2
local instance : T2Space F := Free.cw.t2
local instance : T2Space TorsionOrderBases.Space := TorsionOrderBases.cw.t2
local instance : Nontrivial S := Sphere.nontrivial
local instance : PathConnectedSpace S := Sphere.pathConnectedSpace
local instance : HomogeneousSpace S := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

local instance {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CWComplexSpace X]
    [CompactSpace X] [T2Space X] [CWComplexSpace Y] :
    CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left

/-- Three invariants can vary, while the first homology never vanishes. -/
def invariants (ab tf hom : Bool) : Invariants :=
  ⟨false, false, hom, false, false, ab, tf⟩

variable {B : Type} [TopologicalSpace B] [CWComplexSpace B] [CompactSpace B] [T2Space B]
  [PathConnectedSpace B] [Nontrivial B]

/-- The two-sphere keeps the group, first homology and torsion tests unchanged.
It provides both a free motion and a retract with nonzero second homotopy. -/
def modify {ab tf hom : Bool} (ha : AbelianFundamentalGroupSpace B ↔ ab)
    (ht : TorsionFreeFundamentalGroupSpace B ↔ tf) (hh : TorsionFreeHomologySpace B ↔ hom)
    (hi : ¬FiniteFundamentalGroupSpace B) (hf : ¬TrivialFirstHomologySpace B)
    (he : ¬EulerCharacteristicZeroSpace B) (hs : FiniteStabilizerOrbits (point (B × S)))
    (o a : Bool) : Example (invariants ab tf hom) o a false := by
  let z := point (B × S)
  have hg := (exists_isFreeMotion_sphere z.2).choose_spec
  refine moving (X := B × S) ?_ uncut hs ⟨_, hg.prod_right⟩ o a
  refine
    { abelian := ?_
      asph := fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).2
      finite := no fun h ↦ hi (prod_finiteFundamentalGroup_iff.mp h).1
      torsionFree := ?_
      first := no fun h ↦ hf (prod_trivialFirstHomology_reflect.1 h)
      homology := ?_
      euler := no fun h ↦ (prod_euler_iff _ _).mp h |>.elim he sphere_not_eulerCharacteristicZero
      rational := no fun h ↦ sphere_not_rationallyAcyclic (prod_rationallyAcyclic_reflect.2 h) }
  · exact prod_abelianFundamentalGroup_iff.trans
      ((and_iff_left (simplyConnected_abelianFundamentalGroup (X := S))).trans ha)
  · exact prod_torsionFreeFundamentalGroup_iff.trans
      ((and_iff_left (simplyConnected_torsionFreeFundamentalGroup (X := S))).trans ht)
  · refine ⟨fun h ↦ hh.mp (prod_torsionFreeHomology_reflect.1 h), fun h ↦ ?_⟩
    have := hh.mpr h
    exact torsionFreeHomology_prod_sphere (Homeomorph.refl _)

/-- Move the two-sphere coordinate also in the presence of a suspension. -/
theorem suspendedStabilizer : FiniteStabilizerOrbits (point ((F × T) × S)) := by
  let z := point ((F × T) × S)
  obtain ⟨g, hg⟩ := exists_isFreeMotion_sphere z.2
  exact FiniteStabilizerOrbits.map (Homeomorph.prodAssoc _ _ _).symm
    (finiteStabilizerOrbits_prod Free.reps
      ((suspension_finiteStabilizerOrbits z.1.2).prod (finiteStabilizerOrbits_of_homogeneous z.2))
      (hg.prod_right (z := (z.1.2, z.2))) z.1.1)

/-- Four choices of the factor preceding the sphere. -/
inductive Base
  /-- The nine-point order complex. -/
  | circleWedge
  /-- The nine-point order complex times the suspended projective plane. -/
  | suspended
  /-- The 28-point order complex. -/
  | mixed
  /-- The nine-point order complex wedged with the acyclic binary icosahedral complex. -/
  | binaryWedge

/-- Only the binary icosahedral wedge has noncommuting loops. -/
def Base.abelian : Base → Bool
  | .binaryWedge => false
  | _ => true

/-- The first two choices have infinite cyclic fundamental group. -/
def Base.groupFree : Base → Bool
  | .circleWedge | .suspended => true
  | _ => false

/-- The middle two choices contribute torsion to homology. -/
def Base.homologyFree : Base → Bool
  | .circleWedge | .binaryWedge => true
  | _ => false

/-- Take the sphere product and select its modification by the two symmetry parameters. -/
def realize (b : Base) (o a : Bool) :
    Example (invariants b.abelian b.groupFree b.homologyFree) o a false :=
  match b with
  | .circleWedge =>
    modify (yes Free.abelian) (yes Free.torsionFree) (yes Free.homology) Free.infinite
      Free.notTrivialFirst Free.euler
      (prod_finiteStabilizerOrbits Free.reps exists_isFreeMotion_sphere _) o a
  | .suspended =>
    modify (B := F × T)
      (yes (prod_abelianFundamentalGroup_iff.mpr
        ⟨Free.abelian, simplyConnected_abelianFundamentalGroup⟩))
      (yes (prod_torsionFreeFundamentalGroup_iff.mpr
        ⟨Free.torsionFree, simplyConnected_torsionFreeFundamentalGroup⟩))
      (no fun h ↦ SuspendedPlane.torsion (prod_torsionFreeHomology_reflect.2 h))
      (fun h ↦ Free.infinite (prod_finiteFundamentalGroup_iff.mp h).1)
      (fun h ↦ Free.notTrivialFirst (prod_trivialFirstHomology_reflect.1 h))
      (fun h ↦ ((prod_euler_iff _ _).mp h).elim Free.euler
        suspendedPlane_not_eulerCharacteristicZeroSpace)
      suspendedStabilizer o a
  | .mixed =>
    modify (yes Mixed.abelian) (no Mixed.torsionFree) (no Mixed.homology) Mixed.infinite
      Mixed.notTrivialFirst Mixed.euler
      (prod_finiteStabilizerOrbits Mixed.reps exists_isFreeMotion_sphere _) o a
  | .binaryWedge =>
    modify (no TorsionOrderBases.nonabelian) (no TorsionOrderBases.torsion)
      (yes TorsionOrderBases.homology) TorsionOrderBases.infinite TorsionOrderBases.first
      TorsionOrderBases.euler
      (prod_finiteStabilizerOrbits TorsionOrderBases.reps exists_isFreeMotion_sphere _) o a

variable (b : Base) (o a : Bool)

/-- The resulting space, with `o` selecting finitely many orbits and `a` a single attachment. -/
def Space := (realize b o a).X

instance : TopologicalSpace (Space b o a) := (realize b o a).top

attribute [local instance] Example.top

/-- Attach at vertices of the product structures. -/
theorem cw : CWComplexSpace (Space b o a) := (realize b o a).cw

/-- The finitely many pieces are compact. -/
theorem compact : CompactSpace (Space b o a) := (realize b o a).compact

/-- The pieces are connected and joined at vertices. -/
theorem connected : PreconnectedSpace (Space b o a) := (realize b o a).connected

/-- The product is nonempty. -/
theorem nonempty : Nonempty (Space b o a) := (realize b o a).nonempty

/-- Each modification destroys homogeneity. -/
theorem nonhomogeneous : ¬HomogeneousSpace (Space b o a) := (realize b o a).nonhomogeneous

/-- The sphere contributes higher homotopy. -/
theorem asph : ¬AsphericalSpace (Space b o a) := (realize b o a).algebra.asph

/-- The sphere contributes rational homology. -/
theorem rational : ¬RationallyAcyclicSpace (Space b o a) :=
  fun h ↦ Bool.false_ne_true ((realize b o a).algebra.rational.mp h)

/-- Multiplication by two preserves nonvanishing of the Euler characteristic. -/
theorem euler : ¬EulerCharacteristicZeroSpace (Space b o a) :=
  fun h ↦ Bool.false_ne_true ((realize b o a).algebra.euler.mp h)

/-- First homology is inherited from the base. -/
theorem first : ¬TrivialFirstHomologySpace (Space b o a) :=
  fun h ↦ Bool.false_ne_true ((realize b o a).algebra.first.mp h)

/-- Each fundamental group is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace (Space b o a) :=
  fun h ↦ Bool.false_ne_true ((realize b o a).algebra.finite.mp h)

/-- The sphere retract admits an antipodal map. -/
theorem fpp : ¬FixedPointProperty (Space b o a) :=
  fun h ↦ Bool.false_ne_true ((realize b o a).fixed.mp h)

/-- The fundamental group is inherited from the base. -/
theorem abelian : AbelianFundamentalGroupSpace (Space b o a) ↔ b.abelian :=
  (realize b o a).algebra.abelian

/-- The two infinite cyclic cases have torsion-free fundamental group. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace (Space b o a) ↔ b.groupFree :=
  (realize b o a).algebra.torsionFree

/-- The homology of a product with a sphere splits. -/
theorem homology : TorsionFreeHomologySpace (Space b o a) ↔ b.homologyFree :=
  (realize b o a).algebra.homology

/-- Only modifications without oscillating cylinders have finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace (Space b o a) ↔ o := (realize b o a).finiteOrbits

/-- The homeomorphism fixed-point property holds precisely for single attachments. -/
theorem hfpp : HomeomorphismFixedPointProperty (Space b o a) ↔ a :=
  (realize b o a).homeoFixed

end TopologyByExample.InfiniteSphereProducts
