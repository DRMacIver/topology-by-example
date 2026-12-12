/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import Mathlib.Topology.Homeomorph.TransferInstance
public import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessCore
import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessShared00
import TopologyByExample.Slices.CompactConnectedCWComplexes.WitnessShared02
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CWGraphManifoldSticks
public import TopologyByExample.Spaces.CWGraphProducts
public import TopologyByExample.Spaces.CWKleinProducts
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWSuspendedWild
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsStick
import TopologyByExample.Spaces.CWThetaProductsSurface
public import TopologyByExample.Spaces.CWThetaProductsTubes
import TopologyByExample.Spaces.CWWild
import TopologyByExample.Spaces.CWWildCylinder
import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.CWWildProfiles
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HurewiczCubeSimplex
import TopologyByExample.Theorems.HurewiczSingKan
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KanHomotopyAbelian
import TopologyByExample.Theorems.KanHomotopyGroup
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 02 for explicit study spaces.

The generator was written by Codex (OpenAI's AI model), Gemini (Google's AI model) and
Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it
and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
open Set Filter Topology Cardinal
set_option maxRecDepth 20000
-- The shared proof engine clears local hypotheses also in cases where none remain.
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
-- Per-command style linters for hand-written source are a large share of these modules' cost.
set_option linter.dupNamespace false
set_option linter.unnecessarySeqFocus false
set_option linter.style.docString false
set_option linter.style.nameCheck false
set_option linter.internalConstructors false
set_option linter.tacticAnalysis false
set_option linter.overlappingInstances false
set_option linter.concreteInstances false
set_option linter.unusedDecidableInType false
set_option linter.unusedFintypeInType false
set_option linter.style.whitespace false
@[expose] public section
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
open TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses.Core
private noncomputable abbrev sp0 := Circle × TopologyByExample.TailedFigureEight
private theorem fact0 : ¬(ContractibleSpace (sp0)) :=
  propLogic12 _ _ _ Shared02.fact21 («conditional_rule.product-contractible» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact1 : ¬(SimplyConnectedSpace (sp0)) :=
  propLogic12 _ _ _ Shared02.fact47 («conditional_rule.product-simply-connected» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact2 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.TailedFigureEight) := TopologyByExample.TailedFigureEight.not_abelianFundamentalGroupSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty Circle := by
  have h6 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h6
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4 : Nonempty TopologyByExample.TailedFigureEight := by
  have h8 : Nonempty TopologyByExample.TailedFigureEight := inferInstance
  exact h8
private theorem fact5 : ¬(TopologyByExample.AbelianFundamentalGroupSpace (sp0)) :=
  have _h7 : Nonempty Circle := condition3
  have _h9 : Nonempty TopologyByExample.TailedFigureEight := condition4
  propLogic10 _ _ _ fact2 («conditional_rule.product-abelian-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact6 : ¬(TopologyByExample.FiniteFundamentalGroupSpace (sp0)) :=
  have _h12 : Nonempty Circle := condition3
  have _h13 : Nonempty TopologyByExample.TailedFigureEight := condition4
  propLogic12 _ _ _ Shared02.fact32 («conditional_rule.product-finite-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact7 : TopologyByExample.CWComplexSpace TopologyByExample.TailedFigureEight := TopologyByExample.TailedFigureEight.cwComplexSpace
private theorem fact8 : PreconnectedSpace TopologyByExample.TailedFigureEight := TopologyByExample.TailedFigureEight.preconnectedSpace
private theorem fact9 : CompactSpace TopologyByExample.TailedFigureEight := TopologyByExample.TailedFigureEight.compactSpace
private theorem fact10 : TopologyByExample.DimAtMostOneSpace TopologyByExample.TailedFigureEight := TopologyByExample.TailedFigureEight.dimAtMostOneSpace
private theorem fact11 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.TailedFigureEight :=
  propLogic22 _ _ _ _ _ fact7 fact8 fact9 fact10 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-torsion-free-pi1» (X := (TopologyByExample.TailedFigureEight)))
private theorem fact12 : TopologyByExample.TorsionFreeFundamentalGroupSpace (sp0) :=
  have _h18 : Nonempty Circle := condition3
  have _h19 : Nonempty TopologyByExample.TailedFigureEight := condition4
  propLogic9 _ _ _ Shared02.fact85 fact11 («conditional_rule.product-torsion-free-fundamental-group» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact13 : TopologyByExample.AsphericalSpace TopologyByExample.TailedFigureEight :=
  propLogic30 _ _ _ _ _ fact7 fact8 fact9 fact10 (fun _ _ _ _ ↦ «conditional_rule.cw-compact-connected-dim1-implies-aspherical» (X := (TopologyByExample.TailedFigureEight)))
private theorem fact14 : TopologyByExample.AsphericalSpace (sp0) :=
  have _h24 : Nonempty Circle := condition3
  have _h25 : Nonempty TopologyByExample.TailedFigureEight := condition4
  propLogic9 _ _ _ Shared00.fact7 fact13 («conditional_rule.product-aspherical» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact15 : TopologyByExample.PathPreconnectedSpace TopologyByExample.TailedFigureEight :=
  propLogic7 _ _ _ fact7 fact8 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.TailedFigureEight)))
private theorem fact16 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.TailedFigureEight) :=
  propLogic18 _ _ _ fact15 fact2 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.TailedFigureEight)))
