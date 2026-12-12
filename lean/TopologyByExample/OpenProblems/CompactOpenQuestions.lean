/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.BernsteinNiemytzkiCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.ClopenDispersionTree
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.CorkscrewDispersionTreeUnit
public import TopologyByExample.Spaces.CorkscrewDispersionTreeRudin
public import TopologyByExample.Spaces.DeletedCorkscrewBernsteinSpace
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import TopologyByExample.Spaces.HewittBernsteinTPD
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedBernsteinNiemytzki
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.HewittCondensedCorkscrew
public import TopologyByExample.Spaces.HewittNeighbourhoods
public import TopologyByExample.Spaces.HewittCondensedLongPlank
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.KnasterDeletedCorkscrewBouquet
public import TopologyByExample.Spaces.KnasterDeletedPlankBouquet
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.KnasterOmegaOneBouquet
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
public import TopologyByExample.Spaces.KnasterRudinBouquet
public import TopologyByExample.Spaces.KnasterTychonoffCorkscrewBouquet
public import TopologyByExample.Spaces.KnasterTychonoffPlankBouquet
public import TopologyByExample.Spaces.LexicographicDowkerCone
public import TopologyByExample.Spaces.NestedAngles
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.TychonoffCorkscrewBernsteinSpace
public import TopologyByExample.Spaces.UltrafilterCorkscrewTreeSpaces
public import TopologyByExample.Spaces.UniformCorkscrewCone
public import TopologyByExample.Spaces.WheelDetachedSpokes
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Spaces.WheelWithoutHub

/-!
# Compact-open homeomorphism groups of named spaces

Each proposition asks whether composition and inversion are both continuous for
the compact-open topology on the homeomorphisms of the specified space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.CompactOpenQuestions

/-- Compact-open group operations on homeomorphisms of Bernstein's connected set [Topology by
Example, Partial-match space cell (bernstein-connected-set / compact-open-homeo-group); Type A
(ZFC)]. Let X be the space “Bernstein's connected set”. With the compact-open topology inherited
from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupBernsteinConnectedSet : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BernsteinPlane.carrier

/-- Compact-open group operations on homeomorphisms of Bernstein–Niemytzki corkscrew [Topology by
Example, Partial-match space cell (bernstein-niemytzki-corkscrew / compact-open-homeo-group); Type
A (ZFC)]. Let X be the space “Bernstein–Niemytzki corkscrew”. With the compact-open topology
inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupBernsteinNiemytzkiCorkscrew : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BernsteinNiemytzkiCorkscrew.Space

