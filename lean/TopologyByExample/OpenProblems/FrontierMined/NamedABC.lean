/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Spaces.SparseTwin006
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.SparseTwin013
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Spaces.ClopenDispersionTree
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.SparseTwin025
public import TopologyByExample.Spaces.SparseTwin024
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Named spaces with initials ABC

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

/-- Is Appert space abelian homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (appert-space / abelian-homeomorphism-group); Type A (ZFC)]. Does the
Appert space have the property 'abelian homeomorphism group' in ZFC? Resolving this undetermined
cell tests whether Appert space witnesses an open monograph row. -/
def PartialMatchAppertSpaceHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Appert

/-- Is Appert space compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (appert-space /
compact-open-homeo-group); Type A (ZFC)]. Does the Appert space have the property 'compact-open
topological homeomorphism group' in ZFC? Resolving this undetermined cell tests whether Appert
space witnesses an open monograph row. -/
def PartialMatchAppertSpaceHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Appert

/-- Is Appert space countable homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (appert-space / countable-homeomorphism-group); Type A (ZFC)]. Does the
Appert space have the property 'countable homeomorphism group' in ZFC? Resolving this undetermined
cell tests whether Appert space witnesses an open monograph row. -/
def PartialMatchAppertSpaceHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Appert

/-- Is Appert space finite homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (appert-space / finite-homeomorphism-group); Type A (ZFC)]. Does the Appert space have
the property 'finite homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Appert space witnesses an open monograph row. -/
def PartialMatchAppertSpaceHasFiniteHomeomorphismGroup : Prop :=
  TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Appert

/-- Is Appert space torsion homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (appert-space / torsion-homeomorphism-group); Type A (ZFC)]. Does the
Appert space have the property 'torsion homeomorphism group' in ZFC? Resolving this undetermined
cell tests whether Appert space witnesses an open monograph row. -/
def PartialMatchAppertSpaceHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Appert

/-- Is Arcless hereditarily decomposable continuum admits a topological group structure?
[kechris-1995-classical-dst, Partial-match space cell (arcless-hereditarily-decomposable-continuum
/ admits-topological-group-structure); Type A (ZFC)]. Does the Arcless hereditarily decomposable
continuum have the property 'admits a topological group structure' in ZFC? Resolving this
undetermined cell tests whether Arcless hereditarily decomposable continuum witnesses an open
monograph row. -/
def PartialMatchArclessHereditarilyDecomposableContinuumHasAdmitsTopologicalGH5A1093 : Prop :=
  TopologyByExample.AdmitsTopologicalGroupStructure
    TopologyByExample.SineInsertionConstruction.Space

/-- Is Arcless hereditarily decomposable continuum fixed-point property?
[kechris-1995-classical-dst, Partial-match space cell (arcless-hereditarily-decomposable-continuum
/ fixed-point-property); Type A (ZFC)]. Does the Arcless hereditarily decomposable continuum have
the property 'fixed-point property' in ZFC? Resolving this undetermined cell tests whether Arcless
hereditarily decomposable continuum witnesses an open monograph row. -/
def PartialMatchArclessHereditarilyDecomposableContinuumHasFixedPointProperty : Prop :=
  TopologyByExample.FixedPointProperty TopologyByExample.SineInsertionConstruction.Space

/-- Is Arcless hereditarily decomposable continuum homogeneous? [kechris-1995-classical-dst,
Partial-match space cell (arcless-hereditarily-decomposable-continuum / homogeneous); Type A
(ZFC)]. Does the Arcless hereditarily decomposable continuum have the property 'homogeneous' in
ZFC? Resolving this undetermined cell tests whether Arcless hereditarily decomposable continuum
witnesses an open monograph row. -/
def PartialMatchArclessHereditarilyDecomposableContinuumHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.SineInsertionConstruction.Space

/-- Is Arcless hereditarily decomposable continuum rigid? [kechris-1995-classical-dst,
Partial-match space cell (arcless-hereditarily-decomposable-continuum / rigid); Type A (ZFC)].
Does the Arcless hereditarily decomposable continuum have the property 'rigid' in ZFC? Resolving
this undetermined cell tests whether Arcless hereditarily decomposable continuum witnesses an open
monograph row. -/
def PartialMatchArclessHereditarilyDecomposableContinuumHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.SineInsertionConstruction.Space