private theorem fact17 : ¬(TopologyByExample.AdmitsHSpaceStructure (sp0)) :=
  propLogic10 _ _ _ fact16 («conditional_rule.product-h-space» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact18 : ¬(TopologyByExample.TrivialFirstHomologySpace (sp0)) := TopologyByExample.TailedFigureEight.circle_not_trivialFirstHomology
private theorem fact19 : ¬(TopologyByExample.AcyclicSpace (sp0)) :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (sp0)))
private theorem fact20 : TopologyByExample.EulerCharacteristicZeroSpace (sp0) := TopologyByExample.TailedFigureEight.circle_eulerCharacteristicZero
private theorem fact21 : ¬(TopologyByExample.RationallyAcyclicSpace (sp0)) :=
  propLogic8 _ _ fact20 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (sp0)))
private theorem fact22 : TopologyByExample.TorsionFreeHomologySpace (sp0) := TopologyByExample.TailedFigureEight.circle_torsionFreeHomology
private theorem fact23 : ¬(TopologyByExample.FixedPointProperty (sp0)) :=
  propLogic16 _ _ _ Shared02.fact41 («conditional_rule.product-not-fixed-point-property-clauses» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact24 : ¬(Subsingleton (sp0)) :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.subsingleton-implies-trivial-first-homology» (X := (sp0)))
private theorem fact25 : ¬(TopologyByExample.DimAtMostOneSpace (sp0)) := TopologyByExample.TailedFigureEight.circle_not_dimAtMostOne
private theorem fact26 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := TopologyByExample.TailedFigureEight.circle_not_homogeneous
private theorem fact27 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (sp0)))
private theorem fact28 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.TailedFigureEight :=
  propLogic4 _ _ _ _ fact7 fact9 fact10 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.TailedFigureEight)))
private theorem fact29 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic11 _ _ _ Shared02.fact35 fact28 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact30 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  have _h48 : Nonempty Circle := condition3
  have _h49 : Nonempty TopologyByExample.TailedFigureEight := condition4
  propLogic16 _ _ _ Shared02.fact45 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact31 : TopologyByExample.CWComplexSpace (sp0) :=
  propLogic13 _ _ _ _ _ Shared02.fact23 fact7 Shared02.fact25 («conditional_rule.product-cw-complex-locally-compact» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact32 : PreconnectedSpace (sp0) :=
  propLogic11 _ _ _ Shared02.fact17 fact8 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact33 : CompactSpace (sp0) :=
  propLogic11 _ _ _ Shared02.fact14 fact9 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (TopologyByExample.TailedFigureEight)))
private theorem fact34 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphStick.Loops) := TopologyByExample.GraphStick.Loops.first
private theorem fact35 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphStick.Loops) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.GraphStick.Loops)))
private theorem fact36 : ¬(ContractibleSpace TopologyByExample.GraphStick.Loops) :=
  propLogic5 _ _ fact35 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.GraphStick.Loops)))
private theorem fact37 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphStick.Loops) := TopologyByExample.GraphStick.Loops.nonabelian
private theorem fact38 : ¬(SimplyConnectedSpace TopologyByExample.GraphStick.Loops) :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphStick.Loops)))
private theorem fact39 : TopologyByExample.CWComplexSpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.cw
private theorem fact40 : PreconnectedSpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.connected
private theorem fact41 : TopologyByExample.PathPreconnectedSpace TopologyByExample.GraphStick.Loops :=
  propLogic7 _ _ _ fact39 fact40 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.GraphStick.Loops)))
