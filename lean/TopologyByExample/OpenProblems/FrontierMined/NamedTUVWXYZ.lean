/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWComplexes.Bundle03
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CompactHausdorff.Bundle07
public import TopologyByExample.Spaces.CompactHausdorff.Bundle04
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.Polish.Bundle08
public import TopologyByExample.Spaces.General.Bundle15
public import TopologyByExample.Spaces.General.Bundle30
public import TopologyByExample.Spaces.General.Bundle09
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Named spaces with initials TUVWXYZ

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

/-- Is Tadpole countable homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (tadpole / countable-homeomorphism-group); Type A (ZFC)]. Does the Tadpole have the
property 'countable homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Tadpole witnesses an open monograph row. -/
def PartialMatchTadpoleHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Tadpole

/-- Is Tadpole has a countable dispersion set? [kechris-1995-classical-dst, Partial-match space
cell (tadpole / has-countable-dispersion-set); Type A (ZFC)]. Does the Tadpole have the property
'has a countable dispersion set' in ZFC? Resolving this undetermined cell tests whether Tadpole
witnesses an open monograph row. -/
def PartialMatchTadpoleHasHasCountableDispersionSet : Prop :=
  TopologyByExample.HasCountableDispersionSet TopologyByExample.Tadpole

/-- Is Tadpole torsion homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (tadpole / torsion-homeomorphism-group); Type A (ZFC)]. Does the Tadpole have the
property 'torsion homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Tadpole witnesses an open monograph row. -/
def PartialMatchTadpoleHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Tadpole

/-- Is Telophase space finitely many homeomorphism orbits? [van-mill-2001-infinite-dimensional,
Partial-match space cell (telophase / finitely-many-orbits); Type A (ZFC)]. Does the Telophase
space have the property 'finitely many homeomorphism orbits' in ZFC? Resolving this undetermined
cell tests whether Telophase space witnesses an open monograph row. -/
def PartialMatchTelophaseHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Telophase

/-- Is Telophase space homeomorphism fixed-point property? [van-mill-2001-infinite-dimensional,
Partial-match space cell (telophase / homeomorphism-fixed-point-property); Type A (ZFC)]. Does the
Telophase space have the property 'homeomorphism fixed-point property' in ZFC? Resolving this
undetermined cell tests whether Telophase space witnesses an open monograph row. -/
def PartialMatchTelophaseHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Telophase

/-- Is Three-sphere countable dense homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (three-sphere / countable-dense-homogeneous); Type A (ZFC)]. Does the
Three-sphere have the property 'countable dense homogeneous' in ZFC? Resolving this undetermined
cell tests whether Three-sphere witnesses an open monograph row. -/
def PartialMatchThreeSphereHasCountableDenseHomogeneous : Prop :=
  TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreeSphere

/-- Is Three-sphere torsion homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (three-sphere / torsion-homeomorphism-group); Type A (ZFC)]. Does the
Three-sphere have the property 'torsion homeomorphism group' in ZFC? Resolving this undetermined
cell tests whether Three-sphere witnesses an open monograph row. -/
def PartialMatchThreeSphereHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreeSphere

/-- Is Topologist's sine curve chain bihomogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (topologists-sine-curve-chain / bihomogeneous); Type A (ZFC)]. Does the
Topologist's sine curve chain have the property 'bihomogeneous' in ZFC? Resolving this
undetermined cell tests whether Topologist's sine curve chain witnesses an open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Topologist's sine curve chain contractible? [kechris-1995-classical-dst, Partial-match
space cell (topologists-sine-curve-chain / contractible); Type A (ZFC)]. Does the Topologist's
sine curve chain have the property 'contractible' in ZFC? Resolving this undetermined cell tests
whether Topologist's sine curve chain witnesses an open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasContractible : Prop :=
  ContractibleSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Topologist's sine curve chain dimension at most one? [kechris-1995-classical-dst,
Partial-match space cell (topologists-sine-curve-chain / dim-at-most-one); Type A (ZFC)]. Does the
Topologist's sine curve chain have the property 'dimension at most one' in ZFC? Resolving this
undetermined cell tests whether Topologist's sine curve chain witnesses an open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasDimAtMostOne : Prop :=
  TopologyByExample.DimAtMostOneSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Topologist's sine curve chain finite-dimensional? [kechris-1995-classical-dst,