/-- Is Arens space open homeomorphism orbits? [van-mill-2001-infinite-dimensional, Partial-match
space cell (arens-space / open-orbits); Type A (ZFC)]. Does the Arens space have the property
'open homeomorphism orbits' in ZFC? Resolving this undetermined cell tests whether Arens space
witnesses an open monograph row. -/
def PartialMatchArensSpaceHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace TopologyByExample.ArensSpace

/-- Is Arens space strongly locally homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (arens-space / strongly-locally-homogeneous); Type A (ZFC)]. Does the
Arens space have the property 'strongly locally homogeneous' in ZFC? Resolving this undetermined
cell tests whether Arens space witnesses an open monograph row. -/
def PartialMatchArensSpaceHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ArensSpace

/-- Is Arens square bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match space cell
(arens-square / bihomogeneous); Type A (ZFC)]. Does the Arens square have the property
'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Arens square witnesses an
open monograph row. -/
def PartialMatchArensSquareHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.ArensSquare

/-- Is Knaster–Kuratowski fan with an attached open point scott topology?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell (attached-dispersion-fan
/ scott); Type A (ZFC)]. Does the Knaster–Kuratowski fan with an attached open point have the
property 'scott topology' in ZFC? Resolving this undetermined cell tests whether
Knaster–Kuratowski fan with an attached open point witnesses an open monograph row. -/
def PartialMatchAttachedDispersionFanHasScott : Prop :=
  TopologyByExample.ScottTopologySpace TopologyByExample.AttachedDispersionFan

/-- Is Knaster–Kuratowski bouquet over $\omega_1$ with an attached open point countably compact?
[steen-seebach-2e, Partial-match space cell (attached-knaster-omega-one-bouquet /
countably-compact); Type A (ZFC)]. Does the Knaster–Kuratowski bouquet over $\omega_1$ with an
attached open point have the property 'countably compact' in ZFC? Resolving this undetermined cell
tests whether Knaster–Kuratowski bouquet over $\omega_1$ with an attached open point witnesses an
open monograph row. -/
def PartialMatchAttachedKnasterOmegaOneBouquetHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.AttachedKnasterOmegaOneBouquet

/-- Is Knaster–Kuratowski bouquet over $\omega_1$ with an attached open point weakly locally
compact? [steen-seebach-2e, Partial-match space cell (attached-knaster-omega-one-bouquet /
weakly-locally-compact); Type A (ZFC)]. Does the Knaster–Kuratowski bouquet over $\omega_1$ with
an attached open point have the property 'weakly locally compact' in ZFC? Resolving this
undetermined cell tests whether Knaster–Kuratowski bouquet over $\omega_1$ with an attached open
point witnesses an open monograph row. -/
def PartialMatchAttachedKnasterOmegaOneBouquetHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.AttachedKnasterOmegaOneBouquet

/-- Is Countable power of an uncountable discrete space abelian homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (baire-metric-c /
abelian-homeomorphism-group); Type A (ZFC)]. Does the Countable power of an uncountable discrete
space have the property 'abelian homeomorphism group' in ZFC? Resolving this undetermined cell
tests whether Countable power of an uncountable discrete space witnesses an open monograph row. -/
def PartialMatchBaireMetricCHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)

/-- Is Countable power of an uncountable discrete space strongly locally homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (baire-metric-c /
strongly-locally-homogeneous); Type A (ZFC)]. Does the Countable power of an uncountable discrete
space have the property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell
tests whether Countable power of an uncountable discrete space witnesses an open monograph row. -/
def PartialMatchBaireMetricCHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → WithDiscreteTopology ℝ)

/-- Is Complete arc space over Balogh’s Dowker space separable? [steen-seebach-2e, Partial-match
space cell (balogh-arc-space / separable); Type A (ZFC)]. Does the Complete arc space over
Balogh’s Dowker space have the property 'separable' in ZFC? Resolving this undetermined cell tests
whether Complete arc space over Balogh’s Dowker space witnesses an open monograph row. -/
def PartialMatchBaloghArcSpaceHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.Balogh.Arcs

/-- Is Balogh’s Dowker space separable? [steen-seebach-2e, Partial-match space cell (balogh-dowker
/ separable); Type A (ZFC)]. Does the Balogh’s Dowker space have the property 'separable' in ZFC?
Resolving this undetermined cell tests whether Balogh’s Dowker space witnesses an open monograph
row. -/
def PartialMatchBaloghDowkerHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.Balogh.Space

