/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Polish spaces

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

/-- Existence of a homogeneous non-bihomogeneous Polish space [steen-seebach-2e, Polish spaces
minimal ZFC-unresolved size-2 combination (homogeneous, ~bihomogeneous); Type A (ZFC)]. Does there
exist in ZFC a completely metrizable, separable (Polish) topological space that is homogeneous but
not bihomogeneous? (K. Kuperberg 1990 constructed a compact metric continuum with this property;
formalizing such a witness resolves a central size-2 frontier pair in the Polish spaces study.) -/
def PolishFrontierHomogeneousNotBihomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X)

/-- Existence of a non-sigma-compact Polish space with the fixed-point property [steen-seebach-2e,
Polish spaces minimal ZFC-unresolved size-2 combination (fixed-point-property, ~sigma-compact);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable, separable (Polish) space that is
not sigma-compact yet has the fixed-point property? -/
def PolishFrontierFppNotSigmaCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(SigmaCompactSpace X)

/-- Existence of a rigid non-locally-connected Polish space [steen-seebach-2e, Polish spaces
minimal ZFC-unresolved size-2 combination (~locally-connected, rigid); Type A (ZFC)]. Does there
exist in ZFC a completely metrizable, separable (Polish) space that is rigid and not locally
connected? (Cook 1967 constructed a rigid compact metric continuum, which is hereditarily
indecomposable and hence not locally connected; formalizing a witness resolves this size-2 Polish
frontier pair.) -/
def PolishFrontierNotLocallyConnectedRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.RigidSpace X

/-- Existence of a nowhere locally compact Polish space with the fixed-point property
[steen-seebach-2e, Polish spaces minimal ZFC-unresolved size-2 combination (fixed-point-property,
nowhere-locally-compact); Type A (ZFC)]. Does there exist in ZFC a completely metrizable,
separable (Polish) space that is nowhere locally compact yet has the fixed-point property? -/
def PolishFrontierFppNowhereLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.NowhereLocallyCompactSpace X

/-- Polish space with a dispersion point failing the fixed-point property [steen-seebach-2e,
Polish spaces frontier (size 2): has-dispersion-point, ~fixed-point-property; Type A (ZFC)]. Does
there exist a Polish (completely metrizable, separable) space with a dispersion point that fails
the fixed-point property? -/
def PolishSpacesFrontierDispersionPointNotFpp : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      ¬ TopologyByExample.FixedPointProperty X

/-- Polish spaces Open Row Frontier (size 3): connected, not finite-dimensional, weakly
infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 540 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is connected, not finite-dimensional, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x001ConnectedAndNotFiniteDimensionalAndWeaklyInfiniteDHBB8CAF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, not dimension at most
one, weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 448 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is totally path disconnected, not dimension at most one, weakly
infinite-dimensional? -/
def PolishSpacesRowMUA3x002TotallyPathDisconnectedAndNotDimAtMostOneAndWeaklyH14E460 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, not finite-dimensional, weakly
infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 352 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is path connected, not finite-dimensional, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x003PathConnectedAndNotFiniteDimensionalAndWeaklyInfinHAC314C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, not dimension at most
one, countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 306 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is totally path disconnected, not dimension at most one,
countable-dimensional? -/
def PolishSpacesRowMUA3x004TotallyPathDisconnectedAndNotDimAtMostOneAndCountaHD5B607 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): not punctiform, has a countable dispersion set,
nowhere locally compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 314 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not punctiform, has a countable dispersion set, nowhere locally compact?
-/
def PolishSpacesRowMUA3x005NotPunctiformAndHasCountableDispersionSetAndNowherHA347E9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      ¬(TopologyByExample.PunctiformSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally connected, not contractible, rigid
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 240 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not locally connected, not contractible, rigid? -/
def PolishSpacesRowMUA3x006NotLocallyConnectedAndNotContractibleAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, not σ-compact, finite-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 200 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
path connected, not σ-compact, finite-dimensional? -/
def PolishSpacesRowMUA3x007PathConnectedAndNotSigmaCompactAndFiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Polish spaces Open Row Frontier (size 3): not compact, homogeneous, not countable dense
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 237
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is not compact, homogeneous, not countable dense homogeneous? -/
def PolishSpacesRowMUA3x008NotCompactAndHomogeneousAndNotCountableDenseHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has a countable dispersion set, fixed-point
property, not compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 246 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not has a countable dispersion set, fixed-point property, not compact?
-/
def PolishSpacesRowMUA3x009NotHasCountableDispersionSetAndFixedPointPropertyAHF557BD : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally connected, not fixed-point property,
rigid [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 220 open
rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space
that is not locally connected, not fixed-point property, rigid? -/
def PolishSpacesRowMUA3x010NotLocallyConnectedAndNotFixedPointPropertyAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, not zero-dimensional,
bihomogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
264 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is totally path disconnected, not zero-dimensional, bihomogeneous? -/
def PolishSpacesRowMUA3x011TotallyPathDisconnectedAndNotZeroDimensionalAndBihH6A04AE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X ∧
      ¬(ZeroDimensionalSpace X)

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, not has an isolated
point, not finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 277 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is has a countable dispersion set, not has an isolated point, not
finite-dimensional? -/
def PolishSpacesRowMUA3x012HasCountableDispersionSetAndNotHasIsolatedPointAndH32937D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): bihomogeneous, not countable dense homogeneous, not
admits a topological group structure [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 179 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is bihomogeneous, not countable dense homogeneous, not admits a
topological group structure? -/
def PolishSpacesRowMUA3x013BihomogeneousAndNotCountableDenseHomogeneousAndNotHFED566 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, countable dense
homogeneous, not linearly orderable [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 198 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is totally path disconnected, countable dense homogeneous, not
linearly orderable? -/
def PolishSpacesRowMUA3x014TotallyPathDisconnectedAndCountableDenseHomogeneouH493E7D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): locally connected, not σ-compact, finite-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 164 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
locally connected, not σ-compact, finite-dimensional? -/
def PolishSpacesRowMUA3x015LocallyConnectedAndNotSigmaCompactAndFiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Polish spaces Open Row Frontier (size 3): not path connected, totally path disconnected, rigid
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 222 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not path connected, totally path disconnected, rigid? -/
def PolishSpacesRowMUA3x016NotPathConnectedAndTotallyPathDisconnectedAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, homogeneous, not countable dense
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 252
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is path connected, homogeneous, not countable dense homogeneous? -/
def PolishSpacesRowMUA3x017PathConnectedAndHomogeneousAndNotCountableDenseHomH415EAB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally connected, fixed-point property, not
dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 221 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not locally connected, fixed-point property, not dimension at most one?
-/
def PolishSpacesRowMUA3x018NotLocallyConnectedAndFixedPointPropertyAndNotDimAH9C2BD5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): locally connected, not has a countable dispersion
set, dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 105 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is locally connected, not has a countable dispersion set,
dimension at most one? -/
def PolishSpacesRowMUA3x019LocallyConnectedAndNotHasCountableDispersionSetAndH2B7D97 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not connected, homogeneous, not finite-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 112 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not connected, homogeneous, not finite-dimensional? -/
def PolishSpacesRowMUA3x020NotConnectedAndHomogeneousAndNotFiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): locally connected, has a countable dispersion set,
not locally compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
3, 217 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is locally connected, has a countable dispersion set, not locally compact?
-/
def PolishSpacesRowMUA3x021LocallyConnectedAndHasCountableDispersionSetAndNotHA047A4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(LocallyCompactSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): countable dense homogeneous, not finite-dimensional,
weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 120 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is countable dense homogeneous, not finite-dimensional, weakly
infinite-dimensional? -/
def PolishSpacesRowMUA3x022CountableDenseHomogeneousAndNotFiniteDimensionalAnH0708CE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, not has a countable dispersion set,
dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 126 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is path connected, not has a countable dispersion set, dimension at most
one? -/
def PolishSpacesRowMUA3x023PathConnectedAndNotHasCountableDispersionSetAndDimHB83742 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has an isolated point, not
countable-dimensional, weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 3, 206 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is not has an isolated point, not
countable-dimensional, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x026NotHasIsolatedPointAndNotCountableDimensionalAndWeH1A47B8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): not punctiform, nowhere locally compact,
finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
3, 163 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not punctiform, nowhere locally compact, finite-dimensional? -/
def PolishSpacesRowMUA3x027NotPunctiformAndNowhereLocallyCompactAndFiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      ¬(TopologyByExample.PunctiformSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally compact, rigid, weakly
infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 138 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not locally compact, rigid, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x028NotLocallyCompactAndRigidAndWeaklyInfiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, bihomogeneous, not
countable dense homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 180 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is totally path disconnected, bihomogeneous, not countable dense
homogeneous? -/
def PolishSpacesRowMUA3x029TotallyPathDisconnectedAndBihomogeneousAndNotCountH2ABE74 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): not path connected, bihomogeneous, not admits a
topological group structure [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 154 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not path connected, bihomogeneous, not admits a topological
group structure? -/
def PolishSpacesRowMUA3x030NotPathConnectedAndBihomogeneousAndNotAdmitsTopoloH4BAB66 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 2): biconnected, not finite-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 2, 27 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
biconnected, not finite-dimensional? -/
def PolishSpacesRowMUA2x031BiconnectedAndNotFiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BiconnectedSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not biconnected, fixed-point property, not σ-compact
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 136 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not biconnected, fixed-point property, not σ-compact? -/
def PolishSpacesRowMUA3x032NotBiconnectedAndFixedPointPropertyAndNotSigmaCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Polish spaces Open Row Frontier (size 3): contractible, not fixed-point property, compact
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 60 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
contractible, not fixed-point property, compact? -/
def PolishSpacesRowMUA3x033ContractibleAndNotFixedPointPropertyAndCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, has a countable dispersion set, not
locally compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
266 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is path connected, has a countable dispersion set, not locally compact? -/
def PolishSpacesRowMUA3x034PathConnectedAndHasCountableDispersionSetAndNotLocHC7D2E9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not path connected, not has an isolated point, rigid
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 177 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not path connected, not has an isolated point, rigid? -/
def PolishSpacesRowMUA3x035NotPathConnectedAndNotHasIsolatedPointAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not contractible, not compact, locally
compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 4, 18 open
rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space
that is connected, not contractible, not compact, locally compact? -/
def PolishSpacesRowMUA4x036ConnectedAndNotContractibleAndNotCompactAndLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(ContractibleSpace X) ∧
      LocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has a countable dispersion set, countable dense
