/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameOscillation
public import TopologyByExample.Theorems.WedgePositiveHomology
public import TopologyByExample.Theorems.WedgeFundamentalGroup
import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
import TopologyByExample.Theorems.TinyBundle013
import TopologyByExample.Theorems.SingularHomologyHurewicz

/-!
# Extending a fixed-point complex of Euler characteristic zero

Adjoin a rationally acyclic finite complex to a simply connected complex of
Euler characteristic zero at a vertex. This preserves the fixed-point
property and Euler characteristic. The second summand supplies the
fundamental group. Attaching an oscillating cylinder at the common vertex
changes the number of orbits from finite to infinite, with the same
homotopy type and fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWZeroExtension

open CWComplexes CWFrame CWFrame.Wedge Wild FinitePoset.Pi1Cert

/-- A simply connected fixed-point complex of Euler characteristic zero
with no H-space structure. -/
structure Core where
  /-- The space with its chosen vertex and contracting neighbourhood. -/
  b : Based
  /-- The fundamental group is trivial. -/
  simple : SimplyConnectedSpace b.X
  /-- Every self-map has a fixed point. -/
  fixed : FixedPointProperty b.X
  /-- The Euler characteristic vanishes. -/
  euler : EulerCharacteristicZeroSpace b.X
  /-- There is no multiplication with homotopy unit. -/
  noH : ¬AdmitsHSpaceStructure b.X
  /-- The space has at least two points. -/
  nontrivial : Nontrivial b.X

/-- A nondegenerate rationally acyclic complex to attach at a vertex. -/
structure Summand where
  /-- The space with its chosen vertex and contracting neighbourhood. -/
  b : Based
  /-- The positive rational homology vanishes and the space is path connected. -/
  rational : RationallyAcyclicSpace b.X
  /-- The space has at least two points. -/
  nontrivial : Nontrivial b.X

attribute [local instance] Core.simple Core.nontrivial Summand.rational Summand.nontrivial

/-- Either the wedge or the wedge with an oscillating cylinder at its vertex. -/
structure Extension (a : Core) (c : Summand) (o : Bool) where
  /-- The resulting space. -/
  X : Type
  /-- Its topology. -/
  [top : TopologicalSpace X]
  /-- The joining point is a vertex. -/
  cw : CWComplexSpace X
  /-- There are finitely many closed cells. -/
  compact : CompactSpace X
  /-- The pieces meet at a common vertex. -/
  connected : PreconnectedSpace X
  /-- The cylinder contracts relative to its vertex. -/
  equiv : ContinuousMap.HomotopyEquiv X (a.b.join c.b).X
  /-- The resulting space is inhomogeneous. -/
  nonhomogeneous : ¬HomogeneousSpace X
  /-- Only the unmodified wedge has finitely many orbits. -/
  orbits : FinitelyManyOrbitsSpace X ↔ o
  /-- Every continuous self-map has a fixed point. -/
  fixed : FixedPointProperty X
  /-- A multiplication would induce one on the core. -/
  noH : ¬AdmitsHSpaceStructure X

attribute [instance] Extension.top

/-- Both options have the homotopy type of the wedge. -/
def extend (a : Core) (c : Summand) (o : Bool) : Extension a c o := by
  let b := a.b.join c.b
  have := c.b.cw
  have := c.rational.pathConnected
  have : PathConnectedSpace b.X := WedgeAt.pathConnectedSpace_of_summands
  have hf : FixedPointProperty b.X :=
    a.b.join_fpp c.b a.fixed cw_compact_rationallyAcyclic_fixedPointProperty
  have hh : ¬AdmitsHSpaceStructure b.X := a.b.join_noH c.b c.rational.pathConnected a.noH
  cases o
  · have : Nontrivial b.X := WedgeAt.nontrivial_of_right
    have := OscillatingCylinder.contractible
    have hn : ¬FinitelyManyOrbitsSpace (Attach b.pt) :=
      infinite_of_no_cut_right oscillating_no_cut OscillatingCylinder.infinite_orbits
    exact {
      X := Attach b.pt
      cw := b.attach_cw
      compact := attach_compact
      connected := attach_connected
      equiv := attachEquiv b.pt
      nonhomogeneous := fun _ ↦ hn HomeoGroups.homogeneous_finitelyManyOrbits
      orbits := iff_of_false hn (by decide)
      fixed := b.attach_fixed hf
      noH := b.wedge_noH origin hh }
  · exact {
      X := b.X
      cw := b.cw
      compact := b.compact
      connected := inferInstance
      equiv := .refl b.X
      nonhomogeneous := a.b.join_nonhomogeneous c.b inferInstance
      orbits := iff_of_true b.stab.finitelyManyOrbits rfl
      fixed := hf
      noH := hh }

namespace Extension

variable {a : Core} {c : Summand} {o : Bool} (E : Extension a c o)

