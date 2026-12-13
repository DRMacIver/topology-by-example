/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace
public import TopologyByExample.Spaces.RationalIntervalsUpperSetSpace
public import TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Spaces.RealLayeredSpace
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScatteredOmegaOneNatTail
public import TopologyByExample.Spaces.ScottArensBernsteinSpace
public import TopologyByExample.Spaces.SharpLayeredSpace
public import TopologyByExample.Spaces.SolomonVariant
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StationaryGraphQuotients
public import TopologyByExample.Spaces.SwingleProfiles

/-!
# Named spaces with initials RS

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

/-- Is Rational affine plane co-line space countable homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rational-affine-plane-co-line-space
/ countable-homeomorphism-group); Type A (ZFC)]. Does the Rational affine plane co-line space have
the property 'countable homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether Rational affine plane co-line space witnesses an open monograph row. -/
def PartialMatchRationalAffinePlaneCoLineSpaceHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space

/-- Is Rational affine plane co-line space torsion homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rational-affine-plane-co-line-space
/ torsion-homeomorphism-group); Type A (ZFC)]. Does the Rational affine plane co-line space have
the property 'torsion homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Rational affine plane co-line space witnesses an open monograph row. -/
def PartialMatchRationalAffinePlaneCoLineSpaceHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space

/-- Is Rational open intervals upper-set space homeomorphism fixed-point property?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rational-intervals-upper-set-space
/ homeomorphism-fixed-point-property); Type A (ZFC)]. Does the Rational open intervals upper-set
space have the property 'homeomorphism fixed-point property' in ZFC? Resolving this undetermined
cell tests whether Rational open intervals upper-set space witnesses an open monograph row. -/
def PartialMatchRationalIntervalsUpperSetSpaceHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval

/-- Is Rational open intervals upper-set space strongly locally homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rational-intervals-upper-set-space
/ strongly-locally-homogeneous); Type A (ZFC)]. Does the Rational open intervals upper-set space
have the property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests
whether Rational open intervals upper-set space witnesses an open monograph row. -/
def PartialMatchRationalIntervalsUpperSetSpaceHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval

/-- Is Countable power of the rationals abelian homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rationals-power /
abelian-homeomorphism-group); Type A (ZFC)]. Does the Countable power of the rationals have the
property 'abelian homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Countable power of the rationals witnesses an open monograph row. -/
def PartialMatchRationalsPowerHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℚ)

/-- Is Countable power of the rationals strongly locally homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rationals-power /
strongly-locally-homogeneous); Type A (ZFC)]. Does the Countable power of the rationals have the
property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests whether
Countable power of the rationals witnesses an open monograph row. -/
def PartialMatchRationalsPowerHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℚ)

/-- Is Countable direct sum of real lines countably compact? [steen-seebach-2e, Partial-match
space cell (real-direct-sum / countably-compact); Type A (ZFC)]. Does the Countable direct sum of
real lines have the property 'countably compact' in ZFC? Resolving this undetermined cell tests
whether Countable direct sum of real lines witnesses an open monograph row. -/
def PartialMatchRealDirectSumHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.RealDirectSum

/-- Is Countable direct sum of real lines metrizable? [van-mill-2001-infinite-dimensional,
Partial-match space cell (real-direct-sum / metrizable); Type A (ZFC)]. Does the Countable direct
sum of real lines have the property 'metrizable' in ZFC? Resolving this undetermined cell tests
whether Countable direct sum of real lines witnesses an open monograph row. -/
def PartialMatchRealDirectSumHasMetrizable : Prop :=
  TopologicalSpace.MetrizableSpace TopologyByExample.RealDirectSum

/-- Is Countable direct sum of real lines strongly 2-homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (real-direct-sum /
strongly-2-homogeneous); Type A (ZFC)]. Does the Countable direct sum of real lines have the
property 'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Countable
direct sum of real lines witnesses an open monograph row. -/
def PartialMatchRealDirectSumHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RealDirectSum

/-- Is Countable direct sum of real lines torsion homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (real-direct-sum /
torsion-homeomorphism-group); Type A (ZFC)]. Does the Countable direct sum of real lines have the
property 'torsion homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Countable direct sum of real lines witnesses an open monograph row. -/
def PartialMatchRealDirectSumHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealDirectSum

