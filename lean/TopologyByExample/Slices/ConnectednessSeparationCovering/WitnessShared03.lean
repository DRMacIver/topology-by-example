/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.ConnectednessSeparationCovering.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CofiniteWithDiscreteTail
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterRudinBouquet
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RoyLattice
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.SolomonFamilies
public import TopologyByExample.Spaces.SolomonScattered
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SquareConeArcs
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared base-space witness facts (shard 03).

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
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared03
open TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Core
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
theorem fact1 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem fact2 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
theorem fact3 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact4 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact5 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem fact6 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact7 : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ _ fact1 fact6 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact8 : CompletelyRegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact9 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact10 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact11 : CountablyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact12 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact11 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact13 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact14 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact15 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact16 : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact17 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h24 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact18 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic5 _ _ fact5 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact19 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact20 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact21 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact20 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact22 : NormalSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ _ fact1 fact6 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact23 : ParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact24 : R0Space TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact25 : ¬(Subsingleton TopologyByExample.AlexandroffSquare) :=
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact26 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) :=
  propLogic23 _ _ _ fact0 fact25 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact27 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic16 _ _ _ fact8 fact19 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact28 : T0Space TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact29 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic17 _ _ _ fact10 fact15 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact30 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic16 _ _ _ fact9 fact25 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact31 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic5 _ _ fact29 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact32 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic18 _ _ _ fact24 fact19 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact33 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic17 _ _ _ fact10 fact19 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact34 : CompletelyNormalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact35 : ZeroDimensionalSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact36 : CompletelyRegularSpace TopologyByExample.Balogh.Space :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact37 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space) := TopologyByExample.Balogh.not_countablyMetacompactSpace
theorem fact38 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space) :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact39 : TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space := inferInstance
theorem fact40 : T0Space TopologyByExample.Balogh.Space :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Balogh.Space)))
theorem fact41 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Space :=
  propLogic3 _ _ _ fact36 fact40 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Space)))
theorem fact42 : NormalSpace TopologyByExample.Balogh.Space :=
  propLogic6 _ _ fact34 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Space)))
theorem fact43 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Space) :=
  propLogic5 _ _ fact38 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact44 : RegularSpace TopologyByExample.Balogh.Space :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Space)))
theorem fact45 : T2Space TopologyByExample.Balogh.Space := inferInstance
theorem fact46 : T1Space TopologyByExample.Balogh.Space :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Space)))
theorem fact47 : TotallyDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic13 _ _ _ fact39 fact46 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact48 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic6 _ _ fact47 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact49 : TotallySeparatedSpace TopologyByExample.Balogh.Space :=
  propLogic21 _ _ _ fact35 fact40 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Balogh.Space)))
theorem fact50 : T25Space TopologyByExample.Balogh.Space :=
  propLogic6 _ _ fact49 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Balogh.Space)))
theorem fact51 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact52 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact53 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact54 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h87 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic5 _ _ fact53 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact55 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic22 _ _ _ fact51 fact54 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact56 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact57 : ¬(BaireSpace TopologyByExample.BernsteinPlane.carrier) :=
  have _h92 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact58 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact59 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact60 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ fact57 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact61 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact62 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact63 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact64 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact65 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact66 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic9 _ _ _ fact64 fact65 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact67 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact68 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact69 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic9 _ _ _ fact66 fact68 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact70 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact71 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact72 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact71 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact73 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact74 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic20 _ _ _ fact73 fact58 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact75 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact76 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact77 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact78 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h127 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact79 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact80 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact81 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic46 _ _ _ _ _ fact79 fact66 fact80 fact74 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact82 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ fact59 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact83 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact84 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic4 _ _ _ fact51 fact75 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact85 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact86 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact87 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic24 _ _ _ fact77 fact54 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact88 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic17 _ _ _ fact70 fact75 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact89 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ fact88 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact90 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact91 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic17 _ _ _ fact83 fact58 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact92 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic17 _ _ _ fact70 fact82 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact93 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact94 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact95 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact96 : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly :=
  propLogic47 _ _ _ _ fact93 fact94 fact95 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.Butterfly)))
