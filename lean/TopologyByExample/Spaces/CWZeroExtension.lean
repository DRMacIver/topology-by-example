/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWZeroExtensionCases

/-!
# Fixed-point complexes of Euler characteristic zero with prescribed fundamental groups

Start with the four-square complex and four suspensions of the complex
projective plane. Attach one of six rationally acyclic complexes to vary
the fundamental group. An extra suspended projective plane introduces
torsion in higher homology. An oscillating cylinder introduces infinitely
many homeomorphism orbits. All the attachments are at the same vertex.

The projective plane, doubled icosahedral complex and Klein bottle
attachments also occur in Deklan Webster's solutions to the questions
about fundamental groups at Euler characteristic zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWZeroExtension

open CWComplexes CWFrame

attribute [local instance] positive_nonempty

/-- Failure of homogeneity forces the space to have at least two points. -/
theorem nontrivial_of_inhomogeneous {X : Type} [TopologicalSpace X]
    (h : ¬HomogeneousSpace X) : Nontrivial X := by
  by_contra hn
  have := not_nontrivial_iff_subsingleton.mp hn
  exact h PolishSpaces.homogeneous_of_subsingleton

/-- Add the suspended real projective plane when `s` is true. -/
def core : Bool → Core
  | false =>
    ⟨Wedge.bouquet P, zero_simple, zero_fixed, zero_euler, zero_noH,
      nontrivial_of_inhomogeneous zero_nonhomogeneous⟩
  | true =>
    ⟨TorsionOscillation.base, Torsion.simple, Torsion.fixed, Torsion.euler, Torsion.noH,
      nontrivial_of_inhomogeneous Torsion.nonhomogeneous⟩

/-- The extra suspension contributes torsion in degree two. -/
theorem core_free (s : Bool) : TorsionFreeHomologySpace (core s).b.X ↔ s = false := by
  cases s
  · exact iff_of_true zero_free rfl
  · exact iff_of_false Torsion.torsion (by decide)

variable (m : Model) (s o : Bool)

/-- Adjoin the chosen rationally acyclic summand, omitting the cylinder when `o` is true. -/
def exampleOf := extend (core s) (choose m).c o

/-- The wedge with its optional attachments. -/
def Space := (exampleOf m s o).X

instance : TopologicalSpace (Space m s o) := (exampleOf m s o).top

/-- The common vertex belongs to every summand. -/
theorem nonempty : Nonempty (Space m s o) :=
  ⟨(exampleOf m s o).equiv.invFun ((core s).b.join (choose m).c.b).pt⟩

/-- Identifying the vertices gives a cell structure. -/
theorem cw : CWComplexSpace (Space m s o) := (exampleOf m s o).cw

/-- All summands are compact. -/
theorem compact : CompactSpace (Space m s o) := (exampleOf m s o).compact

/-- All summands are connected. -/
theorem connected : PreconnectedSpace (Space m s o) := (exampleOf m s o).connected

/-- Each summand has the fixed-point property. -/
theorem fixed : FixedPointProperty (Space m s o) := (exampleOf m s o).fixed

/-- The Euler characteristic is unchanged by each rationally acyclic attachment. -/
theorem euler : EulerCharacteristicZeroSpace (Space m s o) := (exampleOf m s o).euler

/-- No homeomorphism group is transitive. -/
theorem nonhomogeneous : ¬HomogeneousSpace (Space m s o) := (exampleOf m s o).nonhomogeneous

/-- Finiteness of the orbit set detects the absence of the cylinder. -/
theorem orbits : FinitelyManyOrbitsSpace (Space m s o) ↔ o := (exampleOf m s o).orbits

/-- Asphericity would pass to the simply connected core. -/
theorem notAspherical : ¬AsphericalSpace (Space m s o) := (exampleOf m s o).notAspherical

/-- An H-space multiplication would descend to the core. -/
theorem noH : ¬AdmitsHSpaceStructure (Space m s o) := (exampleOf m s o).noH

/-- At every basepoint the fundamental group is isomorphic to the
fundamental group of the chosen summand at its vertex. -/
theorem fundamentalGroup (w : Space m s o) :
    Nonempty (FundamentalGroup (Space m s o) w ≃*
      FundamentalGroup (choose m).c.b.X (choose m).c.b.pt) := by
  have := (core s).simple
  have := (choose m).c.rational.pathConnected
  have : PathConnectedSpace ((core s).b.join (choose m).c.b).X :=
    WedgeAt.pathConnectedSpace_of_summands
  let e := homotopyEquivFundamentalGroupMulEquiv (exampleOf m s o).equiv w
  exact ⟨e.trans ((FundamentalGroup.fundamentalGroupMulEquivOfPathConnected _ _).trans
    (Extension.groupEquiv (core s) (choose m).c))⟩

/-- Positive homology splits as a direct sum over any commutative ring. -/
theorem positiveHomology (R : Type) [CommRing R] (n : ℕ) :
    Nonempty (SingularHomology R (Space m s o) (n + 1) ≃ₗ[R]
      (SingularHomology R (core s).b.X (n + 1) × SingularHomology R (choose m).c.b.X (n + 1))) :=
  let a := (core s).b
  let b := (choose m).c.b
  let e := homotopyEquivSingularHomologyEquiv R (exampleOf m s o).equiv (n + 1)
  ⟨e.trans (WedgeAt.positiveHomologyEquiv R a.opened b.opened a.mem b.mem
    a.contraction b.contraction n).symm⟩

/-- Only the projective plane option gives an abelian fundamental group. -/
theorem abelian : AbelianFundamentalGroupSpace (Space m s o) ↔ m = .plane :=
  (exampleOf m s o).abelian.trans (choose m).abelian

/-- The finite groups are cyclic, dihedral and binary icosahedral. -/
theorem finite : FiniteFundamentalGroupSpace (Space m s o) ↔
    m = .plane ∨ m = .dihedral ∨ m = .icosahedral :=
  (exampleOf m s o).finite.trans (choose m).finite

/-- Both choices involving Higman's group give torsion-free fundamental groups. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace (Space m s o) ↔
    m = .higman ∨ m = .klein :=
  (exampleOf m s o).torsionFree.trans (choose m).torsionFree

/-- Each fundamental group is either nonabelian or has torsion. -/
theorem notSimplyConnected : ¬SimplyConnectedSpace (Space m s o) := by
  intro h
  obtain rfl := (abelian m s o).mp simplyConnected_abelianFundamentalGroup
  exact (by decide : ¬(Model.plane = .higman ∨ Model.plane = .klein))
    ((torsionFree .plane s o).mp simplyConnected_torsionFreeFundamentalGroup)

/-- First integral homology vanishes exactly for the acyclic choices. -/
theorem first : TrivialFirstHomologySpace (Space m s o) ↔
    m = .icosahedral ∨ m = .double ∨ m = .higman :=
  (exampleOf m s o).first.trans (choose m).first

/-- Integral homology is torsion-free precisely for an acyclic choice with
no extra suspended real projective plane. -/
theorem homology : TorsionFreeHomologySpace (Space m s o) ↔
    s = false ∧ (m = .icosahedral ∨ m = .double ∨ m = .higman) :=
  (exampleOf m s o).homology.trans (and_congr (core_free s) (choose m).free)

end TopologyByExample.CWZeroExtension