/-- Is Real layered space abelian homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (real-layered-space / abelian-homeomorphism-group); Type A (ZFC)]. Does
the Real layered space have the property 'abelian homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Real layered space witnesses an open monograph row. -/
def PartialMatchRealLayeredSpaceHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X

/-- Is Real layered space metrizable? [van-mill-2001-infinite-dimensional, Partial-match space
cell (real-layered-space / metrizable); Type A (ZFC)]. Does the Real layered space have the
property 'metrizable' in ZFC? Resolving this undetermined cell tests whether Real layered space
witnesses an open monograph row. -/
def PartialMatchRealLayeredSpaceHasMetrizable : Prop :=
  TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X

/-- Is Real layered space torsion homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (real-layered-space / torsion-homeomorphism-group); Type A (ZFC)]. Does
the Real layered space have the property 'torsion homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Real layered space witnesses an open monograph row. -/
def PartialMatchRealLayeredSpaceHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X

/-- Is Countable power of the real line strongly 2-homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (real-power /
strongly-2-homogeneous); Type A (ZFC)]. Does the Countable power of the real line have the
property 'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Countable
power of the real line witnesses an open monograph row. -/
def PartialMatchRealPowerHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℝ)

/-- Is Countable power of the real line strongly locally homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (real-power /
strongly-locally-homogeneous); Type A (ZFC)]. Does the Countable power of the real line have the
property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests whether
Countable power of the real line witnesses an open monograph row. -/
def PartialMatchRealPowerHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℝ)

/-- Is Countable power of the real line uniquely homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (real-power / uniquely-homogeneous); Type A (ZFC)]. Does the Countable
power of the real line have the property 'uniquely homogeneous' in ZFC? Resolving this
undetermined cell tests whether Countable power of the real line witnesses an open monograph row.
-/
def PartialMatchRealPowerHasUniquelyHomogeneous : Prop :=
  TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℝ)

/-- Is Real projective plane admits an h-space structure? [steen-seebach-2e, Partial-match space
cell (real-projective-plane / h-space); Type A (ZFC)]. Does the Real projective plane have the
property 'admits an h-space structure' in ZFC? Resolving this undetermined cell tests whether Real
projective plane witnesses an open monograph row. -/
def PartialMatchRealProjectivePlaneHasHSpace : Prop :=
  TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane

/-- Is Real projective plane strongly 2-homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (real-projective-plane / strongly-2-homogeneous); Type A (ZFC)]. Does the
Real projective plane have the property 'strongly 2-homogeneous' in ZFC? Resolving this
undetermined cell tests whether Real projective plane witnesses an open monograph row. -/
def PartialMatchRealProjectivePlaneHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RealProjectivePlane

/-- Is Real line with a cocountable point core-compact?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell (reals-cocountable-point
/ core-compact); Type A (ZFC)]. Does the Real line with a cocountable point have the property
'core-compact' in ZFC? Resolving this undetermined cell tests whether Real line with a cocountable
point witnesses an open monograph row. -/
def PartialMatchRealsCocountablePointHasCoreCompact : Prop :=
  TopologyByExample.CoreCompactSpace TopologyByExample.RealsCocountablePoint

/-- Is Continuum power of the real line abelian homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (reals-continuum-power /
abelian-homeomorphism-group); Type A (ZFC)]. Does the Continuum power of the real line have the
property 'abelian homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Continuum power of the real line witnesses an open monograph row. -/
def PartialMatchRealsContinuumPowerHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealsContinuumPower

/-- Is Continuum power of the real line strongly locally homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (reals-continuum-power /
strongly-locally-homogeneous); Type A (ZFC)]. Does the Continuum power of the real line have the
property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests whether
Continuum power of the real line witnesses an open monograph row. -/
def PartialMatchRealsContinuumPowerHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealsContinuumPower

/-- Is Right order topology on rational interval $[0,1]\cap\mathbb{Q}$ baire?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell
(right-order-rational-unit-interval / baire); Type A (ZFC)]. Does the Right order topology on
rational interval $[0,1]\cap\mathbb{Q}$ have the property 'baire' in ZFC? Resolving this
undetermined cell tests whether Right order topology on rational interval $[0,1]\cap\mathbb{Q}$
witnesses an open monograph row. -/
def PartialMatchRightOrderRationalUnitIntervalHasBaire : Prop :=
  BaireSpace (Topology.WithUpper (Icc (0 : ℚ) 1))