Partial-match space cell (topologists-sine-curve-chain / finite-dimensional); Type A (ZFC)]. Does
the Topologist's sine curve chain have the property 'finite-dimensional' in ZFC? Resolving this
undetermined cell tests whether Topologist's sine curve chain witnesses an open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasFiniteDimensional : Prop :=
  TopologyByExample.FiniteDimensionalSpace
    TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Topologist's sine curve chain has a countable dispersion set? [kechris-1995-classical-dst,
Partial-match space cell (topologists-sine-curve-chain / has-countable-dispersion-set); Type A
(ZFC)]. Does the Topologist's sine curve chain have the property 'has a countable dispersion set'
in ZFC? Resolving this undetermined cell tests whether Topologist's sine curve chain witnesses an
open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasHasCountableDispersionSet : Prop :=
  TopologyByExample.HasCountableDispersionSet
    TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Topologist's sine curve chain homogeneous? [kechris-1995-classical-dst, Partial-match space
cell (topologists-sine-curve-chain / homogeneous); Type A (ZFC)]. Does the Topologist's sine curve
chain have the property 'homogeneous' in ZFC? Resolving this undetermined cell tests whether
Topologist's sine curve chain witnesses an open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Topologist's sine curve chain path connected? [kechris-1995-classical-dst, Partial-match
space cell (topologists-sine-curve-chain / path-connected); Type A (ZFC)]. Does the Topologist's
sine curve chain have the property 'path connected' in ZFC? Resolving this undetermined cell tests
whether Topologist's sine curve chain witnesses an open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasPathConnected : Prop :=
  TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Topologist's sine curve chain strongly locally homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (topologists-sine-curve-chain /
strongly-locally-homogeneous); Type A (ZFC)]. Does the Topologist's sine curve chain have the
property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests whether
Topologist's sine curve chain witnesses an open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace
    TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Torus strongly 2-homogeneous? [van-mill-2001-infinite-dimensional, Partial-match space cell
(torus / strongly-2-homogeneous); Type A (ZFC)]. Does the Torus have the property 'strongly
2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Torus witnesses an open
monograph row. -/
def PartialMatchTorusHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace (Circle × Circle)

/-- Is Sum of two closed intervals homeomorphism fixed-point property?
[van-mill-2001-infinite-dimensional, Partial-match space cell (two-closed-intervals /
homeomorphism-fixed-point-property); Type A (ZFC)]. Does the Sum of two closed intervals have the
property 'homeomorphism fixed-point property' in ZFC? Resolving this undetermined cell tests
whether Sum of two closed intervals witnesses an open monograph row. -/
def PartialMatchTwoClosedIntervalsHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty (unitInterval ⊕ unitInterval)

/-- Is Lattice with two limit points core-compact?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell (two-limit-lattice /
core-compact); Type A (ZFC)]. Does the Lattice with two limit points have the property
'core-compact' in ZFC? Resolving this undetermined cell tests whether Lattice with two limit
points witnesses an open monograph row. -/
def PartialMatchTwoLimitLatticeHasCoreCompact : Prop :=
  TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitLattice

/-- Is Lattice with two limit points locally compact?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell (two-limit-lattice /
locally-compact); Type A (ZFC)]. Does the Lattice with two limit points have the property 'locally
compact' in ZFC? Resolving this undetermined cell tests whether Lattice with two limit points
witnesses an open monograph row. -/
def PartialMatchTwoLimitLatticeHasLocallyCompact : Prop :=
  LocallyCompactSpace TopologyByExample.TwoLimitLattice

/-- Is Lattice with two limit points sober? [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Partial-match space cell (two-limit-lattice / sober); Type A (ZFC)]. Does the Lattice with two
limit points have the property 'sober' in ZFC? Resolving this undetermined cell tests whether
Lattice with two limit points witnesses an open monograph row. -/
def PartialMatchTwoLimitLatticeHasSober : Prop :=
  TopologyByExample.SoberSpace TopologyByExample.TwoLimitLattice

