/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AsphericalWedges.Piece
public import TopologyByExample.Spaces.CWFrameOscillation

/-!
# Assembling zero-Euler fixed-point wedges

Take a piece of Euler characteristic eight and attach four copies of one
of characteristic minus one. A further summand of Euler characteristic
one preserves the resulting zero. Finitely many orbits can be changed to
infinitely many by the oscillating cylinder without changing the homotopy
type or losing the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.AsphericalWedges

open CWComplexes CWFrame Wild

/-- A wedge of Euler characteristic zero retaining the first summand's
obstruction to an H-space structure. -/
structure Core (a t : Bool) extends Piece 0 a t where
  /-- The cut point prevents homogeneity. -/
  nonhomogeneous : ¬HomogeneousSpace b.X
  /-- A multiplication would descend to the first summand. -/
  noH : ¬AdmitsHSpaceStructure b.X

namespace Core

/-- Four successive attachments at the common vertex cancel the Euler characteristic. -/
def balance (u : Piece 8 true true) (v : Piece (-1) true true) : Core true true := by
  let a := u.join v
  let b := a.join v
  let c := b.join v
  have ha := u.join_noH v (u.noH (by decide) (by decide))
  have hb := a.join_noH v ha
  have hc := b.join_noH v hb
  exact ⟨c.join v, c.join_nonhomogeneous v (by decide) (by decide), c.join_noH v hc⟩

/-- A further attachment of Euler characteristic one changes only the
homological tests specified by that attachment. -/
def add (u : Core true true) {a : Bool} (v : Piece 1 a false) : Core a false :=
  ⟨u.toPiece.join v, u.toPiece.join_nonhomogeneous v (by decide) (by decide),
    u.toPiece.join_noH v u.noH⟩

variable {a t : Bool} (u : Core a t)

/-- The cylinder option carries a homotopy equivalence back to the core. -/
structure Variant (o : Bool) where
  /-- Underlying set. -/
  X : Type
  /-- Its topology. -/
  [top : TopologicalSpace X]
  /-- A CW structure on the wedge. -/
  cw : CWComplexSpace X
  /-- All pieces are compact. -/
  compact : CompactSpace X
  /-- The core and the optional cylinder are connected. -/
  connected : PreconnectedSpace X
  /-- Retraction of the optional cylinder onto its endpoint. -/
  equiv : ContinuousMap.HomotopyEquiv X u.b.X
  /-- Neither option is homogeneous. -/
  nonhomogeneous : ¬HomogeneousSpace X
  /-- Exactly the option without the cylinder has finitely many orbits. -/
  orbits : FinitelyManyOrbitsSpace X ↔ o
  /-- Every continuous self-map has a fixed point. -/
  fixed : FixedPointProperty X
  /-- No multiplication with a homotopy unit exists. -/
  noH : ¬AdmitsHSpaceStructure X

attribute [instance] Variant.top

/-- Attach an oscillating mapping cylinder when the finite-orbit flag is false. -/
def variant (o : Bool) : Variant u o := by
  have := u.path
  cases o
  · have := u.toPiece.nontrivial (Or.inl (by decide))
    have := OscillatingCylinder.contractible
    have hn : ¬FinitelyManyOrbitsSpace (Attach u.b.pt) :=
      infinite_of_no_cut_right oscillating_no_cut OscillatingCylinder.infinite_orbits
    exact {
      X := Attach u.b.pt
      cw := u.b.attach_cw
      compact := attach_compact
      connected := attach_connected
      equiv := attachEquiv u.b.pt
      nonhomogeneous := fun _ ↦ hn HomeoGroups.homogeneous_finitelyManyOrbits
      orbits := iff_of_false hn (by decide)
      fixed := u.b.attach_fixed u.fixed
      noH := u.b.wedge_noH origin u.noH }
  · exact {
      X := u.b.X
      cw := u.b.cw
      compact := u.b.compact
      connected := inferInstance
      equiv := .refl u.b.X
      nonhomogeneous := u.nonhomogeneous
      orbits := iff_of_true u.b.stab.finitelyManyOrbits rfl
      fixed := u.fixed
      noH := u.noH }

namespace Variant

variable {u} {o : Bool} (v : Variant u o)

/-- The chosen vertex gives a point in either space. -/
theorem nonempty : Nonempty v.X := ⟨v.equiv.invFun u.b.pt⟩

/-- Adding the cylinder preserves asphericity. -/
theorem aspherical : AsphericalSpace v.X :=
  (asphericalSpace_iff_of_homotopyEquiv v.equiv).mpr u.asph

/-- The optional cylinder has no effect on the Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace v.X :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv v.equiv).mpr
    (HasEulerOver.euler_zero u.euler)

/-- First integral homology is determined by the core. -/
theorem first : TrivialFirstHomologySpace v.X ↔ a :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv v.equiv).trans u.first

/-- Integral homology torsion is determined by the core. -/
theorem free : TorsionFreeHomologySpace v.X ↔ t :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv v.equiv).trans u.free

end Variant

end Core

end TopologyByExample.AsphericalWedges
