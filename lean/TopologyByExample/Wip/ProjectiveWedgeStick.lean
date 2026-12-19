/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.ProjectiveWedgeGadgets
public import TopologyByExample.Wip.WedgeHomology

/-!
# An arc attached to the wedge of two real projective planes

Let `W = ℝP² ∨ ℝP²`, and attach an arc at the joining point. The joining point is a `0`-cell of
the wedge CW structure, so the result is a CW-complex. Every homeomorphism of the wedge of a
homeomorphism of each projective plane fixing the basepoint fixes the joining point, and the
projective plane is homogeneous, so the stabilizer of the joining point has finitely many orbits;
hence the space has finitely many homeomorphism orbits. It is homotopy equivalent to `W`, which
is rationally acyclic, so it has the fixed-point property.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.ProjectiveWedgeGadgets

open CWComplexes CWManifolds Wild GraphStick CWGadgetVariants SphereGadgets AcyclicProducts
  OpenProblems.Solutions.Sweep30GDoubleStick

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_cwComplexSpace realProjectivePlane_homogeneous
  RW.cw RW.compact RW.pathConnected RW.rational RW.nontrivial

local instance : T2Space RW := RW.cw.t2

local instance : PreconnectedSpace RealProjectivePlane :=
  have := realProjectivePlane_rationallyAcyclic.pathConnected
  inferInstance

/-- `W` with an arc attached at the joining point. -/
abbrev RWStick := CWStick RW (WedgeAt.inl basePoint)

namespace RWStick

/-- Attach the arc at a wedge of `0`-cells, and move it to the basepoint by a homeomorphism of
each summand. -/
theorem cw : CWComplexSpace RWStick := by
  let c := cwComplexOfAntipodalQuotient (n := 2) RealProjectivePlane.ofSphere
    RealProjectivePlane.continuous_ofSphere RealProjectivePlane.surjective_ofSphere
    RealProjectivePlane.ofSphere_eq_iff
  let i : c.cell 0 := PLift.up (Nat.zero_le 2)
  obtain ⟨f, hf⟩ := realProjectivePlane_homogeneous.out (c.map 0 i 0) basePoint
  have := WedgeAt.cwStick_inl_cwComplexSpace c c i i
  exact cwComplexSpace_of_homeomorph (WedgeAt.congrHomeomorph (WedgeAt.congrHomeomorph f f hf hf)
    (Homeomorph.refl I) (WedgeAt.congrHomeomorph_inl f f hf hf _ ▸ congrArg WedgeAt.inl hf) rfl)

/-- `W` and the arc are compact. -/
theorem compact : CompactSpace RWStick := cwStick_compactSpace

/-- The arc meets the connected space `W`. -/
theorem connected : PreconnectedSpace RWStick := cwStick_connectedSpace.toPreconnectedSpace

/-- Wedges of homeomorphisms of the two projective planes fixing the basepoint have finitely many
orbits, since the projective plane is homogeneous. -/
theorem stab : FiniteStabilizerOrbits (WedgeAt.inl basePoint : RW) :=
  WedgeAt.finiteStabilizerOrbits_inl (finiteStabilizerOrbits_of_homogeneous _)
    (finiteStabilizerOrbits_of_homogeneous _)

/-- The stabilizer of the attaching point has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace RWStick := stab.stick

/-- The free end of the arc is not a cut point, but its interior points are. -/
theorem nonhomogeneous : ¬HomogeneousSpace RWStick := cwStick_not_homogeneous_of_preconnected _

/-- Contracting the arc. -/
def e : ContinuousMap.HomotopyEquiv RWStick RW := cwStickHomotopyEquiv

/-- The space is homotopy equivalent to `W`, which is rationally acyclic. -/
theorem rational : RationallyAcyclicSpace RWStick :=
  (rationallyAcyclicSpace_iff_of_homotopyEquiv e).mpr RW.rational

/-- A compact rationally acyclic CW-complex has the fixed-point property. -/
theorem fpp : FixedPointProperty RWStick := by
  have := cw
  have := compact
  have := rational
  exact cw_compact_rationallyAcyclic_fixedPointProperty

/-- A homeomorphism is in particular a continuous self-map. -/
theorem hfpp : HomeomorphismFixedPointProperty RWStick :=
  have := fpp
  HomeoGroups.fixedPointProperty_hfpp

/-- The fundamental group is that of `W`, which is infinite. -/
theorem infinite : ¬FiniteFundamentalGroupSpace RWStick :=
  fun h ↦ RW.infinite ((FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of `W`, which is nonabelian. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace RWStick :=
  fun h ↦ RW.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- The fundamental group is that of `W`, which has torsion. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace RWStick :=
  fun h ↦ RW.torsion ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h)

/-- Aspherical CW-complexes have torsion-free fundamental group. -/
theorem asph : ¬AsphericalSpace RWStick := fun _ ↦
  have := cw
  have := compact
  torsion AsphericalCW.torsionFree

/-- The first homology is that of `W`, which is nonzero. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace RWStick :=
  fun h ↦ RW.not_trivialFirstHomologySpace
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- The homology is that of `W`, which has torsion. -/
theorem not_torsionFreeHomologySpace : ¬TorsionFreeHomologySpace RWStick :=
  fun h ↦ RW.not_torsionFreeHomologySpace
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv e).mp h)

/-- A rationally acyclic space has Euler characteristic one. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace RWStick :=
  have := rational
  rationallyAcyclic_not_eulerCharacteristicZero

/-- An H-space has abelian fundamental group. -/
theorem hspace : ¬AdmitsHSpaceStructure RWStick :=
  have := cw
  have := connected
  have : PathPreconnectedSpace RWStick := cw_connected_pathPreconnected
  not_hSpace_of_not_abelian nonabelian

end RWStick

end TopologyByExample.ProjectiveWedgeGadgets