private theorem fact42 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.torsionFree
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition43 : Nonempty TopologyByExample.GraphStick.Loops := by
  have h66 : Nonempty TopologyByExample.GraphStick.Loops := inferInstance
  exact h66
private theorem fact44 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphStick.Loops) :=
  have _h67 : Nonempty TopologyByExample.GraphStick.Loops := condition43
  propLogic23 _ _ _ _ fact41 fact42 fact38 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.GraphStick.Loops)))
private theorem fact45 : TopologyByExample.AsphericalSpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.aspherical
private theorem fact46 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphStick.Loops) :=
  propLogic18 _ _ _ fact41 fact37 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.GraphStick.Loops)))
private theorem fact47 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.euler
private theorem fact48 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphStick.Loops) :=
  propLogic8 _ _ fact47 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.GraphStick.Loops)))
private theorem fact49 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.homology
private theorem fact50 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphStick.Loops) := TopologyByExample.GraphStick.Loops.noFpp
private theorem fact51 : ¬(Subsingleton TopologyByExample.GraphStick.Loops) :=
  have _h74 : Nonempty TopologyByExample.GraphStick.Loops := condition43
  propLogic5 _ _ fact50 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.GraphStick.Loops)))
private theorem fact52 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphStick.Loops) := TopologyByExample.GraphStick.Loops.dimension
private theorem fact53 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphStick.Loops) := TopologyByExample.GraphStick.Loops.nonhomogeneous
private theorem fact54 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.GraphStick.Loops) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.GraphStick.Loops)))
private theorem fact55 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphStick.Loops) :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.GraphStick.Loops)))
private theorem fact56 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.finitelyManyOrbits
private theorem fact57 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.hfpp
private theorem fact58 : CompactSpace TopologyByExample.GraphStick.Loops := TopologyByExample.GraphStick.Loops.compact
private theorem fact59 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.CircleSphereStick) := TopologyByExample.CircleSphereStick.notAspherical
private theorem fact60 : ¬(ContractibleSpace TopologyByExample.CircleSphereStick) :=
  propLogic5 _ _ fact59 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.CircleSphereStick)))
private theorem fact61 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CircleSphereStick) := TopologyByExample.CircleSphereStick.infiniteGroup
private theorem fact62 : ¬(SimplyConnectedSpace TopologyByExample.CircleSphereStick) :=
  propLogic5 _ _ fact61 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.CircleSphereStick)))
private theorem fact63 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.abelian
private theorem fact64 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.torsionFreeGroup
private theorem fact65 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CircleSphereStick) := TopologyByExample.CircleSphereStick.noHSpace
private theorem fact66 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.euler
private theorem fact67 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CircleSphereStick) :=
  propLogic8 _ _ fact66 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.CircleSphereStick)))
private theorem fact68 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.CircleSphereStick) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.CircleSphereStick)))
private theorem fact69 : TopologyByExample.CWComplexSpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.cw
private theorem fact70 : PreconnectedSpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.connected
private theorem fact71 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleSphereStick) := TopologyByExample.CircleSphereStick.noFpp
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition72 : Nonempty TopologyByExample.CircleSphereStick := by
  have h90 : Nonempty TopologyByExample.CircleSphereStick := inferInstance
  exact h90
private theorem fact73 : ¬(Subsingleton TopologyByExample.CircleSphereStick) :=
  have _h91 : Nonempty TopologyByExample.CircleSphereStick := condition72
  propLogic5 _ _ fact71 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.CircleSphereStick)))
private theorem fact74 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CircleSphereStick) :=
  propLogic17 _ _ _ _ _ _ fact69 fact70 fact63 fact73 fact62 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.CircleSphereStick)) (h5 := h5))
private theorem fact75 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.torsionFree
private theorem fact76 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CircleSphereStick) := TopologyByExample.CircleSphereStick.dimension
private theorem fact77 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CircleSphereStick) := TopologyByExample.CircleSphereStick.nonhomogeneous
private theorem fact78 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CircleSphereStick) :=
  propLogic2 _ _ fact65 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.CircleSphereStick)))
private theorem fact79 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.finitelyManyOrbits
private theorem fact80 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.hfpp
private theorem fact81 : CompactSpace TopologyByExample.CircleSphereStick := TopologyByExample.CircleSphereStick.compact
private theorem fact82 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WLoops) := TopologyByExample.Wild.WLoops.first
private theorem fact83 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WLoops) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.Wild.WLoops)))
private theorem fact84 : ¬(ContractibleSpace TopologyByExample.Wild.WLoops) :=
  propLogic5 _ _ fact83 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.Wild.WLoops)))