homogeneous, dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 55 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not has a countable dispersion set, countable dense
homogeneous, dimension at most one? -/
def PolishSpacesRowMUA3x037NotHasCountableDispersionSetAndCountableDenseHomogH0E7278 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 2): biconnected, not countable-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 2, 18 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
biconnected, not countable-dimensional? -/
def PolishSpacesRowMUA2x038BiconnectedAndNotCountableDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BiconnectedSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): locally connected, not countable-dimensional, weakly
infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 146 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is locally connected, not countable-dimensional, weakly
infinite-dimensional? -/
def PolishSpacesRowMUA3x039LocallyConnectedAndNotCountableDimensionalAndWeaklH2D1F34 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): not connected, bihomogeneous, not countable dense
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 102
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is not connected, bihomogeneous, not countable dense homogeneous? -/
def PolishSpacesRowMUA3x040NotConnectedAndBihomogeneousAndNotCountableDenseHoH54448E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, not dimension at
most one, weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 3, 278 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is has a countable dispersion set, not dimension at
most one, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x041HasCountableDispersionSetAndNotDimAtMostOneAndWeakH659DB0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): not path connected, biconnected, not has a
dispersion point [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
14 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not path connected, biconnected, not has a dispersion point? -/
def PolishSpacesRowMUA3x042NotPathConnectedAndBiconnectedAndNotHasDispersionPoint : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BiconnectedSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): countable dense homogeneous, not finite-dimensional,
countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 61 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is countable dense homogeneous, not finite-dimensional,
countable-dimensional? -/
def PolishSpacesRowMUA3x043CountableDenseHomogeneousAndNotFiniteDimensionalAnH6742F3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): path connected, not fixed-point property, locally
compact, not finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 13 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is path connected, not fixed-point property, locally compact, not
finite-dimensional? -/
def PolishSpacesRowMUA4x045PathConnectedAndNotFixedPointPropertyAndLocallyComH84B380 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      LocallyCompactSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not path connected, totally path
disconnected, not fixed-point property [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 4, 12 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is connected, not path connected, totally path
disconnected, not fixed-point property? -/
def PolishSpacesRowMUA4x046ConnectedAndNotPathConnectedAndTotallyPathDisconneH35F2D0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): not compact, homogeneous, not admits a topological
group structure [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
205 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not compact, homogeneous, not admits a topological group structure? -/
def PolishSpacesRowMUA3x047NotCompactAndHomogeneousAndNotAdmitsTopologicalGroH0BF429 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, fixed-point property, not
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 96
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is totally path disconnected, fixed-point property, not homogeneous? -/
def PolishSpacesRowMUA3x048TotallyPathDisconnectedAndFixedPointPropertyAndNotHF7DC85 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not biconnected, totally path
disconnected, not homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 12 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not biconnected, totally path disconnected, not
homogeneous? -/
def PolishSpacesRowMUA4x049ConnectedAndNotBiconnectedAndTotallyPathDisconnectH7E5E79 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, not has an isolated
point, not countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 175 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is has a countable dispersion set, not has an isolated point, not
countable-dimensional? -/
def PolishSpacesRowMUA3x050HasCountableDispersionSetAndNotHasIsolatedPointAndH619B8F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally compact, σ-compact, rigid
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 104 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not locally compact, σ-compact, rigid? -/
def PolishSpacesRowMUA3x051NotLocallyCompactAndSigmaCompactAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not locally connected, not dimension at
most one, finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 10 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not locally connected, not dimension at most one,
finite-dimensional? -/
def PolishSpacesRowMUA4x052ConnectedAndNotLocallyConnectedAndNotDimAtMostOneAHBEDAF2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has a countable dispersion set, nowhere locally
compact, finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 94 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not has a countable dispersion set, nowhere locally compact,
finite-dimensional? -/
def PolishSpacesRowMUA3x053NotHasCountableDispersionSetAndNowhereLocallyCompaH5DD7D1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not connected, not has an isolated point, rigid
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 95 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not connected, not has an isolated point, rigid? -/
def PolishSpacesRowMUA3x054NotConnectedAndNotHasIsolatedPointAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not connected, totally path disconnected, not
punctiform, has a countable dispersion set [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 4, 9 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is not connected, totally path disconnected, not
punctiform, has a countable dispersion set? -/
def PolishSpacesRowMUA4x055NotConnectedAndTotallyPathDisconnectedAndNotPunctiH0513E4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.PunctiformSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): totally path disconnected, not punctiform, has a
countable dispersion set, not fixed-point property [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 4, 9 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is totally path disconnected, not
punctiform, has a countable dispersion set, not fixed-point property? -/
def PolishSpacesRowMUA4x056TotallyPathDisconnectedAndNotPunctiformAndHasCountH3B791E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.PunctiformSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): path connected, not fixed-point property, locally
compact, not countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 13 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is path connected, not fixed-point property, locally compact, not
countable-dimensional? -/
def PolishSpacesRowMUA4x057PathConnectedAndNotFixedPointPropertyAndLocallyComH722DF3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      LocallyCompactSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally connected, not linearly orderable,
embeddable in the real line [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 8 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not locally connected, not linearly orderable, embeddable in
the real line? -/
def PolishSpacesRowMUA3x058NotLocallyConnectedAndNotLinearlyOrderableAndEmbedHA6A0DB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.EmbeddableInRealLine X ∧
      (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): locally connected, nowhere locally compact, not
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 110
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is locally connected, nowhere locally compact, not homogeneous? -/
def PolishSpacesRowMUA3x059LocallyConnectedAndNowhereLocallyCompactAndNotHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally connected, rigid, weakly
infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 182 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not locally connected, rigid, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x060NotLocallyConnectedAndRigidAndWeaklyInfiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 4): path connected, not contractible, not compact,
finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
4, 9 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is path connected, not contractible, not compact, finite-dimensional? -/
def PolishSpacesRowMUA4x061PathConnectedAndNotContractibleAndNotCompactAndFinHEFBAB3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not countable dense homogeneous, not linearly
orderable, embeddable in the real line [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 3, 8 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is not countable dense homogeneous, not linearly
orderable, embeddable in the real line? -/
def PolishSpacesRowMUA3x062NotCountableDenseHomogeneousAndNotLinearlyOrderablHD28C62 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.EmbeddableInRealLine X ∧
      (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not compact, bihomogeneous, not admits a topological
group structure [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
167 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not compact, bihomogeneous, not admits a topological group structure? -/
def PolishSpacesRowMUA3x063NotCompactAndBihomogeneousAndNotAdmitsTopologicalGH45FE3B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, fixed-point property, not
bihomogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 96
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is totally path disconnected, fixed-point property, not bihomogeneous? -/
def PolishSpacesRowMUA3x064TotallyPathDisconnectedAndFixedPointPropertyAndNotHA0F084 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, nowhere locally compact, not
bihomogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
160 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is path connected, nowhere locally compact, not bihomogeneous? -/
def PolishSpacesRowMUA3x065PathConnectedAndNowhereLocallyCompactAndNotBihomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, not finite-dimensional,
weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 292 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is totally path disconnected, not finite-dimensional, weakly
infinite-dimensional? -/
def PolishSpacesRowMUA3x066TotallyPathDisconnectedAndNotFiniteDimensionalAndWH7F8D1A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not locally connected, not dimension at
most one, countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 10 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not locally connected, not dimension at most one,
countable-dimensional? -/
def PolishSpacesRowMUA4x067ConnectedAndNotLocallyConnectedAndNotDimAtMostOneAH98DBEE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 5): locally connected, locally compact, not has an
isolated point, not homogeneous, countable dense homogeneous [kechris-1995-classical-dst, Polish
spaces minimal unrealised assignment (size 5, 6 open rows); Type A (ZFC)]. Does there exist in ZFC
a completely metrizable separable topological space that is locally connected, locally compact,
not has an isolated point, not homogeneous, countable dense homogeneous? -/
def PolishSpacesRowMUA5x068LocallyConnectedAndLocallyCompactAndNotHasIsolatedH3C675B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      LocallyCompactSpace X ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not contractible, fixed-point property, not
finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
3, 149 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not contractible, fixed-point property, not finite-dimensional? -/
def PolishSpacesRowMUA3x069NotContractibleAndFixedPointPropertyAndNotFiniteDiH6C066C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, not countable dense
homogeneous, admits a topological group structure [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 3, 45 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is has a countable dispersion set, not
countable dense homogeneous, admits a topological group structure? -/
def PolishSpacesRowMUA3x070HasCountableDispersionSetAndNotCountableDenseHomogH3A2065 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not connected, bihomogeneous, not
countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 58 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not connected, bihomogeneous, not countable-dimensional? -/
def PolishSpacesRowMUA3x071NotConnectedAndBihomogeneousAndNotCountableDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 5): locally connected, σ-compact, not has an isolated
point, not bihomogeneous, countable dense homogeneous [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 5, 6 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is locally connected, σ-compact, not has an
isolated point, not bihomogeneous, countable dense homogeneous? -/
def PolishSpacesRowMUA5x072LocallyConnectedAndSigmaCompactAndNotHasIsolatedPoHD1954A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, not dimension at
most one, countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 211 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is has a countable dispersion set, not dimension at most one,
countable-dimensional? -/
def PolishSpacesRowMUA3x073HasCountableDispersionSetAndNotDimAtMostOneAndCounHB697C6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): connected, not finite-dimensional,
countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 270 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is connected, not finite-dimensional, countable-dimensional? -/
def PolishSpacesRowMUA3x074ConnectedAndNotFiniteDimensionalAndCountableDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, not locally compact, dimension at
most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 132
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is path connected, not locally compact, dimension at most one? -/
def PolishSpacesRowMUA3x075PathConnectedAndNotLocallyCompactAndDimAtMostOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): path connected, not biconnected, not contractible,
rigid [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 4, 5 open
rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space
that is path connected, not biconnected, not contractible, rigid? -/
def PolishSpacesRowMUA4x076PathConnectedAndNotBiconnectedAndNotContractibleAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): rigid, not finite-dimensional, weakly
infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 106 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is rigid, not finite-dimensional, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x077RigidAndNotFiniteDimensionalAndWeaklyInfiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): totally disconnected, not totally separated, not
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 45
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is totally disconnected, not totally separated, not homogeneous? -/
def PolishSpacesRowMUA3x078TotallyDisconnectedAndNotTotallySeparatedAndNotHomHE4BAD9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TotallyDisconnectedSpace X ∧
      ¬(TotallySeparatedSpace X)

/-- Polish spaces Open Row Frontier (size 3): not path connected, biconnected, fixed-point
property [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 10 open
rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space
that is not path connected, biconnected, fixed-point property? -/
def PolishSpacesRowMUA3x079NotPathConnectedAndBiconnectedAndFixedPointProperty : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BiconnectedSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not connected, not locally connected, not totally
path disconnected, homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not connected, not locally connected, not totally path
disconnected, homogeneous? -/
def PolishSpacesRowMUA4x080NotConnectedAndNotLocallyConnectedAndNotTotallyPatHBB0DB5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 4): not totally path disconnected, not locally compact,
not countable dense homogeneous, linearly orderable [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is not totally path disconnected, not
locally compact, not countable dense homogeneous, linearly orderable? -/
def PolishSpacesRowMUA4x081NotTotallyPathDisconnectedAndNotLocallyCompactAndNH8DCF00 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 4): not connected, totally path disconnected, locally
compact, not dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not connected, totally path disconnected, locally compact, not
dimension at most one? -/
def PolishSpacesRowMUA4x082NotConnectedAndTotallyPathDisconnectedAndLocallyCoHA4A5E0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      LocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): punctiform, not has a countable dispersion set,
weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 30 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is punctiform, not has a countable dispersion set, weakly
infinite-dimensional? -/
def PolishSpacesRowMUA3x083PunctiformAndNotHasCountableDispersionSetAndWeaklyH2686FE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): not connected, homogeneous, not admits a topological
group structure [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
125 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not connected, homogeneous, not admits a topological group structure? -/
def PolishSpacesRowMUA3x084NotConnectedAndHomogeneousAndNotAdmitsTopologicalGH10236B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): contractible, fixed-point property, not compact
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 121 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
contractible, fixed-point property, not compact? -/
def PolishSpacesRowMUA3x085ContractibleAndFixedPointPropertyAndNotCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not totally disconnected, not locally compact, not
countable dense homogeneous, embeddable in the real line [kechris-1995-classical-dst, Polish
spaces minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC
a completely metrizable separable topological space that is not totally disconnected, not locally
compact, not countable dense homogeneous, embeddable in the real line? -/
def PolishSpacesRowMUA4x086NotTotallyDisconnectedAndNotLocallyCompactAndNotCoH4FED55 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.EmbeddableInRealLine X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TotallyDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 3): not compact, bihomogeneous, not countable dense
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 198
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is not compact, bihomogeneous, not countable dense homogeneous? -/
def PolishSpacesRowMUA3x087NotCompactAndBihomogeneousAndNotCountableDenseHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally disconnected, not totally separated, not
bihomogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 45
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is totally disconnected, not totally separated, not bihomogeneous? -/
def PolishSpacesRowMUA3x088TotallyDisconnectedAndNotTotallySeparatedAndNotBihH2AB7AF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TotallyDisconnectedSpace X ∧
      ¬(TotallySeparatedSpace X)