/-- Is Right order topology on rational interval $[0,1]\cap\mathbb{Q}$ scott topology?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell
(right-order-rational-unit-interval / scott); Type A (ZFC)]. Does the Right order topology on
rational interval $[0,1]\cap\mathbb{Q}$ have the property 'scott topology' in ZFC? Resolving this
undetermined cell tests whether Right order topology on rational interval $[0,1]\cap\mathbb{Q}$
witnesses an open monograph row. -/
def PartialMatchRightOrderRationalUnitIntervalHasScott : Prop :=
  TopologyByExample.ScottTopologySpace (Topology.WithUpper (Icc (0 : ℚ) 1))

/-- Is Right order reals times the discrete reals compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell
(right-order-reals-times-discrete-reals / compact-open-homeo-group); Type A (ZFC)]. Does the Right
order reals times the discrete reals have the property 'compact-open topological homeomorphism
group' in ZFC? Resolving this undetermined cell tests whether Right order reals times the discrete
reals witnesses an open monograph row. -/
def PartialMatchRightOrderRealsTimesDiscreteRealsHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ × WithDiscreteTopology ℝ)

/-- Is Rigid compact comb attachment countable-dimensional? [kechris-1995-classical-dst,
Partial-match space cell (rigid-compact-comb-attachment / countable-dimensional); Type A (ZFC)].
Does the Rigid compact comb attachment have the property 'countable-dimensional' in ZFC? Resolving
this undetermined cell tests whether Rigid compact comb attachment witnesses an open monograph
row. -/
def PartialMatchRigidCompactCombAttachmentHasCountableDimensional : Prop :=
  TopologyByExample.CountableDimensionalSpace
    TopologyByExample.Spaces.RigidCompactCombAttachment.Space

/-- Is Rigid compact comb attachment fixed-point property? [kechris-1995-classical-dst,
Partial-match space cell (rigid-compact-comb-attachment / fixed-point-property); Type A (ZFC)].
Does the Rigid compact comb attachment have the property 'fixed-point property' in ZFC? Resolving
this undetermined cell tests whether Rigid compact comb attachment witnesses an open monograph
row. -/
def PartialMatchRigidCompactCombAttachmentHasFixedPointProperty : Prop :=
  TopologyByExample.FixedPointProperty TopologyByExample.Spaces.RigidCompactCombAttachment.Space

/-- Is Rigid compact comb attachment has a countable dispersion set? [kechris-1995-classical-dst,
Partial-match space cell (rigid-compact-comb-attachment / has-countable-dispersion-set); Type A
(ZFC)]. Does the Rigid compact comb attachment have the property 'has a countable dispersion set'
in ZFC? Resolving this undetermined cell tests whether Rigid compact comb attachment witnesses an
open monograph row. -/
def PartialMatchRigidCompactCombAttachmentHasHasCountableDispersionSet : Prop :=
  TopologyByExample.HasCountableDispersionSet
    TopologyByExample.Spaces.RigidCompactCombAttachment.Space

/-- Is Rigid compact comb attachment weakly infinite-dimensional? [kechris-1995-classical-dst,
Partial-match space cell (rigid-compact-comb-attachment / weakly-infinite-dimensional); Type A
(ZFC)]. Does the Rigid compact comb attachment have the property 'weakly infinite-dimensional' in
ZFC? Resolving this undetermined cell tests whether Rigid compact comb attachment witnesses an
open monograph row. -/
def PartialMatchRigidCompactCombAttachmentHasWeaklyInfiniteDimensional : Prop :=
  TopologyByExample.WeaklyInfiniteDimensionalSpace
    TopologyByExample.Spaces.RigidCompactCombAttachment.Space

/-- Is Rigid nowhere locally compact Polish space connected? [kechris-1995-classical-dst,
Partial-match space cell (rigid-nowhere-locally-compact-polish / connected); Type A (ZFC)]. Does
the Rigid nowhere locally compact Polish space have the property 'connected' in ZFC? Resolving
this undetermined cell tests whether Rigid nowhere locally compact Polish space witnesses an open
monograph row. -/
def PartialMatchRigidNowhereLocallyCompactPolishHasConnected : Prop :=
  PreconnectedSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space