private theorem fact85 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WLoops) := TopologyByExample.Wild.WLoops.abelian
private theorem fact86 : ¬(SimplyConnectedSpace TopologyByExample.Wild.WLoops) :=
  propLogic5 _ _ fact85 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WLoops)))
private theorem fact87 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.cw
private theorem fact88 : PreconnectedSpace TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.connected
private theorem fact89 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.WLoops :=
  propLogic7 _ _ _ fact87 fact88 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.WLoops)))
private theorem fact90 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition91 : Nonempty TopologyByExample.Wild.WLoops := by
  have h105 : Nonempty TopologyByExample.Wild.WLoops := inferInstance
  exact h105
private theorem fact92 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WLoops) :=
  have _h106 : Nonempty TopologyByExample.Wild.WLoops := condition91
  propLogic23 _ _ _ _ fact89 fact90 fact86 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.Wild.WLoops)))
private theorem fact93 : TopologyByExample.AsphericalSpace TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.asph
private theorem fact94 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WLoops) :=
  propLogic18 _ _ _ fact89 fact85 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.WLoops)))
private theorem fact95 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.euler
private theorem fact96 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WLoops) :=
  propLogic8 _ _ fact95 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.WLoops)))
private theorem fact97 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.hom
private theorem fact98 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WLoops) := TopologyByExample.Wild.WLoops.fpp
private theorem fact99 : ¬(Subsingleton TopologyByExample.Wild.WLoops) :=
  have _h113 : Nonempty TopologyByExample.Wild.WLoops := condition91
  propLogic5 _ _ fact98 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Wild.WLoops)))
private theorem fact100 : CompactSpace TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.compact
private theorem fact101 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WLoops) := TopologyByExample.Wild.WLoops.orbits
private theorem fact102 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WLoops) :=
  propLogic25 _ _ _ _ fact87 fact100 fact101 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WLoops)))
private theorem fact103 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WLoops) :=
  propLogic5 _ _ fact101 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.WLoops)))
private theorem fact104 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WLoops := TopologyByExample.Wild.WLoops.hfpp
private theorem fact105 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WLoops) :=
  propLogic33 _ _ _ fact104 fact99 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Wild.WLoops)))
private theorem fact106 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTube) := TopologyByExample.Wild.PTube.asph
private theorem fact107 : ¬(ContractibleSpace TopologyByExample.Wild.PTube) :=
  propLogic5 _ _ fact106 (fun _ ↦ «conditional_rule.contractible-implies-aspherical» (X := (TopologyByExample.Wild.PTube)))
private theorem fact108 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTube) := TopologyByExample.Wild.PTube.finite
private theorem fact109 : ¬(SimplyConnectedSpace TopologyByExample.Wild.PTube) :=
  propLogic5 _ _ fact108 (fun _ ↦ «conditional_rule.simply-connected-implies-finite-fundamental-group» (X := (TopologyByExample.Wild.PTube)))
private theorem fact110 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTube := TopologyByExample.Wild.PTube.abelian
private theorem fact111 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTube := TopologyByExample.Wild.PTube.torsion
private theorem fact112 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTube) := TopologyByExample.Wild.PTube.hspace
private theorem fact113 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTube := TopologyByExample.Wild.PTube.euler
private theorem fact114 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTube) :=
  propLogic8 _ _ fact113 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PTube)))
private theorem fact115 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTube) :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.acyclic-implies-rationally-acyclic» (X := (TopologyByExample.Wild.PTube)))
private theorem fact116 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTube := TopologyByExample.Wild.PTube.cw
private theorem fact117 : PreconnectedSpace TopologyByExample.Wild.PTube := TopologyByExample.Wild.PTube.connected
private theorem fact118 : ¬(Subsingleton TopologyByExample.Wild.PTube) :=
  propLogic5 _ _ fact106 (fun _ ↦ «conditional_rule.subsingleton-implies-aspherical» (X := (TopologyByExample.Wild.PTube)))
private theorem fact119 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTube) :=
  propLogic17 _ _ _ _ _ _ fact116 fact117 fact110 fact118 fact109 (fun _ _ _ _ h5 ↦ «conditional_rule.cw-connected-abelian-pi1-trivial-h1-not-subsingleton-implies-simply-connected» (X := (TopologyByExample.Wild.PTube)) (h5 := h5))
