/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.SetTheoretic.Bundle09
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.Polish.Bundle06
public import TopologyByExample.Spaces.Polish.Bundle04
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.General.Bundle12
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Named spaces with initials JKLM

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

/-- Is K-modified Hewitt condensed Bernstein–Niemytzki corkscrew countably compact?
[steen-seebach-2e, Partial-match space cell (k-modified-hewitt-corkscrew / countably-compact);
Type A (ZFC)]. Does the K-modified Hewitt condensed Bernstein–Niemytzki corkscrew have the
property 'countably compact' in ZFC? Resolving this undetermined cell tests whether K-modified
Hewitt condensed Bernstein–Niemytzki corkscrew witnesses an open monograph row. -/
def PartialMatchKModifiedHewittCorkscrewHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.KModifiedHewittCorkscrew.Space

/-- Is K-modified Hewitt condensed Bernstein–Niemytzki corkscrew second countable?
[steen-seebach-2e, Partial-match space cell (k-modified-hewitt-corkscrew / second-countable); Type
A (ZFC)]. Does the K-modified Hewitt condensed Bernstein–Niemytzki corkscrew have the property
'second countable' in ZFC? Resolving this undetermined cell tests whether K-modified Hewitt
condensed Bernstein–Niemytzki corkscrew witnesses an open monograph row. -/
def PartialMatchKModifiedHewittCorkscrewHasSecondCountable : Prop :=
  SecondCountableTopology TopologyByExample.KModifiedHewittCorkscrew.Space

/-- Is K-modified Hewitt condensed Bernstein–Niemytzki corkscrew σ-compact? [steen-seebach-2e,
Partial-match space cell (k-modified-hewitt-corkscrew / sigma-compact); Type A (ZFC)]. Does the
K-modified Hewitt condensed Bernstein–Niemytzki corkscrew have the property 'σ-compact' in ZFC?
Resolving this undetermined cell tests whether K-modified Hewitt condensed Bernstein–Niemytzki
corkscrew witnesses an open monograph row. -/
def PartialMatchKModifiedHewittCorkscrewHasSigmaCompact : Prop :=
  SigmaCompactSpace TopologyByExample.KModifiedHewittCorkscrew.Space

/-- Is K-topology on the real line abelian homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (k-topology /
abelian-homeomorphism-group); Type A (ZFC)]. Does the K-topology on the real line have the
property 'abelian homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
K-topology on the real line witnesses an open monograph row. -/
def PartialMatchKTopologyHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.KTopology

/-- Is K-topology on the real line compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (k-topology /
compact-open-homeo-group); Type A (ZFC)]. Does the K-topology on the real line have the property
'compact-open topological homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether K-topology on the real line witnesses an open monograph row. -/
def PartialMatchKTopologyHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.KTopology

/-- Is K-topology on the real line countable homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (k-topology /
countable-homeomorphism-group); Type A (ZFC)]. Does the K-topology on the real line have the
property 'countable homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
K-topology on the real line witnesses an open monograph row. -/
def PartialMatchKTopologyHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.KTopology

/-- Is Kirch space bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match space cell
(kirch-space / bihomogeneous); Type A (ZFC)]. Does the Kirch space have the property
'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Kirch space witnesses an
open monograph row. -/
def PartialMatchKirchSpaceHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.KirchSpace

/-- Is Knaster–Kuratowski bouquet over the countable non-Urysohn space countably compact?
[steen-seebach-2e, Partial-match space cell (knaster-non-urysohn-bouquet / countably-compact);
Type A (ZFC)]. Does the Knaster–Kuratowski bouquet over the countable non-Urysohn space have the
property 'countably compact' in ZFC? Resolving this undetermined cell tests whether
Knaster–Kuratowski bouquet over the countable non-Urysohn space witnesses an open monograph row.
-/
def PartialMatchKnasterNonUrysohnBouquetHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.KnasterNonUrysohnBouquet

/-- Is Knaster–Kuratowski bouquet over the first uncountable ordinal sequentially compact?
[steen-seebach-2e, Partial-match space cell (knaster-omega-one-bouquet / sequentially-compact);
Type A (ZFC)]. Does the Knaster–Kuratowski bouquet over the first uncountable ordinal have the
property 'sequentially compact' in ZFC? Resolving this undetermined cell tests whether
Knaster–Kuratowski bouquet over the first uncountable ordinal witnesses an open monograph row. -/
def PartialMatchKnasterOmegaOneBouquetHasSequentiallyCompact : Prop :=
  SeqCompactSpace TopologyByExample.KnasterOmegaOneBouquet