/-- Is Rigid nowhere locally compact Polish space locally connected? [kechris-1995-classical-dst,
Partial-match space cell (rigid-nowhere-locally-compact-polish / locally-connected); Type A
(ZFC)]. Does the Rigid nowhere locally compact Polish space have the property 'locally connected'
in ZFC? Resolving this undetermined cell tests whether Rigid nowhere locally compact Polish space
witnesses an open monograph row. -/
def PartialMatchRigidNowhereLocallyCompactPolishHasLocallyConnected : Prop :=
  LocallyConnectedSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space

/-- Is Rigid nowhere locally compact Polish space path connected? [kechris-1995-classical-dst,
Partial-match space cell (rigid-nowhere-locally-compact-polish / path-connected); Type A (ZFC)].
Does the Rigid nowhere locally compact Polish space have the property 'path connected' in ZFC?
Resolving this undetermined cell tests whether Rigid nowhere locally compact Polish space
witnesses an open monograph row. -/
def PartialMatchRigidNowhereLocallyCompactPolishHasPathConnected : Prop :=
  TopologyByExample.PathPreconnectedSpace
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space

/-- Is Rigid nowhere locally compact Polish space totally disconnected?
[kechris-1995-classical-dst, Partial-match space cell (rigid-nowhere-locally-compact-polish /
totally-disconnected); Type A (ZFC)]. Does the Rigid nowhere locally compact Polish space have the
property 'totally disconnected' in ZFC? Resolving this undetermined cell tests whether Rigid
nowhere locally compact Polish space witnesses an open monograph row. -/
def PartialMatchRigidNowhereLocallyCompactPolishHasTotallyDisconnected : Prop :=
  TotallyDisconnectedSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space

/-- Is Rigid nowhere locally compact Polish space totally separated? [kechris-1995-classical-dst,
Partial-match space cell (rigid-nowhere-locally-compact-polish / totally-separated); Type A
(ZFC)]. Does the Rigid nowhere locally compact Polish space have the property 'totally separated'
in ZFC? Resolving this undetermined cell tests whether Rigid nowhere locally compact Polish space
witnesses an open monograph row. -/
def PartialMatchRigidNowhereLocallyCompactPolishHasTotallySeparated : Prop :=
  TotallySeparatedSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space

/-- Is Rigid nowhere locally compact Polish space weakly infinite-dimensional?
[kechris-1995-classical-dst, Partial-match space cell (rigid-nowhere-locally-compact-polish /
weakly-infinite-dimensional); Type A (ZFC)]. Does the Rigid nowhere locally compact Polish space
have the property 'weakly infinite-dimensional' in ZFC? Resolving this undetermined cell tests
whether Rigid nowhere locally compact Polish space witnesses an open monograph row. -/
def PartialMatchRigidNowhereLocallyCompactPolishHasWeaklyInfiniteDimensional : Prop :=
  TopologyByExample.WeaklyInfiniteDimensionalSpace
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space

/-- Is Real projective 3-space with an attached interval countable homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rp3-stick /
countable-homeomorphism-group); Type A (ZFC)]. Does the Real projective 3-space with an attached
interval have the property 'countable homeomorphism group' in ZFC? Resolving this undetermined
cell tests whether Real projective 3-space with an attached interval witnesses an open monograph
row. -/
def PartialMatchRp3StickHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RP3Stick

/-- Is Real projective 3-space with an attached interval torsion homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rp3-stick /
torsion-homeomorphism-group); Type A (ZFC)]. Does the Real projective 3-space with an attached
interval have the property 'torsion homeomorphism group' in ZFC? Resolving this undetermined cell
tests whether Real projective 3-space with an attached interval witnesses an open monograph row.
-/
def PartialMatchRp3StickHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RP3Stick

/-- Is Rubin-Schori-Walsh space open homeomorphism orbits? [van-mill-2001-infinite-dimensional,
Partial-match space cell (rsw-space / open-orbits); Type A (ZFC)]. Does the Rubin-Schori-Walsh
space have the property 'open homeomorphism orbits' in ZFC? Resolving this undetermined cell tests
whether Rubin-Schori-Walsh space witnesses an open monograph row. -/
def PartialMatchRswSpaceHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace TopologyByExample.RSWSpace

