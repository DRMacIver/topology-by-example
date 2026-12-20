/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSquareAsph
public import TopologyByExample.Spaces.CWSquareTraceFixed
public import TopologyByExample.Spaces.CWSquareMVSpace
public import TopologyByExample.Spaces.CWFixedPrism
public import TopologyByExample.Spaces.KleinHigman
public import TopologyByExample.Spaces.CWPerfectBase

/-!
# Aspherical fixed-point complexes with a nonzero cup square

Identifying the two axes of a product gives an aspherical complex with
nonzero rational homology in degrees two and four. Its degree-two generator
has nonzero square. The Lefschetz argument survives multiplication by a
rationally acyclic complex and passage to a prism. Use the two aspherical
attachments to introduce torsion in degree one or degree two, then vary
the number of orbits by an optional oscillating cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology
open scoped unitInterval

namespace TopologyByExample.CWSquarePrisms

open CWComplexes

local notation "Q" => CWSquare.Space

attribute [local instance] CWSquare.cw CWSquare.compact CWSquare.pathConnected
  CWSquare.finitelyManyOrbits KleinHigman.cw KleinHigman.compact KleinHigman.pathConnected
  KleinHigman.rational CWDegree.cw CWDegree.compact CWDegree.pathConnected CWDegree.rational

local instance : T2Space Q := CWSquare.cw.t2

local instance : Nontrivial Q := by
  by_contra h
  have := not_nontrivial_iff_subsingleton.mp h
  have : ContractibleSpace Q := nonempty_subsingleton_contractible
  exact CWSquare.notRational contractible_rationallyAcyclic

/-- The position of the optional torsion class. -/
inductive Factor
  /-- Keep the original homotopy type. -/
  | plain
  /-- Use the Klein bottle attachment. -/
  | klein
  /-- Use the degree-two torus attachment. -/
  | torus
  deriving DecidableEq

/-- The homotopy invariants before forming a prism. -/
structure Base (a : Factor) where
  /-- The complex to be thickened. -/
  X : Type
  /-- The topology of the chosen space. -/
  [top : TopologicalSpace X]
  /-- Choose a prism with the prescribed orbit behaviour. -/
  make : ∀ o, FixedPrism.Example X o
  asph : AsphericalSpace X
  rational : ¬RationallyAcyclicSpace X
  first : TrivialFirstHomologySpace X ↔ a ≠ .klein
  homology : TorsionFreeHomologySpace X ↔ a = .plain
  euler : ¬EulerCharacteristicZeroSpace X

/-- A rationally acyclic factor contributes its integral torsion without
changing the fixed-point calculation. -/
def withFactor {a : Factor} (ha : a ≠ .plain) (Y : Type) [TopologicalSpace Y]
    [CWComplexSpace Y] [CompactSpace Y] [PathConnectedSpace Y] [RationallyAcyclicSpace Y]
    (ho : FinitelyManyOrbitsSpace Y) (hs : AsphericalSpace Y)
    (ht : ¬TorsionFreeHomologySpace Y) (h : TrivialFirstHomologySpace Y ↔ a ≠ .klein) :
    Base a := by
  have : T2Space Y := (show CWComplexSpace Y from inferInstance).t2
  have : CWComplexSpace (Q × Y) := prod_cwComplex_of_locallyCompact_left
  exact
    { X := Q × Y
      make := FixedPrism.make HomeoGroups.prod_finitelyManyOrbits (CWSquare.fixed_prod_prism Y)
      asph := prod_aspherical_iff.mpr ⟨CWSquare.asph, hs⟩
      rational hr := CWSquare.notRational (prod_rationallyAcyclic_reflect.1 hr)
      first := ⟨fun hx ↦ h.mp (prod_trivialFirstHomology_reflect.2 hx),
        fun hx ↦ prod_trivialFirstHomology CWSquare.trivialFirst (h.mpr hx)⟩
      homology := iff_of_false (fun hx ↦ ht (prod_torsionFreeHomology_reflect.2 hx)) ha
      euler := CWSquare.nonzero_prod Y }

/-- Construct all three homotopy types. -/
def base : (a : Factor) → Base a
  | .plain =>
    { X := Q
      make := FixedPrism.make CWSquare.finitelyManyOrbits CWSquare.fixed_prism
      asph := CWSquare.asph
      rational := CWSquare.notRational
      first := iff_of_true CWSquare.trivialFirst (by decide)
      homology := iff_of_true CWSquare.homology rfl
      euler := CWSquare.nonzero }
  | .klein => withFactor (by decide) KleinHigman.Space KleinHigman.reps.finitelyManyOrbits
      KleinHigman.asph KleinHigman.torsion (iff_of_false KleinHigman.first (by decide))
  | .torus => withFactor (by decide) CWDegree.Space CWDegree.finitelyManyOrbits
      CWDegree.asph CWDegree.homology (iff_of_true CWDegree.trivialFirst (by decide))

attribute [local instance] Base.top FixedPrism.Example.top

variable (a : Factor) (o : Bool)

/-- A prism over one of the three bases, with an optional cylinder. -/
def Space := ((base a).make o).Y

instance : TopologicalSpace (Space a o) := ((base a).make o).top

theorem cw : CWComplexSpace (Space a o) := ((base a).make o).cw

theorem compact : CompactSpace (Space a o) := ((base a).make o).compact

theorem connected : PreconnectedSpace (Space a o) := ((base a).make o).connected

theorem nonhomogeneous : ¬HomogeneousSpace (Space a o) := ((base a).make o).notHomogeneous

theorem orbits : FinitelyManyOrbitsSpace (Space a o) ↔ o := ((base a).make o).orbits

theorem fpp : FixedPointProperty (Space a o) := ((base a).make o).fixed

theorem asph : AsphericalSpace (Space a o) :=
  (asphericalSpace_iff_of_homotopyEquiv ((base a).make o).equiv).mpr (base a).asph

theorem rational : ¬RationallyAcyclicSpace (Space a o) :=
  mt (rationallyAcyclicSpace_iff_of_homotopyEquiv ((base a).make o).equiv).mp (base a).rational

theorem first : TrivialFirstHomologySpace (Space a o) ↔ a ≠ .klein :=
  (trivialFirstHomologySpace_iff_of_homotopyEquiv ((base a).make o).equiv).trans (base a).first

theorem homology : TorsionFreeHomologySpace (Space a o) ↔ a = .plain :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv ((base a).make o).equiv).trans (base a).homology

theorem euler : ¬EulerCharacteristicZeroSpace (Space a o) :=
  mt (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    ((base a).make o).equiv).mp (base a).euler

end TopologyByExample.CWSquarePrisms