/-- Is Long line strongly 2-homogeneous? [van-mill-2001-infinite-dimensional, Partial-match space
cell (long-line / strongly-2-homogeneous); Type A (ZFC)]. Does the Long line have the property
'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Long line
witnesses an open monograph row. -/
def PartialMatchLongLineHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.LongLine

/-- Is Long ray countable homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (long-ray / countable-homeomorphism-group); Type A (ZFC)]. Does the Long ray have the
property 'countable homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Long ray witnesses an open monograph row. -/
def PartialMatchLongRayHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.LongRay

/-- Is Long ray finite homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (long-ray / finite-homeomorphism-group); Type A (ZFC)]. Does the Long ray have the
property 'finite homeomorphism group' in ZFC? Resolving this undetermined cell tests whether Long
ray witnesses an open monograph row. -/
def PartialMatchLongRayHasFiniteHomeomorphismGroup : Prop :=
  TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.LongRay

/-- Is Long ray strongly 2-homogeneous? [van-mill-2001-infinite-dimensional, Partial-match space
cell (long-ray / strongly-2-homogeneous); Type A (ZFC)]. Does the Long ray have the property
'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Long ray witnesses
an open monograph row. -/
def PartialMatchLongRayHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.LongRay

/-- Is Long ray strongly locally homogeneous? [van-mill-2001-infinite-dimensional, Partial-match
space cell (long-ray / strongly-locally-homogeneous); Type A (ZFC)]. Does the Long ray have the
property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests whether
Long ray witnesses an open monograph row. -/
def PartialMatchLongRayHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.LongRay

/-- Is Metric fan compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (metric-fan /
compact-open-homeo-group); Type A (ZFC)]. Does the Metric fan have the property 'compact-open
topological homeomorphism group' in ZFC? Resolving this undetermined cell tests whether Metric fan
witnesses an open monograph row. -/
def PartialMatchMetricFanHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MetricFan

/-- Is Metric fan finite homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (metric-fan / finite-homeomorphism-group); Type A (ZFC)]. Does the Metric fan have the
property 'finite homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Metric fan witnesses an open monograph row. -/
def PartialMatchMetricFanHasFiniteHomeomorphismGroup : Prop :=
  TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.MetricFan

/-- Is Metric fan torsion homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (metric-fan / torsion-homeomorphism-group); Type A (ZFC)]. Does the Metric fan have the
property 'torsion homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Metric fan witnesses an open monograph row. -/
def PartialMatchMetricFanHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.MetricFan

/-- Is Michael line strongly 2-homogeneous? [van-mill-2001-infinite-dimensional, Partial-match
space cell (michael-line / strongly-2-homogeneous); Type A (ZFC)]. Does the Michael line have the
property 'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Michael
line witnesses an open monograph row. -/
def PartialMatchMichaelLineHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.MichaelLine

/-- Is Michael line times the irrationals finitely many homeomorphism orbits?
[van-mill-2001-infinite-dimensional, Partial-match space cell (michael-line-times-irrationals /
finitely-many-orbits); Type A (ZFC)]. Does the Michael line times the irrationals have the
property 'finitely many homeomorphism orbits' in ZFC? Resolving this undetermined cell tests
whether Michael line times the irrationals witnesses an open monograph row. -/
def PartialMatchMichaelLineTimesIrrationalsHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.MichaelLine × (ℕ → ℕ))

/-- Is Misra’s $E_0$ abelian homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (misra-e0 / abelian-homeomorphism-group); Type A (ZFC)]. Does the Misra’s
$E_0$ have the property 'abelian homeomorphism group' in ZFC? Resolving this undetermined cell
tests whether Misra’s $E_0$ witnesses an open monograph row. -/
def PartialMatchMisraE0HasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.MisraE0

/-- Is Misra’s $E_0$ compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (misra-e0 /
compact-open-homeo-group); Type A (ZFC)]. Does the Misra’s $E_0$ have the property 'compact-open
topological homeomorphism group' in ZFC? Resolving this undetermined cell tests whether Misra’s
$E_0$ witnesses an open monograph row. -/
def PartialMatchMisraE0HasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MisraE0

