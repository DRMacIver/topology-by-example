/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.ClosureComplementSubsets
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.SolomonVariantDouble

/-!
# Named spaces with initials DEF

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

/-- Is Product of discrete naturals and their one-point compactification open homeomorphism
orbits? [van-mill-2001-infinite-dimensional, Partial-match space cell
(discrete-naturals-times-opc-discrete-naturals / open-orbits); Type A (ZFC)]. Does the Product of
discrete naturals and their one-point compactification have the property 'open homeomorphism
orbits' in ZFC? Resolving this undetermined cell tests whether Product of discrete naturals and
their one-point compactification witnesses an open monograph row. -/
def PartialMatchDiscreteNaturalsTimesOpcDiscreteNaturalsHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ)

/-- Is Two-point Erdős dispersion double fixed-point property? [kechris-1995-classical-dst,
Partial-match space cell (dispersion-point-double / fixed-point-property); Type A (ZFC)]. Does the
Two-point Erdős dispersion double have the property 'fixed-point property' in ZFC? Resolving this
undetermined cell tests whether Two-point Erdős dispersion double witnesses an open monograph row.
-/
def PartialMatchDispersionPointDoubleHasFixedPointProperty : Prop :=
  TopologyByExample.FixedPointProperty TopologyByExample.DispersionDouble.Space

/-- Is Double arrow space bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match space
cell (double-arrow / bihomogeneous); Type A (ZFC)]. Does the Double arrow space have the property
'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Double arrow space
witnesses an open monograph row. -/
def PartialMatchDoubleArrowHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.DoubleArrow

/-- Is Double arrow space countable homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (double-arrow / countable-homeomorphism-group); Type A (ZFC)]. Does the
Double arrow space have the property 'countable homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Double arrow space witnesses an open monograph row. -/
def PartialMatchDoubleArrowHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DoubleArrow

/-- Is Double arrow space strongly 2-homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (double-arrow / strongly-2-homogeneous); Type A (ZFC)]. Does the Double
arrow space have the property 'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell
tests whether Double arrow space witnesses an open monograph row. -/
def PartialMatchDoubleArrowHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DoubleArrow

/-- Is Double of the Solomon space with repeated isolated levels countably compact?
[steen-seebach-2e, Partial-match space cell (double-solomon-repeated-isolated-levels /
countably-compact); Type A (ZFC)]. Does the Double of the Solomon space with repeated isolated
levels have the property 'countably compact' in ZFC? Resolving this undetermined cell tests
whether Double of the Solomon space with repeated isolated levels witnesses an open monograph row.
-/
def PartialMatchDoubleSolomonRepeatedIsolatedLevelsHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.SolomonVariantDouble.Space

/-- Is Either–or topology abelian homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (either-or / abelian-homeomorphism-group); Type A (ZFC)]. Does the
Either–or topology have the property 'abelian homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Either–or topology witnesses an open monograph row. -/
def PartialMatchEitherOrHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension
    (WithDiscreteTopology ℝ) ⊕ Bool)

/-- Is Either–or topology compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (either-or /
compact-open-homeo-group); Type A (ZFC)]. Does the Either–or topology have the property
'compact-open topological homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether Either–or topology witnesses an open monograph row. -/
def PartialMatchEitherOrHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (WithDiscreteTopology
    ℝ) ⊕ Bool)

/-- Is Either–or topology countable homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (either-or / countable-homeomorphism-group); Type A (ZFC)]. Does the
Either–or topology have the property 'countable homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Either–or topology witnesses an open monograph row. -/
def PartialMatchEitherOrHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension
    (WithDiscreteTopology ℝ) ⊕ Bool)

/-- Is Either–or topology finite homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (either-or / finite-homeomorphism-group); Type A (ZFC)]. Does the
Either–or topology have the property 'finite homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Either–or topology witnesses an open monograph row. -/
def PartialMatchEitherOrHasFiniteHomeomorphismGroup : Prop :=
  TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension
    (WithDiscreteTopology ℝ) ⊕ Bool)

/-- Is Either–or topology finitely many homeomorphism orbits? [van-mill-2001-infinite-dimensional,
Partial-match space cell (either-or / finitely-many-orbits); Type A (ZFC)]. Does the Either–or
topology have the property 'finitely many homeomorphism orbits' in ZFC? Resolving this
undetermined cell tests whether Either–or topology witnesses an open monograph row. -/
def PartialMatchEitherOrHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology
    ℝ) ⊕ Bool)

/-- Is Erdős norm-graph extension bihomogeneous? [kechris-1995-classical-dst, Partial-match space
cell (erdos-norm-extension / bihomogeneous); Type A (ZFC)]. Does the Erdős norm-graph extension
have the property 'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Erdős
norm-graph extension witnesses an open monograph row. -/
def PartialMatchErdosNormExtensionHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.ErdosNormExtension

/-- Is Erdős norm-graph extension countable dense homogeneous? [kechris-1995-classical-dst,
Partial-match space cell (erdos-norm-extension / countable-dense-homogeneous); Type A (ZFC)]. Does
the Erdős norm-graph extension have the property 'countable dense homogeneous' in ZFC? Resolving
this undetermined cell tests whether Erdős norm-graph extension witnesses an open monograph row.
-/
def PartialMatchErdosNormExtensionHasCountableDenseHomogeneous : Prop :=
  TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ErdosNormExtension