/-- Polish spaces Open Row Frontier (size 3): locally connected, not locally compact, dimension at
most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 106
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is locally connected, not locally compact, dimension at most one? -/
def PolishSpacesRowMUA3x089LocallyConnectedAndNotLocallyCompactAndDimAtMostOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, bihomogeneous, not countable dense
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 252
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is path connected, bihomogeneous, not countable dense homogeneous? -/
def PolishSpacesRowMUA3x091PathConnectedAndBihomogeneousAndNotCountableDenseHHEA3D55 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not connected, not locally connected, not totally
disconnected, homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not connected, not locally connected, not totally disconnected,
homogeneous? -/
def PolishSpacesRowMUA4x092NotConnectedAndNotLocallyConnectedAndNotTotallyDisH8938C2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TotallyDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 4): totally path disconnected, not fixed-point property,
locally compact, not dimension at most one [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is totally path disconnected, not fixed-point
property, locally compact, not dimension at most one? -/
def PolishSpacesRowMUA4x093TotallyPathDisconnectedAndNotFixedPointPropertyAndH8F8C2E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      LocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not path connected, not compact, locally
compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 4, 5 open
rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space
that is connected, not path connected, not compact, locally compact? -/
def PolishSpacesRowMUA4x094ConnectedAndNotPathConnectedAndNotCompactAndLocallHCC537D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      LocallyCompactSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not has a countable dispersion set, not compact,
locally compact, rigid [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not has a countable dispersion set, not compact, locally compact, rigid?
-/
def PolishSpacesRowMUA4x095NotHasCountableDispersionSetAndNotCompactAndLocallHB238D2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      LocallyCompactSpace X ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 5): not locally connected, not totally path
disconnected, not compact, locally compact, linearly orderable [kechris-1995-classical-dst, Polish
spaces minimal unrealised assignment (size 5, 3 open rows); Type A (ZFC)]. Does there exist in ZFC
a completely metrizable separable topological space that is not locally connected, not totally
path disconnected, not compact, locally compact, linearly orderable? -/
def PolishSpacesRowMUA5x096NotLocallyConnectedAndNotTotallyPathDisconnectedAnHC6CAD6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
      LocallyCompactSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 5): connected, not path connected, not fixed-point