/-- Is Lattice with two limit points well-filtered?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell (two-limit-lattice /
well-filtered); Type A (ZFC)]. Does the Lattice with two limit points have the property
'well-filtered' in ZFC? Resolving this undetermined cell tests whether Lattice with two limit
points witnesses an open monograph row. -/
def PartialMatchTwoLimitLatticeHasWellFiltered : Prop :=
  TopologyByExample.WellFilteredSpace TopologyByExample.TwoLimitLattice

/-- Is Tychonoff cube of weight $\aleph_1$ contains a copy of $\beta\mathbb{N}$?
[pearl-2007-open-problems-ii, Partial-match space cell (tychonoff-cube-omega-one /
contains-beta-nat); Type A (ZFC)]. Does the Tychonoff cube of weight $\aleph_1$ have the property
'contains a copy of $\beta\mathbb{N}$' in ZFC? Resolving this undetermined cell tests whether
Tychonoff cube of weight $\aleph_1$ witnesses an open monograph row. -/
def PartialMatchTychonoffCubeOmegaOneHasContainsBetaNat : Prop :=
  TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeOmegaOne.Space

/-- Is Tychonoff cube of weight $\aleph_1$ sequentially compact? [pearl-2007-open-problems-ii,
Partial-match space cell (tychonoff-cube-omega-one / sequentially-compact); Type A (ZFC)]. Does
the Tychonoff cube of weight $\aleph_1$ have the property 'sequentially compact' in ZFC? Resolving
this undetermined cell tests whether Tychonoff cube of weight $\aleph_1$ witnesses an open
monograph row. -/
def PartialMatchTychonoffCubeOmegaOneHasSequentiallyCompact : Prop :=
  SeqCompactSpace TopologyByExample.TychonoffCubeOmegaOne.Space

/-- Is Tychonoff cube of weight $2^{\mathfrak{c}}$ locally path connected? [steen-seebach-2e,
Partial-match space cell (tychonoff-cube-two-to-c / locally-path-connected); Type A (ZFC)]. Does
the Tychonoff cube of weight $2^{\mathfrak{c}}$ have the property 'locally path connected' in ZFC?
Resolving this undetermined cell tests whether Tychonoff cube of weight $2^{\mathfrak{c}}$
witnesses an open monograph row. -/
def PartialMatchTychonoffCubeTwoToCHasLocallyPathConnected : Prop :=
  LocallyPathConnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space

/-- Is Uncountable bouquet of circles lindelöf? [steen-seebach-2e, Partial-match space cell
(uncountable-bouquet / lindelof); Type A (ZFC)]. Does the Uncountable bouquet of circles have the
property 'lindelöf' in ZFC? Resolving this undetermined cell tests whether Uncountable bouquet of
circles witnesses an open monograph row. -/
def PartialMatchUncountableBouquetHasLindelof : Prop :=
  LindelofSpace TopologyByExample.UncountableBouquet

/-- Is Uncountable star lindelöf? [steen-seebach-2e, Partial-match space cell (uncountable-star /
lindelof); Type A (ZFC)]. Does the Uncountable star have the property 'lindelöf' in ZFC? Resolving
this undetermined cell tests whether Uncountable star witnesses an open monograph row. -/
def PartialMatchUncountableStarHasLindelof : Prop :=
  LindelofSpace TopologyByExample.UncountableStar

/-- Is Van Douwen's anti-Hausdorff Fréchet space sober?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell (van-douwen-space /
sober); Type A (ZFC)]. Does the Van Douwen's anti-Hausdorff Fréchet space have the property
'sober' in ZFC? Resolving this undetermined cell tests whether Van Douwen's anti-Hausdorff Fréchet
space witnesses an open monograph row. -/
def PartialMatchVanDouwenSpaceHasSober : Prop :=
  TopologyByExample.SoberSpace (TopologyByExample.VanDouwen.Space
    TopologyByExample.MADSlicing.labelledFamily)

/-- Is Ważewski's universal dendrite rigid? [kechris-1995-classical-dst, Partial-match space cell
(wazewski-universal-dendrite / rigid); Type A (ZFC)]. Does the Ważewski's universal dendrite have
the property 'rigid' in ZFC? Resolving this undetermined cell tests whether Ważewski's universal
dendrite witnesses an open monograph row. -/
def PartialMatchWazewskiUniversalDendriteHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.UniversalDendriteConstruction.Space

end TopologyByExample.OpenProblems.FrontierMined
