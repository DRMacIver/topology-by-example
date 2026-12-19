/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Spaces.CWProductAttachments
public import TopologyByExample.Spaces.HigmanRealization

/-!
# Products of Higman's acyclic complex with spheres and projective planes

The sphere factor controls the Euler characteristic. A suspended real projective
plane adds torsion without changing the fundamental group or the rational homology.
The complex projective plane supplies the fixed-point property by the Lefschetz
calculation for a product with a rationally acyclic space. We also include the two
rationally acyclic products of the binary icosahedral complex with the projective
plane and its suspension.

The product and stabilizer arguments are adapted from Deklan Webster's
`AcyclicProductGadgets` and `RationalProductGadgets`, written by Claude Opus 5.5
(Anthropic's AI model) under his direction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWProducts

open CWComplexes CWManifolds GraphStick CWGadgetVariants SphereGadgets IcosahedralWitnesses
  IcosahedralSpheres SuspensionSpheres AcyclicProducts ComplexPlane ComplexPlaneWitnesses
  AcyclicProductGadgets RationalProductGadgets

local notation "A" => HigmanRealization.Space
local notation "D" => HigmanRealization.Suspended.Space
local notation "K" => PoincareMinusBall.Space

attribute [local instance] HigmanRealization.cw HigmanRealization.compact
  HigmanRealization.pathConnected HigmanRealization.nontrivial HigmanRealization.acyclic
  HigmanRealization.rational HigmanRealization.trivialFirst HigmanRealization.homology
  HigmanRealization.Suspended.rational HigmanRealization.Suspended.trivialFirst
  PoincareMinusBall.cw PoincareMinusBall.compact
  sphere_cwComplexSpace Sphere.compactSpace sphere_simplyConnected threeSphere_cwComplexSpace
  threeSphere_pathConnectedSpace threeSphere_homogeneous threeSphere_nontrivial
  threeSphere_compactSpace threeSphere_simplyConnected RealProjectivePlane.compactSpace
  RealProjectivePlane.t2Space RealProjectivePlane.nontrivial realProjectivePlane_homogeneous
  realProjectivePlane_cwComplexSpace SuspendedPlane.cwComplexSpace SuspendedPlane.simply
  plane_t2 plane_compact plane_path plane_cw plane_homogeneous plane_simplyConnected
  plane_nontrivial

local instance : T2Space A := HigmanRealization.cw.t2
local instance : T2Space K := PoincareMinusBall.cw.t2
local instance : PathConnectedSpace K := PoincareMinusBall.acyclic.pathConnected
local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected
local instance : Nontrivial SuspendedPlane := by
  let a := Classical.arbitrary RealProjectivePlane
  exact ⟨CWSuspension.q (a, 0), CWSuspension.q (a, 1), fun h ↦ (show (0 : I) ≠ 1 from zero_ne_one)
    (congrArg (CWSuspension.ht (X := RealProjectivePlane)) h)⟩

local instance {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CWComplexSpace X]
    [CompactSpace X] [T2Space X] [CWComplexSpace Y] :
    CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left

/-- Deleting any one point of the product leaves it connected. -/
theorem uncut {B M : Type} [TopologicalSpace B] [TopologicalSpace M]
    [PathConnectedSpace B] [Nontrivial B] [PathConnectedSpace M] [Nontrivial M] (z : B × M) :
    IsPreconnected ({z}ᶜ : Set (B × M)) :=
  prod_compl_singleton_isPreconnected z.1 z.2

section Products

variable {B M : Type} [TopologicalSpace B] [TopologicalSpace M]
  [CWComplexSpace B] [CompactSpace B] [T2Space B] [PathConnectedSpace B] [Nontrivial B]
  [CWComplexSpace M] [CompactSpace M] [T2Space M] [PathConnectedSpace M] [Nontrivial M]
  [SimplyConnectedSpace M] [TrivialFirstHomologySpace B] [RationallyAcyclicSpace B]

omit [T2Space B] [PathConnectedSpace B] [T2Space M] [PathConnectedSpace M]
  [TrivialFirstHomologySpace B] in
/-- A simply connected factor contributes higher homotopy and rational homology. -/
theorem algebra {free zero : Bool}
    (na : ¬AbelianFundamentalGroupSpace B) (inf : ¬FiniteFundamentalGroupSpace B)
    (tf : TorsionFreeFundamentalGroupSpace B) (asph : ¬AsphericalSpace M)
    (rat : ¬RationallyAcyclicSpace M) (eu : EulerCharacteristicZeroSpace M ↔ zero)
    (first : TrivialFirstHomologySpace (B × M))
    (hom : TorsionFreeHomologySpace (B × M) ↔ free) :
    Algebra (acyclicFactors false true free zero false) (B × M) where
  abelian := no fun h ↦ na (prod_abelianFundamentalGroup_iff.mp h).1
  asph h := asph (prod_aspherical_iff.mp h).2
  finite := no fun h ↦ inf (prod_finiteFundamentalGroup_iff.mp h).1
  torsionFree := yes (prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨tf, simplyConnected_torsionFreeFundamentalGroup⟩)
  first := yes first
  homology := hom
  euler := by
    rw [prod_euler_iff, or_iff_right (rationallyAcyclic_not_eulerCharacteristicZero (X := B))]
    exact eu
  rational := no fun h ↦ rat (prod_rationallyAcyclic_reflect.2 h)

variable [HomogeneousSpace M]

/-- The sphere factor supplies a motion, also after inserting the suspension. -/
def sphereProduct {j : ℕ} {zero : Bool} (s : M ≃ₜ EuclSphere (j + 2))
    (asph : ¬AsphericalSpace M) (rat : ¬RationallyAcyclicSpace M)
    (eu : EulerCharacteristicZeroSpace M ↔ zero) (move : ∀ x : M, ∃ g, IsFreeMotion x g)
    (susp o a : Bool) : Example (acyclicFactors false true (!susp) zero false) o a false := by
  cases susp
  · let z := point (A × M)
    have hg := (move z.2).choose_spec
    exact moving (algebra HigmanRealization.nonabelian HigmanRealization.infinite
      HigmanRealization.torsionFree asph rat eu (trivialFirstHomology_prod_sphere s)
      (yes (torsionFreeHomology_prod_sphere s))) uncut
      (prod_finiteStabilizerOrbits HigmanRealization.reps move z) ⟨_, hg.prod_right⟩ o a
  · let z := point (D × M)
    have hg := (move z.2).choose_spec
    have hs : FiniteStabilizerOrbits z :=
      FiniteStabilizerOrbits.map (Homeomorph.prodAssoc _ _ _).symm
        (finiteStabilizerOrbits_prod HigmanRealization.reps
          ((suspension_finiteStabilizerOrbits z.1.2).prod
            (finiteStabilizerOrbits_of_homogeneous z.2))
          (hg.prod_right (z := (z.1.2, z.2))) z.1.1)
    exact moving (algebra HigmanRealization.Suspended.nonabelian
      HigmanRealization.Suspended.infinite HigmanRealization.Suspended.torsionFree asph rat eu
      (trivialFirstHomology_prod_sphere s) (no fun h ↦ HigmanRealization.Suspended.homology
        (prod_torsionFreeHomology_reflect.1 h))) uncut hs ⟨_, hg.prod_right⟩ o a

/-- The complex projective plane gives fixed points over a rationally acyclic factor. -/
def withPlane {free : Bool}
    (na : ¬AbelianFundamentalGroupSpace B) (inf : ¬FiniteFundamentalGroupSpace B)
    (tf : TorsionFreeFundamentalGroupSpace B)
    (hom : TorsionFreeHomologySpace (B × Plane) ↔ free)
    (hs : FiniteStabilizerOrbits (point (B × Plane))) (o : Bool) :
    Example (acyclicFactors false true free false false) o true true := by
  have first := (trivialFirstHomologySpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm B Plane).toHomotopyEquiv).mpr (plane_prod_trivialFirst B)
  have := plane_prod_fixedPoint B
  exact marked (algebra na inf tf plane_not_aspherical plane_not_acyclic
    (no plane_not_euler_zero) first hom) uncut hs
    (TopologyByExample.Homeomorph.fixedPointProperty_of_homeomorph (Homeomorph.prodComm _ _)) o