private theorem fact120 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTube := TopologyByExample.Wild.PTube.hom
private theorem fact121 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTube) := TopologyByExample.Wild.PTube.hfpp
private theorem fact122 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTube) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PTube)))
private theorem fact123 : CompactSpace TopologyByExample.Wild.PTube := TopologyByExample.Wild.PTube.compact
private theorem fact124 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTube) := TopologyByExample.Wild.PTube.orbits
private theorem fact125 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTube) :=
  propLogic25 _ _ _ _ fact116 fact123 fact124 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTube)))
private theorem fact126 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTube) :=
  propLogic5 _ _ fact124 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PTube)))
private theorem fact127 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTube) :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.PTube)))
private theorem fact128 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PLoops) := TopologyByExample.Wild.PLoops.first
private theorem fact129 : ¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PLoops) :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.acyclic-implies-trivial-first-homology» (X := (TopologyByExample.Wild.PLoops)))
private theorem fact130 : ¬(ContractibleSpace TopologyByExample.Wild.PLoops) :=
  propLogic5 _ _ fact129 (fun _ ↦ «conditional_rule.contractible-implies-acyclic» (X := (TopologyByExample.Wild.PLoops)))
private theorem fact131 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PLoops) := TopologyByExample.Wild.PLoops.abelian
private theorem fact132 : ¬(SimplyConnectedSpace TopologyByExample.Wild.PLoops) :=
  propLogic5 _ _ fact131 (fun _ ↦ «conditional_rule.simply-connected-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PLoops)))
private theorem fact133 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PLoops := TopologyByExample.Wild.PLoops.cw
private theorem fact134 : PreconnectedSpace TopologyByExample.Wild.PLoops := TopologyByExample.Wild.PLoops.connected
private theorem fact135 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Wild.PLoops :=
  propLogic7 _ _ _ fact133 fact134 (fun _ _ ↦ «conditional_rule.cw-complex-connected-implies-path-connected» (X := (TopologyByExample.Wild.PLoops)))
private theorem fact136 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PLoops := TopologyByExample.Wild.PLoops.torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition137 : Nonempty TopologyByExample.Wild.PLoops := by
  have h150 : Nonempty TopologyByExample.Wild.PLoops := inferInstance
  exact h150
private theorem fact138 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PLoops) :=
  have _h151 : Nonempty TopologyByExample.Wild.PLoops := condition137
  propLogic23 _ _ _ _ fact135 fact136 fact132 (fun _ _ _ ↦ «conditional_rule.path-connected-finite-torsion-free-pi1-implies-simply-connected» (X := (TopologyByExample.Wild.PLoops)))
private theorem fact139 : TopologyByExample.AsphericalSpace TopologyByExample.Wild.PLoops := TopologyByExample.Wild.PLoops.asph
private theorem fact140 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PLoops) :=
  propLogic18 _ _ _ fact135 fact131 (fun _ _ ↦ «conditional_rule.path-connected-h-space-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PLoops)))
private theorem fact141 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PLoops := TopologyByExample.Wild.PLoops.euler
private theorem fact142 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PLoops) :=
  propLogic8 _ _ fact141 (fun _ ↦ «conditional_rule.rationally-acyclic-implies-not-euler-characteristic-zero» (X := (TopologyByExample.Wild.PLoops)))
private theorem fact143 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PLoops := TopologyByExample.Wild.PLoops.hom
private theorem fact144 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PLoops) := TopologyByExample.Wild.PLoops.hfpp
private theorem fact145 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PLoops) :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.Wild.PLoops)))
private theorem fact146 : ¬(Subsingleton TopologyByExample.Wild.PLoops) :=
  propLogic5 _ _ fact131 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-fundamental-group» (X := (TopologyByExample.Wild.PLoops)))
private theorem fact147 : CompactSpace TopologyByExample.Wild.PLoops := TopologyByExample.Wild.PLoops.compact
private theorem fact148 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PLoops) := TopologyByExample.Wild.PLoops.orbits
private theorem fact149 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PLoops) :=
  propLogic25 _ _ _ _ fact133 fact147 fact148 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PLoops)))
private theorem fact150 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PLoops) :=
  propLogic5 _ _ fact148 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Wild.PLoops)))