/-- Is Erdős norm-graph extension countable-dimensional? [kechris-1995-classical-dst,
Partial-match space cell (erdos-norm-extension / countable-dimensional); Type A (ZFC)]. Does the
Erdős norm-graph extension have the property 'countable-dimensional' in ZFC? Resolving this
undetermined cell tests whether Erdős norm-graph extension witnesses an open monograph row. -/
def PartialMatchErdosNormExtensionHasCountableDimensional : Prop :=
  TopologyByExample.CountableDimensionalSpace TopologyByExample.ErdosNormExtension

/-- Is Erdős norm-graph extension homogeneous? [kechris-1995-classical-dst, Partial-match space
cell (erdos-norm-extension / homogeneous); Type A (ZFC)]. Does the Erdős norm-graph extension have
the property 'homogeneous' in ZFC? Resolving this undetermined cell tests whether Erdős norm-graph
extension witnesses an open monograph row. -/
def PartialMatchErdosNormExtensionHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.ErdosNormExtension

/-- Is Erdős norm-graph extension rigid? [kechris-1995-classical-dst, Partial-match space cell
(erdos-norm-extension / rigid); Type A (ZFC)]. Does the Erdős norm-graph extension have the
property 'rigid' in ZFC? Resolving this undetermined cell tests whether Erdős norm-graph extension
witnesses an open monograph row. -/
def PartialMatchErdosNormExtensionHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.ErdosNormExtension

/-- Is Figure-eight has a countable dispersion set? [kechris-1995-classical-dst, Partial-match
space cell (figure-eight / has-countable-dispersion-set); Type A (ZFC)]. Does the Figure-eight
have the property 'has a countable dispersion set' in ZFC? Resolving this undetermined cell tests
whether Figure-eight witnesses an open monograph row. -/
def PartialMatchFigureEightHasHasCountableDispersionSet : Prop :=
  TopologyByExample.HasCountableDispersionSet TopologyByExample.FigureEight

/-- Is Fort space of cardinality $2^{\mathfrak{c}}$ countable homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (fort-two-to-c /
countable-homeomorphism-group); Type A (ZFC)]. Does the Fort space of cardinality
$2^{\mathfrak{c}}$ have the property 'countable homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Fort space of cardinality $2^{\mathfrak{c}}$ witnesses an open
monograph row. -/
def PartialMatchFortTwoToCHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FortTwoToC.Space

/-- Is Fortissimo space glued to Sierpiński space abelian homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (fortissimo-sierpinski /
abelian-homeomorphism-group); Type A (ZFC)]. Does the Fortissimo space glued to Sierpiński space
have the property 'abelian homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether Fortissimo space glued to Sierpiński space witnesses an open monograph row. -/
def PartialMatchFortissimoSierpinskiHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FortissimoSierpinski

/-- Is Fortissimo space glued to Sierpiński space finitely many homeomorphism orbits?
[van-mill-2001-infinite-dimensional, Partial-match space cell (fortissimo-sierpinski /
finitely-many-orbits); Type A (ZFC)]. Does the Fortissimo space glued to Sierpiński space have the
property 'finitely many homeomorphism orbits' in ZFC? Resolving this undetermined cell tests
whether Fortissimo space glued to Sierpiński space witnesses an open monograph row. -/
def PartialMatchFortissimoSierpinskiHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FortissimoSierpinski

/-- Is Complement of the fourteen-set example homogeneous? [kechris-1995-classical-dst,
Partial-match space cell (fourteen-set-complement / homogeneous); Type A (ZFC)]. Does the
Complement of the fourteen-set example have the property 'homogeneous' in ZFC? Resolving this
undetermined cell tests whether Complement of the fourteen-set example witnesses an open monograph
row. -/
def PartialMatchFourteenSetComplementHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.ClosureComplementSubsets.ComplementSpace

/-- Is Countable power of the Franklin–Rajagopalan space first countable? [steen-seebach-2e,
Partial-match space cell (franklin-rajagopalan-power / first-countable); Type A (ZFC)]. Does the
Countable power of the Franklin–Rajagopalan space have the property 'first countable' in ZFC?
Resolving this undetermined cell tests whether Countable power of the Franklin–Rajagopalan space
witnesses an open monograph row. -/
def PartialMatchFranklinRajagopalanPowerHasFirstCountable : Prop :=
  FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)

/-- Is Franklin–Rajagopalan space first countable? [steen-seebach-2e, Partial-match space cell
(franklin-rajagopalan-space / first-countable); Type A (ZFC)]. Does the Franklin–Rajagopalan space
have the property 'first countable' in ZFC? Resolving this undetermined cell tests whether
Franklin–Rajagopalan space witnesses an open monograph row. -/
def PartialMatchFranklinRajagopalanSpaceHasFirstCountable : Prop :=
  FirstCountableTopology TopologyByExample.FranklinRajagopalan

end TopologyByExample.OpenProblems.FrontierMined