/-- Is Misra’s $E_0$ countable homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (misra-e0 / countable-homeomorphism-group); Type A (ZFC)]. Does the
Misra’s $E_0$ have the property 'countable homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Misra’s $E_0$ witnesses an open monograph row. -/
def PartialMatchMisraE0HasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.MisraE0

/-- Is Misra’s $E_0$ finite homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (misra-e0 / finite-homeomorphism-group); Type A (ZFC)]. Does the Misra’s
$E_0$ have the property 'finite homeomorphism group' in ZFC? Resolving this undetermined cell
tests whether Misra’s $E_0$ witnesses an open monograph row. -/
def PartialMatchMisraE0HasFiniteHomeomorphismGroup : Prop :=
  TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.MisraE0

/-- Is Misra’s $E_0$ open homeomorphism orbits? [van-mill-2001-infinite-dimensional, Partial-match
space cell (misra-e0 / open-orbits); Type A (ZFC)]. Does the Misra’s $E_0$ have the property 'open
homeomorphism orbits' in ZFC? Resolving this undetermined cell tests whether Misra’s $E_0$
witnesses an open monograph row. -/
def PartialMatchMisraE0HasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace TopologyByExample.MisraE0

/-- Is Misra’s $E_0$ strongly locally homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (misra-e0 / strongly-locally-homogeneous); Type A (ZFC)]. Does the
Misra’s $E_0$ have the property 'strongly locally homogeneous' in ZFC? Resolving this undetermined
cell tests whether Misra’s $E_0$ witnesses an open monograph row. -/
def PartialMatchMisraE0HasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.MisraE0

/-- Is Modified Fort space abelian homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (modified-fort / abelian-homeomorphism-group); Type A (ZFC)]. Does the
Modified Fort space have the property 'abelian homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Modified Fort space witnesses an open monograph row. -/
def PartialMatchModifiedFortHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ModifiedFort ℝ)

/-- Is Modified Fort space compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (modified-fort /
compact-open-homeo-group); Type A (ZFC)]. Does the Modified Fort space have the property
'compact-open topological homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether Modified Fort space witnesses an open monograph row. -/
def PartialMatchModifiedFortHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ModifiedFort ℝ)

/-- Is Modified Fort space finitely many homeomorphism orbits?
[van-mill-2001-infinite-dimensional, Partial-match space cell (modified-fort /
finitely-many-orbits); Type A (ZFC)]. Does the Modified Fort space have the property 'finitely
many homeomorphism orbits' in ZFC? Resolving this undetermined cell tests whether Modified Fort
space witnesses an open monograph row. -/
def PartialMatchModifiedFortHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ModifiedFort ℝ)

/-- Is Modified Fort space homeomorphism fixed-point property?
[van-mill-2001-infinite-dimensional, Partial-match space cell (modified-fort /
homeomorphism-fixed-point-property); Type A (ZFC)]. Does the Modified Fort space have the property
'homeomorphism fixed-point property' in ZFC? Resolving this undetermined cell tests whether
Modified Fort space witnesses an open monograph row. -/
def PartialMatchModifiedFortHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ModifiedFort ℝ)

/-- Is Modified telophase space bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match
space cell (modified-telophase / bihomogeneous); Type A (ZFC)]. Does the Modified telophase space
have the property 'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Modified
telophase space witnesses an open monograph row. -/
def PartialMatchModifiedTelophaseHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.ModifiedTelophase

/-- Is Modified telophase space sober? [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Partial-match space cell (modified-telophase / sober); Type A (ZFC)]. Does the Modified telophase
space have the property 'sober' in ZFC? Resolving this undetermined cell tests whether Modified
telophase space witnesses an open monograph row. -/
def PartialMatchModifiedTelophaseHasSober : Prop :=
  TopologyByExample.SoberSpace TopologyByExample.ModifiedTelophase

/-- Is Modified telophase space well-filtered? [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Partial-match space cell (modified-telophase / well-filtered); Type A (ZFC)]. Does the Modified
telophase space have the property 'well-filtered' in ZFC? Resolving this undetermined cell tests
whether Modified telophase space witnesses an open monograph row. -/
def PartialMatchModifiedTelophaseHasWellFiltered : Prop :=
  TopologyByExample.WellFilteredSpace TopologyByExample.ModifiedTelophase

end TopologyByExample.OpenProblems.FrontierMined