property, compact, not homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 5, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not path connected, not fixed-point property,
compact, not homogeneous? -/
def PolishSpacesRowMUA5x097ConnectedAndNotPathConnectedAndNotFixedPointProperH533203 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): nowhere locally compact, not dimension at most one,
weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 217 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is nowhere locally compact, not dimension at most one, weakly
infinite-dimensional? -/
def PolishSpacesRowMUA3x098NowhereLocallyCompactAndNotDimAtMostOneAndWeaklyInHFE4232 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): not contractible, fixed-point property, rigid
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 101 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not contractible, fixed-point property, rigid? -/
def PolishSpacesRowMUA3x099NotContractibleAndFixedPointPropertyAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not compact, σ-compact, rigid, not dimension at most
one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 4, 4 open
rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space
that is not compact, σ-compact, rigid, not dimension at most one? -/
def PolishSpacesRowMUA4x100NotCompactAndSigmaCompactAndRigidAndNotDimAtMostOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not totally path disconnected, not
contractible, rigid [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
4, 7 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is connected, not totally path disconnected, not contractible, rigid? -/
def PolishSpacesRowMUA4x101ConnectedAndNotTotallyPathDisconnectedAndNotContraH544DD8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 3): not locally connected, not has a countable
dispersion set, rigid [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 225 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not locally connected, not has a countable dispersion set, rigid? -/
def PolishSpacesRowMUA3x102NotLocallyConnectedAndNotHasCountableDispersionSetH78D32E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): countable dense homogeneous, not
countable-dimensional, weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 3, 60 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is countable dense homogeneous, not
countable-dimensional, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x103CountableDenseHomogeneousAndNotCountableDimensionaH0195CF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): not connected, homogeneous, not countable dense
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 119
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is not connected, homogeneous, not countable dense homogeneous? -/
def PolishSpacesRowMUA3x104NotConnectedAndHomogeneousAndNotCountableDenseHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): locally connected, has a countable dispersion set,
not σ-compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
205 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is locally connected, has a countable dispersion set, not σ-compact? -/
def PolishSpacesRowMUA3x105LocallyConnectedAndHasCountableDispersionSetAndNotHD1C4D4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Polish spaces Open Row Frontier (size 5): connected, not path connected, not fixed-point
property, compact, not bihomogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 5, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not path connected, not fixed-point property,
compact, not bihomogeneous? -/
def PolishSpacesRowMUA5x106ConnectedAndNotPathConnectedAndNotFixedPointProperHF68965 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      CompactSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, not punctiform, nowhere
locally compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
140 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is totally path disconnected, not punctiform, nowhere locally compact? -/
def PolishSpacesRowMUA3x107TotallyPathDisconnectedAndNotPunctiformAndNowhereLH466978 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      ¬(TopologyByExample.PunctiformSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): connected, not biconnected, punctiform
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 70 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
connected, not biconnected, punctiform? -/
def PolishSpacesRowMUA3x108ConnectedAndNotBiconnectedAndPunctiform : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not connected, totally path disconnected, σ-compact,
not dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not connected, totally path disconnected, σ-compact, not dimension at
most one? -/
def PolishSpacesRowMUA4x109NotConnectedAndTotallyPathDisconnectedAndSigmaCompH8DB798 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): locally connected, compact, not finite-dimensional,
countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is locally connected, compact, not finite-dimensional,
countable-dimensional? -/
def PolishSpacesRowMUA4x110LocallyConnectedAndCompactAndNotFiniteDimensionalAH18F385 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not biconnected, not σ-compact,
finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is connected, not biconnected, not σ-compact, finite-dimensional? -/
def PolishSpacesRowMUA4x111ConnectedAndNotBiconnectedAndNotSigmaCompactAndFinH8FF899 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Polish spaces Open Row Frontier (size 4): connected, not contractible, nowhere locally
compact, not finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not contractible, nowhere locally compact, not
finite-dimensional? -/
def PolishSpacesRowMUA4x112ConnectedAndNotContractibleAndNowhereLocallyCompacH330CBF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(ContractibleSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): locally connected, not contractible, fixed-point
property, not homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is locally connected, not contractible, fixed-point property, not
homogeneous? -/
def PolishSpacesRowMUA4x113LocallyConnectedAndNotContractibleAndFixedPointProH52C819 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not biconnected, has a countable dispersion set,
fixed-point property, homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not biconnected, has a countable dispersion set, fixed-point
property, homogeneous? -/
def PolishSpacesRowMUA4x114NotBiconnectedAndHasCountableDispersionSetAndFixedH5F9328 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 5): locally connected, has a countable dispersion set,
contractible, not rigid, not linearly orderable [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 5, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is locally connected, has a countable dispersion set,
contractible, not rigid, not linearly orderable? -/
def PolishSpacesRowMUA5x115LocallyConnectedAndHasCountableDispersionSetAndConH784A5C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧
      LocallyConnectedSpace X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not has a countable dispersion set, not
compact, dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not has a countable dispersion set, not compact,
dimension at most one? -/
def PolishSpacesRowMUA4x116ConnectedAndNotHasCountableDispersionSetAndNotCompH0DC9A5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): has a countable dispersion set, contractible,
bihomogeneous, not linearly orderable [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is has a countable dispersion set, contractible,
bihomogeneous, not linearly orderable? -/
def PolishSpacesRowMUA4x117HasCountableDispersionSetAndContractibleAndBihomogH4212D7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 5): not totally disconnected, locally compact, not
homogeneous, countable dense homogeneous, linearly orderable [kechris-1995-classical-dst, Polish
spaces minimal unrealised assignment (size 5, 2 open rows); Type A (ZFC)]. Does there exist in ZFC
a completely metrizable separable topological space that is not totally disconnected, locally
compact, not homogeneous, countable dense homogeneous, linearly orderable? -/
def PolishSpacesRowMUA5x118NotTotallyDisconnectedAndLocallyCompactAndNotHomogHE785A3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
      LocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TotallyDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 5): not locally connected, not totally disconnected, not