private theorem fact151 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PLoops) :=
  propLogic2 _ _ fact140 (fun _ ↦ «conditional_rule.admits-group-implies-h-space» (X := (TopologyByExample.Wild.PLoops)))
-- 0000110000110000010: circle-cross-tailed-figure-eight
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (¬(ContractibleSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(SimplyConnectedSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace (Circle × TopologyByExample.TailedFigureEight)) ∧ (TopologyByExample.AsphericalSpace (Circle × TopologyByExample.TailedFigureEight)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.AcyclicSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (TopologyByExample.TorsionFreeHomologySpace (Circle × TopologyByExample.TailedFigureEight)) ∧ (TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.TailedFigureEight)) ∧ (¬(TopologyByExample.FixedPointProperty (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(Subsingleton (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.DimAtMostOneSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.HomogeneousSpace (Circle × TopologyByExample.TailedFigureEight))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Circle × TopologyByExample.TailedFigureEight))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Circle × TopologyByExample.TailedFigureEight)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × TopologyByExample.TailedFigureEight))) := ⟨fact0, fact1, fact5, fact6, fact12, fact14, fact17, fact19, fact21, fact18, fact22, fact20, fact23, fact24, fact25, fact26, fact27, fact29, fact30⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow (Circle × TopologyByExample.TailedFigureEight) = (fun i ↦ (134192 : Nat).testBit i.val) :=
  Core.mk_realises 134192 (dec_false fact0) (dec_false fact1) (dec_false fact5) (dec_false fact6) (dec_true fact12) (dec_true fact14) (dec_false fact17) (dec_false fact19) (dec_false fact21) (dec_false fact18) (dec_true fact22) (dec_true fact20) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact29) (dec_false fact30)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (134192 : Nat).testBit i.val) := by
  first
  | exact ⟨(Circle × TopologyByExample.TailedFigureEight), inferInstance, ⟨fact31, fact32, fact33⟩, realises20⟩
  | let smallEquiv := (equivShrink.{0} (Circle × TopologyByExample.TailedFigureEight)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (Circle × TopologyByExample.TailedFigureEight), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact31), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact32), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact33)⟩, Core.mk_realises 134192 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact0)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact1)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact5)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact6)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact12)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact14)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact17)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact19)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact21)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact18)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact22)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact20)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact23)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact24)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact25)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact26)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact27)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact29)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact30))⟩
-- 0000110000110000011: circle-cross-tailed-figure-eight-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(ContractibleSpace TopologyByExample.GraphStick.Loops)) ∧ (¬(SimplyConnectedSpace TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphStick.Loops)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphStick.Loops) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.GraphStick.Loops) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphStick.Loops)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphStick.Loops) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphStick.Loops) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphStick.Loops)) ∧ (¬(Subsingleton TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphStick.Loops)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.GraphStick.Loops)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphStick.Loops) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphStick.Loops) := ⟨fact36, fact38, fact37, fact44, fact42, fact45, fact46, fact35, fact48, fact34, fact49, fact47, fact50, fact51, fact52, fact53, fact55, fact56, fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow (TopologyByExample.GraphStick.Loops) = (fun i ↦ (396336 : Nat).testBit i.val) :=
  Core.mk_realises 396336 (dec_false fact36) (dec_false fact38) (dec_false fact37) (dec_false fact44) (dec_true fact42) (dec_true fact45) (dec_false fact46) (dec_false fact35) (dec_false fact48) (dec_false fact34) (dec_true fact49) (dec_true fact47) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact55) (dec_true fact56) (dec_true fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (396336 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.GraphStick.Loops), inferInstance, ⟨fact39, fact40, fact58⟩, realises21⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.GraphStick.Loops)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.GraphStick.Loops), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact39), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact40), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact58)⟩, Core.mk_realises 396336 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact36)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact38)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact37)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact44)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact42)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact45)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact46)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact35)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact48)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact34)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact49)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact47)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact50)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact51)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact52)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact53)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact55)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact56)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact57))⟩