/-- Compact-open group operations on homeomorphisms of Ultrafilter bridge tree over Balogh’s
Dowker space [Topology by Example, Partial-match space cell (bridge-tree-balogh /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Ultrafilter bridge tree over
Balogh’s Dowker space”. With the compact-open topology inherited from C(X, X), are both
composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupBridgeTreeBalogh : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BridgeProfiles.BaloghOnly

/-- Compact-open group operations on homeomorphisms of Ultrafilter bridge tree over Bing’s Example
H [Topology by Example, Partial-match space cell (bridge-tree-bing-h / compact-open-homeo-group);
Type A (ZFC)]. Let X be the space “Ultrafilter bridge tree over Bing’s Example H”. With the
compact-open topology inherited from C(X, X), are both composition and inversion continuous on
Homeo(X)? -/
def CompactOpenGroupBridgeTreeBingH : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BridgeProfiles.BingH

/-- Compact-open group operations on homeomorphisms of Ultrafilter bridge tree over the Tychonoff
corkscrew [Topology by Example, Partial-match space cell (bridge-tree-corkscrew /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Ultrafilter bridge tree over the
Tychonoff corkscrew”. With the compact-open topology inherited from C(X, X), are both composition
and inversion continuous on Homeo(X)? -/
def CompactOpenGroupBridgeTreeCorkscrew : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BridgeProfiles.Corkscrew

/-- Compact-open group operations on homeomorphisms of Ultrafilter bridge tree over the Tychonoff
corkscrew and Balogh’s space [Topology by Example, Partial-match space cell
(bridge-tree-corkscrew-balogh / compact-open-homeo-group); Type A (ZFC)]. Let X be the space
“Ultrafilter bridge tree over the Tychonoff corkscrew and Balogh’s space”. With the compact-open
topology inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupBridgeTreeCorkscrewBalogh : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BridgeProfiles.CorkscrewBalogh

/-- Compact-open group operations on homeomorphisms of Ultrafilter bridge tree over the deleted
Tychonoff corkscrew [Topology by Example, Partial-match space cell (bridge-tree-deleted-corkscrew
/ compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Ultrafilter bridge tree over the
deleted Tychonoff corkscrew”. With the compact-open topology inherited from C(X, X), are both
composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupBridgeTreeDeletedCorkscrew : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BridgeProfiles.DeletedCorkscrew

/-- Compact-open group operations on homeomorphisms of Ultrafilter bridge tree over the deleted
Tychonoff corkscrew and Balogh’s space [Topology by Example, Partial-match space cell
(bridge-tree-deleted-corkscrew-balogh / compact-open-homeo-group); Type A (ZFC)]. Let X be the
space “Ultrafilter bridge tree over the deleted Tychonoff corkscrew and Balogh’s space”. With the
compact-open topology inherited from C(X, X), are both composition and inversion continuous on
Homeo(X)? -/
def CompactOpenGroupBridgeTreeDeletedCorkscrewBalogh : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh

/-- Compact-open group operations on homeomorphisms of Ultrafilter bridge tree over the deleted
Tychonoff plank [Topology by Example, Partial-match space cell (bridge-tree-deleted-plank /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Ultrafilter bridge tree over the
deleted Tychonoff plank”. With the compact-open topology inherited from C(X, X), are both
composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupBridgeTreeDeletedPlank : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BridgeProfiles.DeletedPlank

/-- Compact-open group operations on homeomorphisms of Ultrafilter bridge tree over the deleted
Tychonoff plank and Balogh’s space [Topology by Example, Partial-match space cell
(bridge-tree-deleted-plank-balogh / compact-open-homeo-group); Type A (ZFC)]. Let X be the space
“Ultrafilter bridge tree over the deleted Tychonoff plank and Balogh’s space”. With the
compact-open topology inherited from C(X, X), are both composition and inversion continuous on
Homeo(X)? -/
def CompactOpenGroupBridgeTreeDeletedPlankBalogh : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BridgeProfiles.DeletedPlankBalogh

/-- Compact-open group operations on homeomorphisms of Ultrafilter bridge tree over $[0,
\omega_1]$ [Topology by Example, Partial-match space cell (bridge-tree-omega-one-plus-one /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Ultrafilter bridge tree over $[0,
\omega_1]$”. With the compact-open topology inherited from C(X, X), are both composition and
inversion continuous on Homeo(X)? -/
def CompactOpenGroupBridgeTreeOmegaOnePlusOne : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BridgeProfiles.ClosedOrdinal

/-- Compact-open group operations on homeomorphisms of Ultrafilter bridge tree over the countable
ordinals [Topology by Example, Partial-match space cell (bridge-tree-ordinal /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Ultrafilter bridge tree over the
countable ordinals”. With the compact-open topology inherited from C(X, X), are both composition
and inversion continuous on Homeo(X)? -/
def CompactOpenGroupBridgeTreeOrdinal : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BridgeProfiles.OrdinalSeed

/-- Compact-open group operations on homeomorphisms of Ultrafilter bridge tree over the Tychonoff
plank [Topology by Example, Partial-match space cell (bridge-tree-plank /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Ultrafilter bridge tree over the
Tychonoff plank”. With the compact-open topology inherited from C(X, X), are both composition and
inversion continuous on Homeo(X)? -/
def CompactOpenGroupBridgeTreePlank : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BridgeProfiles.Plank

/-- Compact-open group operations on homeomorphisms of Ultrafilter bridge tree over the Tychonoff
plank and Balogh’s space [Topology by Example, Partial-match space cell (bridge-tree-plank-balogh
/ compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Ultrafilter bridge tree over the
Tychonoff plank and Balogh’s space”. With the compact-open topology inherited from C(X, X), are
both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupBridgeTreePlankBalogh : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BridgeProfiles.PlankBalogh

/-- Compact-open group operations on homeomorphisms of Ultrafilter bridge tree over the Tychonoff
plank and the countable ordinals [Topology by Example, Partial-match space cell
(bridge-tree-plank-ordinal / compact-open-homeo-group); Type A (ZFC)]. Let X be the space
“Ultrafilter bridge tree over the Tychonoff plank and the countable ordinals”. With the
compact-open topology inherited from C(X, X), are both composition and inversion continuous on
Homeo(X)? -/
def CompactOpenGroupBridgeTreePlankOrdinal : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BridgeProfiles.PlankOrdinal

/-- Compact-open group operations on homeomorphisms of Ultrafilter bridge tree over a point
[Topology by Example, Partial-match space cell (bridge-tree-point / compact-open-homeo-group);
Type A (ZFC)]. Let X be the space “Ultrafilter bridge tree over a point”. With the compact-open
topology inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupBridgeTreePoint : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BridgeProfiles.Point

/-- Compact-open group operations on homeomorphisms of Butterfly space [Topology by Example,
Partial-match space cell (butterfly-space / compact-open-homeo-group); Type A (ZFC)]. Let X be the
space “Butterfly space”. With the compact-open topology inherited from C(X, X), are both
composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupButterflySpace : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Butterfly

/-- Compact-open group operations on homeomorphisms of Clopen dispersion tree [Topology by
Example, Partial-match space cell (clopen-dispersion-tree / compact-open-homeo-group); Type A
(ZFC)]. Let X be the space “Clopen dispersion tree”. With the compact-open topology inherited from
C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupClopenDispersionTree : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClopenDispersionTree.Space

/-- Compact-open group operations on homeomorphisms of Collapsed Erdős dispersion space [Topology
by Example, Partial-match space cell (collapsed-erdos-dispersion-space /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Collapsed Erdős dispersion space”.
With the compact-open topology inherited from C(X, X), are both composition and inversion
continuous on Homeo(X)? -/
def CompactOpenGroupCollapsedErdosDispersionSpace : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CollapsedErdosInfinity

/-- Compact-open group operations on homeomorphisms of Compact-transversal Cantor strip [Topology
by Example, Partial-match space cell (compact-clopen-transversal / compact-open-homeo-group); Type
A (ZFC)]. Let X be the space “Compact-transversal Cantor strip”. With the compact-open topology
inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupCompactClopenTransversal : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClopenTransversalSeed.Space

/-- Compact-open group operations on homeomorphisms of Complete Erdős dispersion space [Topology
by Example, Partial-match space cell (complete-erdos-dispersion-space / compact-open-homeo-group);
Type A (ZFC)]. Let X be the space “Complete Erdős dispersion space”. With the compact-open
topology inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupCompleteErdosDispersionSpace : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CompleteErdosInfinity

/-- Compact-open group operations on homeomorphisms of Complete Erdős space [Topology by Example,
Partial-match space cell (complete-erdos-space / compact-open-homeo-group); Type A (ZFC)]. Let X
be the space “Complete Erdős space”. With the compact-open topology inherited from C(X, X), are
both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupCompleteErdosSpace : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CompleteErdos

/-- Compact-open group operations on homeomorphisms of Complete $\mathbb{Q}$-branching metric tree
[Topology by Example, Partial-match space cell (complete-q-branching-tree /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Complete $\mathbb{Q}$-branching
metric tree”. With the compact-open topology inherited from C(X, X), are both composition and
inversion continuous on Homeo(X)? -/
def CompactOpenGroupCompleteQBranchingTree : Prop :=
  TopologyByExample.CompactOpenHomeoGroup
    TopologyByExample.OpenProblemFrontierSpaces.CompleteQBranchingTree

/-- Compact-open group operations on homeomorphisms of Tychonoff corkscrew dispersion tree
[Topology by Example, Partial-match space cell (corkscrew-dispersion-tree /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Tychonoff corkscrew dispersion
tree”. With the compact-open topology inherited from C(X, X), are both composition and inversion
continuous on Homeo(X)? -/
def CompactOpenGroupCorkscrewDispersionTree : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CorkscrewDispersionTreeUnit

/-- Compact-open group operations on homeomorphisms of Tychonoff corkscrew dispersion tree over
Rudin’s Dowker space [Topology by Example, Partial-match space cell
(corkscrew-dispersion-tree-rudin / compact-open-homeo-group); Type A (ZFC)]. Let X be the space
“Tychonoff corkscrew dispersion tree over Rudin’s Dowker space”. With the compact-open topology
inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupCorkscrewDispersionTreeRudin : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CorkscrewDispersionTreeRudin

/-- Compact-open group operations on homeomorphisms of Deleted Bernstein–Niemytzki corkscrew
[Topology by Example, Partial-match space cell (deleted-bernstein-niemytzki-corkscrew /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Deleted Bernstein–Niemytzki
corkscrew”. With the compact-open topology inherited from C(X, X), are both composition and
inversion continuous on Homeo(X)? -/
def CompactOpenGroupDeletedBernsteinNiemytzkiCorkscrew : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted

/-- Compact-open group operations on homeomorphisms of Complete Bernstein space over the deleted
Tychonoff corkscrew [Topology by Example, Partial-match space cell
(deleted-corkscrew-bernstein-space / compact-open-homeo-group); Type A (ZFC)]. Let X be the space
“Complete Bernstein space over the deleted Tychonoff corkscrew”. With the compact-open topology
inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupDeletedCorkscrewBernsteinSpace : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DeletedCorkscrewBernsteinSpace

/-- Compact-open group operations on homeomorphisms of Deleted rational Bernstein–Niemytzki
corkscrew [Topology by Example, Partial-match space cell
(deleted-rational-bernstein-niemytzki-corkscrew / compact-open-homeo-group); Type A (ZFC)]. Let X
be the space “Deleted rational Bernstein–Niemytzki corkscrew”. With the compact-open topology
inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupDeletedRationalBernsteinNiemytzkiCorkscrew : Prop :=
  TopologyByExample.CompactOpenHomeoGroup
    TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew

/-- Compact-open group operations on homeomorphisms of Two-point Erdős dispersion double [Topology
by Example, Partial-match space cell (dispersion-point-double / compact-open-homeo-group); Type A
(ZFC)]. Let X be the space “Two-point Erdős dispersion double”. With the compact-open topology
inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupDispersionPointDouble : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DispersionDouble.Space

/-- Compact-open group operations on homeomorphisms of Duncan's space [Topology by Example,
Partial-match space cell (duncan-space / compact-open-homeo-group); Type A (ZFC)]. Let X be the
space “Duncan's space”. With the compact-open topology inherited from C(X, X), are both
composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupDuncanSpace : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DuncanSpace

/-- Compact-open group operations on homeomorphisms of Erdős norm-graph extension [Topology by
Example, Partial-match space cell (erdos-norm-extension / compact-open-homeo-group); Type A
(ZFC)]. Let X be the space “Erdős norm-graph extension”. With the compact-open topology inherited
from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupErdosNormExtension : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ErdosNormExtension

/-- Compact-open group operations on homeomorphisms of Erdős space [Topology by Example,
Partial-match space cell (erdos-space / compact-open-homeo-group); Type A (ZFC)]. Let X be the
space “Erdős space”. With the compact-open topology inherited from C(X, X), are both composition
and inversion continuous on Homeo(X)? -/
def CompactOpenGroupErdosSpace : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ErdosSpace

/-- Compact-open group operations on homeomorphisms of Hernández-Gutiérrez–Hrušák–van Mill
non-Polish CDH metric space [Topology by Example, Partial-match space cell
(fitzpatrick-zhou-cdh-non-polish-metric / compact-open-homeo-group); Type A (ZFC)]. Let X be the
space “Hernández-Gutiérrez–Hrušák–van Mill non-Polish CDH metric space”. With the compact-open
topology inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupFitzpatrickZhouCdhNonPolishMetric : Prop :=
  TopologyByExample.CompactOpenHomeoGroup
    TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric

/-- Compact-open group operations on homeomorphisms of Hewitt's condensed Bernstein TPD corkscrew
[Topology by Example, Partial-match space cell (hewitt-bernstein-tpd / compact-open-homeo-group);
Type A (ZFC)]. Let X be the space “Hewitt's condensed Bernstein TPD corkscrew”. With the
compact-open topology inherited from C(X, X), are both composition and inversion continuous on
Homeo(X)? -/
def CompactOpenGroupHewittBernsteinTpd : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.HewittBernsteinTPD.Space

/-- Compact-open group operations on homeomorphisms of Hewitt condensation of the uniform cone
over Bernstein’s connected set [Topology by Example, Partial-match space cell
(hewitt-condensed-bernstein-cone / compact-open-homeo-group); Type A (ZFC)]. Let X be the space
“Hewitt condensation of the uniform cone over Bernstein’s connected set”. With the compact-open
topology inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupHewittCondensedBernsteinCone : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.HewittCondensedBernsteinCone

/-- Compact-open group operations on homeomorphisms of Hewitt's condensed Bernstein–Niemytzki
corkscrew [Topology by Example, Partial-match space cell (hewitt-condensed-bernstein-niemytzki /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Hewitt's condensed
Bernstein–Niemytzki corkscrew”. With the compact-open topology inherited from C(X, X), are both
composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupHewittCondensedBernsteinNiemytzki : Prop :=
  TopologyByExample.CompactOpenHomeoGroup
    TopologyByExample.HewittCondensedBernsteinNiemytzki.Space

/-- Compact-open group operations on homeomorphisms of Hewitt condensation of the comb space
[Topology by Example, Partial-match space cell (hewitt-condensed-comb / compact-open-homeo-group);
Type A (ZFC)]. Let X be the space “Hewitt condensation of the comb space”. With the compact-open
topology inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupHewittCondensedComb : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.HewittCondensedComb

/-- Compact-open group operations on homeomorphisms of Hewitt's condensed corkscrew [Topology by
Example, Partial-match space cell (hewitt-condensed-corkscrew / compact-open-homeo-group); Type A
(ZFC)]. Let X be the space “Hewitt's condensed corkscrew”. With the compact-open topology
inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupHewittCondensedCorkscrew : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.HewittCondensedCorkscrew.Space

/-- Compact-open group operations on homeomorphisms of Hewitt's condensed connected long-plank
corkscrew [Topology by Example, Partial-match space cell (hewitt-condensed-long-plank /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Hewitt's condensed connected
long-plank corkscrew”. With the compact-open topology inherited from C(X, X), are both composition
and inversion continuous on Homeo(X)? -/
def CompactOpenGroupHewittCondensedLongPlank : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.HewittCondensedLongPlank.Space

/-- Compact-open group operations on homeomorphisms of Hewitt condensation of the complete arc
space over Rudin’s Dowker space [Topology by Example, Partial-match space cell
(hewitt-condensed-rudin-arc / compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Hewitt
condensation of the complete arc space over Rudin’s Dowker space”. With the compact-open topology
inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupHewittCondensedRudinArc : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.HewittCondensedRudinArc

/-- Compact-open group operations on homeomorphisms of Hewitt TPD condensation over Rudin's
Bernstein space [Topology by Example, Partial-match space cell (hewitt-tpd-rudin-bernstein /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Hewitt TPD condensation over Rudin's
Bernstein space”. With the compact-open topology inherited from C(X, X), are both composition and
inversion continuous on Homeo(X)? -/
def CompactOpenGroupHewittTpdRudinBernstein : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.HewittTPDRudinBernstein.Space

/-- Compact-open group operations on homeomorphisms of High-dimensional dispersion Polish space
[Topology by Example, Partial-match space cell (high-dim-dispersion-polish-space /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “High-dimensional dispersion Polish
space”. With the compact-open topology inherited from C(X, X), are both composition and inversion
continuous on Homeo(X)? -/
def CompactOpenGroupHighDimDispersionPolishSpace : Prop :=
  TopologyByExample.CompactOpenHomeoGroup
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space

/-- Compact-open group operations on homeomorphisms of Infinite broom [Topology by Example,
Partial-match space cell (infinite-broom / compact-open-homeo-group); Type A (ZFC)]. Let X be the
space “Infinite broom”. With the compact-open topology inherited from C(X, X), are both
composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupInfiniteBroom : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.InfiniteBroom

/-- Compact-open group operations on homeomorphisms of Plane with rational pairs removed [Topology
by Example, Partial-match space cell (irrational-coordinate-plane / compact-open-homeo-group);
Type A (ZFC)]. Let X be the space “Plane with rational pairs removed”. With the compact-open
topology inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupIrrationalCoordinatePlane : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.IrrationalCoordinatePlane

/-- Compact-open group operations on homeomorphisms of Knaster–Kuratowski bouquet over Balogh’s
Dowker space [Topology by Example, Partial-match space cell (knaster-balogh-bouquet /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Knaster–Kuratowski bouquet over
Balogh’s Dowker space”. With the compact-open topology inherited from C(X, X), are both
composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupKnasterBaloghBouquet : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Balogh.Bouquet

/-- Compact-open group operations on homeomorphisms of Knaster–Kuratowski bouquet over Bing’s
Example H [Topology by Example, Partial-match space cell (knaster-bing-h-bouquet /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Knaster–Kuratowski bouquet over
Bing’s Example H”. With the compact-open topology inherited from C(X, X), are both composition and
inversion continuous on Homeo(X)? -/
def CompactOpenGroupKnasterBingHBouquet : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.KnasterBingHBouquet

/-- Compact-open group operations on homeomorphisms of Knaster–Kuratowski bouquet over the deleted
Tychonoff corkscrew [Topology by Example, Partial-match space cell
(knaster-deleted-corkscrew-bouquet / compact-open-homeo-group); Type A (ZFC)]. Let X be the space
“Knaster–Kuratowski bouquet over the deleted Tychonoff corkscrew”. With the compact-open topology
inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupKnasterDeletedCorkscrewBouquet : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.KnasterDeletedCorkscrewBouquet

/-- Compact-open group operations on homeomorphisms of Knaster–Kuratowski bouquet over the deleted
Tychonoff plank [Topology by Example, Partial-match space cell (knaster-deleted-plank-bouquet /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Knaster–Kuratowski bouquet over the
deleted Tychonoff plank”. With the compact-open topology inherited from C(X, X), are both
composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupKnasterDeletedPlankBouquet : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.KnasterDeletedPlankBouquet

/-- Compact-open group operations on homeomorphisms of Knaster–Kuratowski fan [Topology by
Example, Partial-match space cell (knaster-kuratowski-fan / compact-open-homeo-group); Type A
(ZFC)]. Let X be the space “Knaster–Kuratowski fan”. With the compact-open topology inherited from
C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupKnasterKuratowskiFan : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.KnasterKuratowskiFan

/-- Compact-open group operations on homeomorphisms of Knaster–Kuratowski bouquet over the first
uncountable ordinal [Topology by Example, Partial-match space cell (knaster-omega-one-bouquet /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Knaster–Kuratowski bouquet over the
first uncountable ordinal”. With the compact-open topology inherited from C(X, X), are both
composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupKnasterOmegaOneBouquet : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.KnasterOmegaOneBouquet

/-- Compact-open group operations on homeomorphisms of Knaster–Kuratowski bouquet over $[0,
\omega_1]$ [Topology by Example, Partial-match space cell (knaster-omega-one-plus-one-bouquet /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Knaster–Kuratowski bouquet over $[0,
\omega_1]$”. With the compact-open topology inherited from C(X, X), are both composition and
inversion continuous on Homeo(X)? -/
def CompactOpenGroupKnasterOmegaOnePlusOneBouquet : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.KnasterOmegaOnePlusOneBouquet

/-- Compact-open group operations on homeomorphisms of Knaster–Kuratowski bouquet over $\omega_1
\sqcup T$ [Topology by Example, Partial-match space cell (knaster-omega-one-tychonoff-bouquet /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Knaster–Kuratowski bouquet over
$\omega_1 \sqcup T$”. With the compact-open topology inherited from C(X, X), are both composition
and inversion continuous on Homeo(X)? -/
def CompactOpenGroupKnasterOmegaOneTychonoffBouquet : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.KnasterOmegaOneTychonoffBouquet

/-- Compact-open group operations on homeomorphisms of Knaster–Kuratowski bouquet over Rudin’s
Dowker space [Topology by Example, Partial-match space cell (knaster-rudin-bouquet /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Knaster–Kuratowski bouquet over
Rudin’s Dowker space”. With the compact-open topology inherited from C(X, X), are both composition
and inversion continuous on Homeo(X)? -/
def CompactOpenGroupKnasterRudinBouquet : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.KnasterRudinBouquet

/-- Compact-open group operations on homeomorphisms of Knaster–Kuratowski bouquet over the
Tychonoff corkscrew [Topology by Example, Partial-match space cell
(knaster-tychonoff-corkscrew-bouquet / compact-open-homeo-group); Type A (ZFC)]. Let X be the
space “Knaster–Kuratowski bouquet over the Tychonoff corkscrew”. With the compact-open topology
inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupKnasterTychonoffCorkscrewBouquet : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.KnasterTychonoffCorkscrewBouquet

/-- Compact-open group operations on homeomorphisms of Knaster–Kuratowski bouquet over the
Tychonoff plank [Topology by Example, Partial-match space cell (knaster-tychonoff-plank-bouquet /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Knaster–Kuratowski bouquet over the
Tychonoff plank”. With the compact-open topology inherited from C(X, X), are both composition and
inversion continuous on Homeo(X)? -/
def CompactOpenGroupKnasterTychonoffPlankBouquet : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.KnasterTychonoffPlankBouquet

/-- Compact-open group operations on homeomorphisms of Kulesza's space [Topology by Example,
Partial-match space cell (kulesza-space / compact-open-homeo-group); Type A (ZFC)]. Let X be the
space “Kulesza's space”. With the compact-open topology inherited from C(X, X), are both
composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupKuleszaSpace : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace

/-- Compact-open group operations on homeomorphisms of Lexicographic Dowker cone [Topology by
Example, Partial-match space cell (lexicographic-dowker-cone / compact-open-homeo-group); Type A
(ZFC)]. Let X be the space “Lexicographic Dowker cone”. With the compact-open topology inherited
from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupLexicographicDowkerCone : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.LexicographicDowkerCone

/-- Compact-open group operations on homeomorphisms of Nested angles [Topology by Example,
Partial-match space cell (nested-angles / compact-open-homeo-group); Type A (ZFC)]. Let X be the
space “Nested angles”. With the compact-open topology inherited from C(X, X), are both composition
and inversion continuous on Homeo(X)? -/
def CompactOpenGroupNestedAngles : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.NestedAngles

/-- Compact-open group operations on homeomorphisms of Niemytzki plane [Topology by Example,
Partial-match space cell (niemytzki-plane / compact-open-homeo-group); Type A (ZFC)]. Let X be the
space “Niemytzki plane”. With the compact-open topology inherited from C(X, X), are both
composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupNiemytzkiPlane : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Niemytzki

/-- Compact-open group operations on homeomorphisms of Novak space [Topology by Example,
Partial-match space cell (novak-space / compact-open-homeo-group); Type A (ZFC)]. Let X be the
space “Novak space”. With the compact-open topology inherited from C(X, X), are both composition
and inversion continuous on Homeo(X)? -/
def CompactOpenGroupNovakSpace : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.NovakSpace.Carrier

/-- Compact-open group operations on homeomorphisms of Punctured Knaster–Kuratowski fan [Topology
by Example, Partial-match space cell (punctured-knaster-kuratowski-fan /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Punctured Knaster–Kuratowski fan”.
With the compact-open topology inherited from C(X, X), are both composition and inversion
continuous on Homeo(X)? -/
def CompactOpenGroupPuncturedKnasterKuratowskiFan : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.PuncturedKnasterKuratowskiFan

/-- Compact-open group operations on homeomorphisms of Radial interval topology [Topology by
Example, Partial-match space cell (radial-interval / compact-open-homeo-group); Type A (ZFC)]. Let
X be the space “Radial interval topology”. With the compact-open topology inherited from C(X, X),
are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupRadialInterval : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RadialInterval

/-- Compact-open group operations on homeomorphisms of Rational tangent disc topology [Topology by
Example, Partial-match space cell (rational-tangent-disc / compact-open-homeo-group); Type A
(ZFC)]. Let X be the space “Rational tangent disc topology”. With the compact-open topology
inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupRationalTangentDisc : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RationalTangentDisc

/-- Compact-open group operations on homeomorphisms of Rubin-Schori-Walsh space [Topology by
Example, Partial-match space cell (rsw-space / compact-open-homeo-group); Type A (ZFC)]. Let X be
the space “Rubin-Schori-Walsh space”. With the compact-open topology inherited from C(X, X), are
both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupRswSpace : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RSWSpace

/-- Compact-open group operations on homeomorphisms of Rudin’s Dowker space [Topology by Example,
Partial-match space cell (rudin-dowker-space / compact-open-homeo-group); Type A (ZFC)]. Let X be
the space “Rudin’s Dowker space”. With the compact-open topology inherited from C(X, X), are both
composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupRudinDowkerSpace : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RudinDowker.Space

/-- Compact-open group operations on homeomorphisms of Rudin’s realcompactification [Topology by
Example, Partial-match space cell (rudin-realcompactification / compact-open-homeo-group); Type A
(ZFC)]. Let X be the space “Rudin’s realcompactification”. With the compact-open topology
inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupRudinRealcompactification : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RudinRealcompactification.Space

/-- Compact-open group operations on homeomorphisms of Sequentially compact Tychonoff corkscrew
[Topology by Example, Partial-match space cell (seq-compact-tychonoff-corkscrew /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Sequentially compact Tychonoff
corkscrew”. With the compact-open topology inherited from C(X, X), are both composition and
inversion continuous on Homeo(X)? -/
def CompactOpenGroupSeqCompactTychonoffCorkscrew : Prop :=
  TopologyByExample.CompactOpenHomeoGroup
    TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew

/-- Compact-open group operations on homeomorphisms of Topologist's sine curve [Topology by
Example, Partial-match space cell (topologists-sine-curve / compact-open-homeo-group); Type A
(ZFC)]. Let X be the space “Topologist's sine curve”. With the compact-open topology inherited
from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupTopologistsSineCurve : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.TopologistsSineCurve

/-- Compact-open group operations on homeomorphisms of Complete Bernstein space over the Tychonoff
corkscrew [Topology by Example, Partial-match space cell (tychonoff-corkscrew-bernstein-space /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Complete Bernstein space over the
Tychonoff corkscrew”. With the compact-open topology inherited from C(X, X), are both composition
and inversion continuous on Homeo(X)? -/
def CompactOpenGroupTychonoffCorkscrewBernsteinSpace : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.TychonoffCorkscrewBernsteinSpace

/-- Compact-open group operations on homeomorphisms of Ultrafilter corkscrew tree over Rudin’s
Dowker space [Topology by Example, Partial-match space cell (ultrafilter-corkscrew-tree-rudin /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Ultrafilter corkscrew tree over
Rudin’s Dowker space”. With the compact-open topology inherited from C(X, X), are both composition
and inversion continuous on Homeo(X)? -/
def CompactOpenGroupUltrafilterCorkscrewTreeRudin : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.UltrafilterCorkscrewTreeRudin

/-- Compact-open group operations on homeomorphisms of Ultrafilter corkscrew tree [Topology by
Example, Partial-match space cell (ultrafilter-corkscrew-tree-unit / compact-open-homeo-group);
Type A (ZFC)]. Let X be the space “Ultrafilter corkscrew tree”. With the compact-open topology
inherited from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupUltrafilterCorkscrewTreeUnit : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.UltrafilterCorkscrewTreeUnit

/-- Compact-open group operations on homeomorphisms of Uniform cone over the Tychonoff corkscrew
[Topology by Example, Partial-match space cell (uniform-corkscrew-cone /
compact-open-homeo-group); Type A (ZFC)]. Let X be the space “Uniform cone over the Tychonoff
corkscrew”. With the compact-open topology inherited from C(X, X), are both composition and
inversion continuous on Homeo(X)? -/
def CompactOpenGroupUniformCorkscrewCone : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.UniformConeCorkscrew.Space

/-- Compact-open group operations on homeomorphisms of Wheel with detached spokes [Topology by
Example, Partial-match space cell (wheel-detached-spokes / compact-open-homeo-group); Type A
(ZFC)]. Let X be the space “Wheel with detached spokes”. With the compact-open topology inherited
from C(X, X), are both composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupWheelDetachedSpokes : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.WheelDetachedSpokes

/-- Compact-open group operations on homeomorphisms of Wheel without its hub [Topology by Example,
Partial-match space cell (wheel-without-hub / compact-open-homeo-group); Type A (ZFC)]. Let X be
the space “Wheel without its hub”. With the compact-open topology inherited from C(X, X), are both
composition and inversion continuous on Homeo(X)? -/
def CompactOpenGroupWheelWithoutHub : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.WheelWithoutHub

end TopologyByExample.OpenProblems.CompactOpenQuestions
