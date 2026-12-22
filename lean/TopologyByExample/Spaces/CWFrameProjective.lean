/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameOscillation
import TopologyByExample.Theorems.RigidCountableHomotopy
import TopologyByExample.Theorems.TinyBundle013

/-!
# Fixed points with Euler characteristic zero and infinite fundamental group

Join two real projective planes to the five-summand wedge. Their wedge is a
retract with infinite fundamental group. A single plane detects torsion in the
fundamental group and nonzero first homology. Attaching a contractible cylinder
changes the orbit count. The choice of chart at a vertex follows the construction
in `CWFirstHomology`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame.Projective

open CWComplexes CWManifolds Wild

attribute [local instance] positive_nonempty RealProjectivePlane.compactSpace
  RealProjectivePlane.t2Space RealProjectivePlane.nontrivial realProjectivePlane_cwComplexSpace
  realProjectivePlane_homogeneous

local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

/-- Choose a Euclidean chart containing the vertex. -/
def plane : Wedge.Based := by
  let c := cwComplexOfAntipodalQuotient (n := 2) RealProjectivePlane.ofSphere
    RealProjectivePlane.continuous_ofSphere RealProjectivePlane.surjective_ofSphere
    RealProjectivePlane.ofSphere_eq_iff
  let i : c.cell 0 := PLift.up (Nat.zero_le 2)
  let p := rp2OpenUHomeomorph.symm 0
  let h := realProjectivePlane_homogeneous.out (c.map 0 i 0) p.val
  let f := h.choose
  have hm : c.map 0 i 0 ∈ f ⁻¹' rp2OpenU := by
    rw [Set.mem_preimage]
    exact h.choose_spec.symm ▸ p.property
  exact {
    X := RealProjectivePlane
    cells := c
    vertex := i
    U := f ⁻¹' rp2OpenU
    opened := isOpen_rp2OpenU.preimage f.continuous
    mem := hm
    contraction := WedgeAt.chartContraction _ ((f.subtype fun _ ↦ Iff.rfl).trans rp2OpenUHomeomorph)
    stab := finiteStabilizerOrbits_of_homogeneous _ }

/-- Two copies meeting at their common vertex. -/
abbrev pair := plane.join plane

/-- Adjoin both projective planes to the fixed-point complex. -/
abbrev base := (Wedge.bouquet P).join pair

/-- The resulting seven-summand wedge. -/
abbrev Space := base.X

theorem cw : CWComplexSpace Space := base.cw

theorem compact : CompactSpace Space := base.compact

theorem connected : PreconnectedSpace Space := by
  have : PathConnectedSpace pair.X := realProjectivePlaneWedge_pathConnectedSpace plane.pt plane.pt
  exact WedgeAt.preconnectedSpace_iff.mpr
    ⟨zero_connected, inferInstanceAs (PreconnectedSpace pair.X)⟩

attribute [local instance] connected

theorem nonempty : Nonempty Space := ⟨base.pt⟩

theorem fixed : FixedPointProperty Space :=
  (Wedge.bouquet P).join_fpp pair zero_fixed (realProjectivePlaneWedge_fixedPointProperty _ _)

theorem euler : EulerCharacteristicZeroSpace Space := by
  have := zero_cw
  have := zero_compact
  obtain ⟨z, hz⟩ := cw_compact_hasEuler_all ZeroSpace
  obtain rfl := (HasEulerOver.zero_iff (hz ℚ)).mp zero_euler
  have : RationallyAcyclicSpace pair.X := realProjectivePlaneWedge_rationallyAcyclic _ _
  have he : HasEuler pair.X 1 := HasEulerOver.of_acyclic
  exact HasEulerOver.euler_zero ((Wedge.bouquet P).join_euler pair (hz ℚ) he)

theorem orbits : FinitelyManyOrbitsSpace Space := base.stab.finitelyManyOrbits

private theorem pair_nontrivial : Nontrivial pair.X :=
  WedgeAt.nontrivial_of_right (Y := RealProjectivePlane)