-- 0010100000110000011: circle-cross-sphere-stick
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(ContractibleSpace TopologyByExample.CircleSphereStick)) ∧ (¬(SimplyConnectedSpace TopologyByExample.CircleSphereStick)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CircleSphereStick) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CircleSphereStick)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CircleSphereStick) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.CircleSphereStick)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CircleSphereStick)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.CircleSphereStick)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CircleSphereStick)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CircleSphereStick)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CircleSphereStick) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CircleSphereStick) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleSphereStick)) ∧ (¬(Subsingleton TopologyByExample.CircleSphereStick)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CircleSphereStick)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.CircleSphereStick)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CircleSphereStick)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CircleSphereStick) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CircleSphereStick) := ⟨fact60, fact62, fact63, fact61, fact64, fact59, fact65, fact68, fact67, fact74, fact75, fact66, fact71, fact73, fact76, fact77, fact78, fact79, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow (TopologyByExample.CircleSphereStick) = (fun i ↦ (396308 : Nat).testBit i.val) :=
  Core.mk_realises 396308 (dec_false fact60) (dec_false fact62) (dec_true fact63) (dec_false fact61) (dec_true fact64) (dec_false fact59) (dec_false fact65) (dec_false fact68) (dec_false fact67) (dec_false fact74) (dec_true fact75) (dec_true fact66) (dec_false fact71) (dec_false fact73) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_true fact79) (dec_true fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (396308 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.CircleSphereStick), inferInstance, ⟨fact69, fact70, fact81⟩, realises29⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.CircleSphereStick)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.CircleSphereStick), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact69), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact70), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact81)⟩, Core.mk_realises 396308 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact60)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact62)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact63)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact61)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact64)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact59)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact65)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact68)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact67)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact74)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact75)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact66)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact71)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact73)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact76)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact77)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact78)) (dec_true ((TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph).mpr fact79)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact80))⟩
-- 0000110000110000001: circle-cross-tailed-figure-eight-oscillating-wedge
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(ContractibleSpace TopologyByExample.Wild.WLoops)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WLoops)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WLoops) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.Wild.WLoops) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WLoops)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WLoops) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WLoops) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WLoops)) ∧ (¬(Subsingleton TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.WLoops)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WLoops)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WLoops) := ⟨fact84, fact86, fact85, fact92, fact90, fact93, fact94, fact83, fact96, fact82, fact97, fact95, fact98, fact99, fact102, fact103, fact105, fact101, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow (TopologyByExample.Wild.WLoops) = (fun i ↦ (265264 : Nat).testBit i.val) :=
  Core.mk_realises 265264 (dec_false fact84) (dec_false fact86) (dec_false fact85) (dec_false fact92) (dec_true fact90) (dec_true fact93) (dec_false fact94) (dec_false fact83) (dec_false fact96) (dec_false fact82) (dec_true fact97) (dec_true fact95) (dec_false fact98) (dec_false fact99) (dec_false fact102) (dec_false fact103) (dec_false fact105) (dec_false fact101) (dec_true fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (265264 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.WLoops), inferInstance, ⟨fact87, fact88, fact100⟩, realises41⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.WLoops)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.WLoops), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact87), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact88), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact100)⟩, Core.mk_realises 265264 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact84)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact86)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact85)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact92)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact90)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact93)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact94)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact83)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact96)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact82)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact97)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact95)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact98)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact99)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact102)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact103)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact105)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact101)) (dec_true ((TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph).mpr fact104))⟩
-- 0010100000110000000: circle-cross-sphere-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(ContractibleSpace TopologyByExample.Wild.PTube)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PTube)) ∧ (TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PTube) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTube)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTube) ∧ (¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PTube)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTube) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTube) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PTube)) ∧ (¬(Subsingleton TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTube)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTube)) := ⟨fact107, fact109, fact110, fact108, fact111, fact106, fact112, fact115, fact114, fact119, fact120, fact113, fact122, fact118, fact125, fact126, fact127, fact124, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.Wild.PTube) = (fun i ↦ (3092 : Nat).testBit i.val) :=
  Core.mk_realises 3092 (dec_false fact107) (dec_false fact109) (dec_true fact110) (dec_false fact108) (dec_true fact111) (dec_false fact106) (dec_false fact112) (dec_false fact115) (dec_false fact114) (dec_false fact119) (dec_true fact120) (dec_true fact113) (dec_false fact122) (dec_false fact118) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact124) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3092 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PTube), inferInstance, ⟨fact116, fact117, fact123⟩, realises61⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PTube)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PTube), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact116), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact117), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact123)⟩, Core.mk_realises 3092 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact107)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact109)) (dec_true ((TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact110)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact108)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact111)) (dec_false ((not_congr (TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph)).mpr fact106)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact112)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact115)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact114)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact119)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact120)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact113)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact122)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact118)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact125)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact126)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact127)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact124)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact121))⟩
