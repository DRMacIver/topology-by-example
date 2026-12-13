/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.GolombSpace
public import TopologyByExample.Spaces.HartModifiedCocountable
public import TopologyByExample.Spaces.HewittBernsteinTPD
public import TopologyByExample.Spaces.HewittCondensedLongPlank
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittStarIndiscreteLoop
public import TopologyByExample.Spaces.HewittStarIndiscreteTail
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Named spaces with initials GHI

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

/-- Is Golomb space bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match space cell
(golomb-space / bihomogeneous); Type A (ZFC)]. Does the Golomb space have the property
'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Golomb space witnesses an
open monograph row. -/
def PartialMatchGolombSpaceHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.GolombSpace

/-- Is Half-disc topology compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (half-disc /
compact-open-homeo-group); Type A (ZFC)]. Does the Half-disc topology have the property
'compact-open topological homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether Half-disc topology witnesses an open monograph row. -/
def PartialMatchHalfDiscHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.HalfDisc

/-- Is Half-disc topology strongly 2-homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (half-disc / strongly-2-homogeneous); Type A (ZFC)]. Does the Half-disc
topology have the property 'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests
whether Half-disc topology witnesses an open monograph row. -/
def PartialMatchHalfDiscHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.HalfDisc

/-- Is Hart's modified cocountable topology core-compact?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell
(hart-modified-cocountable / core-compact); Type A (ZFC)]. Does the Hart's modified cocountable
topology have the property 'core-compact' in ZFC? Resolving this undetermined cell tests whether
Hart's modified cocountable topology witnesses an open monograph row. -/
def PartialMatchHartModifiedCocountableHasCoreCompact : Prop :=
  TopologyByExample.CoreCompactSpace TopologyByExample.HartModifiedCocountable

/-- Is Helly space modulo the double arrow locally connected? [steen-seebach-2e, Partial-match
space cell (helly-mod-double-arrow / locally-connected); Type A (ZFC)]. Does the Helly space
modulo the double arrow have the property 'locally connected' in ZFC? Resolving this undetermined
cell tests whether Helly space modulo the double arrow witnesses an open monograph row. -/
def PartialMatchHellyModDoubleArrowHasLocallyConnected : Prop :=
  LocallyConnectedSpace TopologyByExample.HellyModDoubleArrow.Space

/-- Is Helly space modulo the double arrow locally path connected? [steen-seebach-2e,
Partial-match space cell (helly-mod-double-arrow / locally-path-connected); Type A (ZFC)]. Does
the Helly space modulo the double arrow have the property 'locally path connected' in ZFC?
Resolving this undetermined cell tests whether Helly space modulo the double arrow witnesses an
open monograph row. -/
def PartialMatchHellyModDoubleArrowHasLocallyPathConnected : Prop :=
  LocallyPathConnectedSpace TopologyByExample.HellyModDoubleArrow.Space

/-- Is Hewitt's condensed Bernstein TPD corkscrew countably compact? [steen-seebach-2e,
Partial-match space cell (hewitt-bernstein-tpd / countably-compact); Type A (ZFC)]. Does the
Hewitt's condensed Bernstein TPD corkscrew have the property 'countably compact' in ZFC? Resolving
this undetermined cell tests whether Hewitt's condensed Bernstein TPD corkscrew witnesses an open
monograph row. -/
def PartialMatchHewittBernsteinTpdHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.HewittBernsteinTPD.Space

/-- Is Hewitt's condensed Bernstein TPD corkscrew first countable? [steen-seebach-2e,
Partial-match space cell (hewitt-bernstein-tpd / first-countable); Type A (ZFC)]. Does the
Hewitt's condensed Bernstein TPD corkscrew have the property 'first countable' in ZFC? Resolving
this undetermined cell tests whether Hewitt's condensed Bernstein TPD corkscrew witnesses an open
monograph row. -/
def PartialMatchHewittBernsteinTpdHasFirstCountable : Prop :=
  FirstCountableTopology TopologyByExample.HewittBernsteinTPD.Space

/-- Is Hewitt's condensed connected long-plank corkscrew countably compact? [steen-seebach-2e,
Partial-match space cell (hewitt-condensed-long-plank / countably-compact); Type A (ZFC)]. Does
the Hewitt's condensed connected long-plank corkscrew have the property 'countably compact' in
ZFC? Resolving this undetermined cell tests whether Hewitt's condensed connected long-plank
corkscrew witnesses an open monograph row. -/
def PartialMatchHewittCondensedLongPlankHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.HewittCondensedLongPlank.Space