compact, σ-compact, embeddable in the real line [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 5, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is not locally connected, not totally disconnected,
not compact, σ-compact, embeddable in the real line? -/
def PolishSpacesRowMUA5x119NotLocallyConnectedAndNotTotallyDisconnectedAndNotH9EBDC3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.EmbeddableInRealLine X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X ∧
      ¬(TotallyDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 2): has a dispersion point, not finite-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 2, 6 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
has a dispersion point, not finite-dimensional? -/
def PolishSpacesRowMUA2x120HasDispersionPointAndNotFiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): totally path disconnected, not fixed-point property,
σ-compact, not finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is totally path disconnected, not fixed-point property,
σ-compact, not finite-dimensional? -/
def PolishSpacesRowMUA4x121TotallyPathDisconnectedAndNotFixedPointPropertyAndH2CDB16 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): locally connected, not contractible, fixed-point
property, dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is locally connected, not contractible, fixed-point property,
dimension at most one? -/
def PolishSpacesRowMUA4x122LocallyConnectedAndNotContractibleAndFixedPointProH9F4910 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 5): locally connected, contractible, not rigid, not
embeddable in the real line, dimension at most one [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 5, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is locally connected, contractible, not
rigid, not embeddable in the real line, dimension at most one? -/
def PolishSpacesRowMUA5x123LocallyConnectedAndContractibleAndNotRigidAndNotEmH59C79F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.EmbeddableInRealLine X) ∧
      LocallyConnectedSpace X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): rigid, not finite-dimensional, countable-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 55 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