private theorem path (a : Core) (c : Summand) : PathConnectedSpace (a.b.join c.b).X := by
  have := c.rational.pathConnected
  exact WedgeAt.pathConnectedSpace_of_summands

/-- The contribution of the attached complex cancels that of the gluing point. -/
theorem euler : EulerCharacteristicZeroSpace E.X := by
  have := a.b.cw
  obtain ⟨z, hz⟩ := cw_compact_hasEuler_all a.b.X
  obtain rfl := (HasEulerOver.zero_iff (hz ℚ)).mp a.euler
  have he : HasEuler c.b.X 1 := HasEulerOver.of_acyclic
  exact (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv E.equiv).mpr
    (HasEulerOver.euler_zero (a.b.join_euler c.b (hz ℚ) he))

/-- An aspherical simply connected retract would be acyclic. -/
theorem notAspherical : ¬AsphericalSpace E.X := by
  intro h
  have h' := (asphericalSpace_iff_of_homotopyEquiv E.equiv).mp h
  have hv : AsphericalSpace a.b.X := asphericalSpace_of_retract
    ⟨WedgeAt.inl, WedgeAt.continuous_inl⟩ ⟨WedgeAt.retractLeft, WedgeAt.continuous_retractLeft⟩
    WedgeAt.retractLeft_inl (hY := h')
  have := acyclic_of_simplyConnected_aspherical hv
  have : RationallyAcyclicSpace a.b.X := acyclic_rationallyAcyclic
  exact rationallyAcyclic_not_eulerCharacteristicZero a.euler

/-- Identifying the fundamental group of the wedge at its vertex. -/
def groupEquiv (a : Core) (c : Summand) :
    FundamentalGroup (a.b.join c.b).X (WedgeAt.inr c.b.pt) ≃* FundamentalGroup c.b.X c.b.pt :=
  (WedgeAt.fundamentalGroupEquivInr a.b.opened c.b.opened a.b.mem c.b.mem
    a.b.contraction c.b.contraction c.b.pt).symm

/-- The fundamental group is abelian exactly when that of the second summand is. -/
theorem abelian : AbelianFundamentalGroupSpace E.X ↔ AbelianFundamentalGroupSpace c.b.X := by
  have := path a c
  have := c.rational.pathConnected
  exact (abelianFundamentalGroupSpace_iff_of_homotopyEquiv E.equiv).trans
    ((abelianFundamentalGroupSpace_iff_of_mulEquiv (groupEquiv a c)).trans
      (abelianFundamentalGroupSpace_iff_of_mulEquiv
        (MulEquiv.refl (FundamentalGroup c.b.X c.b.pt))).symm)

/-- The fundamental group is finite exactly when that of the second summand is. -/
theorem finite : FiniteFundamentalGroupSpace E.X ↔ FiniteFundamentalGroupSpace c.b.X := by
  have := path a c
  have := c.rational.pathConnected
  exact (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv E.equiv).trans
    ((finiteFundamentalGroupSpace_iff_of_mulEquiv (groupEquiv a c)).trans
      (finiteFundamentalGroupSpace_iff_of_mulEquiv
        (MulEquiv.refl (FundamentalGroup c.b.X c.b.pt))).symm)

/-- The fundamental group is torsion-free exactly when that of the second summand is. -/
theorem torsionFree :
    TorsionFreeFundamentalGroupSpace E.X ↔ TorsionFreeFundamentalGroupSpace c.b.X := by
  have := path a c
  have := c.rational.pathConnected
  exact (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv E.equiv).trans
    ((torsionFreeFundamentalGroupSpace_iff_of_mulEquiv (groupEquiv a c)).trans
      (torsionFreeFundamentalGroupSpace_iff_of_mulEquiv
        (MulEquiv.refl (FundamentalGroup c.b.X c.b.pt))).symm)

/-- The simply connected core does not change first integral homology. -/
theorem first : TrivialFirstHomologySpace E.X ↔ TrivialFirstHomologySpace c.b.X := by
  refine (trivialFirstHomologySpace_iff_of_homotopyEquiv E.equiv).trans ?_
  refine (WedgeAt.trivialFirstHomology_iff_of_contractions a.b.opened c.b.opened a.b.mem
    c.b.mem a.b.contraction c.b.contraction).trans ?_
  exact and_iff_right simplyConnected_trivialFirstHomology

/-- Torsion in integral homology occurs exactly when it occurs on a summand. -/
theorem homology : TorsionFreeHomologySpace E.X ↔
    TorsionFreeHomologySpace a.b.X ∧ TorsionFreeHomologySpace c.b.X :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv E.equiv).trans
    (WedgeAt.torsionFreeHomology_iff_of_contractions a.b.opened c.b.opened a.b.mem c.b.mem
      a.b.contraction c.b.contraction)

end Extension

end TopologyByExample.CWZeroExtension