/-- Is Hewitt condensation of the complete arc space over Rudin’s Dowker space separable?
[steen-seebach-2e, Partial-match space cell (hewitt-condensed-rudin-arc / separable); Type A
(ZFC)]. Does the Hewitt condensation of the complete arc space over Rudin’s Dowker space have the
property 'separable' in ZFC? Resolving this undetermined cell tests whether Hewitt condensation of
the complete arc space over Rudin’s Dowker space witnesses an open monograph row. -/
def PartialMatchHewittCondensedRudinArcHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.HewittCondensedRudinArc

/-- Is Hewitt star indiscrete loop sequentially compact? [steen-seebach-2e, Partial-match space
cell (hewitt-star-indiscrete-loop / sequentially-compact); Type A (ZFC)]. Does the Hewitt star
indiscrete loop have the property 'sequentially compact' in ZFC? Resolving this undetermined cell
tests whether Hewitt star indiscrete loop witnesses an open monograph row. -/
def PartialMatchHewittStarIndiscreteLoopHasSequentiallyCompact : Prop :=
  SeqCompactSpace TopologyByExample.HewittStarIndiscreteLoop

/-- Is Hewitt star indiscrete tail sequentially compact? [steen-seebach-2e, Partial-match space
cell (hewitt-star-indiscrete-tail / sequentially-compact); Type A (ZFC)]. Does the Hewitt star
indiscrete tail have the property 'sequentially compact' in ZFC? Resolving this undetermined cell
tests whether Hewitt star indiscrete tail witnesses an open monograph row. -/
def PartialMatchHewittStarIndiscreteTailHasSequentiallyCompact : Prop :=
  SeqCompactSpace TopologyByExample.HewittStarIndiscreteTail

/-- Is Hewitt TPD condensation over Rudin's Bernstein space separable? [steen-seebach-2e,
Partial-match space cell (hewitt-tpd-rudin-bernstein / separable); Type A (ZFC)]. Does the Hewitt
TPD condensation over Rudin's Bernstein space have the property 'separable' in ZFC? Resolving this
undetermined cell tests whether Hewitt TPD condensation over Rudin's Bernstein space witnesses an
open monograph row. -/
def PartialMatchHewittTpdRudinBernsteinHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.HewittTPDRudinBernstein.Space

/-- Is High-dimensional dispersion Polish space countable-dimensional?
[kechris-1995-classical-dst, Partial-match space cell (high-dim-dispersion-polish-space /
countable-dimensional); Type A (ZFC)]. Does the High-dimensional dispersion Polish space have the
property 'countable-dimensional' in ZFC? Resolving this undetermined cell tests whether
High-dimensional dispersion Polish space witnesses an open monograph row. -/
def PartialMatchHighDimDispersionPolishSpaceHasCountableDimensional : Prop :=
  TopologyByExample.CountableDimensionalSpace
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space

/-- Is High-dimensional dispersion Polish space finite-dimensional? [kechris-1995-classical-dst,
Partial-match space cell (high-dim-dispersion-polish-space / finite-dimensional); Type A (ZFC)].
Does the High-dimensional dispersion Polish space have the property 'finite-dimensional' in ZFC?
Resolving this undetermined cell tests whether High-dimensional dispersion Polish space witnesses
an open monograph row. -/
def PartialMatchHighDimDispersionPolishSpaceHasFiniteDimensional : Prop :=
  TopologyByExample.FiniteDimensionalSpace
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space

/-- Is High-dimensional dispersion Polish space fixed-point property? [kechris-1995-classical-dst,
Partial-match space cell (high-dim-dispersion-polish-space / fixed-point-property); Type A (ZFC)].
Does the High-dimensional dispersion Polish space have the property 'fixed-point property' in ZFC?
Resolving this undetermined cell tests whether High-dimensional dispersion Polish space witnesses
an open monograph row. -/
def PartialMatchHighDimDispersionPolishSpaceHasFixedPointProperty : Prop :=
  TopologyByExample.FixedPointProperty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space

/-- Is High-dimensional dispersion Polish space weakly infinite-dimensional?
[kechris-1995-classical-dst, Partial-match space cell (high-dim-dispersion-polish-space /
weakly-infinite-dimensional); Type A (ZFC)]. Does the High-dimensional dispersion Polish space
have the property 'weakly infinite-dimensional' in ZFC? Resolving this undetermined cell tests
whether High-dimensional dispersion Polish space witnesses an open monograph row. -/
def PartialMatchHighDimDispersionPolishSpaceHasWeaklyInfiniteDimensional : Prop :=
  TopologyByExample.WeaklyInfiniteDimensionalSpace
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space

