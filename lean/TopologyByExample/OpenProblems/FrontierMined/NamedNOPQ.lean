/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.NestedAngles
public import TopologyByExample.Spaces.NestedRectangles
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OscillatoryGraph
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Named spaces with initials NOPQ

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

/-- Is Nested angles rigid? [kechris-1995-classical-dst, Partial-match space cell (nested-angles /
rigid); Type A (ZFC)]. Does the Nested angles have the property 'rigid' in ZFC? Resolving this
undetermined cell tests whether Nested angles witnesses an open monograph row. -/
def PartialMatchNestedAnglesHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.NestedAngles

/-- Is Nested rectangles embeddable in the real line? [kechris-1995-classical-dst, Partial-match
space cell (nested-rectangles / embeddable-in-real-line); Type A (ZFC)]. Does the Nested
rectangles have the property 'embeddable in the real line' in ZFC? Resolving this undetermined
cell tests whether Nested rectangles witnesses an open monograph row. -/
def PartialMatchNestedRectanglesHasEmbeddableInRealLine : Prop :=
  TopologyByExample.EmbeddableInRealLine TopologyByExample.NestedRectangles

/-- Is Nested rectangles homogeneous? [kechris-1995-classical-dst, Partial-match space cell
(nested-rectangles / homogeneous); Type A (ZFC)]. Does the Nested rectangles have the property
'homogeneous' in ZFC? Resolving this undetermined cell tests whether Nested rectangles witnesses
an open monograph row. -/
def PartialMatchNestedRectanglesHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.NestedRectangles

/-- Is Nested rectangles linearly orderable? [kechris-1995-classical-dst, Partial-match space cell
(nested-rectangles / linearly-orderable); Type A (ZFC)]. Does the Nested rectangles have the
property 'linearly orderable' in ZFC? Resolving this undetermined cell tests whether Nested
rectangles witnesses an open monograph row. -/
def PartialMatchNestedRectanglesHasLinearlyOrderable : Prop :=
  ∃ o : LinearOrder TopologyByExample.NestedRectangles, @OrderTopology
    TopologyByExample.NestedRectangles _ o.toPreorder

/-- Is Nested rectangles rigid? [kechris-1995-classical-dst, Partial-match space cell
(nested-rectangles / rigid); Type A (ZFC)]. Does the Nested rectangles have the property 'rigid'
in ZFC? Resolving this undetermined cell tests whether Nested rectangles witnesses an open
monograph row. -/
def PartialMatchNestedRectanglesHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.NestedRectangles

/-- Is First uncountable ordinal compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (omega-one /
compact-open-homeo-group); Type A (ZFC)]. Does the First uncountable ordinal have the property
'compact-open topological homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether First uncountable ordinal witnesses an open monograph row. -/
def PartialMatchOmegaOneHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OmegaOne

/-- Is First uncountable ordinal homeomorphism fixed-point property?
[van-mill-2001-infinite-dimensional, Partial-match space cell (omega-one /
homeomorphism-fixed-point-property); Type A (ZFC)]. Does the First uncountable ordinal have the
property 'homeomorphism fixed-point property' in ZFC? Resolving this undetermined cell tests
whether First uncountable ordinal witnesses an open monograph row. -/
def PartialMatchOmegaOneHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOne

/-- Is First uncountable ordinal open homeomorphism orbits? [van-mill-2001-infinite-dimensional,
Partial-match space cell (omega-one / open-orbits); Type A (ZFC)]. Does the First uncountable
ordinal have the property 'open homeomorphism orbits' in ZFC? Resolving this undetermined cell
tests whether First uncountable ordinal witnesses an open monograph row. -/
def PartialMatchOmegaOneHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace TopologyByExample.OmegaOne

/-- Is First uncountable ordinal strongly locally homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (omega-one /
strongly-locally-homogeneous); Type A (ZFC)]. Does the First uncountable ordinal have the property
'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests whether First
uncountable ordinal witnesses an open monograph row. -/
def PartialMatchOmegaOneHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OmegaOne