/-- Is Complete arc space over Bing’s Example H countably compact? [steen-seebach-2e,
Partial-match space cell (bing-h-arc-space / countably-compact); Type A (ZFC)]. Does the Complete
arc space over Bing’s Example H have the property 'countably compact' in ZFC? Resolving this
undetermined cell tests whether Complete arc space over Bing’s Example H witnesses an open
monograph row. -/
def PartialMatchBingHArcSpaceHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.BingHArcSpace

/-- Is Complete arc space over Bing’s Example H weakly locally compact? [steen-seebach-2e,
Partial-match space cell (bing-h-arc-space / weakly-locally-compact); Type A (ZFC)]. Does the
Complete arc space over Bing’s Example H have the property 'weakly locally compact' in ZFC?
Resolving this undetermined cell tests whether Complete arc space over Bing’s Example H witnesses
an open monograph row. -/
def PartialMatchBingHArcSpaceHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.BingHArcSpace

/-- Is Complete Bernstein space over Bing’s Example H first countable? [steen-seebach-2e,
Partial-match space cell (bing-h-bernstein-space / first-countable); Type A (ZFC)]. Does the
Complete Bernstein space over Bing’s Example H have the property 'first countable' in ZFC?
Resolving this undetermined cell tests whether Complete Bernstein space over Bing’s Example H
witnesses an open monograph row. -/
def PartialMatchBingHBernsteinSpaceHasFirstCountable : Prop :=
  FirstCountableTopology TopologyByExample.BingHBernsteinSpace

/-- Is Complete Bernstein space over Bing’s Example H weakly locally compact? [steen-seebach-2e,
Partial-match space cell (bing-h-bernstein-space / weakly-locally-compact); Type A (ZFC)]. Does
the Complete Bernstein space over Bing’s Example H have the property 'weakly locally compact' in
ZFC? Resolving this undetermined cell tests whether Complete Bernstein space over Bing’s Example H
witnesses an open monograph row. -/
def PartialMatchBingHBernsteinSpaceHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.BingHBernsteinSpace

/-- Is Ultrafilter bridge tree over Balogh’s Dowker space separable? [steen-seebach-2e,
Partial-match space cell (bridge-tree-balogh / separable); Type A (ZFC)]. Does the Ultrafilter
bridge tree over Balogh’s Dowker space have the property 'separable' in ZFC? Resolving this
undetermined cell tests whether Ultrafilter bridge tree over Balogh’s Dowker space witnesses an
open monograph row. -/
def PartialMatchBridgeTreeBaloghHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.BaloghOnly

/-- Is Ultrafilter bridge tree over Bing’s Example H first countable? [steen-seebach-2e,
Partial-match space cell (bridge-tree-bing-h / first-countable); Type A (ZFC)]. Does the
Ultrafilter bridge tree over Bing’s Example H have the property 'first countable' in ZFC?
Resolving this undetermined cell tests whether Ultrafilter bridge tree over Bing’s Example H
witnesses an open monograph row. -/
def PartialMatchBridgeTreeBingHHasFirstCountable : Prop :=
  FirstCountableTopology TopologyByExample.BridgeProfiles.BingH

/-- Is Ultrafilter bridge tree over Bing’s Example H separable? [steen-seebach-2e, Partial-match
space cell (bridge-tree-bing-h / separable); Type A (ZFC)]. Does the Ultrafilter bridge tree over
Bing’s Example H have the property 'separable' in ZFC? Resolving this undetermined cell tests
whether Ultrafilter bridge tree over Bing’s Example H witnesses an open monograph row. -/
def PartialMatchBridgeTreeBingHHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.BingH

/-- Is Ultrafilter bridge tree over the Tychonoff corkscrew countably compact? [steen-seebach-2e,
Partial-match space cell (bridge-tree-corkscrew / countably-compact); Type A (ZFC)]. Does the
Ultrafilter bridge tree over the Tychonoff corkscrew have the property 'countably compact' in ZFC?
Resolving this undetermined cell tests whether Ultrafilter bridge tree over the Tychonoff
corkscrew witnesses an open monograph row. -/
def PartialMatchBridgeTreeCorkscrewHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.BridgeProfiles.Corkscrew

/-- Is Ultrafilter bridge tree over the Tychonoff corkscrew first countable? [steen-seebach-2e,
Partial-match space cell (bridge-tree-corkscrew / first-countable); Type A (ZFC)]. Does the
Ultrafilter bridge tree over the Tychonoff corkscrew have the property 'first countable' in ZFC?
Resolving this undetermined cell tests whether Ultrafilter bridge tree over the Tychonoff
corkscrew witnesses an open monograph row. -/
def PartialMatchBridgeTreeCorkscrewHasFirstCountable : Prop :=
  FirstCountableTopology TopologyByExample.BridgeProfiles.Corkscrew