rigid, not finite-dimensional, countable-dimensional? -/
def PolishSpacesRowMUA3x124RigidAndNotFiniteDimensionalAndCountableDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has a countable dispersion set, rigid, dimension
at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 60
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is not has a countable dispersion set, rigid, dimension at most one? -/
def PolishSpacesRowMUA3x125NotHasCountableDispersionSetAndRigidAndDimAtMostOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has an isolated point, not linearly orderable,
embeddable in the real line [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 5 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not has an isolated point, not linearly orderable, embeddable
in the real line? -/
def PolishSpacesRowMUA3x126NotHasIsolatedPointAndNotLinearlyOrderableAndEmbedH3BEF3F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.EmbeddableInRealLine X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): punctiform, not has a countable dispersion set,
countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 24 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is punctiform, not has a countable dispersion set, countable-dimensional?
-/
def PolishSpacesRowMUA3x127PunctiformAndNotHasCountableDispersionSetAndCountaH580848 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not connected, locally connected, nowhere locally
compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 70 open
rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space
that is not connected, locally connected, nowhere locally compact? -/
def PolishSpacesRowMUA3x128NotConnectedAndLocallyConnectedAndNowhereLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not contractible, fixed-point property, not
countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 95 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not contractible, fixed-point property, not countable-dimensional? -/
def PolishSpacesRowMUA3x129NotContractibleAndFixedPointPropertyAndNotCountablHD924BE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has a countable dispersion set, fixed-point
property, not locally compact [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 176 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not has a countable dispersion set, fixed-point property, not
locally compact? -/
def PolishSpacesRowMUA3x130NotHasCountableDispersionSetAndFixedPointPropertyAH3369A1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, not locally connected, nowhere
locally compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
140 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is path connected, not locally connected, nowhere locally compact? -/
def PolishSpacesRowMUA3x131PathConnectedAndNotLocallyConnectedAndNowhereLocalH6E32C1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has a countable dispersion set, contractible,
dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 60 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not has a countable dispersion set, contractible, dimension at most one?
-/
def PolishSpacesRowMUA3x132NotHasCountableDispersionSetAndContractibleAndDimAH5DC970 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): locally connected, compact, not finite-dimensional,
weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is locally connected, compact, not finite-dimensional, weakly
infinite-dimensional? -/
def PolishSpacesRowMUA4x133LocallyConnectedAndCompactAndNotFiniteDimensionalAH0DE195 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not contractible, nowhere locally
compact, not countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not contractible, nowhere locally compact, not
countable-dimensional? -/
def PolishSpacesRowMUA4x134ConnectedAndNotContractibleAndNowhereLocallyCompacH26C540 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(ContractibleSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, countable dense
homogeneous, not dimension at most one [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 3, 82 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is has a countable dispersion set, countable dense
homogeneous, not dimension at most one? -/
def PolishSpacesRowMUA3x135HasCountableDispersionSetAndCountableDenseHomogeneHD91CF7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally disconnected, nowhere locally compact, not
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 26
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is totally disconnected, nowhere locally compact, not homogeneous? -/
def PolishSpacesRowMUA3x136TotallyDisconnectedAndNowhereLocallyCompactAndNotHH6D7F01 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TotallyDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): totally path disconnected, not totally disconnected,
has a countable dispersion set, not finite-dimensional [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is totally path disconnected, not totally
disconnected, has a countable dispersion set, not finite-dimensional? -/
def PolishSpacesRowMUA4x137TotallyPathDisconnectedAndNotTotallyDisconnectedAnHCD7A06 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TotallyDisconnectedSpace X) ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): totally disconnected, not zero-dimensional, not
nowhere locally compact, not has an isolated point [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is totally disconnected, not
zero-dimensional, not nowhere locally compact, not has an isolated point? -/
def PolishSpacesRowMUA4x138TotallyDisconnectedAndNotZeroDimensionalAndNotNowhHEB808C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TotallyDisconnectedSpace X ∧
      ¬(ZeroDimensionalSpace X)

/-- Polish spaces Open Row Frontier (size 4): locally connected, not homogeneous, countable dense
homogeneous, linearly orderable [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is locally connected, not homogeneous, countable dense
homogeneous, linearly orderable? -/
def PolishSpacesRowMUA4x139LocallyConnectedAndNotHomogeneousAndCountableDenseH6C4CC2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): path connected, not locally connected, not compact,
finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
4, 7 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is path connected, not locally connected, not compact, finite-dimensional?
-/
def PolishSpacesRowMUA4x140PathConnectedAndNotLocallyConnectedAndNotCompactAnH5E433C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): contractible, homogeneous, not admits a topological
group structure, finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is contractible, homogeneous, not admits a topological group
structure, finite-dimensional? -/
def PolishSpacesRowMUA4x141ContractibleAndHomogeneousAndNotAdmitsTopologicalGHB7372F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not biconnected, has a countable dispersion set,
homogeneous, not admits a topological group structure [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is not biconnected, has a countable
dispersion set, homogeneous, not admits a topological group structure? -/
def PolishSpacesRowMUA4x142NotBiconnectedAndHasCountableDispersionSetAndHomogHEA0BAC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 6): not locally connected, not compact, locally compact,
not has an isolated point, not finite-dimensional, countable-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 6, 1 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not locally connected, not compact, locally compact, not has an isolated point, not
finite-dimensional, countable-dimensional? -/
def PolishSpacesRowMUA6x143NotLocallyConnectedAndNotCompactAndLocallyCompactAHE5AC4C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      LocallyCompactSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not totally separated, punctiform, has a countable
dispersion set, not countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is not totally separated, punctiform, has a countable
dispersion set, not countable-dimensional? -/
def PolishSpacesRowMUA4x144NotTotallySeparatedAndPunctiformAndHasCountableDisHE69F99 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TotallySeparatedSpace X)