/-- Is Hilbert cube strongly 2-homogeneous? [van-mill-2001-infinite-dimensional, Partial-match
space cell (hilbert-cube / strongly-2-homogeneous); Type A (ZFC)]. Does the Hilbert cube have the
property 'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Hilbert
cube witnesses an open monograph row. -/
def PartialMatchHilbertCubeHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → unitInterval)

/-- Is Hilbert cube strongly locally homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (hilbert-cube / strongly-locally-homogeneous); Type A (ZFC)]. Does the
Hilbert cube have the property 'strongly locally homogeneous' in ZFC? Resolving this undetermined
cell tests whether Hilbert cube witnesses an open monograph row. -/
def PartialMatchHilbertCubeHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → unitInterval)

/-- Is Infinite cage compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (infinite-cage /
compact-open-homeo-group); Type A (ZFC)]. Does the Infinite cage have the property 'compact-open
topological homeomorphism group' in ZFC? Resolving this undetermined cell tests whether Infinite
cage witnesses an open monograph row. -/
def PartialMatchInfiniteCageHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.InfiniteCage

/-- Is Infinite cage rigid? [kechris-1995-classical-dst, Partial-match space cell (infinite-cage /
rigid); Type A (ZFC)]. Does the Infinite cage have the property 'rigid' in ZFC? Resolving this
undetermined cell tests whether Infinite cage witnesses an open monograph row. -/
def PartialMatchInfiniteCageHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.InfiniteCage

/-- Is Integer broom homogeneous? [van-mill-2001-infinite-dimensional, Partial-match space cell
(integer-broom / homogeneous); Type A (ZFC)]. Does the Integer broom have the property
'homogeneous' in ZFC? Resolving this undetermined cell tests whether Integer broom witnesses an
open monograph row. -/
def PartialMatchIntegerBroomHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.IntegerBroom

/-- Is Integer broom open homeomorphism orbits? [van-mill-2001-infinite-dimensional, Partial-match
space cell (integer-broom / open-orbits); Type A (ZFC)]. Does the Integer broom have the property
'open homeomorphism orbits' in ZFC? Resolving this undetermined cell tests whether Integer broom
witnesses an open monograph row. -/
def PartialMatchIntegerBroomHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace TopologyByExample.IntegerBroom

/-- Is Plane with rational pairs removed bihomogeneous? [kechris-1995-classical-dst, Partial-match
space cell (irrational-coordinate-plane / bihomogeneous); Type A (ZFC)]. Does the Plane with
rational pairs removed have the property 'bihomogeneous' in ZFC? Resolving this undetermined cell
tests whether Plane with rational pairs removed witnesses an open monograph row. -/
def PartialMatchIrrationalCoordinatePlaneHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.IrrationalCoordinatePlane

/-- Is Plane with rational pairs removed dimension at most one? [kechris-1995-classical-dst,
Partial-match space cell (irrational-coordinate-plane / dim-at-most-one); Type A (ZFC)]. Does the
Plane with rational pairs removed have the property 'dimension at most one' in ZFC? Resolving this
undetermined cell tests whether Plane with rational pairs removed witnesses an open monograph row.
-/
def PartialMatchIrrationalCoordinatePlaneHasDimAtMostOne : Prop :=
  TopologyByExample.DimAtMostOneSpace TopologyByExample.IrrationalCoordinatePlane

/-- Is Plane with rational pairs removed finite-dimensional? [kechris-1995-classical-dst,
Partial-match space cell (irrational-coordinate-plane / finite-dimensional); Type A (ZFC)]. Does
the Plane with rational pairs removed have the property 'finite-dimensional' in ZFC? Resolving
this undetermined cell tests whether Plane with rational pairs removed witnesses an open monograph
row. -/
def PartialMatchIrrationalCoordinatePlaneHasFiniteDimensional : Prop :=
  TopologyByExample.FiniteDimensionalSpace TopologyByExample.IrrationalCoordinatePlane

/-- Is Plane with rational pairs removed homogeneous? [kechris-1995-classical-dst, Partial-match
space cell (irrational-coordinate-plane / homogeneous); Type A (ZFC)]. Does the Plane with
rational pairs removed have the property 'homogeneous' in ZFC? Resolving this undetermined cell
tests whether Plane with rational pairs removed witnesses an open monograph row. -/
def PartialMatchIrrationalCoordinatePlaneHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.IrrationalCoordinatePlane

end TopologyByExample.OpenProblems.FrontierMined