/-- Is Closed extension of the first uncountable ordinal compact-open topological homeomorphism
group? [van-mill-2001-infinite-dimensional, Partial-match space cell (omega-one-closed-extension /
compact-open-homeo-group); Type A (ZFC)]. Does the Closed extension of the first uncountable
ordinal have the property 'compact-open topological homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Closed extension of the first uncountable ordinal witnesses an
open monograph row. -/
def PartialMatchOmegaOneClosedExtensionHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension
    TopologyByExample.OmegaOne)

/-- Is $\omega_1$ tail extension of the Bernstein connected set separable? [steen-seebach-2e,
Partial-match space cell (omega-one-tail-bernstein / separable); Type A (ZFC)]. Does the
$\omega_1$ tail extension of the Bernstein connected set have the property 'separable' in ZFC?
Resolving this undetermined cell tests whether $\omega_1$ tail extension of the Bernstein
connected set witnesses an open monograph row. -/
def PartialMatchOmegaOneTailBernsteinHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailBernstein

/-- Is $\omega_1$ tail extension of the comb space separable? [steen-seebach-2e, Partial-match
space cell (omega-one-tail-comb / separable); Type A (ZFC)]. Does the $\omega_1$ tail extension of
the comb space have the property 'separable' in ZFC? Resolving this undetermined cell tests
whether $\omega_1$ tail extension of the comb space witnesses an open monograph row. -/
def PartialMatchOmegaOneTailCombHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailComb

/-- Is $\omega_1$ tail extension of the comb space weakly locally compact? [steen-seebach-2e,
Partial-match space cell (omega-one-tail-comb / weakly-locally-compact); Type A (ZFC)]. Does the
$\omega_1$ tail extension of the comb space have the property 'weakly locally compact' in ZFC?
Resolving this undetermined cell tests whether $\omega_1$ tail extension of the comb space
witnesses an open monograph row. -/
def PartialMatchOmegaOneTailCombHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailComb

/-- Is $\omega_1$ tail extension of the long circle separable? [steen-seebach-2e, Partial-match
space cell (omega-one-tail-long-circle / separable); Type A (ZFC)]. Does the $\omega_1$ tail
extension of the long circle have the property 'separable' in ZFC? Resolving this undetermined
cell tests whether $\omega_1$ tail extension of the long circle witnesses an open monograph row.
-/
def PartialMatchOmegaOneTailLongCircleHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailLongCircle

/-- Is One-point compactification of the Hewitt star condensation over the telophase space
separable? [steen-seebach-2e, Partial-match space cell (opc-hewitt-telophase / separable); Type A
(ZFC)]. Does the One-point compactification of the Hewitt star condensation over the telophase
space have the property 'separable' in ZFC? Resolving this undetermined cell tests whether
One-point compactification of the Hewitt star condensation over the telophase space witnesses an
open monograph row. -/
def PartialMatchOpcHewittTelophaseHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.OpcHewittTelophase

/-- Is One-point compactification of the rationals abelian homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (opc-rationals /
abelian-homeomorphism-group); Type A (ZFC)]. Does the One-point compactification of the rationals
have the property 'abelian homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether One-point compactification of the rationals witnesses an open monograph row. -/
def PartialMatchOpcRationalsHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℚ)

/-- Is Open long ray strongly locally homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (open-long-ray / strongly-locally-homogeneous); Type A (ZFC)]. Does the
Open long ray have the property 'strongly locally homogeneous' in ZFC? Resolving this undetermined
cell tests whether Open long ray witnesses an open monograph row. -/
def PartialMatchOpenLongRayHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenLongRay

/-- Is Oscillatory punctiform graph countable-dimensional? [kechris-1995-classical-dst,
Partial-match space cell (oscillatory-punctiform-graph / countable-dimensional); Type A (ZFC)].
Does the Oscillatory punctiform graph have the property 'countable-dimensional' in ZFC? Resolving
this undetermined cell tests whether Oscillatory punctiform graph witnesses an open monograph row.
-/
def PartialMatchOscillatoryPunctiformGraphHasCountableDimensional : Prop :=
  TopologyByExample.CountableDimensionalSpace TopologyByExample.OscillatoryGraph.Space