theorem fact97 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact98 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact99 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ _ fact95 fact98 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact100 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact101 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact102 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact103 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ _ fact101 fact102 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact104 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Butterfly)))
theorem fact105 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact106 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic21 _ _ _ fact93 fact105 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact107 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact108 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact109 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact110 : NormalSpace TopologyByExample.Butterfly :=
  propLogic21 _ _ _ fact93 fact109 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact111 : R0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact112 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic9 _ _ _ fact110 fact111 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact113 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact94 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact114 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact115 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Butterfly)))
theorem fact116 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact117 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact118 : T25Space TopologyByExample.Butterfly :=
  propLogic6 _ _ fact117 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact119 : T2Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact120 : T1Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
theorem fact121 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h194 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact122 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Butterfly) :=
  propLogic5 _ _ fact99 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Butterfly)))
theorem fact123 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact102 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact124 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic6 _ _ fact95 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact125 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact126 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic21 _ _ _ fact93 fact109 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact127 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Butterfly) :=
  propLogic15 _ _ _ fact95 fact98 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact128 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic18 _ _ _ fact111 fact123 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact129 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic23 _ _ _ fact110 fact128 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact130 : T0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact131 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic17 _ _ _ fact113 fact98 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact132 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic18 _ _ _ fact124 fact98 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact133 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic5 _ _ fact131 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact134 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic17 _ _ _ fact113 fact123 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact135 : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h223 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h223
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem fact136 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h225 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h226 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h225
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h226
  have h227 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h225
    let h_uncountable := h226
    exact (inferInstance))
  let : Infinite ℝ := h227
  (by
    let X := ℝ
    let h_continuum := h225
    let h_uncountable := h226
    let h_infinite := h227
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact137 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact138 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h232 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h233 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h232
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h233
  have h234 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h232
    let h_uncountable := h233
    exact (inferInstance))
  let : Infinite ℝ := h234
  (by
    let X := ℝ
    let h_continuum := h232
    let h_uncountable := h233
    let h_infinite := h234
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact139 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact138 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact140 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact141 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h241 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h242 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h241
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h242
  have h243 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h241
    let h_uncountable := h242
    exact (inferInstance))
  let : Infinite ℝ := h243
  (by
    let X := ℝ
    let h_continuum := h241
    let h_uncountable := h242
    let h_infinite := h243
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact142 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact141 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact143 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact144 : R0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (CofiniteTopology ℝ)))
theorem fact145 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h252 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h253 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h252
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h253
  (by
    let X := ℝ
    let h_continuum := h252
    let h_uncountable := h253
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact146 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic5 _ _ fact145 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact147 : ¬(IndiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact146 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact148 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic18 _ _ _ fact144 fact147 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (CofiniteTopology ℝ)))
theorem fact149 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic19 _ _ _ fact142 fact148 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℝ)))
theorem fact150 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact151 : T0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact152 : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogic5 _ _ fact138 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact153 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogic20 _ _ _ fact151 fact152 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact154 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact155 : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h268 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h269 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h268
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h269
  have h270 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h268
    let h_uncountable := h269
    exact (inferInstance))
  let : Infinite ℝ := h270
  (by
    let X := ℝ
    let h_continuum := h268
    let h_uncountable := h269
    let h_infinite := h270
    exact (inferInstance))
theorem fact156 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact137 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact157 : TopologyByExample.CountablyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact156 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact158 : TopologyByExample.CountablyMetacompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (CofiniteTopology ℝ)))
theorem fact159 : ¬(DiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact160 : ¬(TopologyByExample.FunctionallyHausdorffSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact161 : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have h283 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h284 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h283
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h284
  have h285 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h283
    let h_uncountable := h284
    exact (inferInstance))
  let : Infinite ℝ := h285
  have _h282 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h283
    let h_uncountable := h284
    let h_infinite := h285
    exact (inferInstance))
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact162 : ¬(TopologyByExample.HasDispersionPoint (CofiniteTopology ℝ)) :=
  propLogic5 _ _ fact136 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact163 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h290 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h290
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact164 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact165 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact163 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact166 : ParacompactSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact137 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact167 : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact135 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact168 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic17 _ _ _ fact156 fact145 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact169 : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogic5 _ _ fact136 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact170 : ¬(TopologyByExample.ScatteredSpace (CofiniteTopology ℝ)) :=
  propLogic23 _ _ _ fact135 fact169 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact171 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic17 _ _ _ fact155 fact169 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact172 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic16 _ _ _ fact167 fact169 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact173 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic5 _ _ fact138 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact174 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic16 _ _ _ fact151 fact173 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact175 : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.arcConnectedSpace