/-- Is Rubin-Schori-Walsh space strongly locally homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (rsw-space / strongly-locally-homogeneous); Type A (ZFC)]. Does the
Rubin-Schori-Walsh space have the property 'strongly locally homogeneous' in ZFC? Resolving this
undetermined cell tests whether Rubin-Schori-Walsh space witnesses an open monograph row. -/
def PartialMatchRswSpaceHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RSWSpace

/-- Is Complete arc space over Rudin’s Dowker space separable? [steen-seebach-2e, Partial-match
space cell (rudin-arc-space / separable); Type A (ZFC)]. Does the Complete arc space over Rudin’s
Dowker space have the property 'separable' in ZFC? Resolving this undetermined cell tests whether
Complete arc space over Rudin’s Dowker space witnesses an open monograph row. -/
def PartialMatchRudinArcSpaceHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.RudinArcSpace

/-- Is Complete Bernstein space over Rudin’s Dowker space weakly locally compact?
[steen-seebach-2e, Partial-match space cell (rudin-bernstein-space / weakly-locally-compact); Type
A (ZFC)]. Does the Complete Bernstein space over Rudin’s Dowker space have the property 'weakly
locally compact' in ZFC? Resolving this undetermined cell tests whether Complete Bernstein space
over Rudin’s Dowker space witnesses an open monograph row. -/
def PartialMatchRudinBernsteinSpaceHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.RudinBernsteinSpace

/-- Is Rudin’s Dowker space rigid? [van-mill-2001-infinite-dimensional, Partial-match space cell
(rudin-dowker-space / rigid); Type A (ZFC)]. Does the Rudin’s Dowker space have the property
'rigid' in ZFC? Resolving this undetermined cell tests whether Rudin’s Dowker space witnesses an
open monograph row. -/
def PartialMatchRudinDowkerSpaceHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.RudinDowker.Space

/-- Is Scattered product of $[0, 1]$ and $\omega_1$ separable? [steen-seebach-2e, Partial-match
space cell (scattered-omega-one-interval / separable); Type A (ZFC)]. Does the Scattered product
of $[0, 1]$ and $\omega_1$ have the property 'separable' in ZFC? Resolving this undetermined cell
tests whether Scattered product of $[0, 1]$ and $\omega_1$ witnesses an open monograph row. -/
def PartialMatchScatteredOmegaOneIntervalHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.ScatteredOmegaOneInterval

/-- Is Scattered product of $[0, 1]$ and $\omega_1$ sequentially compact? [steen-seebach-2e,
Partial-match space cell (scattered-omega-one-interval / sequentially-compact); Type A (ZFC)].
Does the Scattered product of $[0, 1]$ and $\omega_1$ have the property 'sequentially compact' in
ZFC? Resolving this undetermined cell tests whether Scattered product of $[0, 1]$ and $\omega_1$
witnesses an open monograph row. -/
def PartialMatchScatteredOmegaOneIntervalHasSequentiallyCompact : Prop :=
  SeqCompactSpace TopologyByExample.ScatteredOmegaOneInterval

/-- Is Scattered product of $[0, 1]$ and $\omega_1$ weakly locally compact? [steen-seebach-2e,
Partial-match space cell (scattered-omega-one-interval / weakly-locally-compact); Type A (ZFC)].
Does the Scattered product of $[0, 1]$ and $\omega_1$ have the property 'weakly locally compact'
in ZFC? Resolving this undetermined cell tests whether Scattered product of $[0, 1]$ and
$\omega_1$ witnesses an open monograph row. -/
def PartialMatchScatteredOmegaOneIntervalHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.ScatteredOmegaOneInterval

/-- Is Scattered product of $[0, 1]$ and $\omega_1$ with a natural tail weakly locally compact?
[steen-seebach-2e, Partial-match space cell (scattered-omega-one-nat-tail /
weakly-locally-compact); Type A (ZFC)]. Does the Scattered product of $[0, 1]$ and $\omega_1$ with
a natural tail have the property 'weakly locally compact' in ZFC? Resolving this undetermined cell
tests whether Scattered product of $[0, 1]$ and $\omega_1$ with a natural tail witnesses an open
monograph row. -/
def PartialMatchScatteredOmegaOneNatTailHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.ScatteredOmegaOneNatTail