attribute [local instance] pair_nontrivial

theorem nonhomogeneous : ¬HomogeneousSpace Space := by
  have : Nontrivial (Wedge.bouquet P).X := by
    by_contra h
    have := not_nontrivial_iff_subsingleton.mp h
    exact zero_nonhomogeneous PolishSpaces.homogeneous_of_subsingleton
  exact (Wedge.bouquet P).join_nonhomogeneous pair connected

private def inc : C(pair.X, Space) := ⟨WedgeAt.inr, WedgeAt.continuous_inr⟩

private def ret : C(Space, pair.X) := ⟨WedgeAt.retractRight, WedgeAt.continuous_retractRight⟩

theorem infinite : ¬FiniteFundamentalGroupSpace Space := fun h ↦
  let hf := finiteFundamentalGroupSpace_of_retract inc ret WedgeAt.retractRight_inr h
  OpenProblems.Solutions.WedgeCover.projectivePlane_not_finiteFundamentalGroup plane.pt hf

private def i : C(plane.X, Space) :=
  inc.comp ⟨WedgeAt.inl, WedgeAt.continuous_inl⟩

private def r : C(Space, plane.X) :=
  (⟨WedgeAt.retractLeft, WedgeAt.continuous_retractLeft⟩ : C(pair.X, plane.X)).comp ret

private theorem ri : Function.LeftInverse r i := by
  intro x
  change WedgeAt.retractLeft (ret (inc (WedgeAt.inl x))) = x
  have h : Function.LeftInverse ret inc := WedgeAt.retractRight_inr
  erw [h]
  exact WedgeAt.retractLeft_inl _

theorem torsion : ¬TorsionFreeFundamentalGroupSpace Space := fun h ↦
  realProjectivePlane_not_torsionFreeFundamentalGroup
    (torsionFreeFundamentalGroupSpace_of_retract i r ri (hY := h))

theorem first : ¬TrivialFirstHomologySpace Space := fun h ↦
  realProjectivePlane_not_trivialFirstHomology (trivialFirstHomology_of_retract i r ri h)

namespace Oscillating

/-- Attach the cylinder at the common vertex. -/
abbrev Space := Attach base.pt

theorem cw : CWComplexSpace Space := base.attach_cw

theorem compact : CompactSpace Space := attach_compact

theorem nonempty : Nonempty Space := ⟨WedgeAt.inl base.pt⟩

theorem connected : PreconnectedSpace Space := attach_connected

theorem fixed : FixedPointProperty Space := base.attach_fixed Projective.fixed

theorem euler : EulerCharacteristicZeroSpace Space :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv base.pt)).mpr Projective.euler

theorem orbits : ¬FinitelyManyOrbitsSpace Space := by
  have : Nontrivial base.X := WedgeAt.nontrivial_of_right
  have := OscillatingCylinder.contractible
  exact infinite_of_no_cut_right oscillating_no_cut OscillatingCylinder.infinite_orbits

private def incl : C(base.X, Space) := ⟨WedgeAt.inl, WedgeAt.continuous_inl⟩

private def retr : C(Space, base.X) := ⟨WedgeAt.retractLeft, WedgeAt.continuous_retractLeft⟩

theorem infinite : ¬FiniteFundamentalGroupSpace Space := fun h ↦
  Projective.infinite (finiteFundamentalGroupSpace_of_retract incl retr WedgeAt.retractLeft_inl h)

theorem torsion : ¬TorsionFreeFundamentalGroupSpace Space := fun h ↦
  Projective.torsion
    (torsionFreeFundamentalGroupSpace_of_retract incl retr WedgeAt.retractLeft_inl (hY := h))

theorem first : ¬TrivialFirstHomologySpace Space := fun h ↦
  Projective.first (trivialFirstHomology_of_retract incl retr WedgeAt.retractLeft_inl h)

end Oscillating

end TopologyByExample.CWFrame.Projective