theorem fact176 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.locallyArcConnectedSpace
theorem fact177 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteWithDiscreteTail) := TopologyByExample.CofiniteWithDiscreteTail.not_countablyMetacompactSpace
theorem fact178 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact177 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact179 : ¬(TopologyByExample.FullyT4Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact178 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact180 : ¬(DiscreteTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact181 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic8 _ _ _ fact176 fact180 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact182 : ¬(CountablyCompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact178 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact183 : ¬(CompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact182 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact184 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact178 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact185 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact186 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact187 : PreirreducibleSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.preirreducibleSpace
theorem fact188 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic6 _ _ fact187 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact189 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact190 : T1Space TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.t1Space
theorem fact191 : ¬(∀ s : Set TopologyByExample.CofiniteWithDiscreteTail, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ _ fact190 fact182 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)) (h2 := h2))
theorem fact192 : ¬(NormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic11 _ _ _ fact189 fact191 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact193 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact192 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact194 : ¬(IndiscreteTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact195 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic22 _ _ _ fact188 fact194 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact196 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic6 _ _ fact175 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact197 : PreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact198 : ¬(Subsingleton TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact180 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact199 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic20 _ _ _ fact188 fact198 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact200 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteWithDiscreteTail :=
  have _h353 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := inferInstance
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact201 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact181 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact202 : LocallyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic6 _ _ fact187 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact203 : LocallyPathConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic6 _ _ fact176 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact204 : ¬(ParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact178 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact205 : ¬(RegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic17 _ _ _ fact187 fact194 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact206 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic15 _ _ _ fact176 fact180 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact207 : ¬(T2Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic17 _ _ _ fact187 fact198 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact208 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic17 _ _ _ fact197 fact180 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact209 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic18 _ _ _ fact203 fact180 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact210 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact208 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact211 : ¬(T25Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5 _ _ fact207 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact212 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic17 _ _ _ fact202 fact184 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact213 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
theorem fact214 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact213 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact215 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact216 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic6 _ _ fact215 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
theorem fact217 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic6 _ _ fact216 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact218 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact219 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic6 _ _ fact216 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact220 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact221 : T2Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact220 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
theorem fact222 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic9 _ _ _ fact219 fact221 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact223 : T1Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
theorem fact224 : R0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CompleteErdos)))
theorem fact225 : CompletelyRegularSpace TopologyByExample.CompleteErdos :=
  propLogic9 _ _ _ fact222 fact224 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact226 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact220 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact227 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
theorem fact228 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact229 : ¬(PreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic8 _ _ _ fact226 fact228 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact230 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact231 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact230 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact232 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact220 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.CompleteErdos)))
theorem fact233 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_hasIsolatedPoint
theorem fact234 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic11 _ _ _ fact226 fact228 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact235 : ¬(LocallyPathConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic5 _ _ fact234 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact236 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact235 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact237 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic5 _ _ fact229 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact238 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic6 _ _ fact216 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact239 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdos) :=
  propLogic24 _ _ _ fact216 fact227 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact240 : ¬(Subsingleton TopologyByExample.CompleteErdos) :=
  have _h425 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  propLogic5 _ _ fact233 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompleteErdos)))
theorem fact241 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic24 _ _ _ fact232 fact240 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CompleteErdos)))
theorem fact242 : T0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompleteErdos)))
theorem fact243 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic6 _ _ fact226 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact244 : T25Space TopologyByExample.CompleteErdos :=
  propLogic6 _ _ fact220 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CompleteErdos)))
