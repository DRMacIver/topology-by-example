/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Tactic.DeriveFintype
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# Properties of finite T₀ spaces

The profile of a finite T₀ space records the truth of the selected topological propositions.
The property enumeration follows the order in the finite-poset search.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

/-- The property coordinates for the finite T₀ classification. -/
inductive Property
  | discrete | indiscrete | empty | sizeOne | almostDiscrete | uniquelyHomogeneous
  | rigid | abelianHomeomorphismGroup | normal | completelyNormal | semiregular
  | extremallyDisconnected | dimAtMostOne | connected | hereditarilyConnected | hyperconnected
  | ultraconnected | biconnected | hasDispersionPoint | fixedPointProperty
  | homeomorphismFixedPointProperty | hSpace | simplyConnected | aspherical
  | abelianFundamentalGroup | finiteFundamentalGroup | torsionFreeFundamentalGroup
  | acyclic | rationallyAcyclic | torsionFreeHomology | trivialFirstHomology
  | eulerCharacteristicZero
  deriving DecidableEq, Fintype

/-- Interpret a coordinate using the catalogue's topological definition. -/
def Property.holds (X : Type*) [TopologicalSpace X] : Property → Prop
  | .discrete => DiscreteTopology X
  | .indiscrete => IndiscreteTopology X
  | .empty => IsEmpty X
  | .sizeOne => Nat.card X = 1
  | .almostDiscrete => AlmostDiscreteSpace X
  | .uniquelyHomogeneous => UniquelyHomogeneousSpace X
  | .rigid => RigidSpace X
  | .abelianHomeomorphismGroup => AbelianHomeomorphismGroup X
  | .normal => NormalSpace X
  | .completelyNormal => CompletelyNormalSpace X
  | .semiregular => SemiregularSpace X
  | .extremallyDisconnected => ExtremallyDisconnected X
  | .dimAtMostOne => DimAtMostOneSpace X
  | .connected => PreconnectedSpace X
  | .hereditarilyConnected => HereditarilyConnectedSpace X
  | .hyperconnected => PreirreducibleSpace X
  | .ultraconnected => UltraconnectedSpace X
  | .biconnected => BiconnectedSpace X
  | .hasDispersionPoint => HasDispersionPoint X
  | .fixedPointProperty => FixedPointProperty X
  | .homeomorphismFixedPointProperty => HomeomorphismFixedPointProperty X
  | .hSpace => AdmitsHSpaceStructure X
  | .simplyConnected => SimplyConnectedSpace X
  | .aspherical => AsphericalSpace X
  | .abelianFundamentalGroup => AbelianFundamentalGroupSpace X
  | .finiteFundamentalGroup => FiniteFundamentalGroupSpace X
  | .torsionFreeFundamentalGroup => TorsionFreeFundamentalGroupSpace X
  | .acyclic => AcyclicSpace X
  | .rationallyAcyclic => RationallyAcyclicSpace X
  | .torsionFreeHomology => TorsionFreeHomologySpace X
  | .trivialFirstHomology => TrivialFirstHomologySpace X
  | .eulerCharacteristicZero => EulerCharacteristicZeroSpace X

/-- A full profile assigns a truth value to every coordinate. -/
abbrev Profile := Property → Bool

/-- A finite T₀ space realizes a profile when its topological properties agree with every value. -/
def Realizes (X : Type*) [TopologicalSpace X] [Finite X] [T0Space X] (row : Profile) : Prop :=
  ∀ p, p.holds X ↔ row p = true

end TopologyByExample.FinitePoset