/-- Polish spaces Open Row Frontier (size 4): totally separated, not has an isolated point, not
homogeneous, not linearly orderable [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is totally separated, not has an isolated point, not homogeneous,
not linearly orderable? -/
def PolishSpacesRowMUA4x145TotallySeparatedAndNotHasIsolatedPointAndNotHomogeH471DCD : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧
      TopologicalSpace.SeparableSpace X ∧
      TotallySeparatedSpace X

/-- Polish spaces Open Row Frontier (size 4): not locally connected, contractible, not fixed-point
property, countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not locally connected, contractible, not fixed-point property,
countable-dimensional? -/
def PolishSpacesRowMUA4x146NotLocallyConnectedAndContractibleAndNotFixedPointH5E5455 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not totally path disconnected, bihomogeneous, not
admits a topological group structure, dimension at most one [kechris-1995-classical-dst, Polish
spaces minimal unrealised assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC
a completely metrizable separable topological space that is not totally path disconnected,
bihomogeneous, not admits a topological group structure, dimension at most one? -/
def PolishSpacesRowMUA4x147NotTotallyPathDisconnectedAndBihomogeneousAndNotAdHB9EF4D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 4): contractible, homogeneous, not embeddable in the
real line, dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is contractible, homogeneous, not embeddable in the real line,
dimension at most one? -/
def PolishSpacesRowMUA4x148ContractibleAndHomogeneousAndNotEmbeddableInRealLiH2D28B0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.EmbeddableInRealLine X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): nowhere locally compact, not finite-dimensional,
countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 69 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is nowhere locally compact, not finite-dimensional, countable-dimensional?
-/
def PolishSpacesRowMUA3x149NowhereLocallyCompactAndNotFiniteDimensionalAndCouHD7F2FC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally separated, nowhere locally compact, not
bihomogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 10
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is totally separated, nowhere locally compact, not bihomogeneous? -/
def PolishSpacesRowMUA3x150TotallySeparatedAndNowhereLocallyCompactAndNotBihoH31F8DB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TotallySeparatedSpace X