theorem fact245 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact246 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact247 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic14 _ _ _ fact245 fact246 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact248 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact249 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact250 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact251 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact250 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact252 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic22 _ _ _ fact249 fact251 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact253 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic15 _ _ _ fact248 fact252 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact254 : ¬(CompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact253 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact255 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact256 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic19 _ _ _ fact255 fact250 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact257 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact248 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact258 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic18 _ _ _ fact257 fact251 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact259 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic19 _ _ _ fact249 fact258 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact260 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact259 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact261 : PreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact246 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact262 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.countablyMetacompactSpace
theorem fact263 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic17 _ _ _ fact255 fact250 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact264 : ¬(DiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact263 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact265 : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
theorem fact266 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic20 _ _ _ fact249 fact265 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact267 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact245 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact268 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h465 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact269 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic19 _ _ _ fact255 fact250 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact270 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact250 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact271 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic5 _ _ fact266 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact272 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact271 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact273 : ¬(ParacompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic11 _ _ _ fact245 fact259 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact274 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic5 _ _ fact260 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact275 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic23 _ _ _ fact247 fact265 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact276 : T0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact277 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic16 _ _ _ fact246 fact265 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact278 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact277 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact279 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic5 _ _ fact266 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact280 : T25Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic12 _ _ _ fact276 fact248 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact281 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.totallyPathDisconnectedSpace
theorem fact282 : ¬(Subsingleton TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_subsingleton
theorem fact283 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic22 _ _ _ fact281 fact282 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact284 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact283 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact285 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
theorem fact286 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact285 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact287 : ¬(CountablyCompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact286 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact288 : ¬(CompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact289 : LocallyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.locallyConnectedSpace
theorem fact290 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.stronglyConnectedSpace
theorem fact291 : PreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact290 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact292 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic23 _ _ _ fact291 fact283 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact293 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic19 _ _ _ fact289 fact292 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact294 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact283 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact295 : ¬(NormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic19 _ _ _ fact290 fact294 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact296 : ¬(CompletelyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact295 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact297 : T1Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact298 : T0Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact299 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic20 _ _ _ fact290 fact282 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact300 : ¬(CompletelyRegularSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic8 _ _ _ fact298 fact299 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact301 : ¬(DiscreteTopology TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic24 _ _ _ fact291 fact282 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact302 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTPDRudinBernstein.Space :=
  have _h524 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := inferInstance
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact303 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic19 _ _ _ fact289 fact283 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact304 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact292 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact305 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact286 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact306 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic1 _ _ fact305 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact307 : ¬(ParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact286 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact308 : RegularSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.regularSpace
theorem fact309 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic17 _ _ _ fact291 fact282 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact310 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic19 _ _ _ fact297 fact309 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact311 : T25Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic12 _ _ _ fact298 fact308 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact312 : T2Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic0 _ _ fact311 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact313 : ¬(TotallySeparatedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic5 _ _ fact299 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact314 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic16 _ _ _ fact298 fact313 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact315 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact316 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h550 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h550
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h550
    exact (not_subsingleton X))
theorem fact317 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact315 fact316 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact318 : Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic0 _ _ fact315 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (WithTopology Bool ⊤)))
theorem fact319 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact320 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact321 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic17 _ _ _ fact320 fact316 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact322 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact321 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact323 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic19 _ _ _ fact315 fact322 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact324 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact320 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact325 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact326 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact320 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact327 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact326 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact328 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact329 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact319 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact330 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact331 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact330 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact332 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic19 _ _ _ fact320 fact316 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact333 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact334 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact333 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact335 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact334 fact316 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact336 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact320 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact337 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic4 _ _ _ fact336 fact317 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact338 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact320 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact339 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact340 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact320 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact341 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic18 _ _ _ fact340 fact317 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact342 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact341 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact343 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact344 : ParacompactSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact319 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact345 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact327 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact346 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact347 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact321 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact348 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic17 _ _ _ fact328 fact332 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact349 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic18 _ _ _ fact338 fact332 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact350 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact341 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact351 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic5 _ _ fact341 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact352 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact353 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
theorem fact354 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h619 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic5 _ _ fact353 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact355 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic20 _ _ _ fact352 fact354 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact356 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact357 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact358 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic38 _ _ _ _ fact356 fact357 fact354 (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact359 : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogic0 _ _ fact352 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem fact360 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
theorem fact361 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact362 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact361 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact363 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic48 _ _ _ _ fact360 fact356 fact362 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact364 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact363 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact365 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact362 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact366 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact365 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact367 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact356 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact368 : R0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact367 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact369 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact362 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact370 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact368 fact369 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact371 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact370 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact372 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact373 : TopologyByExample.MetacompactSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ _ fact352 fact367 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem fact374 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact373 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem fact375 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic24 _ _ _ fact372 fact354 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact376 : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem fact377 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact376 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact378 : TopologyByExample.HasClosedPoint TopologyByExample.KirchSpace :=
  have _h655 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic0 _ _ fact367 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact379 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact358 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact380 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic16 _ _ _ fact359 fact375 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact381 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic13 _ _ _ fact352 fact367 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact382 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic4 _ _ _ fact381 fact375 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact383 : ¬(ParacompactSpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact356 fact370 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact384 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic4 _ _ _ fact356 fact355 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact385 : ¬(PerfectlyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact371 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact386 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic30 _ _ _ fact353 fact354 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact387 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KirchSpace :=
  propLogic13 _ _ _ fact372 fact352 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact388 : T0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact367 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact389 : ¬(TotallyDisconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic17 _ _ _ fact372 fact354 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact390 : ¬(TotallySeparatedSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact376 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact391 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ fact369 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact392 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.hasDispersionPoint
theorem fact393 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact392 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact394 : T2Space TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.t2Space
theorem fact395 : T1Space TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact394 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact396 : ¬(CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) := TopologyByExample.KnasterRudinBouquet.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact397 : ¬(∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) := by
  have h691 : (∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) := by
    clear * - 
    let X : Type _ := TopologyByExample.KnasterRudinBouquet
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet)
  have h690 : ¬(∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) := propLogic5 (CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) (∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) fact396 h691
  exact h690
theorem fact398 : ¬(Finite TopologyByExample.KnasterRudinBouquet) :=
  propLogic8 _ _ _ fact395 fact397 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact399 : ¬(Subsingleton TopologyByExample.KnasterRudinBouquet) :=
  propLogic5 _ _ fact398 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact400 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic20 _ _ _ fact393 fact399 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact401 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterRudinBouquet) := TopologyByExample.KnasterRudinBouquet.not_countablyMetacompactSpace
theorem fact402 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic5 _ _ fact401 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact403 : ¬(SigmaCompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic11 _ _ _ fact394 fact402 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact404 : ¬(CompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact403 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact405 : ¬(PerfectlyNormalSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic5 _ _ fact396 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact406 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact405 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact407 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact406 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact408 : NormalSpace TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.normalSpace
theorem fact409 : R0Space TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact410 : CompletelyRegularSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic9 _ _ _ fact408 fact409 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact411 : PreconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic6 _ _ fact393 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact412 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic5 _ _ fact401 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact413 : ¬(DiscreteTopology TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact406 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact414 : T0Space TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact415 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic3 _ _ _ fact410 fact414 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact416 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterRudinBouquet :=
  have _h722 : Nonempty TopologyByExample.KnasterRudinBouquet := inferInstance
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact417 : ¬(IndiscreteTopology TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact405 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact418 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic17 _ _ _ fact393 fact413 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact419 : ¬(LocallyConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic49 _ _ _ _ _ fact414 fact408 fact392 fact396 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact420 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic5 _ _ fact419 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact421 : ¬(ParacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic5 _ _ fact412 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact422 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic12 _ _ _ fact395 fact393 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact423 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic22 _ _ _ fact422 fact399 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact424 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic17 _ _ _ fact411 fact413 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact425 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic19 _ _ _ fact395 fact424 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact426 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic18 _ _ _ fact409 fact417 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact427 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic23 _ _ _ fact408 fact426 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact428 : ¬(TotallySeparatedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic5 _ _ fact424 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact429 : T25Space TopologyByExample.KnasterRudinBouquet :=
  propLogic6 _ _ fact415 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact430 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic17 _ _ _ fact411 fact417 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact431 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact432 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact433 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h753 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h752 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact432 h753
    exact h752
theorem fact434 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact435 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact434 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact436 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact437 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact436 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact438 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact437 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact439 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact436 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact440 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact441 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact440 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact442 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic15 _ _ _ fact440 fact438 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact443 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h769 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h768 : T2Space TopologyByExample.LongRay := propLogic6 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact432 h769
    exact h768
theorem fact444 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact443 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact445 : T0Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact444 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact446 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic17 _ _ _ fact435 fact438 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact447 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic18 _ _ _ fact441 fact438 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact448 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic5 _ _ fact446 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact449 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact450 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic17 _ _ _ fact435 fact439 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact451 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact452 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact453 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact452 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact454 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact453 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact455 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact456 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h785 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h784 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact455 h785
    exact h784
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact457 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h789 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * - 
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h788 : T2Space TopologyByExample.OmegaOne := propLogic6 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact455 h789
    exact h788
theorem fact458 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact459 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic9 _ _ _ fact457 fact458 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact460 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic9 _ _ _ fact459 fact458 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact461 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact462 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact461 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact463 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact462 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact464 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact463 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact465 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact453 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact466 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact451 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact467 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact468 : T0Space TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact467 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact469 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ _ fact460 fact468 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact470 : ¬(IndiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact452 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact471 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact467 fact465 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact472 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact457 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact473 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic13 _ _ _ fact467 fact472 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact474 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact473 fact465 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact475 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ _ fact457 fact471 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact476 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact456 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact477 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic18 _ _ _ fact462 fact451 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact478 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic16 _ _ _ fact460 fact470 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOne)))
theorem fact479 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact466 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.OmegaOne)))
theorem fact480 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ fact473 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact481 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic28 _ _ _ _ fact457 fact473 fact458 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact482 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic21 _ _ _ fact481 fact468 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact483 : T25Space TopologyByExample.OmegaOne :=
  propLogic12 _ _ _ fact468 fact459 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact484 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h836 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h836
  have h837 : Countable ℕ := inferInstance
  let : Countable ℕ := h837
  have h838 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h836
    let h_countable := h837
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h836
    let h_countable := h837
    let h_countable_cofinal := h838
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
theorem fact485 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have h840 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h841 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h840
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h841
  have _h839 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h840
    let h_nonempty := h841
    exact (inferInstance))
  propLogic1 _ _ fact484 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
theorem fact486 : CompactSpace (Topology.WithUpper ℕ) :=
  have h844 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h844
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact487 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact488 : CompletelyNormalSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact487 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕ)))
theorem fact489 : CountablyCompactSpace (Topology.WithUpper ℕ) :=
  propLogic6 _ _ fact486 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕ)))
theorem fact490 : ¬(RegularSpace (Topology.WithUpper ℕ)) :=
  propLogic15 _ _ _ fact489 fact485 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact491 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact490 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕ)))
theorem fact492 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic6 _ _ fact487 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
theorem fact493 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact492 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact494 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact493 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
theorem fact495 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic6 _ _ fact489 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact496 : TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact495 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕ)))
theorem fact497 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic6 _ _ fact487 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
theorem fact498 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic6 _ _ fact497 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕ)))
theorem fact499 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h870 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h870
  (by
    let X := ℕ
    let h_nontrivial := h870
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact500 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕ)) :=
  propLogic20 _ _ _ fact498 fact499 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact501 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact502 : TopologyByExample.HasClosedPoint (Topology.WithUpper ℕ) :=
  have h875 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h876 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h875
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h876
  have _h874 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h875
    let h_nonempty := h876
    exact (inferInstance))
  propLogic3 _ _ _ fact486 fact501 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpper ℕ)))
