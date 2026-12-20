/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPerfectBase
public import TopologyByExample.Spaces.CWFreeCross
public import TopologyByExample.Spaces.CWHigmanDouble
public import TopologyByExample.Spaces.CWFreeMods

/-!
# Aspherical complexes with perfect fundamental groups and prescribed symmetries

Start with an aspherical homology sphere, of dimension two or three in homology.
The choice of degree determines whether the Euler characteristic vanishes.
Optionally multiply by the rationally acyclic degree-two example to introduce
torsion. Each sphere has two vertices exchanged by a free involution. In the
product we use these vertices in the fibre over one vertex of the second factor.

Form a prism and choose among four modifications. These control the number of
homeomorphism orbits and the homeomorphism fixed-point property independently,
while preserving the homotopy type and the failure of the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.CWPerfect

open CWComplexes FinitePoset.HigmanAspherical

/-- The complex before forming a prism, equipped with two exchanged vertices. -/
structure Base (odd torsion : Bool) where
  /-- The underlying type. -/
  X : Type
  /-- The topology of the finite complex. -/
  [top : TopologicalSpace X]
  cw : CWComplexSpace X
  compact : CompactSpace X
  pathConnected : PathConnectedSpace X
  nontrivial : Nontrivial X
  pair : CWFreeMods.Pair X
  invariants : Invariants X odd torsion

attribute [local instance] Base.top Base.cw Base.compact Base.pathConnected Base.nontrivial
  CWDegree.cw CWDegree.compact CWDegree.pathConnected

/-- The even case is the double cylinder and the odd case is the union of two strips. -/
def sphere : (odd : Bool) → Base odd false
  | false =>
    { X := CWHigmanDouble.Space
      cw := CWHigmanDouble.cw
      compact := CWHigmanDouble.compact
      pathConnected := CWHigmanDouble.pathConnected
      nontrivial := CWHigmanDouble.nontrivial
      pair := @CWFreeMods.ofOrder _ _ (Fintype.ofFinite _) CWHigmanDouble.pathConnected.nonempty
        CWHigmanDouble.swap CWHigmanDouble.swap_twice CWHigmanDouble.swap_order
        CWHigmanDouble.swap_ne
      invariants := {
        nonabelian := CWHigmanDouble.nonabelian
        asph := CWHigmanDouble.asph
        trivialFirst := CWHigmanDouble.trivialFirst
        notRational := CWHigmanDouble.notRational
        homology := by simp [CWHigmanDouble.homology]
        euler := by simp [CWHigmanDouble.notEuler] } }
  | true =>
    { X := CWFreeCross.Space
      cw := CWFreeCross.cw
      compact := CWFreeCross.compact
      pathConnected := CWFreeCross.pathConnected
      nontrivial := CWFreeCross.nontrivial
      pair := @CWFreeMods.ofOrder _ _ (Fintype.ofFinite _) CWFreeCross.pathConnected.nonempty
        FreeRim.rotation FreeRim.rotation_spec.2.2 FreeRim.rotation_spec.1
        FreeRim.rotation_spec.2.1
      invariants := {
        nonabelian := CWFreeCross.nonabelian
        asph := CWFreeCross.asph
        trivialFirst := CWFreeCross.trivialFirst
        notRational := CWFreeCross.notRational
        homology := by simp [CWFreeCross.homology]
        euler := by simp [CWFreeCross.euler] } }

/-- Multiply by the degree-two example, keeping the marked pair at a single vertex
of that factor. -/
def Base.withDegree {odd : Bool} (b : Base odd false) : Base odd true where
  X := b.X × CWDegree.Space
  cw := by
    have := b.cw.t2
    exact prod_cwComplex_of_locallyCompact_left
  compact := inferInstance
  pathConnected := inferInstance
  nontrivial := inferInstance
  pair := b.pair.prod (@CWFreeMods.markedOrder _ (specializationOrder _) (Fintype.ofFinite _)
    CWDegree.pathConnected.nonempty)
  invariants := b.invariants.withDegree

/-- The product is used exactly when higher homology should have torsion. -/
def base (odd : Bool) : (torsion : Bool) → Base odd torsion
  | false => sphere odd
  | true => (sphere odd).withDegree

variable (odd torsion o hf : Bool)

/-- Form a prism and choose zero, one or two attachments. -/
def modified : CWFreeMods.Modification (base odd torsion).X o hf :=
  CWFreeMods.modify (base odd torsion).pair o hf

/-- The four parameters choose parity, torsion, orbit finiteness and the
homeomorphism fixed-point property. -/
def Space := (modified odd torsion o hf).X

instance : TopologicalSpace (Space odd torsion o hf) := (modified odd torsion o hf).top

attribute [local instance] CWFreeMods.Modification.top

/-- The prism and attachments have CW structures. -/
theorem cw : CWComplexSpace (Space odd torsion o hf) := (modified odd torsion o hf).cw

/-- All the attached pieces are compact. -/
theorem compact : CompactSpace (Space odd torsion o hf) := (modified odd torsion o hf).compact

/-- The connected pieces meet at the attachment points. -/
theorem connected : PreconnectedSpace (Space odd torsion o hf) :=
  (modified odd torsion o hf).connected

/-- None of these prisms or attached spaces is homogeneous. -/
theorem nonhomogeneous : ¬HomogeneousSpace (Space odd torsion o hf) :=
  (modified odd torsion o hf).notHomogeneous

/-- The attachments and the prism retract up to homotopy to the original complex. -/
theorem invariants : Invariants (Space odd torsion o hf) odd torsion :=
  (base odd torsion).invariants.pullback (modified odd torsion o hf).equiv

/-- The fundamental group retains a nonabelian factor. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace (Space odd torsion o hf) :=
  (invariants odd torsion o hf).nonabelian

/-- All higher homotopy groups vanish. -/
theorem asph : AsphericalSpace (Space odd torsion o hf) := (invariants odd torsion o hf).asph

/-- The fundamental group is perfect. -/
theorem trivialFirst : TrivialFirstHomologySpace (Space odd torsion o hf) :=
  (invariants odd torsion o hf).trivialFirst

/-- Rational homology detects the original homology sphere. -/
theorem notRational : ¬RationallyAcyclicSpace (Space odd torsion o hf) :=
  (invariants odd torsion o hf).notRational

/-- Euler characteristic vanishes precisely in the odd case. -/
theorem euler : EulerCharacteristicZeroSpace (Space odd torsion o hf) ↔ odd :=
  (invariants odd torsion o hf).euler

/-- Integral homology has torsion precisely in the product cases. -/
theorem homology : TorsionFreeHomologySpace (Space odd torsion o hf) ↔ ¬torsion :=
  (invariants odd torsion o hf).homology

/-- Each space admits a continuous self-map without fixed points. -/
theorem fpp : ¬FixedPointProperty (Space odd torsion o hf) :=
  (modified odd torsion o hf).fixed

/-- There are finitely many orbits precisely without oscillating attachments. -/
theorem orbits : FinitelyManyOrbitsSpace (Space odd torsion o hf) ↔ o :=
  (modified odd torsion o hf).orbits

/-- The single-attachment cases force homeomorphisms to have fixed points. -/
theorem hfpp : HomeomorphismFixedPointProperty (Space odd torsion o hf) ↔ hf :=
  (modified odd torsion o hf).hfpp

end TopologyByExample.CWPerfect