/-- Is Complete Bernstein space over Scott’s modified Arens square countably compact?
[steen-seebach-2e, Partial-match space cell (scott-arens-bernstein-space / countably-compact);
Type A (ZFC)]. Does the Complete Bernstein space over Scott’s modified Arens square have the
property 'countably compact' in ZFC? Resolving this undetermined cell tests whether Complete
Bernstein space over Scott’s modified Arens square witnesses an open monograph row. -/
def PartialMatchScottArensBernsteinSpaceHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.ScottArensBernsteinSpace

/-- Is Complete Bernstein space over Scott’s modified Arens square second countable?
[steen-seebach-2e, Partial-match space cell (scott-arens-bernstein-space / second-countable); Type
A (ZFC)]. Does the Complete Bernstein space over Scott’s modified Arens square have the property
'second countable' in ZFC? Resolving this undetermined cell tests whether Complete Bernstein space
over Scott’s modified Arens square witnesses an open monograph row. -/
def PartialMatchScottArensBernsteinSpaceHasSecondCountable : Prop :=
  SecondCountableTopology TopologyByExample.ScottArensBernsteinSpace

/-- Is Complete Bernstein space over Scott’s modified Arens square σ-compact? [steen-seebach-2e,
Partial-match space cell (scott-arens-bernstein-space / sigma-compact); Type A (ZFC)]. Does the
Complete Bernstein space over Scott’s modified Arens square have the property 'σ-compact' in ZFC?
Resolving this undetermined cell tests whether Complete Bernstein space over Scott’s modified
Arens square witnesses an open monograph row. -/
def PartialMatchScottArensBernsteinSpaceHasSigmaCompact : Prop :=
  SigmaCompactSpace TopologyByExample.ScottArensBernsteinSpace

/-- Is Sharp layered space bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match space
cell (sharp-layered-space / bihomogeneous); Type A (ZFC)]. Does the Sharp layered space have the
property 'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Sharp layered
space witnesses an open monograph row. -/
def PartialMatchSharpLayeredSpaceHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X

/-- Is Sharp layered space countable homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (sharp-layered-space / countable-homeomorphism-group); Type A (ZFC)].
Does the Sharp layered space have the property 'countable homeomorphism group' in ZFC? Resolving
this undetermined cell tests whether Sharp layered space witnesses an open monograph row. -/
def PartialMatchSharpLayeredSpaceHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X

/-- Is Smyth powerdomain of the rationals coherent?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell
(smyth-powerdomain-rationals / coherent); Type A (ZFC)]. Does the Smyth powerdomain of the
rationals have the property 'coherent' in ZFC? Resolving this undetermined cell tests whether
Smyth powerdomain of the rationals witnesses an open monograph row. -/
def PartialMatchSmythPowerdomainRationalsHasCoherent : Prop :=
  TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ)

/-- Is Smyth powerdomain of the rationals countable?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell
(smyth-powerdomain-rationals / countable); Type A (ZFC)]. Does the Smyth powerdomain of the
rationals have the property 'countable' in ZFC? Resolving this undetermined cell tests whether
Smyth powerdomain of the rationals witnesses an open monograph row. -/
def PartialMatchSmythPowerdomainRationalsHasCountable : Prop :=
  Countable (TopologyByExample.SmythPowerdomain ℚ)

/-- Is Solomon space with repeated isolated levels countably compact? [steen-seebach-2e,
Partial-match space cell (solomon-repeated-isolated-levels / countably-compact); Type A (ZFC)].
Does the Solomon space with repeated isolated levels have the property 'countably compact' in ZFC?
Resolving this undetermined cell tests whether Solomon space with repeated isolated levels
witnesses an open monograph row. -/
def PartialMatchSolomonRepeatedIsolatedLevelsHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.SolomonVariant.Space

/-- Is Uncountable cofinite-plus-generic spectrum homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (spec-reals / homogeneous); Type A
(ZFC)]. Does the Uncountable cofinite-plus-generic spectrum have the property 'homogeneous' in
ZFC? Resolving this undetermined cell tests whether Uncountable cofinite-plus-generic spectrum
witnesses an open monograph row. -/
def PartialMatchSpecRealsHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.SpecRealSpace