theorem fact503 : NormalSpace (Topology.WithUpper ℕ) :=
  propLogic6 _ _ fact488 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕ)))
theorem fact504 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic6 _ _ fact487 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact505 : LocallyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic0 _ _ fact504 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕ)))
theorem fact506 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic5 _ _ fact485 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact507 : ¬(TopologyByExample.HasDispersionPoint (Topology.WithUpper ℕ)) :=
  propLogic46 _ _ _ _ _ fact501 fact503 fact505 fact506 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (Topology.WithUpper ℕ)))
theorem fact508 : ¬(IndiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic8 _ _ _ fact501 fact499 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact509 : ParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic6 _ _ fact486 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact510 : ¬(R0Space (Topology.WithUpper ℕ)) :=
  propLogic4 _ _ _ fact492 fact508 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (Topology.WithUpper ℕ)))
theorem fact511 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact510 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpper ℕ)))
theorem fact512 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic5 _ _ fact510 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (Topology.WithUpper ℕ)))
theorem fact513 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic17 _ _ _ fact497 fact499 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact514 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic16 _ _ _ fact493 fact499 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact515 : ¬(T25Space (Topology.WithUpper ℕ)) :=
  propLogic5 _ _ fact513 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpper ℕ)))
theorem fact516 : TopologyByExample.HasDispersionPoint TopologyByExample.RoyLattice.Space := TopologyByExample.RoyLattice.hasDispersionPoint
theorem fact517 : TopologyByExample.BiconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ fact516 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact518 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_semiregular
theorem fact519 : ¬(RegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact518 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact520 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact519 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact521 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact520 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact522 : Countable TopologyByExample.RoyLattice.Space := inferInstance
theorem fact523 : SigmaCompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic6 _ _ fact522 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact524 : T25Space TopologyByExample.RoyLattice.Space := inferInstance
theorem fact525 : T2Space TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ fact524 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact526 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_hasIsolatedPoint
theorem fact527 : ¬(Subsingleton TopologyByExample.RoyLattice.Space) :=
  have _h919 : Nonempty TopologyByExample.RoyLattice.Space := inferInstance
  propLogic5 _ _ fact526 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact528 : ¬(NormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic50 _ _ _ _ _ fact523 fact525 fact517 fact527 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-normal-biconnected-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact529 : ¬(CompletelyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact528 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact530 : ¬(CompletelyRegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogic1 _ _ fact519 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact531 : PreconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic6 _ _ fact517 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact532 : TopologyByExample.MetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic9 _ _ _ fact523 fact525 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact533 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ fact532 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact534 : TopologyByExample.StronglyConnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic13 _ _ _ fact531 fact522 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact535 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RoyLattice.Space) :=
  propLogic20 _ _ _ fact534 fact527 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact536 : ¬(ParacompactSpace TopologyByExample.RoyLattice.Space) :=
  propLogic11 _ _ _ fact525 fact528 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact537 : ¬(PerfectlyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic5 _ _ fact529 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact538 : T1Space TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ fact525 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact539 : T0Space TopologyByExample.RoyLattice.Space :=
  propLogic0 _ _ fact538 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact540 : ¬(TotallyDisconnectedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic17 _ _ _ fact531 fact527 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact541 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic13 _ _ _ fact517 fact525 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact542 : ¬(TotallySeparatedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic5 _ _ fact540 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact543 : ¬(ZeroDimensionalSpace TopologyByExample.RoyLattice.Space) :=
  propLogic5 _ _ fact530 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact544 : T2Space TopologyByExample.RudinArcSpace := inferInstance
theorem fact545 : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact546 : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact547 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic13 _ _ _ fact545 fact546 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact548 : TopologyByExample.ArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic14 _ _ _ fact544 fact547 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact549 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
theorem fact550 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic5 _ _ fact549 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact551 : ¬(SigmaCompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic11 _ _ _ fact544 fact550 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact552 : ¬(CompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact551 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact553 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
theorem fact554 : ¬(PerfectlyNormalSpace TopologyByExample.RudinArcSpace) :=
  propLogic5 _ _ fact553 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact555 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact554 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact556 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact555 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinArcSpace)))
theorem fact557 : NormalSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact558 : T1Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact544 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinArcSpace)))
theorem fact559 : R0Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact558 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact560 : CompletelyRegularSpace TopologyByExample.RudinArcSpace :=
  propLogic9 _ _ _ fact557 fact559 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact561 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic5 _ _ fact549 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact562 : ¬(DiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact555 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.RudinArcSpace)))
