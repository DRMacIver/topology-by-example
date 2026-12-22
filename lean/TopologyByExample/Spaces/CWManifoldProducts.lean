/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeModels

/-!
# Sphere products of closed manifolds built from finite orders

Six orders specify the fundamental groups and the homology of the basic
manifolds. Four further products introduce torsion in homology while leaving
the fundamental group unchanged. A projective plane factor introduces group
torsion in the abelian case. Taking the product with a two- or three-sphere
gives a free involution and controls the Euler characteristic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ManifoldProducts

open TubeProducts

/-- The factor accompanying the two- or three-sphere. -/
inductive Model
  /-- The manifold around the binary icosahedral complex. -/
  | small
  /-- Use two copies joined at a vertex. -/
  | double
  /-- Use the acyclic Higman complex. -/
  | large
  /-- Product of the circle and sphere wedge order with the binary icosahedral order. -/
  | mixed
  /-- Use the circle and sphere wedge order. -/
  | cyclic
  /-- Use the suspended projective plane order. -/
  | simpleT
  /-- Add the simply connected torsion factor to the finite group example. -/
  | smallT
  /-- Add the same factor to the free square example. -/
  | doubleT
  /-- Add the same factor to the Higman example. -/
  | largeT
  /-- Add the same factor to the infinite cyclic example. -/
  | cyclicT
  /-- Use the projective plane itself with the cyclic example. -/
  | cyclicR
  deriving DecidableEq

/-- Exactly the commutative cases. -/
def Model.abelian : Model → Bool
  | .cyclic | .simpleT | .cyclicT | .cyclicR => true
  | _ => false

/-- Exactly the finite fundamental groups. -/
def Model.finite : Model → Bool
  | .small | .smallT | .simpleT => true
  | _ => false

/-- Exactly the fundamental groups without torsion. -/
def Model.torsionFree : Model → Bool
  | .large | .largeT | .cyclic | .cyclicT | .simpleT => true
  | _ => false

/-- Exactly the complexes with vanishing first integral homology. -/
def Model.first : Model → Bool
  | .mixed | .cyclic | .cyclicT | .cyclicR => false
  | _ => true

/-- Exactly the complexes with torsion-free integral homology. -/
def Model.homology : Model → Bool
  | .small | .double | .large | .mixed | .cyclic => true
  | _ => false

/-- The eleven choices of the second factor. -/
def base : (m : Model) → Base m.abelian m.finite m.torsionFree m.first m.homology
  | .small => small
  | .double => double
  | .large => large
  | .mixed => mixed
  | .cyclic => cyclic
  | .simpleT => simpleT
  | .smallT => small.withT simpleT
  | .doubleT => double.withT simpleT
  | .largeT => large.withT simpleT
  | .cyclicT => cyclic.withT simpleT
  | .cyclicR => cyclic.withPlane

variable (m : Model) (odd : Bool)

/-- Adjoin the sphere and collect the invariants of the product. -/
def result := (base m).sphere odd

attribute [local instance] Result.top

/-- A two- or three-sphere times the manifold selected by the model. -/
def Space := (result m odd).X

instance : TopologicalSpace (Space m odd) := (result m odd).top

/-- The product has a CW structure. -/
theorem cw : CWComplexSpace (Space m odd) := (result m odd).cw

/-- Both factors are compact. -/
theorem compact : CompactSpace (Space m odd) := (result m odd).compact

/-- The product is path connected, hence connected. -/
theorem connected : ConnectedSpace (Space m odd) := by
  have : PathConnectedSpace (Space m odd) := (result m odd).path
  infer_instance

/-- Both factors are homogeneous. -/
theorem homogeneous : HomogeneousSpace (Space m odd) := (result m odd).hom

/-- The antipodal map acts freely on the first factor. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty (Space m odd) := (result m odd).hfpp

/-- The sphere retract prevents asphericity. -/
theorem asph : ¬AsphericalSpace (Space m odd) := (result m odd).asph

/-- A retract onto a two-sphere rules out an H-space structure. -/
theorem noH : ¬odd → ¬AdmitsHSpaceStructure (Space m odd) := (result m odd).noH

/-- Commutativity of the fundamental group. -/
theorem abelian : AbelianFundamentalGroupSpace (Space m odd) ↔ m.abelian :=
  (result m odd).abelian

/-- Finiteness of the fundamental group. -/
theorem finite : FiniteFundamentalGroupSpace (Space m odd) ↔ m.finite := (result m odd).finite

/-- Absence of torsion in the fundamental group. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace (Space m odd) ↔ m.torsionFree :=
  (result m odd).torsionFree

/-- Vanishing of the first integral homology group. -/
theorem first : TrivialFirstHomologySpace (Space m odd) ↔ m.first := (result m odd).first

/-- Absence of torsion in integral homology. -/
theorem homology : TorsionFreeHomologySpace (Space m odd) ↔ m.homology :=
  (result m odd).homology

/-- Exactly the three-sphere products have Euler characteristic zero. -/
theorem euler : EulerCharacteristicZeroSpace (Space m odd) ↔ odd := (result m odd).euler

end TopologyByExample.ManifoldProducts