/-- Mark the Higman product with the complex projective plane. -/
def planeProduct (susp o : Bool) :
    Example (acyclicFactors false true (!susp) false false) o true true := by
  cases susp
  · let z := point (A × Plane)
    exact withPlane HigmanRealization.nonabelian HigmanRealization.infinite
      HigmanRealization.torsionFree (yes ((torsionFreeHomologySpace_iff_of_homotopyEquiv
        (Homeomorph.prodComm A Plane).toHomotopyEquiv).mpr (plane_prod_torsionFree A)))
      (finiteStabilizerOrbits_prod_of_motion HigmanRealization.reps
        (finiteStabilizerOrbits_of_homogeneous z.2) (plane_isMotion _) z.1) o
  · let z := point (D × Plane)
    exact withPlane HigmanRealization.Suspended.nonabelian HigmanRealization.Suspended.infinite
      HigmanRealization.Suspended.torsionFree (no fun h ↦ HigmanRealization.Suspended.homology
        (prod_torsionFreeHomology_reflect.1 h))
      (FiniteStabilizerOrbits.map (Homeomorph.prodAssoc _ _ _).symm
        (finiteStabilizerOrbits_prod_of_motion HigmanRealization.reps
          ((suspension_finiteStabilizerOrbits z.1.2).prod
            (finiteStabilizerOrbits_of_homogeneous z.2))
          ((plane_isMotion z.2).prod_right z.1.2) z.1.1)) o