theorem fact563 : T0Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact558 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact564 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ _ fact560 fact563 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinArcSpace)))
theorem fact565 : TopologyByExample.HasClosedPoint TopologyByExample.RudinArcSpace :=
  have _h982 : Nonempty TopologyByExample.RudinArcSpace := inferInstance
  propLogic0 _ _ fact558 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact566 : LocallyConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact546 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact567 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RudinArcSpace) :=
  propLogic51 _ _ _ _ _ fact563 fact557 fact566 fact553 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact568 : ¬(IndiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact554 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact569 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic14 _ _ _ fact544 fact546 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact570 : ¬(ParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic5 _ _ fact561 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact571 : RegularSpace TopologyByExample.RudinArcSpace :=
  propLogic6 _ _ fact560 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact572 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinArcSpace) :=
  propLogic15 _ _ _ fact569 fact562 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact573 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic18 _ _ _ fact559 fact568 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact574 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic23 _ _ _ fact557 fact573 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact575 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic17 _ _ _ fact545 fact562 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact576 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic18 _ _ _ fact546 fact562 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact577 : ¬(TotallySeparatedSpace TopologyByExample.RudinArcSpace) :=
  propLogic5 _ _ fact575 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact578 : T25Space TopologyByExample.RudinArcSpace :=
  propLogic6 _ _ fact564 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinArcSpace)))