/-- Is Uncountable cofinite-plus-generic spectrum open homeomorphism orbits?
[van-mill-2001-infinite-dimensional, Partial-match space cell (spec-reals / open-orbits); Type A
(ZFC)]. Does the Uncountable cofinite-plus-generic spectrum have the property 'open homeomorphism
orbits' in ZFC? Resolving this undetermined cell tests whether Uncountable cofinite-plus-generic
spectrum witnesses an open monograph row. -/
def PartialMatchSpecRealsHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace TopologyByExample.SpecRealSpace

/-- Is Sphere admits an h-space structure? [steen-seebach-2e, Partial-match space cell (sphere /
h-space); Type A (ZFC)]. Does the Sphere have the property 'admits an h-space structure' in ZFC?
Resolving this undetermined cell tests whether Sphere witnesses an open monograph row. -/
def PartialMatchSphereHasHSpace : Prop :=
  TopologyByExample.AdmitsHSpaceStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)

/-- Is Bouquet of pseudo-arcs over the split interval corson compact?
[pearl-2007-open-problems-ii, Partial-match space cell (split-interval-pseudo-arc /
corson-compact); Type A (ZFC)]. Does the Bouquet of pseudo-arcs over the split interval have the
property 'corson compact' in ZFC? Resolving this undetermined cell tests whether Bouquet of
pseudo-arcs over the split interval witnesses an open monograph row. -/
def PartialMatchSplitIntervalPseudoArcHasCorsonCompact : Prop :=
  TopologyByExample.CorsonCompactSpace TopologyByExample.SplitIntervalPseudoArc.Space

/-- Is Bouquet of pseudo-arcs over the split interval hereditarily separable?
[pearl-2007-open-problems-ii, Partial-match space cell (split-interval-pseudo-arc /
hereditarily-separable); Type A (ZFC)]. Does the Bouquet of pseudo-arcs over the split interval
have the property 'hereditarily separable' in ZFC? Resolving this undetermined cell tests whether
Bouquet of pseudo-arcs over the split interval witnesses an open monograph row. -/
def PartialMatchSplitIntervalPseudoArcHasHereditarilySeparable : Prop :=
  TopologyByExample.HereditarilySeparableSpace TopologyByExample.SplitIntervalPseudoArc.Space

/-- Is Bouquet of pseudo-arcs over the split interval separable? [steen-seebach-2e, Partial-match
space cell (split-interval-pseudo-arc / separable); Type A (ZFC)]. Does the Bouquet of pseudo-arcs
over the split interval have the property 'separable' in ZFC? Resolving this undetermined cell
tests whether Bouquet of pseudo-arcs over the split interval witnesses an open monograph row. -/
def PartialMatchSplitIntervalPseudoArcHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.SplitIntervalPseudoArc.Space

/-- Is Stationary graph double-fibre quotient countably compact? [steen-seebach-2e, Partial-match
space cell (stationary-graph-double-quotient / countably-compact); Type A (ZFC)]. Does the
Stationary graph double-fibre quotient have the property 'countably compact' in ZFC? Resolving
this undetermined cell tests whether Stationary graph double-fibre quotient witnesses an open
monograph row. -/
def PartialMatchStationaryGraphDoubleQuotientHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.StationaryGraph.SpaceNotTS

/-- Is Stone–Čech compactification of discrete $\omega_1$ weight at most $\mathfrak{c}$?
[pearl-2007-open-problems-ii, Partial-match space cell (stone-cech-omega-one / weight-at-most-c);
Type A (ZFC)]. Does the Stone–Čech compactification of discrete $\omega_1$ have the property
'weight at most $\mathfrak{c}$' in ZFC? Resolving this undetermined cell tests whether Stone–Čech
compactification of discrete $\omega_1$ witnesses an open monograph row. -/
def PartialMatchStoneCechOmegaOneHasWeightAtMostC : Prop :=
  TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechOmegaOne.Space

/-- Is Global Swingle expansion with an Arens square summand countably compact? [steen-seebach-2e,
Partial-match space cell (swingle-arens-global / countably-compact); Type A (ZFC)]. Does the
Global Swingle expansion with an Arens square summand have the property 'countably compact' in
ZFC? Resolving this undetermined cell tests whether Global Swingle expansion with an Arens square
summand witnesses an open monograph row. -/
def PartialMatchSwingleArensGlobalHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.SwingleArensGlobal

end TopologyByExample.OpenProblems.FrontierMined