end Products

/-- The suspended factor adds torsion to the rationally acyclic complex. -/
theorem higmanSuspension : Algebra (acyclicFactors false true false false true) D where
  abelian := no HigmanRealization.Suspended.nonabelian
  asph := HigmanRealization.Suspended.asph
  finite := no HigmanRealization.Suspended.infinite
  torsionFree := yes HigmanRealization.Suspended.torsionFree
  first := yes HigmanRealization.Suspended.trivialFirst
  homology := no HigmanRealization.Suspended.homology
  euler := no HigmanRealization.Suspended.euler
  rational := yes HigmanRealization.Suspended.rational

/-- The binary icosahedral group supplies finite nonabelian fundamental groups. -/
theorem icosahedral {M : Type} [TopologicalSpace M] [Nonempty M] {first : Bool}
    (fin : FiniteFundamentalGroupSpace M) (asph : ¬AsphericalSpace M)
    (h : TrivialFirstHomologySpace (K × M) ↔ first) (ht : ¬TorsionFreeHomologySpace M)
    (rat : RationallyAcyclicSpace (K × M)) :
    Algebra (acyclicFactors true first false false true) (K × M) where
  abelian := no fun a ↦
    IcosahedralWitnesses.K.not_abelian (prod_abelianFundamentalGroup_iff.mp a).1
  asph a := asph (prod_aspherical_iff.mp a).2
  finite := yes (prod_finiteFundamentalGroup_iff.mpr
    ⟨PoincareMinusBall.finiteFundamentalGroup, fin⟩)
  torsionFree := no fun a ↦ IcosahedralWitnesses.K.not_torsionFree
    (prod_torsionFreeFundamentalGroup_iff.mp a).1
  first := h
  homology := no fun a ↦ ht (prod_torsionFreeHomology_reflect.2 a)
  euler := no (rationallyAcyclic_not_eulerCharacteristicZero (h := rat))
  rational := yes rat

/-- Use the real projective plane or its suspension to choose the first homology. -/
def icosahedralProduct (susp o : Bool) :
    Example (acyclicFactors true susp false false true) o true true := by
  have := k_hasFiniteIsotopyReps.finitelyManyOrbits
  cases susp
  · have := HomeoGroups.homogeneous_finitelyManyOrbits (X := RealProjectivePlane)
    exact acyclicProduct (icosahedral realProjectivePlane_finiteFundamentalGroup
      realProjectivePlane_not_aspherical (no fun h ↦ realProjectivePlane_not_trivialFirstHomology
        (prod_trivialFirstHomology_reflect.2 h)) realProjectivePlane_not_torsionFreeHomology
      KRP.baseRational) uncut HomeoGroups.prod_finitelyManyOrbits o
  · have := SuspendedPlane.orbits
    exact acyclicProduct (icosahedral simplyConnected_finiteFundamentalGroup
      (fun h ↦ SuspendedPlane.torsion (acyclic_torsionFreeHomology
        (h := acyclic_of_simplyConnected_aspherical h)))
      (yes trivialFirstHomologySpace_k_prod_suspendedPlane) SuspendedPlane.torsion
      KSPP.baseRational) uncut HomeoGroups.prod_finitelyManyOrbits o

/-- Choice of factors and attachment. In all cases `o` selects the alternative
without oscillating cylinders. In the sphere case `a` selects a single attachment. -/
inductive Model
  /-- A Higman product with a sphere. -/
  | sphere (susp odd o a : Bool)
  /-- A Higman product with the complex projective plane. -/
  | plane (susp o : Bool)
  /-- The Higman complex times the suspended real projective plane. -/
  | higman (o : Bool)
  /-- The binary icosahedral complex times the real projective plane or its suspension. -/
  | binary (susp o : Bool)

/-- Homotopy invariants as a function of the product factors. -/
def Model.invariants : Model → Invariants
  | .sphere s odd _ _ => acyclicFactors false true (!s) odd false
  | .plane s _ => acyclicFactors false true (!s) false false
  | .higman _ => acyclicFactors false true false false true
  | .binary s _ => acyclicFactors true s false false true