theorem fact579 : ¬(ZeroDimensionalSpace TopologyByExample.RudinArcSpace) :=
  propLogic17 _ _ _ fact566 fact554 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact580 : TotallySeparatedSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.totallySeparatedSpace
theorem fact581 : T2Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact580 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SolomonScattered)))
theorem fact582 : ¬(NormalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_normalSpace
theorem fact583 : ¬(CompactSpace TopologyByExample.SolomonScattered) :=
  propLogic8 _ _ _ fact581 fact582 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact584 : TopologyByExample.ScatteredSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.scatteredSpace
theorem fact585 : ¬(ZeroDimensionalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
theorem fact586 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic20 _ _ _ fact584 fact585 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact587 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact586 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.SolomonScattered)))
theorem fact588 : ¬(CompletelyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact582 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact589 : CompletelyRegularSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.completelyRegularSpace
theorem fact590 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
theorem fact591 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact590 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact592 : ¬(DiscreteTopology TopologyByExample.SolomonScattered) :=
  propLogic1 _ _ fact585 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem fact593 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact580 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.SolomonScattered)))
theorem fact594 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic11 _ _ _ fact584 fact592 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact595 : TotallyDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact580 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact596 : ¬(LocallyConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic11 _ _ _ fact595 fact592 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem fact597 : ¬(LocallyPathConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact596 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SolomonScattered)))
theorem fact598 : ¬(ParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact591 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.SolomonScattered)))
theorem fact599 : ¬(PerfectlyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogic5 _ _ fact588 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SolomonScattered)))
theorem fact600 : RegularSpace TopologyByExample.SolomonScattered :=
  propLogic6 _ _ fact589 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SolomonScattered)))
theorem fact601 : T0Space TopologyByExample.SolomonScattered :=
  propLogic6 _ _ fact584 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SolomonScattered)))
theorem fact602 : T1Space TopologyByExample.SolomonScattered :=
  propLogic0 _ _ fact581 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SolomonScattered)))
theorem fact603 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic6 _ _ fact595 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem fact604 : T25Space TopologyByExample.SolomonScattered :=
  propLogic6 _ _ fact580 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.SolomonScattered)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared03