-- 0000110000110000000: circle-cross-tailed-figure-eight-paired-cylinders
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (¬(ContractibleSpace TopologyByExample.Wild.PLoops)) ∧ (¬(SimplyConnectedSpace TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PLoops)) ∧ (TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PLoops) ∧ (TopologyByExample.AsphericalSpace TopologyByExample.Wild.PLoops) ∧ (¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.AcyclicSpace TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.PLoops)) ∧ (TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PLoops) ∧ (TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PLoops) ∧ (¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.PLoops)) ∧ (¬(Subsingleton TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PLoops)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PLoops)) := ⟨fact130, fact132, fact131, fact138, fact136, fact139, fact140, fact129, fact142, fact128, fact143, fact141, fact145, fact146, fact149, fact150, fact151, fact148, fact144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow (TopologyByExample.Wild.PLoops) = (fun i ↦ (3120 : Nat).testBit i.val) :=
  Core.mk_realises 3120 (dec_false fact130) (dec_false fact132) (dec_false fact131) (dec_false fact138) (dec_true fact136) (dec_true fact139) (dec_false fact140) (dec_false fact129) (dec_false fact142) (dec_false fact128) (dec_true fact143) (dec_true fact141) (dec_false fact145) (dec_false fact146) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact148) (dec_false fact144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3120 : Nat).testBit i.val) := by
  first
  | exact ⟨(TopologyByExample.Wild.PLoops), inferInstance, ⟨fact133, fact134, fact147⟩, realises67⟩
  | let smallEquiv := (equivShrink.{0} (TopologyByExample.Wild.PLoops)).symm
    let := smallEquiv.topologicalSpace
    refine ⟨Shrink.{0} (TopologyByExample.Wild.PLoops), inferInstance, ?_⟩
    exact ⟨⟨((TopologyByExample.Homeomorph.cwComplexSpace_iff smallEquiv.homeomorph).mpr fact133), ((TopologyByExample.Homeomorph.preconnectedSpace_iff smallEquiv.homeomorph).mpr fact134), ((TopologyByExample.Homeomorph.compactSpace_iff smallEquiv.homeomorph).mpr fact147)⟩, Core.mk_realises 3120 (dec_false ((not_congr (TopologyByExample.Homeomorph.contractibleSpace_iff smallEquiv.homeomorph)).mpr fact130)) (dec_false ((not_congr (TopologyByExample.Homeomorph.simplyConnectedSpace_iff smallEquiv.homeomorph)).mpr fact132)) (dec_false ((not_congr (TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact131)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finiteFundamentalGroupSpace_iff smallEquiv.homeomorph)).mpr fact138)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeFundamentalGroupSpace_iff smallEquiv.homeomorph).mpr fact136)) (dec_true ((TopologyByExample.Homeomorph.asphericalSpace_iff smallEquiv.homeomorph).mpr fact139)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsHSpaceStructure_iff smallEquiv.homeomorph)).mpr fact140)) (dec_false ((not_congr (TopologyByExample.Homeomorph.acyclicSpace_iff smallEquiv.homeomorph)).mpr fact129)) (dec_false ((not_congr (TopologyByExample.Homeomorph.rationallyAcyclicSpace_iff smallEquiv.homeomorph)).mpr fact142)) (dec_false ((not_congr (TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff smallEquiv.homeomorph)).mpr fact128)) (dec_true ((TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff smallEquiv.homeomorph).mpr fact143)) (dec_true ((TopologyByExample.Homeomorph.eulerCharacteristicZeroSpace_iff smallEquiv.homeomorph).mpr fact141)) (dec_false ((not_congr (TopologyByExample.Homeomorph.fixedPointProperty_iff smallEquiv.homeomorph)).mpr fact145)) (dec_false ((not_congr (TopologyByExample.Homeomorph.subsingleton_iff smallEquiv.homeomorph)).mpr fact146)) (dec_false ((not_congr (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff smallEquiv.homeomorph)).mpr fact149)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homogeneousSpace_iff smallEquiv.homeomorph)).mpr fact150)) (dec_false ((not_congr (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff smallEquiv.homeomorph)).mpr fact151)) (dec_false ((not_congr (TopologyByExample.Homeomorph.finitelyManyOrbitsSpace_iff smallEquiv.homeomorph)).mpr fact148)) (dec_false ((not_congr (TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff smallEquiv.homeomorph)).mpr fact144))⟩
end TopologyByExample.Slices.CompactConnectedCWComplexes.Witnesses