/-- Is Ultrafilter bridge tree over the countable ordinals countably compact? [steen-seebach-2e,
Partial-match space cell (bridge-tree-ordinal / countably-compact); Type A (ZFC)]. Does the
Ultrafilter bridge tree over the countable ordinals have the property 'countably compact' in ZFC?
Resolving this undetermined cell tests whether Ultrafilter bridge tree over the countable ordinals
witnesses an open monograph row. -/
def PartialMatchBridgeTreeOrdinalHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.BridgeProfiles.OrdinalSeed

/-- Is Ultrafilter bridge tree over the countable ordinals sequentially compact?
[steen-seebach-2e, Partial-match space cell (bridge-tree-ordinal / sequentially-compact); Type A
(ZFC)]. Does the Ultrafilter bridge tree over the countable ordinals have the property
'sequentially compact' in ZFC? Resolving this undetermined cell tests whether Ultrafilter bridge
tree over the countable ordinals witnesses an open monograph row. -/
def PartialMatchBridgeTreeOrdinalHasSequentiallyCompact : Prop :=
  SeqCompactSpace TopologyByExample.BridgeProfiles.OrdinalSeed

/-- Is Bucket-handle continuum finitely many homeomorphism orbits?
[van-mill-2001-infinite-dimensional, Partial-match space cell (bucket-handle /
finitely-many-orbits); Type A (ZFC)]. Does the Bucket-handle continuum have the property 'finitely
many homeomorphism orbits' in ZFC? Resolving this undetermined cell tests whether Bucket-handle
continuum witnesses an open monograph row. -/
def PartialMatchBucketHandleHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.BucketHandle.Space

/-- Is Cantor cube of weight $\aleph_1$ contains a copy of $\beta\mathbb{N}$?
[pearl-2007-open-problems-ii, Partial-match space cell (cantor-cube-omega-one /
contains-beta-nat); Type A (ZFC)]. Does the Cantor cube of weight $\aleph_1$ have the property
'contains a copy of $\beta\mathbb{N}$' in ZFC? Resolving this undetermined cell tests whether
Cantor cube of weight $\aleph_1$ witnesses an open monograph row. -/
def PartialMatchCantorCubeOmegaOneHasContainsBetaNat : Prop :=
  TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space

/-- Is Cantor cube of weight $\aleph_1$ sequentially compact? [pearl-2007-open-problems-ii,
Partial-match space cell (cantor-cube-omega-one / sequentially-compact); Type A (ZFC)]. Does the
Cantor cube of weight $\aleph_1$ have the property 'sequentially compact' in ZFC? Resolving this
undetermined cell tests whether Cantor cube of weight $\aleph_1$ witnesses an open monograph row.
-/
def PartialMatchCantorCubeOmegaOneHasSequentiallyCompact : Prop :=
  SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space

/-- Is Product of the circle and real projective 3-space countable dense homogeneous?
[kechris-1995-classical-dst, Partial-match space cell (circle-cross-rp3 /
countable-dense-homogeneous); Type A (ZFC)]. Does the Product of the circle and real projective
3-space have the property 'countable dense homogeneous' in ZFC? Resolving this undetermined cell
tests whether Product of the circle and real projective 3-space witnesses an open monograph row.
-/
def PartialMatchCircleCrossRp3HasCountableDenseHomogeneous : Prop :=
  TopologyByExample.CountableDenseHomogeneousSpace (Circle ×
    TopologyByExample.RealProjectiveThreeSpace)

/-- Is Circle with a doubled convergent sequence separable? [steen-seebach-2e, Partial-match space
cell (circle-doubled-sequence / separable); Type A (ZFC)]. Does the Circle with a doubled
convergent sequence have the property 'separable' in ZFC? Resolving this undetermined cell tests
whether Circle with a doubled convergent sequence witnesses an open monograph row. -/
def PartialMatchCircleDoubledSequenceHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.CircleDoubledSequence

/-- Is Clopen dispersion tree countable-dimensional? [kechris-1995-classical-dst, Partial-match
space cell (clopen-dispersion-tree / countable-dimensional); Type A (ZFC)]. Does the Clopen
dispersion tree have the property 'countable-dimensional' in ZFC? Resolving this undetermined cell
tests whether Clopen dispersion tree witnesses an open monograph row. -/
def PartialMatchClopenDispersionTreeHasCountableDimensional : Prop :=
  TopologyByExample.CountableDimensionalSpace TopologyByExample.ClopenDispersionTree.Space

