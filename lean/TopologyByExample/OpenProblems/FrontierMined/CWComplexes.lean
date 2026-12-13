/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Compact connected CW complexes

These statements belong to the research frontier catalogue in `OpenProblems.FrontierMined`.

The original catalogue was written by Antigravity (Google's AI model) with additions by
Claude (Anthropic's AI model). Codex (OpenAI's AI model) separated the statements into
modules under the direction of David R. MacIver, who reviews them and is responsible for them.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.FrontierMined

/-- Compact connected CW-complexes Open Row Frontier (size 2): not admits an h-space structure,
not dimension at most one [steen-seebach-2e, Compact connected CW-complexes minimal unrealised
assignment (size 2, 576 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected
compact topological space that is not admits an h-space structure, not dimension at most one? -/
def CompactConnectedCwComplexesRowMUA2x001NotHSpaceAndNotDimAtMostOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      ¬(TopologyByExample.AdmitsHSpaceStructure X)

/-- Compact connected CW-complexes Open Row Frontier (size 1): not finitely many homeomorphism
orbits [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 1,
393 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological
space that is not finitely many homeomorphism orbits? -/
def CompactConnectedCwComplexesRowMUA1x002NotFinitelyManyOrbits : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): not abelian fundamental group, not
dimension at most one [steen-seebach-2e, Compact connected CW-complexes minimal unrealised
assignment (size 2, 372 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected
compact topological space that is not abelian fundamental group, not dimension at most one? -/
def CompactConnectedCwComplexesRowMUA2x003NotAbelianFundamentalGroupAndNotDimHE0557E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianFundamentalGroupSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): aspherical, not torsion-free
homology [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 2,
264 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological
space that is aspherical, not torsion-free homology? -/
def CompactConnectedCwComplexesRowMUA2x004AsphericalAndNotTorsionFreeHomology : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AsphericalSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.TorsionFreeHomologySpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): torsion-free fundamental group, not
torsion-free homology [steen-seebach-2e, Compact connected CW-complexes minimal unrealised
assignment (size 2, 228 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected
compact topological space that is torsion-free fundamental group, not torsion-free homology? -/
def CompactConnectedCwComplexesRowMUA2x005TorsionFreeFundamentalGroupAndNotToH3894A4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.TorsionFreeFundamentalGroupSpace X ∧
      ¬(TopologyByExample.TorsionFreeHomologySpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): not aspherical, not admits an
h-space structure [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment
(size 2, 288 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact
topological space that is not aspherical, not admits an h-space structure? -/
def CompactConnectedCwComplexesRowMUA2x006NotAsphericalAndNotHSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AsphericalSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.AdmitsHSpaceStructure X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): rationally acyclic, not fixed-point
property [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 2,
167 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological
space that is rationally acyclic, not fixed-point property? -/
def CompactConnectedCwComplexesRowMUA2x007RationallyAcyclicAndNotFixedPointProperty : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.RationallyAcyclicSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 2): not rationally acyclic, fixed-point
property [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 2,
184 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological
space that is not rationally acyclic, fixed-point property? -/
def CompactConnectedCwComplexesRowMUA2x008NotRationallyAcyclicAndFixedPointProperty : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.RationallyAcyclicSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): not contractible, admits an h-space
structure, not vanishing euler characteristic [steen-seebach-2e, Compact connected CW-complexes
minimal unrealised assignment (size 3, 34 open rows); Type A (ZFC)]. Does there exist in ZFC a
cw-complex connected compact topological space that is not contractible, admits an h-space
structure, not vanishing euler characteristic? -/
def CompactConnectedCwComplexesRowMUA3x009NotContractibleAndHSpaceAndNotEulerH93CE36 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.EulerCharacteristicZeroSpace X) ∧
      TopologyByExample.AdmitsHSpaceStructure X

/-- Compact connected CW-complexes Open Row Frontier (size 3): admits an h-space structure, not
acyclic, not vanishing euler characteristic [steen-seebach-2e, Compact connected CW-complexes
minimal unrealised assignment (size 3, 33 open rows); Type A (ZFC)]. Does there exist in ZFC a
cw-complex connected compact topological space that is admits an h-space structure, not acyclic,
not vanishing euler characteristic? -/
def CompactConnectedCwComplexesRowMUA3x010HSpaceAndNotAcyclicAndNotEulerCharaH57C081 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AcyclicSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.EulerCharacteristicZeroSpace X) ∧
      TopologyByExample.AdmitsHSpaceStructure X

/-- Compact connected CW-complexes Open Row Frontier (size 2): not torsion-free fundamental group,
aspherical [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size
2, 198 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact
topological space that is not torsion-free fundamental group, aspherical? -/
def CompactConnectedCwComplexesRowMUA2x011NotTorsionFreeFundamentalGroupAndAsH6C95BB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AsphericalSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): not contractible, acyclic
[steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 2, 62 open
rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological space
that is not contractible, acyclic? -/
def CompactConnectedCwComplexesRowMUA2x012NotContractibleAndAcyclic : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AcyclicSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.CWComplexSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 2): not finite fundamental group,
fixed-point property [steen-seebach-2e, Compact connected CW-complexes minimal unrealised
assignment (size 2, 152 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected
compact topological space that is not finite fundamental group, fixed-point property? -/
def CompactConnectedCwComplexesRowMUA2x013NotFiniteFundamentalGroupAndFixedPoH8DCB8F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
      TopologyByExample.FixedPointProperty X

/-- Compact connected CW-complexes Open Row Frontier (size 3): admits an h-space structure,
homogeneous, not admits a topological group structure [steen-seebach-2e, Compact connected
CW-complexes minimal unrealised assignment (size 3, 25 open rows); Type A (ZFC)]. Does there exist
in ZFC a cw-complex connected compact topological space that is admits an h-space structure,
homogeneous, not admits a topological group structure? -/
def CompactConnectedCwComplexesRowMUA3x014HSpaceAndHomogeneousAndNotAdmitsTopH956207 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.AdmitsHSpaceStructure X ∧
      TopologyByExample.HomogeneousSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 2): trivial first homology, not
torsion-free homology [steen-seebach-2e, Compact connected CW-complexes minimal unrealised
assignment (size 2, 186 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected
compact topological space that is trivial first homology, not torsion-free homology? -/
def CompactConnectedCwComplexesRowMUA2x015TrivialFirstHomologyAndNotTorsionFrH879AE5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.TorsionFreeHomologySpace X) ∧
      TopologyByExample.TrivialFirstHomologySpace X

/-- Compact connected CW-complexes Open Row Frontier (size 3): not finite fundamental group, not
aspherical, not admits a topological group structure [steen-seebach-2e, Compact connected
CW-complexes minimal unrealised assignment (size 3, 16 open rows); Type A (ZFC)]. Does there exist
in ZFC a cw-complex connected compact topological space that is not finite fundamental group, not
aspherical, not admits a topological group structure? -/
def CompactConnectedCwComplexesRowMUA3x016NotFiniteFundamentalGroupAndNotAsphHCA4E0C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.AsphericalSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FiniteFundamentalGroupSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): rationally acyclic, not
homeomorphism fixed-point property [steen-seebach-2e, Compact connected CW-complexes minimal
unrealised assignment (size 2, 89 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex
connected compact topological space that is rationally acyclic, not homeomorphism fixed-point
property? -/
def CompactConnectedCwComplexesRowMUA2x017RationallyAcyclicAndNotHomeomorphisH3744E9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.RationallyAcyclicSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 2): simply connected, not admits an
h-space structure [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment
(size 2, 72 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact
topological space that is simply connected, not admits an h-space structure? -/
def CompactConnectedCwComplexesRowMUA2x018SimplyConnectedAndNotHSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.AdmitsHSpaceStructure X) ∧
      SimplyConnectedSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 2): vanishing euler characteristic,
fixed-point property [steen-seebach-2e, Compact connected CW-complexes minimal unrealised
assignment (size 2, 92 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected
compact topological space that is vanishing euler characteristic, fixed-point property? -/
def CompactConnectedCwComplexesRowMUA2x019EulerCharacteristicZeroAndFixedPoinH99F1BC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.EulerCharacteristicZeroSpace X ∧
      TopologyByExample.FixedPointProperty X

/-- Compact connected CW-complexes Open Row Frontier (size 3): not contractible, simply connected,
aspherical [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size
3, 10 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact
topological space that is not contractible, simply connected, aspherical? -/
def CompactConnectedCwComplexesRowMUA3x020NotContractibleAndSimplyConnectedAnH573429 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AsphericalSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.CWComplexSpace X ∧
      SimplyConnectedSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 3): abelian fundamental group, not
finite fundamental group, not admits an h-space structure [steen-seebach-2e, Compact connected
CW-complexes minimal unrealised assignment (size 3, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a cw-complex connected compact topological space that is abelian fundamental group, not
finite fundamental group, not admits an h-space structure? -/
def CompactConnectedCwComplexesRowMUA3x021AbelianFundamentalGroupAndNotFiniteH1F3BC7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AbelianFundamentalGroupSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
      ¬(TopologyByExample.AdmitsHSpaceStructure X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): not aspherical, not homogeneous,
not homeomorphism fixed-point property [steen-seebach-2e, Compact connected CW-complexes minimal
unrealised assignment (size 3, 8 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex
connected compact topological space that is not aspherical, not homogeneous, not homeomorphism
fixed-point property? -/
def CompactConnectedCwComplexesRowMUA3x022NotAsphericalAndNotHomogeneousAndNoH52F309 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AsphericalSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): not finite fundamental group,
rationally acyclic [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment
(size 2, 124 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact
topological space that is not finite fundamental group, rationally acyclic? -/
def CompactConnectedCwComplexesRowMUA2x023NotFiniteFundamentalGroupAndRationaH987B9B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
      TopologyByExample.RationallyAcyclicSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 3): abelian fundamental group, not
admits an h-space structure, not trivial first homology [steen-seebach-2e, Compact connected
CW-complexes minimal unrealised assignment (size 3, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a cw-complex connected compact topological space that is abelian fundamental group, not
admits an h-space structure, not trivial first homology? -/
def CompactConnectedCwComplexesRowMUA3x024AbelianFundamentalGroupAndNotHSpaceH4F6701 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AbelianFundamentalGroupSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.AdmitsHSpaceStructure X) ∧
      ¬(TopologyByExample.TrivialFirstHomologySpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): not rationally acyclic,
homogeneous, homeomorphism fixed-point property [steen-seebach-2e, Compact connected CW-complexes
minimal unrealised assignment (size 3, 12 open rows); Type A (ZFC)]. Does there exist in ZFC a
cw-complex connected compact topological space that is not rationally acyclic, homogeneous,
homeomorphism fixed-point property? -/
def CompactConnectedCwComplexesRowMUA3x025NotRationallyAcyclicAndHomogeneousAH0865BE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.RationallyAcyclicSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): finite fundamental group, not
homogeneous, not homeomorphism fixed-point property [steen-seebach-2e, Compact connected
CW-complexes minimal unrealised assignment (size 3, 6 open rows); Type A (ZFC)]. Does there exist
in ZFC a cw-complex connected compact topological space that is finite fundamental group, not
homogeneous, not homeomorphism fixed-point property? -/
def CompactConnectedCwComplexesRowMUA3x026FiniteFundamentalGroupAndNotHomogenHAA4273 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.FiniteFundamentalGroupSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): not aspherical, acyclic
[steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 2, 31 open
rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological space
that is not aspherical, acyclic? -/
def CompactConnectedCwComplexesRowMUA2x027NotAsphericalAndAcyclic : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AcyclicSpace X ∧
      ¬(TopologyByExample.AsphericalSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 2): acyclic, not fixed-point property
[steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 2, 47 open
rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological space
that is acyclic, not fixed-point property? -/
def CompactConnectedCwComplexesRowMUA2x028AcyclicAndNotFixedPointProperty : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AcyclicSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): not finite fundamental group, not
aspherical, not homogeneous [steen-seebach-2e, Compact connected CW-complexes minimal unrealised
assignment (size 3, 8 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected
compact topological space that is not finite fundamental group, not aspherical, not homogeneous?
-/
def CompactConnectedCwComplexesRowMUA3x029NotFiniteFundamentalGroupAndNotAsphHB56800 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AsphericalSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): simply connected, aspherical, not
acyclic [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 3,
10 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological
space that is simply connected, aspherical, not acyclic? -/
def CompactConnectedCwComplexesRowMUA3x030SimplyConnectedAndAsphericalAndNotAcyclic : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AcyclicSpace X) ∧
      TopologyByExample.AsphericalSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      SimplyConnectedSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 2): not abelian fundamental group, not
homeomorphism fixed-point property [steen-seebach-2e, Compact connected CW-complexes minimal
unrealised assignment (size 2, 125 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex
connected compact topological space that is not abelian fundamental group, not homeomorphism
fixed-point property? -/
def CompactConnectedCwComplexesRowMUA2x031NotAbelianFundamentalGroupAndNotHomH26ACCB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianFundamentalGroupSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): dimension at most one, not
homogeneous, not homeomorphism fixed-point property [steen-seebach-2e, Compact connected
CW-complexes minimal unrealised assignment (size 3, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a cw-complex connected compact topological space that is dimension at most one, not
homogeneous, not homeomorphism fixed-point property? -/
def CompactConnectedCwComplexesRowMUA3x032DimAtMostOneAndNotHomogeneousAndNotHC8CAF7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): not torsion-free fundamental group,
not admits a topological group structure, not homeomorphism fixed-point property
[steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 3, 8 open
rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological space
that is not torsion-free fundamental group, not admits a topological group structure, not
homeomorphism fixed-point property? -/
def CompactConnectedCwComplexesRowMUA3x033NotTorsionFreeFundamentalGroupAndNoHFD997C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): contractible, not at most one
point, homogeneous [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment
(size 3, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact
topological space that is contractible, not at most one point, homogeneous? -/
def CompactConnectedCwComplexesRowMUA3x034ContractibleAndNotSubsingletonAndHoH052892 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(Subsingleton X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): not finite fundamental group,
homogeneous, not admits a topological group structure [steen-seebach-2e, Compact connected
CW-complexes minimal unrealised assignment (size 3, 11 open rows); Type A (ZFC)]. Does there exist
in ZFC a cw-complex connected compact topological space that is not finite fundamental group,
homogeneous, not admits a topological group structure? -/
def CompactConnectedCwComplexesRowMUA3x035NotFiniteFundamentalGroupAndHomogenH8D8AF4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
      TopologyByExample.HomogeneousSpace X

end TopologyByExample.OpenProblems.FrontierMined