/-- Is Oscillatory punctiform graph finite-dimensional? [kechris-1995-classical-dst, Partial-match
space cell (oscillatory-punctiform-graph / finite-dimensional); Type A (ZFC)]. Does the
Oscillatory punctiform graph have the property 'finite-dimensional' in ZFC? Resolving this
undetermined cell tests whether Oscillatory punctiform graph witnesses an open monograph row. -/
def PartialMatchOscillatoryPunctiformGraphHasFiniteDimensional : Prop :=
  TopologyByExample.FiniteDimensionalSpace TopologyByExample.OscillatoryGraph.Space

/-- Is Oscillatory punctiform graph homogeneous? [kechris-1995-classical-dst, Partial-match space
cell (oscillatory-punctiform-graph / homogeneous); Type A (ZFC)]. Does the Oscillatory punctiform
graph have the property 'homogeneous' in ZFC? Resolving this undetermined cell tests whether
Oscillatory punctiform graph witnesses an open monograph row. -/
def PartialMatchOscillatoryPunctiformGraphHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.OscillatoryGraph.Space

/-- Is Oscillatory punctiform graph locally compact? [kechris-1995-classical-dst, Partial-match
space cell (oscillatory-punctiform-graph / locally-compact); Type A (ZFC)]. Does the Oscillatory
punctiform graph have the property 'locally compact' in ZFC? Resolving this undetermined cell
tests whether Oscillatory punctiform graph witnesses an open monograph row. -/
def PartialMatchOscillatoryPunctiformGraphHasLocallyCompact : Prop :=
  LocallyCompactSpace TopologyByExample.OscillatoryGraph.Space

/-- Is Oscillatory punctiform graph punctiform? [kechris-1995-classical-dst, Partial-match space
cell (oscillatory-punctiform-graph / punctiform); Type A (ZFC)]. Does the Oscillatory punctiform
graph have the property 'punctiform' in ZFC? Resolving this undetermined cell tests whether
Oscillatory punctiform graph witnesses an open monograph row. -/
def PartialMatchOscillatoryPunctiformGraphHasPunctiform : Prop :=
  TopologyByExample.PunctiformSpace TopologyByExample.OscillatoryGraph.Space

/-- Is Euclidean plane strongly 2-homogeneous? [van-mill-2001-infinite-dimensional, Partial-match
space cell (plane / strongly-2-homogeneous); Type A (ZFC)]. Does the Euclidean plane have the
property 'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Euclidean
plane witnesses an open monograph row. -/
def PartialMatchPlaneHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × ℝ)

/-- Is Sum of a point and the Sierpiński space homeomorphism fixed-point property?
[van-mill-2001-infinite-dimensional, Partial-match space cell (point-plus-sierpinski /
homeomorphism-fixed-point-property); Type A (ZFC)]. Does the Sum of a point and the Sierpiński
space have the property 'homeomorphism fixed-point property' in ZFC? Resolving this undetermined
cell tests whether Sum of a point and the Sierpiński space witnesses an open monograph row. -/
def PartialMatchPointPlusSierpinskiHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty (Unit ⊕ Prop)

/-- Is Pseudo-arc bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match space cell
(pseudo-arc / bihomogeneous); Type A (ZFC)]. Does the Pseudo-arc have the property 'bihomogeneous'
in ZFC? Resolving this undetermined cell tests whether Pseudo-arc witnesses an open monograph row.
-/
def PartialMatchPseudoArcHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.PseudoArcConstruction.Space

/-- Is Pseudo-arc strongly 2-homogeneous? [van-mill-2001-infinite-dimensional, Partial-match space
cell (pseudo-arc / strongly-2-homogeneous); Type A (ZFC)]. Does the Pseudo-arc have the property
'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Pseudo-arc
witnesses an open monograph row. -/
def PartialMatchPseudoArcHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space

/-- Is Pseudo-arc strongly locally homogeneous? [van-mill-2001-infinite-dimensional, Partial-match
space cell (pseudo-arc / strongly-locally-homogeneous); Type A (ZFC)]. Does the Pseudo-arc have
the property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests whether
Pseudo-arc witnesses an open monograph row. -/
def PartialMatchPseudoArcHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space

/-- Is Pseudo-arc torsion homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (pseudo-arc / torsion-homeomorphism-group); Type A (ZFC)]. Does the Pseudo-arc have the
property 'torsion homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Pseudo-arc witnesses an open monograph row. -/
def PartialMatchPseudoArcHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PseudoArcConstruction.Space

end TopologyByExample.OpenProblems.FrontierMined