/-- Is Clopen dispersion tree finite-dimensional? [kechris-1995-classical-dst, Partial-match space
cell (clopen-dispersion-tree / finite-dimensional); Type A (ZFC)]. Does the Clopen dispersion tree
have the property 'finite-dimensional' in ZFC? Resolving this undetermined cell tests whether
Clopen dispersion tree witnesses an open monograph row. -/
def PartialMatchClopenDispersionTreeHasFiniteDimensional : Prop :=
  TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClopenDispersionTree.Space

/-- Is Clopen dispersion tree fixed-point property? [kechris-1995-classical-dst, Partial-match
space cell (clopen-dispersion-tree / fixed-point-property); Type A (ZFC)]. Does the Clopen
dispersion tree have the property 'fixed-point property' in ZFC? Resolving this undetermined cell
tests whether Clopen dispersion tree witnesses an open monograph row. -/
def PartialMatchClopenDispersionTreeHasFixedPointProperty : Prop :=
  TopologyByExample.FixedPointProperty TopologyByExample.ClopenDispersionTree.Space

/-- Is Clopen dispersion tree rigid? [kechris-1995-classical-dst, Partial-match space cell
(clopen-dispersion-tree / rigid); Type A (ZFC)]. Does the Clopen dispersion tree have the property
'rigid' in ZFC? Resolving this undetermined cell tests whether Clopen dispersion tree witnesses an
open monograph row. -/
def PartialMatchClopenDispersionTreeHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.ClopenDispersionTree.Space

/-- Is Closed long ray bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match space
cell (closed-long-ray / bihomogeneous); Type A (ZFC)]. Does the Closed long ray have the property
'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Closed long ray witnesses
an open monograph row. -/
def PartialMatchClosedLongRayHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace (OnePoint TopologyByExample.LongRay)

/-- Is Closed-ray topology on a set with a least element in which every countable subset is
bounded rigid? [van-mill-2001-infinite-dimensional, Partial-match space cell (closed-ray-omega-one
/ rigid); Type A (ZFC)]. Does the Closed-ray topology on a set with a least element in which every
countable subset is bounded have the property 'rigid' in ZFC? Resolving this undetermined cell
tests whether Closed-ray topology on a set with a least element in which every countable subset is
bounded witnesses an open monograph row. -/
def PartialMatchClosedRayOmegaOneHasRigid : Prop :=
  TopologyByExample.RigidSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)

/-- Is Collapsed Bernstein set separable? [steen-seebach-2e, Partial-match space cell
(collapsed-bernstein-set / separable); Type A (ZFC)]. Does the Collapsed Bernstein set have the
property 'separable' in ZFC? Resolving this undetermined cell tests whether Collapsed Bernstein
set witnesses an open monograph row. -/
def PartialMatchCollapsedBernsteinSetHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.CollapsedBernstein.Space

/-- Is Collapsed Bernstein set σ-compact? [steen-seebach-2e, Partial-match space cell
(collapsed-bernstein-set / sigma-compact); Type A (ZFC)]. Does the Collapsed Bernstein set have
the property 'σ-compact' in ZFC? Resolving this undetermined cell tests whether Collapsed
Bernstein set witnesses an open monograph row. -/
def PartialMatchCollapsedBernsteinSetHasSigmaCompact : Prop :=
  SigmaCompactSpace TopologyByExample.CollapsedBernstein.Space

/-- Is Collapsed Bernstein set weakly locally compact? [steen-seebach-2e, Partial-match space cell
(collapsed-bernstein-set / weakly-locally-compact); Type A (ZFC)]. Does the Collapsed Bernstein
set have the property 'weakly locally compact' in ZFC? Resolving this undetermined cell tests
whether Collapsed Bernstein set witnesses an open monograph row. -/
def PartialMatchCollapsedBernsteinSetHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.CollapsedBernstein.Space

/-- Is Comb space finitely many homeomorphism orbits? [van-mill-2001-infinite-dimensional,
Partial-match space cell (comb-space / finitely-many-orbits); Type A (ZFC)]. Does the Comb space
have the property 'finitely many homeomorphism orbits' in ZFC? Resolving this undetermined cell
tests whether Comb space witnesses an open monograph row. -/
def PartialMatchCombSpaceHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CombSpace