/-- Polish spaces Open Row Frontier (size 3): contractible, not σ-compact, weakly
infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 127 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is contractible, not σ-compact, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x151ContractibleAndNotSigmaCompactAndWeaklyInfiniteDimH82E463 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 5): not locally connected, not totally path
disconnected, locally compact, countable dense homogeneous, embeddable in the real line
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 5, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not locally connected, not totally path disconnected, locally compact, countable dense
homogeneous, embeddable in the real line? -/
def PolishSpacesRowMUA5x152NotLocallyConnectedAndNotTotallyPathDisconnectedAnH7EB9B5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.EmbeddableInRealLine X ∧
      LocallyCompactSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 4): connected, not σ-compact, not nowhere locally
compact, countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not σ-compact, not nowhere locally compact,
countable-dimensional? -/
def PolishSpacesRowMUA4x153ConnectedAndNotSigmaCompactAndNotNowhereLocallyComHF374A1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Polish spaces Open Row Frontier (size 4): not contractible, fixed-point property, not
bihomogeneous, not dimension at most one [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is not contractible, fixed-point property, not
bihomogeneous, not dimension at most one? -/
def PolishSpacesRowMUA4x154NotContractibleAndFixedPointPropertyAndNotBihomogeH1D646B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): contractible, bihomogeneous, not admits a
topological group structure, countable-dimensional [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is contractible, bihomogeneous, not admits
a topological group structure, countable-dimensional? -/
def PolishSpacesRowMUA4x155ContractibleAndBihomogeneousAndNotAdmitsTopologicaH419A3E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally connected, rigid, countable-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 158 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not locally connected, rigid, countable-dimensional? -/
def PolishSpacesRowMUA3x156NotLocallyConnectedAndRigidAndCountableDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, not
finite-dimensional, weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 3, 155 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is has a countable dispersion set, not
finite-dimensional, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x157HasCountableDispersionSetAndNotFiniteDimensionalAnH7E196D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, countable dense
homogeneous, not finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 54 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is has a countable dispersion set, countable dense homogeneous,
not finite-dimensional? -/
def PolishSpacesRowMUA3x158HasCountableDispersionSetAndCountableDenseHomogeneH675AE5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, homogeneous, not
countable dense homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 143 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is has a countable dispersion set, homogeneous, not countable
dense homogeneous? -/
def PolishSpacesRowMUA3x159HasCountableDispersionSetAndHomogeneousAndNotCountH5C64D5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not path connected, fixed-point property, not
σ-compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 80
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is not path connected, fixed-point property, not σ-compact? -/
def PolishSpacesRowMUA3x160NotPathConnectedAndFixedPointPropertyAndNotSigmaCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Polish spaces Open Row Frontier (size 3): not path connected, fixed-point property, not
dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 116 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not path connected, fixed-point property, not dimension at most one? -/
def PolishSpacesRowMUA3x161NotPathConnectedAndFixedPointPropertyAndNotDimAtMostOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally connected, fixed-point property, not
finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
3, 152 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not locally connected, fixed-point property, not finite-dimensional? -/
def PolishSpacesRowMUA3x162NotLocallyConnectedAndFixedPointPropertyAndNotFiniHA117B4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): connected, punctiform, not has a countable
dispersion set [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
35 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is connected, punctiform, not has a countable dispersion set? -/
def PolishSpacesRowMUA3x163ConnectedAndPunctiformAndNotHasCountableDispersionSet : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not has a countable dispersion set, not
locally compact, dimension at most one [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is connected, not has a countable dispersion set, not
locally compact, dimension at most one? -/
def PolishSpacesRowMUA4x165ConnectedAndNotHasCountableDispersionSetAndNotLocaHAE4376 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): path connected, not contractible, not locally
compact, finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is path connected, not contractible, not locally compact,
finite-dimensional? -/
def PolishSpacesRowMUA4x166PathConnectedAndNotContractibleAndNotLocallyCompacHF17B4F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 6): not locally connected, not compact, locally compact,
not has an isolated point, not finite-dimensional, weakly infinite-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 6, 1 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not locally connected, not compact, locally compact, not has an isolated point, not
finite-dimensional, weakly infinite-dimensional? -/
def PolishSpacesRowMUA6x167NotLocallyConnectedAndNotCompactAndLocallyCompactAH504CC8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      LocallyCompactSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

end TopologyByExample.OpenProblems.FrontierMined