/-- Whether the construction avoids oscillating cylinders. -/
def Model.plain : Model → Bool
  | .sphere _ _ o _ | .plane _ o | .higman o | .binary _ o => o

/-- Whether the product has a sphere factor. -/
def Model.spherical : Model → Bool
  | .sphere .. => true
  | _ => false

/-- Whether every homeomorphism has a fixed point. -/
def Model.fixedHomeos : Model → Bool
  | .sphere _ _ _ a => a
  | _ => true

/-- Realize the specified product and modification. -/
def realize (m : Model) : Example m.invariants m.plain m.fixedHomeos (!m.spherical) :=
  match m with
  | .sphere s false o a => sphereProduct (j := 0) (Homeomorph.refl (EuclSphere 2))
      sphere_not_aspherical sphere_not_rationallyAcyclic (no sphere_not_eulerCharacteristicZero)
      exists_isFreeMotion_sphere s o a
  | .sphere s true o a => sphereProduct (j := 1) threeSphereHomeomorphEuclSphere3
      threeSphere_not_aspherical threeSphere_not_rationallyAcyclic
      (yes threeSphere_eulerCharacteristicZero)
      exists_isFreeMotion_group s o a
  | .plane s o => planeProduct s o
  | .higman o =>
    have := HigmanRealization.reps.finitelyManyOrbits
    have := SuspendedPlane.orbits
    acyclicProduct higmanSuspension uncut HomeoGroups.prod_finitelyManyOrbits o
  | .binary s o => icosahedralProduct s o

/-- A compact CW-complex with the chosen factors and modification. -/
def Space (m : Model) : Type := (realize m).X

instance (m : Model) : TopologicalSpace (Space m) := (realize m).top

attribute [local instance] Example.top

variable (m : Model)

/-- Each construction glues finite cell structures. -/
theorem cw : CWComplexSpace (Space m) := (realize m).cw

/-- Each construction uses only finitely many compact pieces. -/
theorem compact : CompactSpace (Space m) := (realize m).compact

/-- The pieces are connected and attached at points. -/
theorem connected : PreconnectedSpace (Space m) := (realize m).connected

/-- Each example contains the original product. -/
theorem nonempty : Nonempty (Space m) := (realize m).nonempty

/-- Each construction breaks homogeneity. -/
theorem nonhomogeneous : ¬HomogeneousSpace (Space m) := (realize m).nonhomogeneous

/-- The nonabelian fundamental group of the first factor survives. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace (Space m) := by
  have h : m.invariants.abelian = false := by cases m <;> rfl
  exact fun a ↦ Bool.false_ne_true (h.symm.trans ((realize m).algebra.abelian.mp a))

/-- Higher homotopy is detected by a retract. -/
theorem asph : ¬AsphericalSpace (Space m) := (realize m).algebra.asph

/-- The binary icosahedral products have finite fundamental group. -/
theorem finite : FiniteFundamentalGroupSpace (Space m) ↔ m.invariants.finite :=
  (realize m).algebra.finite

/-- Exactly the Higman products have torsion-free fundamental group. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace (Space m) ↔ ¬m.invariants.finite :=
  (realize m).algebra.torsionFree.trans (by cases m <;> simp [Model.invariants, acyclicFactors])

/-- The unsuspended real projective plane is the only source of first homology. -/
theorem first : TrivialFirstHomologySpace (Space m) ↔ m.invariants.first :=
  (realize m).algebra.first

/-- Torsion is contributed by the real projective plane or its suspension. -/
theorem homology : TorsionFreeHomologySpace (Space m) ↔ m.invariants.free :=
  (realize m).algebra.homology

/-- Only the three-sphere factor makes the Euler characteristic vanish. -/
theorem euler : EulerCharacteristicZeroSpace (Space m) ↔ m.invariants.zero :=
  (realize m).algebra.euler

/-- Both sphere factors and the complex projective plane contribute rational homology. -/
theorem rational : RationallyAcyclicSpace (Space m) ↔ m.invariants.rational :=
  (realize m).algebra.rational

/-- Oscillating cylinders force infinitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace (Space m) ↔ m.plain := (realize m).finiteOrbits

/-- Single attachments and rationally acyclic prisms force homeomorphisms to have fixed points. -/
theorem hfpp : HomeomorphismFixedPointProperty (Space m) ↔ m.fixedHomeos :=
  (realize m).homeoFixed

/-- Only products with spheres admit fixed-point-free continuous maps. -/
theorem fpp : FixedPointProperty (Space m) ↔ !m.spherical := (realize m).fixed

end TopologyByExample.CWProducts