/-- Is Compact-transversal Cantor strip bihomogeneous? [kechris-1995-classical-dst, Partial-match
space cell (compact-clopen-transversal / bihomogeneous); Type A (ZFC)]. Does the
Compact-transversal Cantor strip have the property 'bihomogeneous' in ZFC? Resolving this
undetermined cell tests whether Compact-transversal Cantor strip witnesses an open monograph row.
-/
def PartialMatchCompactClopenTransversalHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.ClopenTransversalSeed.Space

/-- Is Compact-transversal Cantor strip homogeneous? [kechris-1995-classical-dst, Partial-match
space cell (compact-clopen-transversal / homogeneous); Type A (ZFC)]. Does the Compact-transversal
Cantor strip have the property 'homogeneous' in ZFC? Resolving this undetermined cell tests
whether Compact-transversal Cantor strip witnesses an open monograph row. -/
def PartialMatchCompactClopenTransversalHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.ClopenTransversalSeed.Space

/-- Is Compact complement topology core-compact? [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Partial-match space cell (compact-complement / core-compact); Type A (ZFC)]. Does the Compact
complement topology have the property 'core-compact' in ZFC? Resolving this undetermined cell
tests whether Compact complement topology witnesses an open monograph row. -/
def PartialMatchCompactComplementHasCoreCompact : Prop :=
  TopologyByExample.CoreCompactSpace TopologyByExample.CompactComplement

/-- Is Compact complement topology locally compact?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell (compact-complement /
locally-compact); Type A (ZFC)]. Does the Compact complement topology have the property 'locally
compact' in ZFC? Resolving this undetermined cell tests whether Compact complement topology
witnesses an open monograph row. -/
def PartialMatchCompactComplementHasLocallyCompact : Prop :=
  LocallyCompactSpace TopologyByExample.CompactComplement

/-- Is Compact $T_1$ non-compact-open homeomorphism space finitely many homeomorphism orbits?
[van-mill-2001-infinite-dimensional, Partial-match space cell
(compact-t1-non-compact-open-homeo-space / finitely-many-orbits); Type A (ZFC)]. Does the Compact
$T_1$ non-compact-open homeomorphism space have the property 'finitely many homeomorphism orbits'
in ZFC? Resolving this undetermined cell tests whether Compact $T_1$ non-compact-open
homeomorphism space witnesses an open monograph row. -/
def PartialMatchCompactT1NonCompactOpenHomeoSpaceHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace
    TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point

/-- Is Compact $T_1$ non-compact-open homeomorphism space homeomorphism fixed-point property?
[van-mill-2001-infinite-dimensional, Partial-match space cell
(compact-t1-non-compact-open-homeo-space / homeomorphism-fixed-point-property); Type A (ZFC)].
Does the Compact $T_1$ non-compact-open homeomorphism space have the property 'homeomorphism
fixed-point property' in ZFC? Resolving this undetermined cell tests whether Compact $T_1$
non-compact-open homeomorphism space witnesses an open monograph row. -/
def PartialMatchCompactT1NonCompactOpenHomeoSpaceHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty
    TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point

/-- Is Compact $T_1$ non-compact-open homeomorphism space open homeomorphism orbits?
[van-mill-2001-infinite-dimensional, Partial-match space cell
(compact-t1-non-compact-open-homeo-space / open-orbits); Type A (ZFC)]. Does the Compact $T_1$
non-compact-open homeomorphism space have the property 'open homeomorphism orbits' in ZFC?
Resolving this undetermined cell tests whether Compact $T_1$ non-compact-open homeomorphism space
witnesses an open monograph row. -/
def PartialMatchCompactT1NonCompactOpenHomeoSpaceHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace
    TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point

/-- Is Compact $T_1$ non-compact-open homeomorphism space torsion homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell
(compact-t1-non-compact-open-homeo-space / torsion-homeomorphism-group); Type A (ZFC)]. Does the
Compact $T_1$ non-compact-open homeomorphism space have the property 'torsion homeomorphism group'
in ZFC? Resolving this undetermined cell tests whether Compact $T_1$ non-compact-open
homeomorphism space witnesses an open monograph row. -/
def PartialMatchCompactT1NonCompactOpenHomeoSpaceHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup
    TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point

/-- Is Complete Erdős space bihomogeneous? [kechris-1995-classical-dst, Partial-match space cell
(complete-erdos-space / bihomogeneous); Type A (ZFC)]. Does the Complete Erdős space have the
property 'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Complete Erdős
space witnesses an open monograph row. -/
def PartialMatchCompleteErdosSpaceHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.CompleteErdos

/-- Is Complete Erdős space countable dense homogeneous? [kechris-1995-classical-dst,
Partial-match space cell (complete-erdos-space / countable-dense-homogeneous); Type A (ZFC)]. Does
the Complete Erdős space have the property 'countable dense homogeneous' in ZFC? Resolving this
undetermined cell tests whether Complete Erdős space witnesses an open monograph row. -/
def PartialMatchCompleteErdosSpaceHasCountableDenseHomogeneous : Prop :=
  TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompleteErdos

/-- Is Complete Erdős space homogeneous? [kechris-1995-classical-dst, Partial-match space cell
(complete-erdos-space / homogeneous); Type A (ZFC)]. Does the Complete Erdős space have the
property 'homogeneous' in ZFC? Resolving this undetermined cell tests whether Complete Erdős space
witnesses an open monograph row. -/
def PartialMatchCompleteErdosSpaceHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.CompleteErdos

/-- Is Connected Eberlein comb locally path connected? [steen-seebach-2e, Partial-match space cell
(connected-eberlein-comb / locally-path-connected); Type A (ZFC)]. Does the Connected Eberlein
comb have the property 'locally path connected' in ZFC? Resolving this undetermined cell tests
whether Connected Eberlein comb witnesses an open monograph row. -/
def PartialMatchConnectedEberleinCombHasLocallyPathConnected : Prop :=
  LocallyPathConnectedSpace TopologyByExample.ConnectedEberleinComb.Space

/-- Is Connected Eberlein comb path connected? [steen-seebach-2e, Partial-match space cell
(connected-eberlein-comb / path-connected); Type A (ZFC)]. Does the Connected Eberlein comb have
the property 'path connected' in ZFC? Resolving this undetermined cell tests whether Connected
Eberlein comb witnesses an open monograph row. -/
def PartialMatchConnectedEberleinCombHasPathConnected : Prop :=
  TopologyByExample.PathPreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space

/-- Is Convergent sequence of non-Hausdorff compact spaces sober?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell
(converging-sequence-non-hausdorff / sober); Type A (ZFC)]. Does the Convergent sequence of
non-Hausdorff compact spaces have the property 'sober' in ZFC? Resolving this undetermined cell
tests whether Convergent sequence of non-Hausdorff compact spaces witnesses an open monograph row.
-/
def PartialMatchConvergingSequenceNonHausdorffHasSober : Prop :=
  TopologyByExample.SoberSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))

/-- Is Convergent sequence of non-Hausdorff compact spaces well-filtered?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell
(converging-sequence-non-hausdorff / well-filtered); Type A (ZFC)]. Does the Convergent sequence
of non-Hausdorff compact spaces have the property 'well-filtered' in ZFC? Resolving this
undetermined cell tests whether Convergent sequence of non-Hausdorff compact spaces witnesses an
open monograph row. -/
def PartialMatchConvergingSequenceNonHausdorffHasWellFiltered : Prop :=
  TopologyByExample.WellFilteredSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))

/-- Is Countable metric hedgehog bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match
space cell (countable-metric-hedgehog / bihomogeneous); Type A (ZFC)]. Does the Countable metric
hedgehog have the property 'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether
Countable metric hedgehog witnesses an open monograph row. -/
def PartialMatchCountableMetricHedgehogHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog

/-- Is Countable metric hedgehog contractible? [kechris-1995-classical-dst, Partial-match space
cell (countable-metric-hedgehog / contractible); Type A (ZFC)]. Does the Countable metric hedgehog
have the property 'contractible' in ZFC? Resolving this undetermined cell tests whether Countable
metric hedgehog witnesses an open monograph row. -/
def PartialMatchCountableMetricHedgehogHasContractible : Prop :=
  ContractibleSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog

/-- Is Countable metric hedgehog dimension at most one? [kechris-1995-classical-dst, Partial-match
space cell (countable-metric-hedgehog / dim-at-most-one); Type A (ZFC)]. Does the Countable metric
hedgehog have the property 'dimension at most one' in ZFC? Resolving this undetermined cell tests
whether Countable metric hedgehog witnesses an open monograph row. -/
def PartialMatchCountableMetricHedgehogHasDimAtMostOne : Prop :=
  TopologyByExample.DimAtMostOneSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog

/-- Is Countable metric hedgehog has a countable dispersion set? [kechris-1995-classical-dst,
Partial-match space cell (countable-metric-hedgehog / has-countable-dispersion-set); Type A
(ZFC)]. Does the Countable metric hedgehog have the property 'has a countable dispersion set' in
ZFC? Resolving this undetermined cell tests whether Countable metric hedgehog witnesses an open
monograph row. -/
def PartialMatchCountableMetricHedgehogHasHasCountableDispersionSet : Prop :=
  TopologyByExample.HasCountableDispersionSet
    TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog

/-- Is Countable metric hedgehog homogeneous? [kechris-1995-classical-dst, Partial-match space
cell (countable-metric-hedgehog / homogeneous); Type A (ZFC)]. Does the Countable metric hedgehog
have the property 'homogeneous' in ZFC? Resolving this undetermined cell tests whether Countable
metric hedgehog witnesses an open monograph row. -/
def PartialMatchCountableMetricHedgehogHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog

/-- Is Countable metric hedgehog σ-compact? [kechris-1995-classical-dst, Partial-match space cell
(countable-metric-hedgehog / sigma-compact); Type A (ZFC)]. Does the Countable metric hedgehog
have the property 'σ-compact' in ZFC? Resolving this undetermined cell tests whether Countable
metric hedgehog witnesses an open monograph row. -/
def PartialMatchCountableMetricHedgehogHasSigmaCompact : Prop :=
  SigmaCompactSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog

/-- Is Countable power of the cofinite topology on the natural numbers compact-open topological
homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match space cell
(countable-power-cofinite-naturals / compact-open-homeo-group); Type A (ZFC)]. Does the Countable
power of the cofinite topology on the natural numbers have the property 'compact-open topological
homeomorphism group' in ZFC? Resolving this undetermined cell tests whether Countable power of the
cofinite topology on the natural numbers witnesses an open monograph row. -/
def PartialMatchCountablePowerCofiniteNaturalsHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup (ℕ → CofiniteTopology ℕ)

/-- Is Countable power of the cofinite topology on the natural numbers homeomorphism fixed-point
property? [van-mill-2001-infinite-dimensional, Partial-match space cell
(countable-power-cofinite-naturals / homeomorphism-fixed-point-property); Type A (ZFC)]. Does the
Countable power of the cofinite topology on the natural numbers have the property 'homeomorphism
fixed-point property' in ZFC? Resolving this undetermined cell tests whether Countable power of
the cofinite topology on the natural numbers witnesses an open monograph row. -/
def PartialMatchCountablePowerCofiniteNaturalsHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty (ℕ → CofiniteTopology ℕ)

/-- Is Countable power of the pseudo-arc bihomogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (countable-power-pseudo-arc / bihomogeneous); Type A (ZFC)]. Does the
Countable power of the pseudo-arc have the property 'bihomogeneous' in ZFC? Resolving this
undetermined cell tests whether Countable power of the pseudo-arc witnesses an open monograph row.
-/
def PartialMatchCountablePowerPseudoArcHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)

/-- Is Countable power of the pseudo-arc fixed-point property? [kechris-1995-classical-dst,
Partial-match space cell (countable-power-pseudo-arc / fixed-point-property); Type A (ZFC)]. Does
the Countable power of the pseudo-arc have the property 'fixed-point property' in ZFC? Resolving
this undetermined cell tests whether Countable power of the pseudo-arc witnesses an open monograph
row. -/
def PartialMatchCountablePowerPseudoArcHasFixedPointProperty : Prop :=
  TopologyByExample.FixedPointProperty (ℕ → TopologyByExample.PseudoArcConstruction.Space)

/-- Is Countable star countably compact? [steen-seebach-2e, Partial-match space cell
(countable-star / countably-compact); Type A (ZFC)]. Does the Countable star have the property
'countably compact' in ZFC? Resolving this undetermined cell tests whether Countable star
witnesses an open monograph row. -/
def PartialMatchCountableStarHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.CountableStar

/-- Is Hjalmar Ekdal topology compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (countable-sum-sierpinski /
compact-open-homeo-group); Type A (ZFC)]. Does the Hjalmar Ekdal topology have the property
'compact-open topological homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether Hjalmar Ekdal topology witnesses an open monograph row. -/
def PartialMatchCountableSumSierpinskiHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup (ℕ × Prop)

/-- Is Hjalmar Ekdal topology open homeomorphism orbits? [van-mill-2001-infinite-dimensional,
Partial-match space cell (countable-sum-sierpinski / open-orbits); Type A (ZFC)]. Does the Hjalmar
Ekdal topology have the property 'open homeomorphism orbits' in ZFC? Resolving this undetermined
cell tests whether Hjalmar Ekdal topology witnesses an open monograph row. -/
def PartialMatchCountableSumSierpinskiHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace (ℕ × Prop)

end TopologyByExample.OpenProblems.FrontierMined
