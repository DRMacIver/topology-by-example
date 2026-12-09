/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.OtherProperties.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointBlowUp
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CocountableReals
import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedIntegerContinuum
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DivisorMetacompactness
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.EllentuckAlmostDisjoint
public import TopologyByExample.Spaces.EllentuckBaire
public import TopologyByExample.Spaces.EllentuckCompactness
public import TopologyByExample.Spaces.EllentuckNormality
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableExtentEmbeddings
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubledCircleArcs
import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.EverywhereDoubledArcs
public import TopologyByExample.Theorems.EverywhereDoubledMetacompact
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MADLabelled
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MultipleOriginArcs
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialMetricArcs
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpecializationPairs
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
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 00).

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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared00
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
theorem fact1 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem fact2 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem fact3 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact4 : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ _ fact1 fact3 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact5 : CompletelyRegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact6 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact7 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact8 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
theorem fact9 : CountablyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact10 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact11 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact12 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact13 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
theorem fact14 : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition15 : Nonempty TopologyByExample.AlexandroffSquare := by
  have h18 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  exact h18
theorem fact16 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h19 : Nonempty TopologyByExample.AlexandroffSquare := condition15
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact17 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact18 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact19 : SigmaCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact20 : LindelofSpace TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact21 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact22 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact23 : NormalSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ _ fact1 fact3 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact24 : WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact25 : RegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 _ _ _ fact3 fact24 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact26 : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact27 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact28 : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
theorem fact29 : T0Space TopologyByExample.AlexandroffSquare :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact30 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic6 _ _ _ fact7 fact12 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact31 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact30 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact32 : T25Space TopologyByExample.AlexandroffSquare :=
  propLogic7 _ _ _ fact29 fact25 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact33 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic6 _ _ _ fact7 fact18 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact34 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact35 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact36 : HereditarilyLindelofSpace TopologyByExample.ArensFort :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ArensFort)))
theorem fact37 : RegularSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.instRegularSpace
theorem fact38 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ArensFort :=
  propLogic0 _ _ _ fact36 fact37 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (TopologyByExample.ArensFort)))
theorem fact39 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact40 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact41 : ¬(CompactSpace TopologyByExample.ArensFort) :=
  propLogic8 _ _ _ _ fact34 fact38 fact40 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact42 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact43 : T1Space TopologyByExample.ArensFort :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact44 : TotallyDisconnectedSpace TopologyByExample.ArensFort :=
  propLogic9 _ _ _ fact42 fact43 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact45 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact46 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact47 : ¬(PreconnectedSpace TopologyByExample.ArensFort) :=
  propLogic10 _ _ _ fact44 fact46 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact48 : PerfectlyNormalSpace TopologyByExample.ArensFort :=
  propLogic11 _ _ _ fact37 fact36 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.ArensFort)))
theorem fact49 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact40 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact50 : ¬(CountablyCompactSpace TopologyByExample.ArensFort) :=
  propLogic10 _ _ _ fact48 fact49 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact51 : LindelofSpace TopologyByExample.ArensFort :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.ArensFort)))
theorem fact52 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ArensFort) :=
  propLogic12 _ _ _ fact42 fact46 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact53 : ¬(LocallyConnectedSpace TopologyByExample.ArensFort) :=
  propLogic12 _ _ _ fact44 fact46 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact54 : ¬(LocallyPathConnectedSpace TopologyByExample.ArensFort) :=
  propLogic13 _ _ _ fact34 fact52 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.ArensFort)))
theorem fact55 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact56 : ParacompactSpace TopologyByExample.ArensFort :=
  propLogic11 _ _ _ fact37 fact51 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.ArensFort)))
theorem fact57 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ArensFort :=
  propLogic9 _ _ _ fact35 fact43 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact58 : ¬(Subsingleton TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact46 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact59 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ArensFort) :=
  propLogic14 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ArensFort)))
theorem fact60 : ¬(SecondCountableTopology TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact61 : TopologicalSpace.SeparableSpace TopologyByExample.ArensFort :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ArensFort)))
theorem fact62 : SigmaCompactSpace TopologyByExample.ArensFort :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.ArensFort)))
theorem fact63 : T0Space TopologyByExample.ArensFort :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact64 : T25Space TopologyByExample.ArensFort :=
  propLogic7 _ _ _ fact63 fact37 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact65 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic15 _ _ _ fact48 fact49 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact66 : ZeroDimensionalSpace TopologyByExample.ArensFort :=
  propLogic16 _ _ _ _ fact56 fact34 fact42 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ArensFort)))
theorem fact67 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.arcConnectedSpace_circle
theorem fact68 : CompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.compactSpace
theorem fact69 : ¬(PrespectralSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_prespectralSpace
theorem fact70 : T1Space TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.t1Space
theorem fact71 : R0Space TopologyByExample.CircleTwoOrigins :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact72 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_semiregularSpace
theorem fact73 : ¬(RegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact74 : ¬(CompletelyRegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact73 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact75 : ¬(NormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic12 _ _ _ fact71 fact74 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact76 : ¬(CompletelyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact75 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact77 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact78 : PreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic1 _ _ fact77 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact79 : CountablyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact80 : LocallyCompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_locallyCompactSpace
theorem fact81 : ¬(ZeroDimensionalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic15 _ _ _ fact80 fact69 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact82 : ¬(DiscreteTopology TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact81 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact83 : SecondCountableTopology TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.secondCountableTopology
theorem fact84 : FirstCountableTopology TopologyByExample.CircleTwoOrigins :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact85 : FrechetUrysohnSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact84 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CircleTwoOrigins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition86 : Nonempty TopologyByExample.CircleTwoOrigins := by
  have h132 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  exact h132
theorem fact87 : TopologyByExample.HasClosedPoint TopologyByExample.CircleTwoOrigins :=
  have _h133 : Nonempty TopologyByExample.CircleTwoOrigins := condition86
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact88 : LindelofSpace TopologyByExample.CircleTwoOrigins :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact89 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.locallyArcConnectedSpace
theorem fact90 : LocallyPathConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact91 : LocallyConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact92 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact73 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact93 : ¬(PerfectlyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact94 : TopologicalSpace.SeparableSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact95 : SequentialSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact96 : SeqCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic7 _ _ _ fact95 fact79 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact97 : SigmaCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact98 : T0Space TopologyByExample.CircleTwoOrigins :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact99 : WeaklyLocallyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact68 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact100 : ¬(T2Space TopologyByExample.CircleTwoOrigins) :=
  propLogic12 _ _ _ fact99 fact73 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact101 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic6 _ _ _ fact78 fact82 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact102 : ¬(TotallySeparatedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact103 : ¬(T25Space TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact104 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition105 : Nonempty TopologyByExample.LongRay := by
  have h167 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition106 : Nonempty TopologyByExample.ContinuumCube := by
  have h169 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h169
theorem fact107 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h168 : Nonempty TopologyByExample.LongRay := condition105
  have _h170 : Nonempty TopologyByExample.ContinuumCube := condition106
  propLogic17 _ _ _ fact104 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact108 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic18 _ _ fact107 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact109 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact110 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact111 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact110 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact112 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact113 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic18 _ _ fact112 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact114 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic14 _ _ _ fact109 fact113 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition115 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := by
  have h185 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  exact h185
theorem fact116 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h186 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact117 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact118 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact119 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact120 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact121 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic21 _ _ fact120 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact122 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact123 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact124 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact125 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic22 _ _ fact124 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact126 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic23 _ _ _ _ fact122 fact123 fact125 (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.ContinuumCube)))
theorem fact127 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h201 : Nonempty TopologyByExample.LongRay := condition105
  propLogic24 _ _ fact126 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact128 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic18 _ _ fact127 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact129 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact130 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h209 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h208 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact129 h209
    exact h208
theorem fact131 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact130 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact132 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h211 : Nonempty TopologyByExample.LongRay := condition105
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact133 : T1Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact134 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h216 : Nonempty TopologyByExample.ContinuumCube := condition106
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact135 : TopologyByExample.HasClosedPoint (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact132 fact134 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact136 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact137 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact138 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact139 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic15 _ _ _ fact138 fact104 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact140 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h226 : Nonempty TopologyByExample.ContinuumCube := condition106
  propLogic24 _ _ fact139 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact141 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic18 _ _ fact140 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact142 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact143 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact142 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact144 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h235 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact145 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact144 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact146 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic2 _ _ fact109 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact147 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact148 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic18 _ _ fact147 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact149 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ _ fact146 fact148 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact150 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h247 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact151 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact152 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact151 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact153 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact152 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact154 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h255 : Nonempty TopologyByExample.ContinuumCube := condition106
  propLogic24 _ _ fact153 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact155 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic18 _ _ fact154 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact156 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact157 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact158 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic18 _ _ fact157 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact159 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact139 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact160 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h266 : Nonempty TopologyByExample.LongRay := condition105
  have _h267 : Nonempty TopologyByExample.ContinuumCube := condition106
  propLogic17 _ _ _ fact159 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact161 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic18 _ _ fact160 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact162 : T0Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact163 : T0Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact164 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact162 fact163 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact165 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic21 _ _ fact164 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact166 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h279 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact167 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h282 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact168 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h285 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact169 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact170 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact171 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact172 : WeaklyLocallyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact170 fact171 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact173 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic21 _ _ fact172 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact174 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h296 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact175 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact176 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h300 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h300
  (by
    let X := ℝ
    let h_uncountable := h300
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact177 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact178 : ¬(Finite (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact179 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic26 _ _ _ fact175 fact178 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact180 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h309 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h309
  (by
    let X := ℝ
    let h_uncountable := h309
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact181 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact180 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact182 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition183 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h315 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h315
  have h314 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h315
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h314
theorem fact184 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have _h316 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition183
  propLogic1 _ _ fact182 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact185 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic15 _ _ _ fact184 fact179 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact186 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic25 _ _ _ fact181 fact185 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact187 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact186 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact188 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact182 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact189 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact176 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact190 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic27 _ _ _ fact181 fact189 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact191 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic10 _ _ _ fact188 fact190 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact192 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact181 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact193 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h333 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h333
  (by
    let X := ℝ
    let h_uncountable := h333
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact194 : ¬(Countable (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact195 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact196 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic13 _ _ _ fact195 fact179 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact197 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic12 _ _ _ fact180 fact196 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact198 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact199 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ _ fact175 fact182 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact200 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic13 _ _ _ fact199 fact198 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact201 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact200 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact202 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact180 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact203 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact204 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic13 _ _ _ fact203 fact198 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact205 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic28 _ _ _ fact195 fact193 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact206 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic14 _ _ _ fact203 fact189 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact207 : ¬(PerfectlyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact208 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact209 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact208 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact210 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact211 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic27 _ _ _ fact188 fact210 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact212 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact213 : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact175 fact194 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact214 : ¬(TotallyDisconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic29 _ _ _ fact202 fact198 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact215 : ¬(TotallySeparatedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact216 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic30 _ _ _ _ fact175 fact182 fact198 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact217 : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic31 _ _ _ fact188 fact215 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact218 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact219 : ¬(Finite ℕ) :=
  have h382 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h382
  (by
    let X := ℕ
    let h_infinite := h382
    exact (Infinite.not_finite))
theorem fact220 : ¬(CompactSpace ℕ) :=
  propLogic27 _ _ _ fact218 fact219 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition221 : Nonempty ℕ := by
  have h385 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h385
  have h384 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h385
    exact (inferInstance))
  exact h384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition222 : Nonempty (WithTopology (ℝ) ⊤) := by
  have h388 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h388
  have h387 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h388
    exact (inferInstance))
  exact h387
theorem fact223 : ¬(CompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h386 : Nonempty ℕ := condition221
  have _h389 : Nonempty (WithTopology (ℝ) ⊤) := condition222
  propLogic32 _ _ _ fact220 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact224 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact225 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact224 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact226 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact227 : CompletelyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h397 : Nonempty ℕ := condition221
  propLogic33 _ _ _ fact218 fact226 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact228 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact229 : CompletelyRegularSpace ℕ :=
  propLogic1 _ _ fact228 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact230 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact224 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact231 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact230 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact232 : CompletelyRegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic34 _ _ _ fact229 fact231 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact233 : ¬(Subsingleton ℕ) :=
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact234 : ¬(PreconnectedSpace ℕ) :=
  propLogic27 _ _ _ fact218 fact233 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact235 : ¬(PreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h414 : Nonempty ℕ := condition221
  have _h415 : Nonempty (WithTopology (ℝ) ⊤) := condition222
  propLogic32 _ _ _ fact234 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact236 : Countable ℕ :=
  have h421 : Countable ℕ := inferInstance
  let : Countable ℕ := h421
  (by
    let X := ℕ
    let h_countable := h421
    exact (inferInstance))
theorem fact237 : LindelofSpace ℕ :=
  propLogic2 _ _ fact236 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact238 : ¬(CountablyCompactSpace ℕ) :=
  propLogic13 _ _ _ fact237 fact220 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact239 : ¬(CountablyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h424 : Nonempty (WithTopology (ℝ) ⊤) := condition222
  propLogic35 _ _ fact238 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact240 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact241 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h429 : Nonempty ℕ := condition221
  propLogic33 _ _ _ fact218 fact240 («conditional_rule.product-with-discrete-first-factor-countably-paracompact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact242 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact243 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact242 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact244 : FirstCountableTopology ℕ :=
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact245 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact246 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact245 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact247 : FirstCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic34 _ _ _ fact244 fact246 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact248 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact249 : LindelofSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic36 _ _ _ _ _ fact237 fact248 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact250 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact251 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact252 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact251 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact253 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact252 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact254 : LocallyConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic34 _ _ _ fact250 fact253 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact255 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact256 : LocallyPathConnectedSpace ℕ :=
  propLogic2 _ _ fact255 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact257 : LocallyPathConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic34 _ _ _ fact256 fact252 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact258 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact259 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h463 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h463
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h463
    exact (not_subsingleton X))
theorem fact260 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact258 fact259 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact261 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic3 _ _ fact260 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact262 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h466 : Nonempty ℕ := condition221
  have _h467 : Nonempty (WithTopology (ℝ) ⊤) := condition222
  propLogic37 _ _ _ fact261 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact263 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact224 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact264 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact263 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact265 : NormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h474 : Nonempty ℕ := condition221
  propLogic38 _ _ _ fact218 fact264 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact266 : TopologyByExample.PSpace ℕ :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (ℕ)))
theorem fact267 : AlexandrovDiscrete (WithTopology (ℝ) ⊤) :=
  propLogic5 _ _ _ fact253 fact230 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithTopology (ℝ) ⊤)))
theorem fact268 : TopologyByExample.PSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact267 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (WithTopology (ℝ) ⊤)))
theorem fact269 : TopologyByExample.PSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic34 _ _ _ fact266 fact268 (fun _ _ ↦ «conditional_rule.product-p-space» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact270 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact271 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h487 : Nonempty ℕ := condition221
  have _h488 : Nonempty (WithTopology (ℝ) ⊤) := condition222
  propLogic32 _ _ _ fact270 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact272 : PerfectlyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h491 : Nonempty ℕ := condition221
  propLogic38 _ _ _ fact218 fact225 («conditional_rule.product-with-discrete-first-factor-perfectly-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact273 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact274 : RegularSpace ℕ :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact275 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact276 : RegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic34 _ _ _ fact274 fact275 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact277 : SecondCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic34 _ _ _ fact243 fact245 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact278 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact236 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact279 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact245 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact280 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic34 _ _ _ fact278 fact279 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact281 : ¬(SeqCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  propLogic4 _ _ fact239 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact282 : SigmaCompactSpace ℕ :=
  propLogic2 _ _ fact236 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact283 : SigmaCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact284 : SigmaCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic34 _ _ _ fact282 fact283 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact285 : TopologyByExample.SigmaLocallyFiniteBase ℕ :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (ℕ)))
theorem fact286 : TopologyByExample.SigmaLocallyFiniteBase (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact245 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (WithTopology (ℝ) ⊤)))
theorem fact287 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic34 _ _ _ fact285 fact286 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact288 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact224 fact259 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact289 : ¬(T0Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h526 : Nonempty ℕ := condition221
  have _h527 : Nonempty (WithTopology (ℝ) ⊤) := condition222
  propLogic37 _ _ _ fact288 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact290 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact288 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact291 : ¬(T1Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h532 : Nonempty ℕ := condition221
  have _h533 : Nonempty (WithTopology (ℝ) ⊤) := condition222
  propLogic37 _ _ _ fact290 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact292 : ¬(T2Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h536 : Nonempty ℕ := condition221
  have _h537 : Nonempty (WithTopology (ℝ) ⊤) := condition222
  propLogic37 _ _ _ fact260 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact293 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact294 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic25 _ _ _ fact224 fact259 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact295 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact293 fact294 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact296 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h546 : Nonempty ℕ := condition221
  have _h547 : Nonempty (WithTopology (ℝ) ⊤) := condition222
  propLogic37 _ _ _ fact295 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact297 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact260 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact298 : ¬(TotallySeparatedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h552 : Nonempty ℕ := condition221
  have _h553 : Nonempty (WithTopology (ℝ) ⊤) := condition222
  propLogic37 _ _ _ fact297 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact299 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact260 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact300 : ¬(T25Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h558 : Nonempty ℕ := condition221
  have _h559 : Nonempty (WithTopology (ℝ) ⊤) := condition222
  propLogic37 _ _ _ fact299 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact301 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact302 : WeaklyLocallyCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact303 : WeaklyLocallyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic34 _ _ _ fact301 fact302 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact304 : ZeroDimensionalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic34 _ _ _ fact228 fact230 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact305 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_countablyParacompactSpace
theorem fact306 : ¬(CountablyCompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact305 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact307 : ¬(CompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact308 : SigmaCompactSpace TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.instSigmaCompactSpace
theorem fact309 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.submetrizableSpace
theorem fact310 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact309 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact311 : T25Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic2 _ _ fact310 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact312 : T2Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact311 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact313 : TopologyByExample.MetacompactSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic5 _ _ _ fact308 fact312 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact314 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact313 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact315 : ¬(NormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic31 _ _ _ fact314 fact305 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact316 : ¬(CompletelyNormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact315 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact317 : SecondCountableTopology TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.instSecondCountableTopology
theorem fact318 : LindelofSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact317 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact319 : ¬(ParacompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic4 _ _ fact305 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact320 : ¬(RegularSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic31 _ _ _ fact318 fact319 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact321 : ¬(CompletelyRegularSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact320 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact322 : PreconnectedSpace TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.preconnectedSpace
theorem fact323 : FirstCountableTopology TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact317 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact324 : T1Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact312 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition325 : Nonempty TopologyByExample.DeletedSequenceOfIntervals := by
  have h600 : Nonempty TopologyByExample.DeletedSequenceOfIntervals := inferInstance
  exact h600
theorem fact326 : TopologyByExample.HasClosedPoint TopologyByExample.DeletedSequenceOfIntervals :=
  have _h601 : Nonempty TopologyByExample.DeletedSequenceOfIntervals := condition325
  propLogic1 _ _ fact324 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact327 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_pathPreconnectedSpace
theorem fact328 : ¬(IndiscreteTopology TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact327 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact329 : ¬(LocallyConnectedSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_locallyConnectedSpace
theorem fact330 : ¬(LocallyPathConnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic4 _ _ fact329 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact331 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic4 _ _ fact305 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact332 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact331 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact333 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic2 _ _ fact317 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact334 : ¬(SeqCompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic4 _ _ fact306 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact335 : T0Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact324 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact336 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_totallyPathDisconnectedSpace
theorem fact337 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact336 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact338 : ¬(TotallySeparatedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic4 _ _ fact337 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact339 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic29 _ _ _ fact312 fact320 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact340 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic6 _ _ _ fact322 fact328 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact341 : AlexandrovDiscrete TopologyByExample.DivisorTopology := inferInstance
theorem fact342 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_locallyRelativelyCompactSpace
theorem fact343 : ¬(CompactSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact342 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact344 : ¬(CompletelyNormalSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_completelyNormalSpace
theorem fact345 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_semiregularSpace
theorem fact346 : ¬(RegularSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact345 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DivisorTopology)))
theorem fact347 : ¬(CompletelyRegularSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact346 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact348 : TopologyByExample.UltraconnectedSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.ultraconnectedSpace
theorem fact349 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact348 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact350 : PreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact349 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact351 : Countable TopologyByExample.DivisorTopology := inferInstance
theorem fact352 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_countablyMetacompactSpace
theorem fact353 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact352 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact354 : ¬(CountablyCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact353 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact355 : FirstCountableTopology TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact341 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact356 : LindelofSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact351 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.DivisorTopology)))
theorem fact357 : LocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact341 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact358 : LocallyPathConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact341 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact359 : LocallyConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact358 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact360 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact352 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact361 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact346 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact362 : NormalSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact348 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact363 : ¬(PerfectlyNormalSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact344 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact364 : TopologyByExample.ScatteredSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.scatteredSpace
theorem fact365 : SecondCountableTopology TopologyByExample.DivisorTopology :=
  propLogic9 _ _ _ fact351 fact355 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact366 : TopologicalSpace.SeparableSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact351 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.DivisorTopology)))
theorem fact367 : ¬(SeqCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact354 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact368 : SigmaCompactSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact351 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact369 : T0Space TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact364 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DivisorTopology)))
theorem fact370 : ¬(T1Space TopologyByExample.DivisorTopology) :=
  propLogic6 _ _ _ fact351 fact360 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact371 : ¬(T2Space TopologyByExample.DivisorTopology) :=
  propLogic29 _ _ _ fact368 fact360 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact372 : ¬(TotallyDisconnectedSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact370 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.DivisorTopology)))
theorem fact373 : ¬(TotallySeparatedSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact371 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact374 : ¬(T25Space TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact371 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact375 : WeaklyLocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact357 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact376 : ¬(ZeroDimensionalSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DivisorTopology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition377 : Nonempty (WithTopology Bool ⊤) := by
  have h683 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h683
  have h682 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h683
    exact (inferInstance))
  exact h682
theorem fact378 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h684 : Nonempty (WithTopology Bool ⊤) := condition377
  propLogic24 _ _ fact187 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact379 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h687 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition183
  have _h688 : Nonempty (WithTopology Bool ⊤) := condition377
  propLogic39 _ _ _ fact191 («conditional_rule.product-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact380 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact381 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact380 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact382 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic0 _ _ _ fact192 fact381 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact383 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h696 : Nonempty (WithTopology Bool ⊤) := condition377
  propLogic24 _ _ fact201 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact384 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact380 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact385 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact384 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact386 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic0 _ _ _ fact202 fact385 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact387 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h705 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition183
  have _h706 : Nonempty (WithTopology Bool ⊤) := condition377
  propLogic39 _ _ _ fact204 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact388 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h709 : Nonempty (WithTopology Bool ⊤) := condition377
  propLogic24 _ _ fact186 («conditional_rule.product-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact389 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h712 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition183
  have _h713 : Nonempty (WithTopology Bool ⊤) := condition377
  propLogic39 _ _ _ fact206 («conditional_rule.product-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact390 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h716 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition183
  have _h717 : Nonempty (WithTopology Bool ⊤) := condition377
  propLogic39 _ _ _ fact211 («conditional_rule.product-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact391 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h720 : Nonempty (WithTopology Bool ⊤) := condition377
  propLogic24 _ _ fact212 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact392 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h723 : Nonempty (WithTopology Bool ⊤) := condition377
  propLogic24 _ _ fact193 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact393 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h728 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h728
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h728
    exact (not_subsingleton X))
theorem fact394 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact380 fact393 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact395 : ¬(T0Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h730 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition183
  have _h731 : Nonempty (WithTopology Bool ⊤) := condition377
  propLogic40 _ _ _ fact394 («conditional_rule.product-t0» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact396 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact394 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact397 : ¬(T1Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h736 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition183
  have _h737 : Nonempty (WithTopology Bool ⊤) := condition377
  propLogic40 _ _ _ fact396 («conditional_rule.product-t1» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact398 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h740 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition183
  have _h741 : Nonempty (WithTopology Bool ⊤) := condition377
  propLogic39 _ _ _ fact209 («conditional_rule.product-t2» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact399 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h744 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition183
  have _h745 : Nonempty (WithTopology Bool ⊤) := condition377
  propLogic39 _ _ _ fact210 («conditional_rule.product-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact400 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h748 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition183
  have _h749 : Nonempty (WithTopology Bool ⊤) := condition377
  propLogic39 _ _ _ fact216 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact401 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact402 : Finite Bool :=
  have h755 : Finite Bool := inferInstance
  let : Finite Bool := h755
  (by
    let X := Bool
    let h_finite := h755
    exact (inferInstance))
theorem fact403 : CompactSpace Bool :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact404 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact401 fact403 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact405 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact406 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact405 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact407 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact408 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact407 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact409 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic14 _ _ _ fact406 fact408 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact410 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic17 _ _ _ fact409 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition411 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h768 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h768
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition412 : Nonempty Bool := by
  have h771 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h771
  have h770 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h771
    exact (inferInstance))
  exact h770
theorem fact413 : ¬(PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  have _h769 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition411
  have _h772 : Nonempty Bool := condition412
  propLogic20 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact414 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact415 : CountablyCompactSpace Bool :=
  propLogic2 _ _ fact403 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact416 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact414 fact415 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact417 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact418 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact417 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact419 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact420 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact419 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact421 : FirstCountableTopology Bool :=
  propLogic1 _ _ fact420 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact422 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact418 fact421 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact423 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact424 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact423 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact425 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have _h793 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition411
  propLogic0 _ _ _ fact401 fact424 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact426 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic42 _ _ _ fact425 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact427 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact428 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact427 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact429 : LindelofSpace Bool :=
  propLogic1 _ _ fact420 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Bool)))
theorem fact430 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact428 fact429 («conditional_rule.sum-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact431 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact417 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact432 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact431 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact433 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact434 : LocallyConnectedSpace Bool :=
  propLogic2 _ _ fact433 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact435 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact432 fact434 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact436 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic2 _ _ fact433 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact437 : LocallyPathConnectedSpace Bool :=
  propLogic2 _ _ fact436 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact438 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact431 fact437 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact439 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h824 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h824
  have h825 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h824
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h825
  have h826 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h824
    let h_nontrivial := h825
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h826
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h824
    let h_nontrivial := h825
    let h_nonempty := h826
    exact (inferInstance))
theorem fact440 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact439 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact441 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h829 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h829
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h829
    exact (not_countable))
theorem fact442 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic43 _ _ _ _ _ fact401 fact440 fact418 fact441 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact443 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact442 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact444 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic17 _ _ _ fact443 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact445 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact405 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact446 : TopologyByExample.FullyT4Space Bool :=
  propLogic2 _ _ fact433 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact447 : NormalSpace Bool :=
  propLogic2 _ _ fact446 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact448 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact445 fact447 («conditional_rule.sum-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact449 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  have _h842 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition411
  have _h843 : Nonempty Bool := condition412
  propLogic20 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact450 : ¬(R0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic13 _ _ _ fact405 fact408 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact451 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact450 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact452 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic17 _ _ _ fact451 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact453 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact454 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ _ fact453 fact409 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact455 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic17 _ _ _ fact454 («conditional_rule.sum-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact456 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact433 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact457 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact440 fact456 («conditional_rule.sum-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact458 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic15 _ _ _ fact440 fact441 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact459 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic17 _ _ _ fact458 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact460 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6 _ _ _ fact439 fact441 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact461 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact460 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact462 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic17 _ _ _ fact461 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact463 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ _ fact401 fact405 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact464 : Countable Bool :=
  propLogic1 _ _ fact402 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
theorem fact465 : SeqCompactSpace Bool :=
  propLogic9 _ _ _ fact403 fact464 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (Bool)))
theorem fact466 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact463 fact465 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact467 : SigmaCompactSpace Bool :=
  propLogic2 _ _ fact403 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact468 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact427 fact467 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact469 : T0Space Bool :=
  propLogic2 _ _ fact456 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact470 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact424 fact469 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact471 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic44 _ _ fact439 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact472 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact417 fact471 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact473 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic17 _ _ _ fact472 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact474 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic17 _ _ _ fact442 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact475 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact472 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact476 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic17 _ _ _ fact475 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact477 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact442 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact478 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic17 _ _ _ fact477 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact479 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact442 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact480 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic17 _ _ _ fact479 («conditional_rule.sum-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact481 : WeaklyLocallyCompactSpace Bool :=
  propLogic2 _ _ fact433 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact482 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic41 _ _ _ fact453 fact481 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact483 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact409 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact484 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic17 _ _ _ fact483 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact485 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_weaklyLocallyCompactSpace
theorem fact486 : ¬(CompactSpace TopologyByExample.Ellentuck) :=
  propLogic3 _ _ fact485 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact487 : ¬(NormalSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_normalSpace
theorem fact488 : ¬(CompletelyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic3 _ _ fact487 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact489 : ZeroDimensionalSpace TopologyByExample.Ellentuck := inferInstance
theorem fact490 : CompletelyRegularSpace TopologyByExample.Ellentuck :=
  propLogic1 _ _ fact489 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact491 : ¬(∀ S : Set (Set TopologyByExample.Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.Ellentuck.not_countableChainCondition
theorem fact492 : ¬(∀ s : Set TopologyByExample.Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.Ellentuck.not_countableExtent
theorem fact493 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_countablyParacompactSpace
theorem fact494 : ¬(CountablyCompactSpace TopologyByExample.Ellentuck) :=
  propLogic3 _ _ fact493 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact495 : FirstCountableTopology TopologyByExample.Ellentuck := inferInstance
theorem fact496 : ¬(LindelofSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact492 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Ellentuck)))
theorem fact497 : ¬(PerfectlyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact493 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact498 : ¬(LocallyConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic10 _ _ _ fact489 fact497 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact499 : ¬(LocallyPathConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact498 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact500 : RegularSpace TopologyByExample.Ellentuck :=
  propLogic2 _ _ fact490 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact501 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact491 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ellentuck)))
theorem fact502 : ¬(SecondCountableTopology TopologyByExample.Ellentuck) :=
  propLogic3 _ _ fact501 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact503 : ¬(SigmaCompactSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact496 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact504 : T1Space TopologyByExample.Ellentuck := inferInstance
theorem fact505 : T0Space TopologyByExample.Ellentuck :=
  propLogic1 _ _ fact504 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact506 : TotallySeparatedSpace TopologyByExample.Ellentuck :=
  propLogic11 _ _ _ fact489 fact505 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Ellentuck)))
theorem fact507 : T2Space TopologyByExample.Ellentuck :=
  propLogic1 _ _ fact506 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact508 : T25Space TopologyByExample.Ellentuck :=
  propLogic2 _ _ fact506 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact509 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_arcConnectedSpace
theorem fact510 : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
theorem fact511 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
theorem fact512 : ¬(CompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact511 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact513 : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.separableSpace
theorem fact514 : ¬(NormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic45 _ _ _ fact513 fact510 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.EverywhereDoubledLine)) (h2 := h2))
theorem fact515 : ¬(CompletelyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact514 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact516 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
theorem fact517 : ¬(RegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact516 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact518 : ¬(CompletelyRegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact517 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact519 : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
theorem fact520 : PreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic1 _ _ fact519 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact521 : ¬(∀ s : Set TopologyByExample.EverywhereDoubledLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic44 _ _ fact510 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)) (h1 := h1))
theorem fact522 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
theorem fact523 : ¬(CountablyCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact522 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact524 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
theorem fact525 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact524 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact526 : FirstCountableTopology TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.firstCountableTopology
theorem fact527 : T1Space TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition528 : Nonempty TopologyByExample.EverywhereDoubledLine := by
  have h966 : Nonempty TopologyByExample.EverywhereDoubledLine := inferInstance
  exact h966
theorem fact529 : TopologyByExample.HasClosedPoint TopologyByExample.EverywhereDoubledLine :=
  have _h967 : Nonempty TopologyByExample.EverywhereDoubledLine := condition528
  propLogic1 _ _ fact527 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact530 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyArcConnectedSpace
theorem fact531 : ¬(IndiscreteTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic12 _ _ _ fact530 fact509 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact532 : ¬(LindelofSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact521 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact533 : LocallyCompactSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyCompactSpace
theorem fact534 : LocallyPathConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic2 _ _ fact530 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact535 : LocallyConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic1 _ _ fact534 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact536 : ¬(T2Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic15 _ _ _ fact519 fact509 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact537 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact536 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact538 : ¬(PerfectlyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact525 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact539 : ¬(SecondCountableTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact532 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact540 : ¬(SeqCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact523 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact541 : ¬(SigmaCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact532 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact542 : ¬(Subsingleton TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact509 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact543 : T0Space TopologyByExample.EverywhereDoubledLine :=
  propLogic1 _ _ fact527 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact544 : ¬(TotallyDisconnectedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic6 _ _ _ fact520 fact542 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact545 : ¬(TotallySeparatedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact536 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact546 : ¬(T25Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact536 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact547 : WeaklyLocallyCompactSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic2 _ _ fact533 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact548 : ¬(ZeroDimensionalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic6 _ _ _ fact520 fact531 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact549 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition550 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := by
  have h1004 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  exact h1004
theorem fact551 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h1005 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := condition550
  propLogic3 _ _ fact549 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact552 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact553 : CompletelyRegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact552 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact554 : RegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic2 _ _ fact553 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact555 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic12 _ _ _ fact554 fact551 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact556 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact555 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact557 : ¬(CompletelyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_completelyNormalSpace
theorem fact558 : ¬(PerfectlyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact559 : ¬(IndiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact558 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact560 : ¬(PreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic10 _ _ _ fact552 fact559 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact561 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
theorem fact562 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
theorem fact563 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact562 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact564 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact563 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact565 : ¬(LocallyConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic10 _ _ _ fact552 fact558 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact566 : ¬(LocallyPathConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact565 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact567 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_submetrizableSpace
theorem fact568 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact567 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact569 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact560 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact570 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact561 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact571 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact570 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact572 : SigmaCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact573 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact574 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact575 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact574 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact576 : TotallySeparatedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic11 _ _ _ fact552 fact575 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact577 : TotallyDisconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact576 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact578 : T25Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic7 _ _ _ fact575 fact554 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact579 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic29 _ _ _ fact554 fact551 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact580 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
theorem fact581 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
theorem fact582 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic10 _ _ _ fact580 fact581 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact583 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic3 _ _ fact581 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact584 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
theorem fact585 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact584 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact586 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
theorem fact587 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact586 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact588 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
theorem fact589 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
theorem fact590 : RegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic5 _ _ _ fact580 fact589 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact591 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic14 _ _ _ fact590 fact581 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact592 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic13 _ _ _ fact589 fact588 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact593 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic10 _ _ _ fact584 fact592 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact594 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact593 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact595 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact588 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact596 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
theorem fact597 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact588 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact598 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
theorem fact599 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact591 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact600 : T0Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ fact596 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact601 : T1Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact580 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact602 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic9 _ _ _ fact596 fact601 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact603 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic11 _ _ _ fact584 fact600 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact604 : T25Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic7 _ _ _ fact600 fact590 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact605 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
theorem fact606 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic4 _ _ fact605 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact607 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact606 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact608 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact607 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact609 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
theorem fact610 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
theorem fact611 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact610 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact612 : ¬(CompletelyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic14 _ _ _ fact609 fact611 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact613 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact609 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact614 : ¬(IndiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact610 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact615 : ¬(CompletelyRegularSpace TopologyByExample.Gao.Space) :=
  propLogic14 _ _ _ fact613 fact614 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Gao.Space)))
theorem fact616 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
theorem fact617 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact616 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact618 : PreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact617 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact619 : Countable TopologyByExample.Gao.Space := inferInstance
theorem fact620 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_fullyT4Space
theorem fact621 : ¬(DiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact620 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Gao.Space)))
theorem fact622 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
theorem fact623 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact622 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
theorem fact624 : LindelofSpace TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact622 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Gao.Space)))
theorem fact625 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
theorem fact626 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact609 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact627 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic4 _ _ fact605 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact628 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact619 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact629 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic29 _ _ _ fact628 fact627 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact630 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact629 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact631 : NormalSpace TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact616 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.Gao.Space)))
theorem fact632 : ¬(PerfectlyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic4 _ _ fact606 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact633 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact622 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Gao.Space)))
theorem fact634 : ¬(RegularSpace TopologyByExample.Gao.Space) :=
  propLogic12 _ _ _ fact633 fact606 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact635 : TopologicalSpace.SeparableSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact622 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Gao.Space)))
theorem fact636 : T0Space TopologyByExample.Gao.Space := inferInstance
theorem fact637 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic6 _ _ _ fact619 fact627 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact638 : ¬(TotallyDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic29 _ _ _ fact626 fact621 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Gao.Space)))
theorem fact639 : ¬(TotallySeparatedSpace TopologyByExample.Gao.Space) :=
  propLogic4 _ _ fact629 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact640 : ¬(T25Space TopologyByExample.Gao.Space) :=
  propLogic4 _ _ fact629 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact641 : WeaklyLocallyCompactSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact625 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact642 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ _ fact626 fact610 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact643 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact644 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact645 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic1 _ _ fact644 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact646 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact647 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic3 _ _ fact646 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact648 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic15 _ _ _ fact645 fact647 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact649 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic25 _ _ _ fact643 fact648 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact650 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic3 _ _ fact649 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact651 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic14 _ _ _ fact643 fact647 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact652 : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
theorem fact653 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic27 _ _ _ fact643 fact652 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact654 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact655 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic1 _ _ fact654 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition656 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h1158 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h1158
theorem fact657 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h1159 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition656
  propLogic1 _ _ fact655 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact658 : ¬(LindelofSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic14 _ _ _ fact644 fact649 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact659 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact660 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact653 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact661 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic3 _ _ fact660 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact662 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact663 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact650 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact664 : ¬(SecondCountableTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic23 _ _ _ _ fact644 fact654 fact661 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact665 : T0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic1 _ _ fact655 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact666 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic31 _ _ _ fact662 fact652 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact667 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic3 _ _ fact666 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact668 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact653 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact669 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic29 _ _ _ fact644 fact651 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact670 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic6 _ _ _ fact659 fact646 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact671 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact672 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h1191 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1191
  (by
    let X := ℕ
    let h_infinite := h1191
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact673 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact672 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact674 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1195 : Countable ℕ := inferInstance
  let : Countable ℕ := h1195
  have h1196 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1196
  (by
    let X := ℕ
    let h_countable := h1195
    let h_infinite := h1196
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact675 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact674 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact676 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact673 fact675 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact677 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact676 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact678 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic46 _ _ fact677 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact679 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic47 _ _ _ fact671 fact678 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition680 : Nonempty (CofiniteTopology ℕ) := by
  have h1205 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1205
  have h1204 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1205
    exact (inferInstance))
  exact h1204
theorem fact681 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1206 : Nonempty (CofiniteTopology ℕ) := condition680
  propLogic20 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact682 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic47 _ _ _ fact671 fact681 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact683 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic19 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact684 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic33 _ _ _ fact671 fact683 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact685 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h1217 : Countable ℕ := inferInstance
  let : Countable ℕ := h1217
  (by
    let X := ℕ
    let h_countable := h1217
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact686 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact685 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact687 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic48 _ _ fact686 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact688 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic33 _ _ _ fact671 fact687 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact689 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact690 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic48 _ _ fact689 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact691 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic38 _ _ _ fact671 fact690 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact692 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h1230 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1230
  (by
    let X := ℕ
    let h_infinite := h1230
    exact (inferInstance))
theorem fact693 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic26 _ _ _ fact692 fact674 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact694 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic46 _ _ fact693 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact695 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic49 _ _ _ fact671 fact694 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact696 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1237 : Nonempty (CofiniteTopology ℕ) := condition680
  propLogic20 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℕ)))
theorem fact697 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic49 _ _ _ fact671 fact696 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact698 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic3 _ _ fact697 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact699 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact700 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic38 _ _ _ fact671 fact699 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact701 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1247 : Nonempty (CofiniteTopology ℕ) := condition680
  propLogic20 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem fact702 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic49 _ _ _ fact671 fact701 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact703 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact704 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic48 _ _ fact703 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact705 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic38 _ _ _ fact671 fact704 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact706 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic19 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact707 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic38 _ _ _ fact671 fact706 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact708 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic50 _ _ fact671 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact709 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic4 _ _ fact708 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact710 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic19 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact711 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic38 _ _ _ fact671 fact710 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact712 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic12 _ _ _ fact711 fact697 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact713 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic4 _ _ fact712 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact714 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition715 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := by
  have h1273 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
  exact h1273
theorem fact716 : TopologyByExample.HasClosedPoint (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  have _h1274 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := condition715
  propLogic1 _ _ fact714 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact717 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact718 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact719 : CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact718 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact720 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem fact721 : ¬(PerfectlyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic6 _ _ _ fact719 fact720 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact722 : ¬(NormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic51 _ _ _ _ fact717 fact714 fact721 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact723 : ¬(CompletelyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic3 _ _ fact722 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact724 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic47 _ _ _ fact716 fact723 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact725 : T0Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic1 _ _ fact714 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact726 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact727 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact726 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact728 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact729 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic4 _ _ fact728 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact730 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic27 _ _ _ fact727 fact729 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact731 : ¬(CompletelyRegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic10 _ _ _ fact725 fact730 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact732 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic47 _ _ _ fact716 fact731 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact733 : PreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic1 _ _ fact727 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact734 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic33 _ _ _ fact716 fact733 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact735 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic33 _ _ _ fact716 fact719 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact736 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic47 _ _ _ fact716 fact720 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact737 : LocallyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact726 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact738 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic38 _ _ _ fact716 fact737 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact739 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic9 _ _ _ fact717 fact714 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact740 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic14 _ _ _ fact739 fact729 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact741 : ¬(LocallyPathConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic26 _ _ _ fact733 fact740 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact742 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic49 _ _ _ fact716 fact741 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact743 : HereditarilyLindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact717 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact744 : ¬(RegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic31 _ _ _ fact743 fact721 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact745 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic49 _ _ _ fact716 fact744 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact746 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic3 _ _ fact745 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact747 : ¬(NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic49 _ _ _ fact716 fact722 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact748 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic49 _ _ _ fact716 fact740 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact749 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic49 _ _ _ fact716 fact721 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact750 : ¬(SecondCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic4 _ _ fact720 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact751 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic49 _ _ _ fact716 fact750 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact752 : TopologicalSpace.SeparableSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact717 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact753 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic38 _ _ _ fact716 fact752 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact754 : SeqCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic9 _ _ _ fact718 fact717 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact755 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic38 _ _ _ fact716 fact754 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact756 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic50 _ _ fact716 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact757 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic4 _ _ fact756 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact758 : WeaklyLocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact718 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact759 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic38 _ _ _ fact716 fact758 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact760 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic12 _ _ _ fact759 fact745 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact761 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic50 _ _ fact716 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact762 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic3 _ _ fact761 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact763 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic4 _ _ fact760 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact764 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic4 _ _ fact760 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact765 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic50 _ _ fact716 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact766 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact767 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h1365 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h1365
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h1365
    exact (not_subsingleton X))
theorem fact768 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic27 _ _ _ fact766 fact767 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact769 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact770 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact771 : PerfectlyNormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact770 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact772 : CompletelyNormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact771 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact773 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact770 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact774 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact773 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact775 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact770 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact776 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact769 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact777 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic25 _ _ _ fact770 fact767 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact778 : PreirreducibleSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact770 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact779 : ExtremallyDisconnected (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact778 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact780 : SecondCountableTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact781 : FirstCountableTopology (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact780 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℕ) ⊤)))
theorem fact782 : LindelofSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact780 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (WithTopology (ℕ) ⊤)))
theorem fact783 : LocallyPathConnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact770 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact784 : LocallyConnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact783 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact785 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact770 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact786 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic15 _ _ _ fact785 fact768 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact787 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℕ) ⊤)) :=
  propLogic3 _ _ fact786 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact788 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact770 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact789 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact788 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact790 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact774 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact791 : TopologicalSpace.SeparableSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact780 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℕ) ⊤)))
theorem fact792 : SeqCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic9 _ _ _ fact769 fact766 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact793 : SigmaCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact769 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact794 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact770 fact767 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact795 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact794 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact796 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact775 fact777 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact797 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact786 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact798 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact786 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact799 : WeaklyLocallyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact769 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact800 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact801 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
theorem fact802 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic3 _ _ fact801 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact803 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact804 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact803 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact805 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact804 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact806 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact805 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact807 : ParacompactSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact804 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact808 : T2Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact804 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact809 : NormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic5 _ _ _ fact807 fact808 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact810 : RegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact804 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact811 : R0Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact810 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact812 : CompletelyRegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic5 _ _ _ fact809 fact811 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact813 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact800 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact814 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact813 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact815 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact816 : LindelofSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact815 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact817 : ¬(CountablyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic13 _ _ _ fact816 fact802 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact818 : FirstCountableTopology TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact815 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact819 : TopologyByExample.SubmetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact804 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact820 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact819 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact821 : T1Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact808 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition822 : Nonempty TopologyByExample.IrrationalCoordinatePlane := by
  have h1463 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  exact h1463
theorem fact823 : TopologyByExample.HasClosedPoint TopologyByExample.IrrationalCoordinatePlane :=
  have _h1464 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition822
  propLogic1 _ _ fact821 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact824 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
theorem fact825 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic4 _ _ fact802 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact826 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact827 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact826 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact828 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact827 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact829 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact815 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact830 : ¬(SeqCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic29 _ _ _ fact804 fact802 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact831 : T0Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic1 _ _ fact821 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact832 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic4 _ _ fact824 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact833 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic4 _ _ fact832 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact834 : T25Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic2 _ _ fact820 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact835 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
theorem fact836 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic6 _ _ _ fact814 fact825 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact837 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact838 : T2Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact837 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
theorem fact839 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
theorem fact840 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact841 : SigmaCompactSpace TopologyByExample.IrregularLattice :=
  propLogic7 _ _ _ fact839 fact840 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.IrregularLattice)))
theorem fact842 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact837 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact843 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact844 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact843 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact845 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact844 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact846 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic4 _ _ fact845 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact847 : ¬(NormalSpace TopologyByExample.IrregularLattice) :=
  propLogic52 _ _ _ _ _ fact838 fact841 fact842 fact846 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.IrregularLattice)))
theorem fact848 : ¬(CompletelyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact847 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact849 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
theorem fact850 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact849 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact851 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact839 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
theorem fact852 : TopologicalSpace.SeparableSpace TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact839 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrregularLattice)))
theorem fact853 : T0Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact840 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact854 : T1Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact838 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
theorem fact855 : T25Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact837 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.IrregularLattice)))
theorem fact856 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic29 _ _ _ fact838 fact844 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact857 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact858 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact859 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact860 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact859 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact861 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact860 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact862 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact863 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact864 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic9 _ _ _ fact862 fact863 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact865 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact859 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact866 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic25 _ _ _ fact864 fact865 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact867 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact866 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact868 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact869 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact868 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact870 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact858 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact871 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyLine) :=
  propLogic27 _ _ _ fact864 fact870 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact872 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic10 _ _ _ fact869 fact871 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KhalimskyLine)))
theorem fact873 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact857 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact874 : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.hasClosedPoint
theorem fact875 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact865 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact876 : LindelofSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact863 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KhalimskyLine)))
theorem fact877 : LocallyPathConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact857 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact878 : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.locallyRelativelyCompactSpace
theorem fact879 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact880 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic29 _ _ _ fact879 fact866 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact881 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact880 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact882 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic9 _ _ _ fact862 fact877 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact883 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact867 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact884 : ¬(RegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic31 _ _ _ fact876 fact866 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact885 : TopologicalSpace.SeparableSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact863 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact886 : ¬(SeqCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact860 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact887 : SigmaCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact863 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact888 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ _ fact862 fact870 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact889 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic26 _ _ _ fact868 fact888 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact890 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact888 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact891 : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact880 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact892 : WeaklyLocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact878 (fun _ ↦ «conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact893 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ _ fact862 fact875 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact894 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact895 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic19 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact896 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact897 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1576 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h1575 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic1 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact896 h1576
    exact h1575
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact898 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1578 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1577 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact896 h1578
    exact h1577
theorem fact899 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact900 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic53 _ _ _ _ fact897 fact898 fact899 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact901 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic54 _ _ _ _ fact898 fact899 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact902 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact903 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact902 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact904 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact905 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact904 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact906 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic55 _ _ _ fact903 fact905 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact907 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact895 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact908 : T1Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact898 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact909 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact910 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact911 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic28 _ _ _ fact909 fact910 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact912 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic56 _ _ _ fact908 fact911 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition913 : Nonempty TopologyByExample.OpenLongRay := by
  have h1598 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h1598
theorem fact914 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h1599 : Nonempty TopologyByExample.OpenLongRay := condition913
  propLogic1 _ _ fact908 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact915 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic57 _ _ fact914 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact916 : SigmaCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact895 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact917 : LindelofSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact916 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact918 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact919 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact920 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact921 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic35 _ _ fact920 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact922 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic3 _ _ fact921 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact923 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic54 _ _ _ _ fact898 fact899 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact924 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact894 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact925 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic54 _ _ _ _ fact898 fact899 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact926 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact927 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact926 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact928 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact927 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact929 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic35 _ _ fact928 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
theorem fact930 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic18 _ _ fact927 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact931 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem fact932 : SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic58 _ _ fact931 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact933 : T0Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact908 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact934 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic21 _ _ fact933 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact935 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic21 _ _ fact908 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact936 : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic59 _ _ _ fact898 fact899 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact937 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact938 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact937 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact939 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ _ fact905 fact938 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact940 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic35 _ _ fact939 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact941 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact939 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact942 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic35 _ _ fact941 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay)))
theorem fact943 : T25Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic60 _ _ _ fact898 fact899 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact944 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact895 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact945 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact920 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact946 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ _ fact905 fact945 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact947 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic35 _ _ fact946 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
theorem fact948 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MichaelLine) := TopologyByExample.MichaelLine.not_weaklyLocallyCompactSpace
theorem fact949 : ¬(CompactSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact948 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
theorem fact950 : CompletelyNormalSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instCompletelyNormalSpace
theorem fact951 : ZeroDimensionalSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instZeroDimensionalSpace
theorem fact952 : CompletelyRegularSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact951 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MichaelLine)))
theorem fact953 : TotallySeparatedSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instTotallySeparatedSpace
theorem fact954 : TotallyDisconnectedSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact953 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.MichaelLine)))
theorem fact955 : ¬(DiscreteTopology TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact948 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
theorem fact956 : ¬(PreconnectedSpace TopologyByExample.MichaelLine) :=
  propLogic10 _ _ _ fact954 fact955 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.MichaelLine)))
theorem fact957 : ¬(∀ s : Set TopologyByExample.MichaelLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.MichaelLine.not_countableExtent
theorem fact958 : ¬(∀ s : Set TopologyByExample.MichaelLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ fact957 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.MichaelLine)) (h1 := h1))
theorem fact959 : ¬(CountablyCompactSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact958 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.MichaelLine)))
theorem fact960 : FirstCountableTopology TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instFirstCountableTopology
theorem fact961 : ¬(LindelofSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact957 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.MichaelLine)))
theorem fact962 : ¬(PerfectlyNormalSpace TopologyByExample.MichaelLine) := TopologyByExample.MichaelLine.not_perfectlyNormalSpace
theorem fact963 : ¬(LocallyConnectedSpace TopologyByExample.MichaelLine) :=
  propLogic10 _ _ _ fact951 fact962 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MichaelLine)))
theorem fact964 : ¬(LocallyPathConnectedSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact963 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MichaelLine)))
theorem fact965 : ParacompactSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instParacompactSpace
theorem fact966 : TopologyByExample.MetacompactSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact965 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.MichaelLine)))
theorem fact967 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact962 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MichaelLine)))
theorem fact968 : NormalSpace TopologyByExample.MichaelLine :=
  propLogic2 _ _ fact950 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MichaelLine)))
theorem fact969 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact956 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MichaelLine)))
theorem fact970 : RegularSpace TopologyByExample.MichaelLine :=
  propLogic2 _ _ fact952 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.MichaelLine)))
theorem fact971 : ¬(SecondCountableTopology TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact961 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
theorem fact972 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MichaelLine) :=
  propLogic15 _ _ _ fact966 fact961 (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
theorem fact973 : ¬(SeqCompactSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact959 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.MichaelLine)))
theorem fact974 : ¬(SigmaCompactSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact961 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
theorem fact975 : T2Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact953 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MichaelLine)))
theorem fact976 : T1Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact975 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MichaelLine)))
theorem fact977 : T0Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact976 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.MichaelLine)))
theorem fact978 : T25Space TopologyByExample.MichaelLine :=
  propLogic2 _ _ fact953 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MichaelLine)))
theorem fact979 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem fact980 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact979 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact981 : ¬(CompletelyNormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_completelyNormalSpace
theorem fact982 : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact983 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact984 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact985 : ¬(DiscreteTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact984 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact986 : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.extremallyDisconnected
theorem fact987 : ¬(SeqCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_seqCompactSpace
theorem fact988 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic28 _ _ _ fact983 fact987 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact989 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact988 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact990 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic3 _ _ fact989 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact991 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact992 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic1 _ _ fact991 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition993 : Nonempty TopologyByExample.NovakSpace.Carrier := by
  have h1713 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  exact h1713
theorem fact994 : TopologyByExample.HasClosedPoint TopologyByExample.NovakSpace.Carrier :=
  have _h1714 : Nonempty TopologyByExample.NovakSpace.Carrier := condition993
  propLogic1 _ _ fact992 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact995 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact981 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact996 : RegularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact982 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact997 : ¬(NormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_normalSpace
theorem fact998 : ¬(LindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic14 _ _ _ fact996 fact997 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact999 : TotallySeparatedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic9 _ _ _ fact986 fact991 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1000 : TotallyDisconnectedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic1 _ _ fact999 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1001 : ¬(LocallyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic12 _ _ _ fact1000 fact985 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1002 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ _ fact986 fact991 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1003 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact1002 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1004 : ¬(LocallyPathConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic13 _ _ _ fact1003 fact985 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1005 : ¬(SecondCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact998 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1006 : TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact996 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1007 : TopologicalSpace.SeparableSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.separableSpace
theorem fact1008 : T0Space TopologyByExample.NovakSpace.Carrier :=
  propLogic1 _ _ fact992 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1009 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic4 _ _ fact997 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1010 : T25Space TopologyByExample.NovakSpace.Carrier :=
  propLogic2 _ _ fact999 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1011 : ZeroDimensionalSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic9 _ _ _ fact986 fact1006 (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1012 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1013 : ¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact1012 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1014 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic19 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1015 : PreconnectedSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1014 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)))
theorem fact1016 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1017 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1016 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact1018 : CountablyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic21 _ _ fact1017 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1019 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1020 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1760 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1759 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1019 h1760
    exact h1759
theorem fact1021 : T1Space TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1020 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1022 : Nonempty TopologyByExample.OmegaOne := by
  have h1762 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1762
theorem fact1023 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h1763 : Nonempty TopologyByExample.OmegaOne := condition1022
  propLogic1 _ _ fact1021 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1024 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1023 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1025 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic15 _ _ _ fact1017 fact1012 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1026 : ¬(LindelofSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact1025 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1027 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic19 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1028 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1774 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h1773 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic7 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact1019 fact1017 h1774
    exact h1773
theorem fact1029 : SeqCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic21 _ _ fact1028 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1030 : ¬(SigmaCompactSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1025 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1031 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact1030 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1032 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1033 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) :=
  propLogic21 _ _ fact1032 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1034 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ fact1012 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1035 : ¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic18 _ _ fact1034 («conditional_rule.closed-extension-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1036 : T1Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic48 _ _ fact1021 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1037 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := by
  have h1790 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h1790
theorem fact1038 : ¬(NormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1791 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := condition1037
  propLogic61 _ _ fact1036 («conditional_rule.closed-extension-not-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1039 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic3 _ _ fact1038 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1040 : Nonempty (ℕ → TopologyByExample.OmegaOne) := by
  have h1796 : Nonempty (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h1796
theorem fact1041 : ¬(RegularSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1797 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1040
  propLogic20 _ («conditional_rule.closed-extension-not-regular» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1042 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic3 _ _ fact1041 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1043 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic48 _ _ fact1028 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1044 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1043 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1045 : CountablyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ fact1044 («conditional_rule.closed-extension-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1046 : PreirreducibleSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic19 _ («conditional_rule.closed-extension-hyperconnected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1047 : ExtremallyDisconnected (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1046 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1048 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact1049 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic48 _ _ fact1048 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact1050 : FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ fact1049 («conditional_rule.closed-extension-first-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1051 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic24 _ _ fact1025 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1052 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic18 _ _ fact1051 («conditional_rule.closed-extension-lindelof» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1053 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic19 _ («conditional_rule.closed-extension-locally-path-connected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1054 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1053 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1055 : ¬(T2Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1824 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1040
  propLogic20 _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1056 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic3 _ _ fact1055 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1057 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1828 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1040
  propLogic20 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1058 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact1059 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1058 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact1060 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1059 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1061 : ¬(SecondCountableTopology (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ fact1060 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact1062 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic18 _ _ fact1061 («conditional_rule.closed-extension-second-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1063 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic19 _ («conditional_rule.closed-extension-separable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1064 : SeqCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ fact1043 («conditional_rule.closed-extension-sequentially-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1065 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic62 _ _ fact1012 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1066 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic18 _ _ fact1065 («conditional_rule.closed-extension-sigma-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1067 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1068 : T0Space TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1067 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1069 : T0Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic48 _ _ fact1068 («conditional_rule.countable-power-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1070 : T0Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ fact1069 («conditional_rule.closed-extension-t0» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1071 : ¬(T1Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1853 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1040
  propLogic20 _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1072 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1856 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1040
  propLogic20 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1073 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1859 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1040
  propLogic20 _ («conditional_rule.closed-extension-not-totally-separated» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1074 : ¬(T25Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic4 _ _ fact1055 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1075 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic62 _ _ fact1012 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1076 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic18 _ _ fact1075 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1077 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1868 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1040
  propLogic20 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1078 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Appert)))
theorem fact1079 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact1080 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact1079 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact1081 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic48 _ _ fact1080 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact1082 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic19 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact1083 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact1084 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact1085 : T2Space TopologyByExample.Appert :=
  propLogic1 _ _ fact1084 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact1086 : T1Space TopologyByExample.Appert :=
  propLogic1 _ _ fact1085 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact1087 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact1088 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic3 _ _ fact1087 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact1089 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic30 _ _ _ _ fact1083 fact1086 fact1088 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1090 : ¬(LocallyCompactSpace TopologyByExample.Appert) :=
  propLogic3 _ _ fact1089 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact1091 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic46 _ _ fact1090 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact1092 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic12 _ _ _ fact1082 fact1091 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1093 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic3 _ _ fact1092 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1094 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.Appert)))
theorem fact1095 : Countable TopologyByExample.Appert := inferInstance
theorem fact1096 : Countable (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic48 _ _ fact1095 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Appert)))
theorem fact1097 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic19 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.Appert)))
theorem fact1098 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact1084 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact1099 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic12 _ _ _ fact1098 fact1088 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1100 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic46 _ _ fact1099 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact1101 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic3 _ _ fact1100 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1102 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic0 _ _ _ fact1083 fact1086 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact1103 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic13 _ _ _ fact1102 fact1088 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1104 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic3 _ _ fact1103 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact1105 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic46 _ _ fact1104 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Appert)))
theorem fact1106 : ¬(FrechetUrysohnSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic24 _ _ fact1103 («conditional_rule.open-extension-frechet-urysohn-reflects» (X := (TopologyByExample.Appert)))
theorem fact1107 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.Appert)))
theorem fact1108 : HereditarilyLindelofSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact1095 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.Appert)))
theorem fact1109 : NormalSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact1080 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact1110 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact1095 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact1111 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic63 _ _ _ _ _ fact1109 fact1085 fact1110 fact1098 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact1112 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact1111 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact1113 : RegularSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact1112 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact1114 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Appert :=
  propLogic0 _ _ _ fact1108 fact1113 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-regular-implies-hereditarily-paracompact» (X := (TopologyByExample.Appert)))
theorem fact1115 : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic58 _ _ fact1114 («conditional_rule.open-extension-hereditarily-paracompact» (X := (TopologyByExample.Appert)))
theorem fact1116 : ¬(SecondCountableTopology TopologyByExample.Appert) :=
  propLogic4 _ _ fact1104 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact1117 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic46 _ _ fact1116 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Appert)))
theorem fact1118 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic3 _ _ fact1117 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1119 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic19 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.Appert)))
theorem fact1120 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic4 _ _ fact1099 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact1121 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic46 _ _ fact1120 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.Appert)))
theorem fact1122 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic4 _ _ fact1105 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1123 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.Appert)))
theorem fact1124 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.Appert)))
theorem fact1125 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic6 _ _ _ fact1097 fact1105 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1126 : TopologicalSpace.SeparableSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact1095 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.Appert)))
theorem fact1127 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic48 _ _ fact1126 («conditional_rule.open-extension-separable» (X := (TopologyByExample.Appert)))
theorem fact1128 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic19 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.Appert)))
theorem fact1129 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic19 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact1130 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact1079 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact1131 : T0Space TopologyByExample.Appert :=
  propLogic2 _ _ fact1130 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact1132 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic48 _ _ fact1131 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Appert)))
theorem fact1133 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic64 _ _ _ _ fact1096 fact1123 fact1125 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1134 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic65 _ _ _ _ fact1078 fact1115 fact1106 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1135 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic6 _ _ _ fact1094 fact1101 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1136 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic4 _ _ fact1134 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1137 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic4 _ _ fact1134 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1138 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic6 _ _ _ fact1094 fact1118 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact1139 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1140 : CountablyCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-countably-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1141 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact1142 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1141 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact1143 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact1142 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1144 : FirstCountableTopology (ℕ → WithDiscreteTopology ℝ) :=
  propLogic48 _ _ fact1143 («conditional_rule.countable-power-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1145 : FirstCountableTopology (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ fact1144 («conditional_rule.open-extension-first-countable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1146 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1147 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h2002 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2002
  have h2003 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2002
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h2003
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2002
    let h_infinite := h2003
    exact (Infinite.not_finite))
theorem fact1148 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact1147 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact1149 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic27 _ _ _ fact1141 fact1148 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact1150 : ¬(LocallyConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic66 _ _ _ fact1149 («conditional_rule.countable-power-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1151 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic18 _ _ fact1150 («conditional_rule.open-extension-locally-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1152 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact1149 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1153 : ¬(LocallyPathConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic67 _ _ _ fact1152 («conditional_rule.countable-power-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1154 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic18 _ _ fact1153 («conditional_rule.open-extension-locally-path-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1155 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1156 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h2021 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2021
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2021
    exact (not_countable))
theorem fact1157 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic12 _ _ _ fact1141 fact1156 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact1158 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact1157 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact1159 : ¬(TopologicalSpace.SeparableSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic46 _ _ fact1158 («conditional_rule.countable-power-separable» (X := (WithDiscreteTopology ℝ)))
theorem fact1160 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic18 _ _ fact1159 («conditional_rule.open-extension-separable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1161 : SeqCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-sequentially-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1162 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1141 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact1163 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1162 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact1164 : T0Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic48 _ _ fact1163 («conditional_rule.countable-power-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact1165 : T0Space (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ fact1164 («conditional_rule.open-extension-t0» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1166 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1167 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h2041 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h2040 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic1 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact129 h2041
    exact h2040
theorem fact1168 : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic53 _ _ _ _ fact1167 fact130 fact170 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact1169 : CompletelyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic48 _ _ fact1168 («conditional_rule.open-extension-completely-normal» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1170 : Nonempty (OnePoint TopologyByExample.LongRay) := by
  have h2045 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h2045
theorem fact1171 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2046 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1170
  propLogic20 _ («conditional_rule.open-extension-not-completely-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1172 : PreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1173 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic56 _ _ _ fact131 fact139 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
theorem fact1174 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic46 _ _ fact1173 («conditional_rule.open-extension-first-countable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1175 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1176 : LindelofSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic19 _ («conditional_rule.open-extension-lindelof» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1177 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
theorem fact1178 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact1179 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1178 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact1180 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic55 _ _ _ fact104 fact1179 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1181 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h2064 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h2059 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic7 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact1177 fact1180 h2064
    exact h2059
theorem fact1182 : LocallyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic48 _ _ fact1181 («conditional_rule.open-extension-locally-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1183 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact1184 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic26 _ _ _ fact1180 fact1183 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1185 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic46 _ _ fact1184 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1186 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2071 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1170
  propLogic20 _ («conditional_rule.open-extension-not-metrizable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1187 : NormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1188 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1189 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2078 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1170
  propLogic20 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1190 : ¬(RegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2081 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1170
  propLogic20 _ («conditional_rule.open-extension-not-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1191 : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic35 _ _ fact153 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)))
theorem fact1192 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic46 _ _ fact1191 («conditional_rule.open-extension-second-countable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1193 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic18 _ _ fact152 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
theorem fact1194 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  propLogic46 _ _ fact1193 («conditional_rule.open-extension-separable» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1195 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic21 _ _ fact162 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact1196 : T0Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic48 _ _ fact1195 («conditional_rule.open-extension-t0» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1197 : ¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2096 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1170
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1198 : ¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2099 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1170
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1199 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2102 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1170
  propLogic20 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1200 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2105 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1170
  propLogic20 _ («conditional_rule.open-extension-not-totally-separated» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1201 : ¬(T25Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2108 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1170
  propLogic20 _ («conditional_rule.open-extension-not-urysohn» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1202 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay)) :=
  propLogic19 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1203 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.LongRay))) :=
  have _h2113 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1170
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1204 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
theorem fact1205 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h2122 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2123 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2122
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2123
  have h2124 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2122
    let h_uncountable := h2123
    exact (inferInstance))
  let : Infinite ℝ := h2124
  (by
    let X := ℝ
    let h_continuum := h2122
    let h_uncountable := h2123
    let h_infinite := h2124
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1206 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact1205 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact1207 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1208 : R0Space (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact1207 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (CofiniteTopology ℝ)))
theorem fact1209 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h2133 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2134 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2133
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2134
  (by
    let X := ℝ
    let h_continuum := h2133
    let h_uncountable := h2134
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact1210 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact1209 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1211 : ¬(IndiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact1210 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact1212 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic15 _ _ _ fact1208 fact1211 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (CofiniteTopology ℝ)))
theorem fact1213 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic25 _ _ _ fact1206 fact1212 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℝ)))
theorem fact1214 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact1213 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact1215 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic46 _ _ fact1214 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1216 : Nonempty (CofiniteTopology ℝ) := by
  have h2143 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2144 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2143
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2144
  have h2145 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2143
    let h_uncountable := h2144
    exact (inferInstance))
  let : Infinite ℝ := h2145
  have h2142 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2143
    let h_uncountable := h2144
    let h_infinite := h2145
    exact (inferInstance))
  exact h2142
theorem fact1217 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2146 : Nonempty (CofiniteTopology ℝ) := condition1216
  propLogic20 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℝ)))
theorem fact1218 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℝ)))
theorem fact1219 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact1220 : ExtremallyDisconnected (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic68 _ _ fact1205 («conditional_rule.open-extension-extremally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1221 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic46 _ _ fact1209 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1222 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact1223 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact1224 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1225 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic48 _ _ fact1224 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℝ)))
theorem fact1226 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h2166 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h2166
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact1227 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact1226 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1228 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic48 _ _ fact1227 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1229 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2170 : Nonempty (CofiniteTopology ℝ) := condition1216
  propLogic20 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact1230 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℝ)))
theorem fact1231 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1232 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2177 : Nonempty (CofiniteTopology ℝ) := condition1216
  propLogic20 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℝ)))
theorem fact1233 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2180 : Nonempty (CofiniteTopology ℝ) := condition1216
  propLogic20 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℝ)))
theorem fact1234 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic46 _ _ fact1210 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact1235 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1236 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic48 _ _ fact1235 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℝ)))
theorem fact1237 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℝ)))
theorem fact1238 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact1239 : T0Space (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact1207 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact1240 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic48 _ _ fact1239 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact1241 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2196 : Nonempty (CofiniteTopology ℝ) := condition1216
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact1242 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2199 : Nonempty (CofiniteTopology ℝ) := condition1216
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact1243 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2202 : Nonempty (CofiniteTopology ℝ) := condition1216
  propLogic20 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1244 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2205 : Nonempty (CofiniteTopology ℝ) := condition1216
  propLogic20 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact1245 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2208 : Nonempty (CofiniteTopology ℝ) := condition1216
  propLogic20 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact1246 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic19 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact1247 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2213 : Nonempty (CofiniteTopology ℝ) := condition1216
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact1248 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic46 _ _ fact378 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1249 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := by
  have h2219 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition183
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h2219
  have h2220 : Nonempty (WithTopology Bool ⊤) := condition377
  let : Nonempty (WithTopology Bool ⊤) := h2220
  have h2218 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  exact h2218
theorem fact1250 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2221 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1249
  propLogic20 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1251 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1252 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic46 _ _ fact383 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1253 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1254 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic48 _ _ fact386 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1255 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic46 _ _ fact387 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1256 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2234 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1249
  propLogic20 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1257 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1258 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1259 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2241 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1249
  propLogic20 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1260 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2244 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1249
  propLogic20 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1261 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic46 _ _ fact391 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1262 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic46 _ _ fact392 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1263 : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic46 _ _ fact395 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1264 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2253 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1249
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1265 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2256 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1249
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1266 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2259 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1249
  propLogic20 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1267 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2262 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1249
  propLogic20 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1268 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2265 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1249
  propLogic20 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1269 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic19 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1270 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2270 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1249
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1271 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1272 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ fact111 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1273 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2277 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1274 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1275 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1276 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ fact127 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1277 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1278 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1279 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1280 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact1279 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1281 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1280 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1282 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact1283 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact1282 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1284 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1283 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1285 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1281 fact1284 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1286 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic48 _ _ fact1285 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1287 : LocallyPathConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1280 fact1283 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1288 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic48 _ _ fact1287 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1289 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2306 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1290 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1291 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1292 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2313 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1293 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2316 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1294 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ fact154 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1295 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2322 : Nonempty TopologyByExample.ContinuumCube := condition106
  propLogic24 _ _ fact152 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1296 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ fact1295 («conditional_rule.open-extension-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1297 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1298 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1299 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic48 _ _ fact164 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1300 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2332 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1301 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2335 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1302 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2338 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1303 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2341 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1304 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2344 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1305 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic19 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1306 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h2349 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition115
  propLogic20 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1307 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1308 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact1309 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact1310 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1309 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1311 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic25 _ _ _ fact1308 fact1310 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1312 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact1313 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1314 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1315 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1316 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1315 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1317 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1314 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1318 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic31 _ _ _ fact1316 fact1317 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1319 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact1318 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1320 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1321 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1320 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1322 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact1321 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1323 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1313 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1324 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1323 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1325 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1307 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1326 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1308 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1327 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2376 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2376
theorem fact1328 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h2377 : Nonempty TopologyByExample.PosetTwoZeros := condition1327
  propLogic0 _ _ _ fact1313 fact1326 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1329 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1312 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1330 : LindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1315 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1331 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1320 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1332 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1307 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1333 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact1317 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1334 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1335 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic9 _ _ _ fact1334 fact1321 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1336 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact1335 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1337 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic9 _ _ _ fact1315 fact1325 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1338 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1315 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1339 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic9 _ _ _ fact1313 fact1315 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1340 : SigmaCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1313 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1341 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic64 _ _ _ _ fact1315 fact1334 fact1317 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1342 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1329 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1343 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact1342 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1344 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1313 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1345 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ _ fact1331 fact1317 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1346 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact1347 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact1346 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1348 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h2414 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h2414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1349 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2416 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2416
theorem fact1350 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2415 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1348
  have _h2417 : Nonempty TopologyByExample.RealsContinuumPower := condition1349
  propLogic69 _ _ _ fact1347 («conditional_rule.product-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1351 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1352 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact1351 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1353 : ¬(CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2422 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1348
  propLogic35 _ _ fact1352 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1354 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1355 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact1354 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1356 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact1354 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1357 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ _ fact1355 fact1356 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1358 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact1359 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1358 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1360 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1359 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1361 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ _ fact1357 fact1360 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1362 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1363 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic5 _ _ _ fact1361 fact1362 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1364 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1365 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1366 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ fact1365 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1367 : PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic5 _ _ _ fact1364 fact1366 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1368 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1369 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1368 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1370 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic13 _ _ _ fact1369 fact1347 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1371 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2447 : Nonempty TopologyByExample.RealsContinuumPower := condition1349
  propLogic35 _ _ fact1370 («conditional_rule.product-countably-compact-first-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1372 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1373 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2450 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1348
  propLogic35 _ _ fact1372 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1374 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic2 _ _ fact1362 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1375 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic14 _ _ _ fact1374 fact1351 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1376 : ¬(LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2457 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1348
  propLogic35 _ _ fact1375 («conditional_rule.product-lindelof-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1377 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact1378 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1379 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ fact1378 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1380 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic5 _ _ _ fact1377 fact1379 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1381 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic27 _ _ _ fact1368 fact1346 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1382 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact1381 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1383 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic13 _ _ _ fact1358 fact1382 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1384 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2470 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1348
  have _h2471 : Nonempty TopologyByExample.RealsContinuumPower := condition1349
  propLogic69 _ _ _ fact1383 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1385 : ¬(NormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2474 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1348
  propLogic35 _ _ fact1351 («conditional_rule.product-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1386 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact1387 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact1386 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1388 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h2481 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1348
  propLogic4 _ _ fact1387 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1389 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic14 _ _ _ fact1358 fact1388 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1390 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2484 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1348
  have _h2485 : Nonempty TopologyByExample.RealsContinuumPower := condition1349
  propLogic69 _ _ _ fact1389 («conditional_rule.product-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1391 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1352 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1392 : ¬(PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2490 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1348
  propLogic35 _ _ fact1391 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1393 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact1354 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1394 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic5 _ _ _ fact1393 fact1374 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1395 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1372 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1396 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2499 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1348
  propLogic35 _ _ fact1395 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1397 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact1368 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1398 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1399 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic5 _ _ _ fact1397 fact1398 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1400 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  propLogic4 _ _ fact1371 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))))
theorem fact1401 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2508 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1348
  have _h2509 : Nonempty TopologyByExample.RealsContinuumPower := condition1349
  propLogic69 _ _ _ fact1346 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1402 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact1369 fact1346 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1403 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2514 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1348
  have _h2515 : Nonempty TopologyByExample.RealsContinuumPower := condition1349
  propLogic69 _ _ _ fact1402 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1404 : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
theorem fact1405 : PerfectlyNormalSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1406 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) := TopologyByExample.RadialInterval.not_firstCountableTopology
theorem fact1407 : ¬(CountablyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic10 _ _ _ fact1405 fact1406 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1408 : ¬(CompactSpace TopologyByExample.RadialInterval) :=
  propLogic3 _ _ fact1407 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1409 : CompletelyNormalSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1405 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1410 : NormalSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1409 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1411 : T1Space TopologyByExample.RadialInterval := inferInstance
theorem fact1412 : R0Space TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1411 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RadialInterval)))
theorem fact1413 : CompletelyRegularSpace TopologyByExample.RadialInterval :=
  propLogic5 _ _ _ fact1410 fact1412 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1414 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1415 : PreconnectedSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1414 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1416 : ¬(∀ s : Set TopologyByExample.RadialInterval, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic44 _ _ fact1404 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialInterval)) (h1 := h1))
theorem fact1417 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1405 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialInterval)))
theorem fact1418 : T0Space TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1411 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1419 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ _ fact1413 fact1418 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RadialInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1420 : Nonempty TopologyByExample.RadialInterval := by
  have h2540 : Nonempty TopologyByExample.RadialInterval := inferInstance
  exact h2540
theorem fact1421 : TopologyByExample.HasClosedPoint TopologyByExample.RadialInterval :=
  have _h2541 : Nonempty TopologyByExample.RadialInterval := condition1420
  propLogic1 _ _ fact1411 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1422 : ¬(LindelofSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1416 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialInterval)))
theorem fact1423 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.locallyArcConnectedSpace
theorem fact1424 : LocallyPathConnectedSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1423 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1425 : LocallyConnectedSpace TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1424 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1426 : RegularSpace TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1413 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1427 : ¬(SecondCountableTopology TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1406 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1428 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialInterval) :=
  propLogic70 _ _ _ fact1404 fact1417 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RadialInterval)) (h2 := h2))
theorem fact1429 : ¬(SeqCompactSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1407 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1430 : ¬(SigmaCompactSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ fact1422 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1431 : T25Space TopologyByExample.RadialInterval :=
  propLogic2 _ _ fact1419 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1432 : T2Space TopologyByExample.RadialInterval :=
  propLogic1 _ _ fact1431 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1433 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic15 _ _ _ fact1405 fact1406 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1434 : ∃ s : Set TopologyByExample.RadialMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialMetric.exists_closed_discrete_continuum_le
theorem fact1435 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialMetric) := TopologyByExample.RadialMetric.not_weaklyLocallyCompactSpace
theorem fact1436 : ¬(CompactSpace TopologyByExample.RadialMetric) :=
  propLogic3 _ _ fact1435 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RadialMetric)))
theorem fact1437 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialMetric := inferInstance
theorem fact1438 : TopologicalSpace.MetrizableSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1437 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RadialMetric)))
theorem fact1439 : PerfectlyNormalSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1438 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RadialMetric)))
theorem fact1440 : CompletelyNormalSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1439 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialMetric)))
theorem fact1441 : ParacompactSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1438 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RadialMetric)))
theorem fact1442 : T2Space TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1438 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RadialMetric)))
theorem fact1443 : NormalSpace TopologyByExample.RadialMetric :=
  propLogic5 _ _ _ fact1441 fact1442 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RadialMetric)))
theorem fact1444 : RegularSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1438 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RadialMetric)))
theorem fact1445 : R0Space TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1444 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.RadialMetric)))
theorem fact1446 : CompletelyRegularSpace TopologyByExample.RadialMetric :=
  propLogic5 _ _ _ fact1443 fact1445 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RadialMetric)))
theorem fact1447 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialMetric := inferInstance
theorem fact1448 : PreconnectedSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1447 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialMetric)))
theorem fact1449 : ¬(∀ s : Set TopologyByExample.RadialMetric, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic44 _ _ fact1434 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialMetric)) (h1 := h1))
theorem fact1450 : ¬(LindelofSpace TopologyByExample.RadialMetric) :=
  propLogic4 _ _ fact1449 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialMetric)))
theorem fact1451 : ¬(∀ S : Set (Set TopologyByExample.RadialMetric), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic14 _ _ _ fact1441 fact1450 (fun _ h2 ↦ «conditional_rule.paracompact-countable-chain-condition-implies-lindelof» (X := (TopologyByExample.RadialMetric)) (h2 := h2))
theorem fact1452 : ¬(∀ s : Set TopologyByExample.RadialMetric, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ fact1449 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.RadialMetric)) (h1 := h1))
theorem fact1453 : ¬(CountablyCompactSpace TopologyByExample.RadialMetric) :=
  propLogic3 _ _ fact1452 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.RadialMetric)))
theorem fact1454 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1439 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialMetric)))
theorem fact1455 : FirstCountableTopology TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1438 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RadialMetric)))
theorem fact1456 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1438 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.RadialMetric)))
theorem fact1457 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1456 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialMetric)))
theorem fact1458 : T1Space TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1442 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RadialMetric)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1459 : Nonempty TopologyByExample.RadialMetric := by
  have h2608 : Nonempty TopologyByExample.RadialMetric := inferInstance
  exact h2608
theorem fact1460 : TopologyByExample.HasClosedPoint TopologyByExample.RadialMetric :=
  have _h2609 : Nonempty TopologyByExample.RadialMetric := condition1459
  propLogic1 _ _ fact1458 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialMetric)))
theorem fact1461 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialMetric := TopologyByExample.RadialMetric.locallyArcConnectedSpace
theorem fact1462 : LocallyPathConnectedSpace TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1461 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialMetric)))
theorem fact1463 : LocallyConnectedSpace TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1462 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialMetric)))
theorem fact1464 : ¬(SecondCountableTopology TopologyByExample.RadialMetric) :=
  propLogic4 _ _ fact1450 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RadialMetric)))
theorem fact1465 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialMetric) :=
  propLogic4 _ _ fact1451 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RadialMetric)))
theorem fact1466 : ¬(SeqCompactSpace TopologyByExample.RadialMetric) :=
  propLogic29 _ _ _ fact1438 fact1436 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.RadialMetric)))
theorem fact1467 : ¬(SigmaCompactSpace TopologyByExample.RadialMetric) :=
  propLogic4 _ _ fact1450 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialMetric)))
theorem fact1468 : T0Space TopologyByExample.RadialMetric :=
  propLogic1 _ _ fact1458 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialMetric)))
theorem fact1469 : T25Space TopologyByExample.RadialMetric :=
  propLogic2 _ _ fact1457 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialMetric)))
theorem fact1470 : Countable ℚ := inferInstance
theorem fact1471 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic1 _ _ fact1470 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact1472 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact1473 : ParacompactSpace ℚ :=
  propLogic2 _ _ fact1472 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact1474 : T2Space ℚ :=
  propLogic2 _ _ fact1472 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact1475 : NormalSpace ℚ :=
  propLogic5 _ _ _ fact1473 fact1474 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact1476 : RegularSpace ℚ :=
  propLogic2 _ _ fact1472 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact1477 : R0Space ℚ :=
  propLogic1 _ _ fact1476 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ)))
theorem fact1478 : CompletelyRegularSpace ℚ :=
  propLogic5 _ _ _ fact1475 fact1477 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ)))
theorem fact1479 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact1480 : ¬(DiscreteTopology ℚ) :=
  propLogic3 _ _ fact1479 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1481 : FirstCountableTopology ℚ :=
  propLogic1 _ _ fact1472 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact1482 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic31 _ _ _ fact1471 fact1480 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact1483 : ZeroDimensionalSpace ℚ :=
  propLogic7 _ _ _ fact1470 fact1478 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact1484 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic13 _ _ _ fact1474 fact1482 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact1485 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic10 _ _ _ fact1483 fact1484 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (ℚ)))
theorem fact1486 : TopologicalSpace.SeparableSpace ℚ :=
  propLogic2 _ _ fact1470 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
theorem fact1487 : T1Space ℚ :=
  propLogic1 _ _ fact1474 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact1488 : T0Space ℚ :=
  propLogic1 _ _ fact1487 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact1489 : TotallySeparatedSpace ℚ :=
  propLogic11 _ _ _ fact1483 fact1488 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℚ)))
theorem fact1490 : TotallyDisconnectedSpace ℚ :=
  propLogic1 _ _ fact1489 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℚ)))
theorem fact1491 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic69 _ _ _ fact1347 («conditional_rule.sum-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1492 : ¬(CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic71 _ _ _ fact1352 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1493 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic72 _ _ _ fact1361 fact1362 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1494 : ¬(PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  have _h2670 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1348
  have _h2671 : Nonempty TopologyByExample.RealsContinuumPower := condition1349
  propLogic20 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1495 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic69 _ _ _ fact1370 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1496 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic71 _ _ _ fact1372 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1497 : ¬(LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic71 _ _ _ fact1375 («conditional_rule.sum-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1498 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic72 _ _ _ fact1377 fact1379 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1499 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic69 _ _ _ fact1383 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1500 : ¬(NormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic71 _ _ _ fact1351 («conditional_rule.sum-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1501 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  have _h2686 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1348
  have _h2687 : Nonempty TopologyByExample.RealsContinuumPower := condition1349
  propLogic20 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1502 : ¬(PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic71 _ _ _ fact1391 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1503 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic72 _ _ _ fact1393 fact1374 («conditional_rule.sum-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1504 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic71 _ _ _ fact1395 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1505 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower)) :=
  propLogic72 _ _ _ fact1397 fact1398 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1506 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic29 _ _ _ fact1354 fact1347 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1507 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic69 _ _ _ fact1506 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1508 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic69 _ _ _ fact1346 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1509 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.RealsContinuumPower))) :=
  propLogic69 _ _ _ fact1402 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1510 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic37 _ _ _ fact220 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1511 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1512 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h2709 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h2708 : CompletelyNormalSpace (ℕ → Bool) := propLogic1 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact1511 h2709
    exact h2708
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1513 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h2712 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h2711 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic2 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact218 h2712
    exact h2711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1514 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h2713 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h2710 : CompletelyNormalSpace ℕ := propLogic1 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact1513 h2713
    exact h2710
theorem fact1515 : CompletelyNormalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1512 fact1514 («conditional_rule.sum-completely-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1516 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact433 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact1517 : CompletelyRegularSpace Bool :=
  propLogic1 _ _ fact1516 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact1518 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic48 _ _ fact1517 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact1519 : CompletelyRegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1518 fact229 («conditional_rule.sum-completely-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1520 : Nonempty (ℕ → Bool) := by
  have h2724 : Nonempty (ℕ → Bool) := inferInstance
  exact h2724
theorem fact1521 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h2725 : Nonempty (ℕ → Bool) := condition1520
  have _h2726 : Nonempty ℕ := condition221
  propLogic20 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1522 : ¬(CountablyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic37 _ _ _ fact238 («conditional_rule.sum-countably-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1523 : FirstCountableTopology (ℕ → Bool) :=
  propLogic48 _ _ fact421 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact1524 : FirstCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1523 fact244 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1525 : TopologyByExample.HasClosedPoint Bool :=
  have _h2737 : Nonempty Bool := condition412
  propLogic0 _ _ _ fact403 fact469 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact1526 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic58 _ _ fact1525 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact1527 : TopologyByExample.HasClosedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic74 _ _ _ fact1526 («conditional_rule.sum-has-closed-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1528 : SecondCountableTopology (ℕ → Bool) :=
  propLogic48 _ _ fact420 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact1529 : LindelofSpace (ℕ → Bool) :=
  propLogic1 _ _ fact1528 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
theorem fact1530 : LindelofSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1529 fact237 («conditional_rule.sum-lindelof» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1531 : ¬(Subsingleton Bool) :=
  have h2751 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2751
  (by
    let X := Bool
    let h_nontrivial := h2751
    exact (not_subsingleton X))
theorem fact1532 : ¬(PreconnectedSpace Bool) :=
  propLogic27 _ _ _ fact433 fact1531 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact1533 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic66 _ _ _ fact1532 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact1534 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic32 _ _ _ fact1533 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1535 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic4 _ _ fact1532 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact1536 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic67 _ _ _ fact1535 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact1537 : ¬(LocallyPathConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic32 _ _ _ fact1536 («conditional_rule.sum-locally-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1538 : NormalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact1512 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact1539 : TopologyByExample.FullyT4Space ℕ :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact1540 : NormalSpace ℕ :=
  propLogic2 _ _ fact1539 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact1541 : NormalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1538 fact1540 («conditional_rule.sum-normal» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1542 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact433 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact1543 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic48 _ _ fact1542 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact1544 : ParacompactSpace (ℕ → Bool) :=
  propLogic2 _ _ fact1543 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact1545 : ParacompactSpace ℕ :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact1546 : ParacompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1544 fact1545 («conditional_rule.sum-paracompact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1547 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h2780 : Nonempty (ℕ → Bool) := condition1520
  have _h2781 : Nonempty ℕ := condition221
  propLogic20 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1548 : RegularSpace Bool :=
  propLogic2 _ _ fact1542 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact1549 : RegularSpace (ℕ → Bool) :=
  propLogic48 _ _ fact1548 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact1550 : RegularSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1549 fact274 («conditional_rule.sum-regular» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1551 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1528 fact243 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1552 : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 _ _ fact420 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact1553 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic48 _ _ fact1552 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact1554 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1553 fact278 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1555 : ¬(SeqCompactSpace ℕ) :=
  propLogic29 _ _ _ fact273 fact220 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact1556 : ¬(SeqCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic37 _ _ _ fact1555 («conditional_rule.sum-sequentially-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1557 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic75 _ _ fact403 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact1558 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1557 fact282 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1559 : T0Space (ℕ → Bool) :=
  propLogic48 _ _ fact469 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact1560 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact1561 : T0Space ℕ :=
  propLogic2 _ _ fact1560 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact1562 : T0Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1559 fact1561 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1563 : T2Space Bool :=
  propLogic2 _ _ fact1542 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact1564 : T1Space Bool :=
  propLogic1 _ _ fact1563 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact1565 : T1Space (ℕ → Bool) :=
  propLogic48 _ _ fact1564 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact1566 : T2Space ℕ :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact1567 : T1Space ℕ :=
  propLogic1 _ _ fact1566 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact1568 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1565 fact1567 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1569 : T2Space (ℕ → Bool) :=
  propLogic48 _ _ fact1563 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact1570 : T2Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1569 fact1566 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1571 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic1 _ _ fact433 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact1572 : TotallyDisconnectedSpace Bool :=
  propLogic16 _ _ _ _ fact403 fact419 fact1571 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact1573 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic48 _ _ fact1572 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact1574 : TotallySeparatedSpace ℕ :=
  propLogic11 _ _ _ fact228 fact1561 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact1575 : TotallyDisconnectedSpace ℕ :=
  propLogic1 _ _ fact1574 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact1576 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1573 fact1575 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1577 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact433 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact1578 : TotallySeparatedSpace Bool :=
  propLogic76 _ _ _ fact1577 fact1532 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact1579 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic48 _ _ fact1578 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact1580 : TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1579 fact1574 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1581 : T25Space Bool :=
  propLogic2 _ _ fact1578 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact1582 : T25Space (ℕ → Bool) :=
  propLogic48 _ _ fact1581 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact1583 : T25Space ℕ :=
  propLogic7 _ _ _ fact1561 fact274 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact1584 : T25Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1582 fact1583 («conditional_rule.sum-urysohn» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1585 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic75 _ _ fact403 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact1586 : WeaklyLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1585 fact301 («conditional_rule.sum-weakly-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1587 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic48 _ _ fact1516 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact1588 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic73 _ _ _ fact1587 fact228 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact1589 : ¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic71 _ _ _ fact107 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1590 : ¬(CompletelyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact677 («conditional_rule.sum-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1591 : Countable (CofiniteTopology ℕ) :=
  have h2872 : Countable ℕ := inferInstance
  let : Countable ℕ := h2872
  (by
    let X := ℕ
    let h_countable := h2872
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact1592 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1593 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1594 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h2877 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2877
  (by
    let X := ℕ
    let h_infinite := h2877
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1595 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact1596 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h2878 : Nonempty (CofiniteTopology ℕ) := condition680
  propLogic77 _ _ _ _ _ _ fact1592 fact685 fact1593 fact1594 fact1595 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1597 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic27 _ _ _ fact1591 fact1596 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1598 : ¬(CompletelyRegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1597 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1599 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1592 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1600 : CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic72 _ _ _ fact1599 fact120 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1601 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic71 _ _ _ fact127 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1602 : ¬(LindelofSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic71 _ _ _ fact140 («conditional_rule.sum-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1603 : LocallyConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic72 _ _ _ fact689 fact1285 («conditional_rule.sum-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1604 : ¬(LocallyPathConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact693 («conditional_rule.sum-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1605 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h2897 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2897
  (by
    let X := ℕ
    let h_infinite := h2897
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1606 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1605 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1607 : ¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1606 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1608 : ¬(NormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact676 («conditional_rule.sum-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1609 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact677 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1610 : ¬(PerfectlyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1609 («conditional_rule.sum-perfectly-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1611 : T0Space (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact1593 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1612 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1605 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1613 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic27 _ _ _ fact1611 fact1612 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1614 : ¬(RegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1613 («conditional_rule.sum-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1615 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic71 _ _ _ fact154 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1616 : ¬(TopologicalSpace.SeparableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic71 _ _ _ fact1295 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1617 : ¬(SeqCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic71 _ _ _ fact157 («conditional_rule.sum-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1618 : ¬(SigmaCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic71 _ _ _ fact160 («conditional_rule.sum-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1619 : T0Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic72 _ _ _ fact1611 fact164 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1620 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact131 fact133 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1621 : T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic72 _ _ _ fact1593 fact1620 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1622 : ¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1605 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1623 : ¬(T25Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1612 («conditional_rule.sum-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1624 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1625 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic71 _ _ _ fact1624 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1626 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1627 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ _ fact1626 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1628 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1629 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1630 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ _ fact1628 fact1629 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1631 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact1630 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1632 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1633 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2944 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h2943 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1632 h2944
    exact h2943
theorem fact1634 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1635 : RegularSpace TopologyByExample.LongLine :=
  propLogic5 _ _ _ fact1633 fact1634 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1636 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic5 _ _ _ fact1635 fact1634 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1637 : CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic72 _ _ _ fact1631 fact1636 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1638 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1628 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1639 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1640 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1639 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1641 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic72 _ _ _ fact1638 fact1640 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1642 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1638 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1643 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1640 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1644 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic72 _ _ _ fact1642 fact1643 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1645 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1646 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact1647 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic72 _ _ _ fact1645 fact1646 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1648 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic15 _ _ _ fact1640 fact1624 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1649 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic71 _ _ _ fact1648 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1650 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1651 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1652 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1651 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1653 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1652 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1654 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic72 _ _ _ fact1650 fact1653 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1655 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1656 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ _ fact1655 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1657 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact1626 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1658 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact1657 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1659 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ _ fact1658 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1660 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ _ fact1628 fact1629 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1661 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2985 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2984 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic1 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1632 h2985
    exact h2984
theorem fact1662 : NormalSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1661 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1663 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic72 _ _ _ fact1660 fact1662 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1664 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ _ fact1657 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1665 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1628 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1666 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ _ fact1629 fact1665 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1667 : RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic72 _ _ _ fact1666 fact1635 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1668 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1669 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact1668 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1670 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ _ fact1669 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1671 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ _ fact1668 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1672 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1645 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1673 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1672 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1674 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ _ fact1673 fact1638 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1675 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic72 _ _ _ fact1674 fact1639 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1676 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact1648 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1677 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic71 _ _ _ fact1676 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1678 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact1629 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1679 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact1678 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1680 : T1Space TopologyByExample.LongLine :=
  propLogic1 _ _ fact1633 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1681 : T0Space TopologyByExample.LongLine :=
  propLogic1 _ _ fact1680 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1682 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic72 _ _ _ fact1679 fact1681 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1683 : T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic72 _ _ _ fact1678 fact1680 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1684 : T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic72 _ _ _ fact1629 fact1633 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1685 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ _ fact1679 fact1666 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1686 : T25Space TopologyByExample.LongLine :=
  propLogic7 _ _ _ fact1681 fact1635 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1687 : T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic72 _ _ _ fact1685 fact1686 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1688 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact1689 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic17 _ _ _ fact1688 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1690 : ¬(CompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic69 _ _ _ fact1689 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1691 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact1692 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact1693 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic45 _ _ _ fact1691 fact1692 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1694 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic35 _ _ fact1693 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1695 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic78 _ _ _ fact1694 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1696 : ¬(CompletelyNormalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic69 _ _ _ fact1695 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1697 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact1698 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact1699 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ _ fact1697 fact1698 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1700 : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ _ fact1699 fact1698 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1701 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact1702 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact1703 : CompletelyRegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic54 _ _ _ _ fact1701 fact1702 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact1704 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic41 _ _ _ fact1700 fact1703 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1705 : CompletelyRegularSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic72 _ _ _ fact1704 fact774 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1706 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact1707 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact1706 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1708 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact1709 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic1 _ _ fact1708 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1710 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic41 _ _ _ fact1707 fact1709 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1711 : CountablyCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic72 _ _ _ fact1710 fact776 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1712 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic15 _ _ _ fact1707 fact1688 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1713 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic17 _ _ _ fact1712 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1714 : ¬(LindelofSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic69 _ _ _ fact1713 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1715 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact1716 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic54 _ _ _ _ fact1701 fact1702 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1717 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic41 _ _ _ fact1715 fact1716 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1718 : NormalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic72 _ _ _ fact1717 fact789 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1719 : RegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic54 _ _ _ _ fact1701 fact1702 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact1720 : RegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic41 _ _ _ fact1699 fact1719 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1721 : RegularSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic72 _ _ _ fact1720 fact790 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1722 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic41 _ _ _ fact1706 fact1708 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1723 : SeqCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic72 _ _ _ fact1722 fact792 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1724 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact1712 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1725 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic17 _ _ _ fact1724 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1726 : ¬(SigmaCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic69 _ _ _ fact1725 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1727 : ¬(T0Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic71 _ _ _ fact794 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1728 : ¬(T1Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic71 _ _ _ fact795 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1729 : ¬(T2Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic71 _ _ _ fact786 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1730 : ¬(TotallyDisconnectedSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic71 _ _ _ fact796 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1731 : ¬(TotallySeparatedSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic71 _ _ _ fact797 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1732 : ¬(T25Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic71 _ _ _ fact798 («conditional_rule.sum-urysohn» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1733 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic19 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact1734 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2 _ _ fact1733 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1735 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic41 _ _ _ fact1698 fact1734 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1736 : WeaklyLocallyCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic72 _ _ _ fact1735 fact799 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1737 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact1738 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact1737 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1739 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic79 _ _ _ _ fact1697 fact1738 fact1698 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1740 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact1741 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic1 _ _ fact1740 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact1742 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic79 _ _ _ _ fact1701 fact1741 fact1702 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact1743 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic80 _ _ _ fact1742 fact1702 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact1744 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic41 _ _ _ fact1739 fact1743 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1745 : ZeroDimensionalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic72 _ _ _ fact1744 fact773 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1746 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact1747 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1746 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1748 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1747 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1749 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic69 _ _ _ fact1748 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1750 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic71 _ _ _ fact678 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1751 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact1752 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact1753 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic25 _ _ _ fact1751 fact1752 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1754 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1753 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1755 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1754 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact1756 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic69 _ _ _ fact1755 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1757 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact1758 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1757 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1759 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic72 _ _ _ fact1758 fact683 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1760 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact1758 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1761 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic19 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1762 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic72 _ _ _ fact1760 fact1761 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1763 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact1764 : FirstCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic72 _ _ _ fact1763 fact687 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1765 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic69 _ _ _ fact1746 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1766 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact1767 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1766 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1768 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic72 _ _ _ fact1767 fact690 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1769 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic71 _ _ _ fact694 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1770 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1752 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1771 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1770 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1772 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic69 _ _ _ fact1771 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1773 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact1774 : NormalSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact1773 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact1775 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic72 _ _ _ fact1774 fact699 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1776 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1753 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1777 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic69 _ _ _ fact1776 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1778 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic69 _ _ _ fact1754 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1779 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1746 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1780 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic69 _ _ _ fact1779 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1781 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact1782 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic72 _ _ _ fact1781 fact704 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1783 : SeqCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic72 _ _ _ fact1757 fact706 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1784 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic69 _ _ _ fact1747 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1785 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic48 _ _ fact1611 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1786 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic72 _ _ _ fact1751 fact1785 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1787 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic69 _ _ _ fact1752 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1788 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic69 _ _ _ fact1770 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1789 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1770 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1790 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic69 _ _ _ fact1789 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1791 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact1792 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic72 _ _ _ fact1791 fact710 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1793 : CompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  have _h3203 : Nonempty (CofiniteTopology ℕ) := condition680
  propLogic2 _ _ fact1592 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (CofiniteTopology ℕ)))
theorem fact1794 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic24 _ _ fact677 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1795 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic81 _ _ fact1597 («conditional_rule.uniform-cone-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact1796 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic19 _ («conditional_rule.uniform-cone-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1797 : PreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1796 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (CofiniteTopology ℕ))))
theorem fact1798 : FirstCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic48 _ _ fact686 («conditional_rule.uniform-cone-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1799 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic19 _ («conditional_rule.uniform-cone-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact1800 : LindelofSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact685 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1801 : LindelofSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic48 _ _ fact1800 («conditional_rule.uniform-cone-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1802 : LocallyConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact689 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1803 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic24 _ _ fact693 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1804 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic24 _ _ fact1606 («conditional_rule.uniform-cone-metrizable-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1805 : ¬(NormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic24 _ _ fact676 («conditional_rule.uniform-cone-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1806 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic46 _ _ fact1609 («conditional_rule.uniform-cone-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem fact1807 : ¬(RegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic24 _ _ fact1613 («conditional_rule.uniform-cone-regular-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1808 : SecondCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact685 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact1809 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic48 _ _ fact703 («conditional_rule.uniform-cone-separable» (X := (CofiniteTopology ℕ)))
theorem fact1810 : SeqCompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact1811 : SeqCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic48 _ _ fact1810 («conditional_rule.uniform-cone-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1812 : SigmaCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1592 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1813 : SigmaCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic48 _ _ fact1812 («conditional_rule.uniform-cone-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1814 : T0Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic82 _ _ fact1611 («conditional_rule.uniform-cone-t0» (X := (CofiniteTopology ℕ)))
theorem fact1815 : T1Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic82 _ _ fact1593 («conditional_rule.uniform-cone-t1» (X := (CofiniteTopology ℕ)))
theorem fact1816 : ¬(T2Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic24 _ _ fact1605 («conditional_rule.uniform-cone-t2-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1817 : ¬(T25Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic81 _ _ fact1612 («conditional_rule.uniform-cone-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1818 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic82 _ _ fact1592 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1819 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic19 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
theorem fact1820 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact1819 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact1821 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact1822 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic48 _ _ fact1821 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1823 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic19 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.DoubleArrow)))
theorem fact1824 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
theorem fact1825 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact1824 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact1826 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic48 _ _ fact1825 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact1827 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact1828 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact1827 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact1829 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact1830 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact1831 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic10 _ _ _ fact1829 fact1830 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1832 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ fact1831 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1833 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic12 _ _ _ fact1828 fact1832 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact1834 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic24 _ _ fact1833 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1835 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact1828 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact1836 : ¬(LocallyPathConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic13 _ _ _ fact1835 fact1832 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact1837 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic24 _ _ fact1836 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1838 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic24 _ _ fact1830 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1839 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic48 _ _ fact1829 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1840 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1841 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h3289 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h3288 : CompactSpace TopologyByExample.DoubleArrow := propLogic1 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact1840 h3289
    exact h3288
theorem fact1842 : SigmaCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact1841 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1843 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic48 _ _ fact1842 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1844 : T2Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact1827 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact1845 : T1Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact1844 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact1846 : T0Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact1845 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact1847 : T0Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic82 _ _ fact1846 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact1848 : T1Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic82 _ _ fact1845 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact1849 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic82 _ _ fact1841 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1850 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic24 _ _ fact1689 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1851 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic24 _ _ fact1695 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1852 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic48 _ _ fact1710 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1853 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
theorem fact1854 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic78 _ _ _ fact1853 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1855 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic46 _ _ fact1854 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1856 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic19 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1857 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic46 _ _ fact1713 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1858 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact1859 : ¬(LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic10 _ _ _ fact1739 fact1858 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1860 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic17 _ _ _ fact1859 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1861 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic24 _ _ fact1860 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1862 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact1738 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1863 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact1858 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1864 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact1863 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1865 : ¬(LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic13 _ _ _ fact1862 fact1864 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1866 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic17 _ _ _ fact1865 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1867 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic24 _ _ fact1866 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1868 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact1707 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1869 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2 _ _ fact1709 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1870 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic41 _ _ _ fact1868 fact1869 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1871 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic83 _ _ _ fact1717 fact1870 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1872 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact1873 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact1872 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1874 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic17 _ _ _ fact1873 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1875 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic24 _ _ fact1874 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1876 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact1877 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic21 _ _ fact1691 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
theorem fact1878 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic41 _ _ _ fact1876 fact1877 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1879 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic48 _ _ fact1878 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1880 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic48 _ _ fact1722 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1881 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic46 _ _ fact1725 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1882 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact1883 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact1882 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1884 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact1885 : T0Space TopologyByExample.RationalSequence :=
  propLogic2 _ _ fact1884 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1886 : T0Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic21 _ _ fact1885 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1887 : T0Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic41 _ _ _ fact1883 fact1886 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1888 : T0Space (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic82 _ _ fact1887 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1889 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence))) :=
  propLogic81 _ _ fact1689 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)))
theorem fact1890 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact1891 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1890 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1892 : ¬(CompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1891 («conditional_rule.sum-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1893 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic24 _ _ fact1892 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1894 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact1895 : ¬(CompletelyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic71 _ _ _ fact1894 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1896 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic24 _ _ fact1895 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1897 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact1898 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact1899 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic25 _ _ _ fact1897 fact1898 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1900 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact1899 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1901 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1900 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1902 : ¬(CompletelyRegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1901 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1903 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic81 _ _ fact1902 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1904 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic19 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1905 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact1904 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))))
theorem fact1906 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact1907 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1906 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1908 : ¬(CountablyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1907 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1909 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic46 _ _ fact1908 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1910 : ¬(FirstCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic71 _ _ _ fact126 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1911 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic46 _ _ fact1910 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1912 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact1913 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact1912 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1914 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1915 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1914 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1916 : LindelofSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic72 _ _ _ fact1913 fact1915 («conditional_rule.sum-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1917 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic48 _ _ fact1916 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1918 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact1919 : ¬(LocallyConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1918 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1920 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic24 _ _ fact1919 («conditional_rule.uniform-cone-locally-connected-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1921 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact1918 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1922 : ¬(LocallyPathConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1921 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1923 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic24 _ _ fact1922 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1924 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact1925 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact1924 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1926 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ _ fact122 fact123 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1927 : NormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic72 _ _ _ fact1925 fact1926 («conditional_rule.sum-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1928 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact1929 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact1928 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1930 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1931 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact1930 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1932 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic72 _ _ _ fact1929 fact1931 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1933 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic83 _ _ _ fact1927 fact1932 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1934 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1899 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1935 : ¬(PerfectlyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1934 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1936 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic46 _ _ fact1935 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1937 : ¬(RegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1900 («conditional_rule.sum-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1938 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic24 _ _ fact1937 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1939 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact1940 : ¬(SecondCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic71 _ _ _ fact1939 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1941 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic24 _ _ fact1940 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1942 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact1912 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1943 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact1944 : TopologicalSpace.SeparableSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic72 _ _ _ fact1942 fact1943 («conditional_rule.sum-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1945 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic48 _ _ fact1944 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1946 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact1907 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1947 : ¬(SeqCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1946 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1948 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic46 _ _ fact1947 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1949 : ¬(SigmaCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1890 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1950 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic46 _ _ fact1949 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1951 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic81 _ _ fact1892 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1952 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic71 _ _ _ fact1748 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1953 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic24 _ _ fact1952 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1954 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact1626 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1955 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic24 _ _ fact1954 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1956 : ¬(CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic71 _ _ _ fact1755 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1957 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic81 _ _ fact1956 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1958 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic72 _ _ _ fact1638 fact1758 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1959 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ fact1958 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1960 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic72 _ _ _ fact1645 fact1763 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1961 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ fact1960 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1962 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic71 _ _ _ fact1746 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1963 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic46 _ _ fact1962 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1964 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic72 _ _ _ fact1650 fact1767 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1965 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic2 _ _ fact1964 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1966 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact1655 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1967 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic24 _ _ fact1966 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1968 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact1658 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1969 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic24 _ _ fact1968 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1970 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic72 _ _ _ fact1660 fact1774 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1971 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic72 _ _ _ fact1642 fact1760 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1972 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic83 _ _ _ fact1970 fact1971 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1973 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact1657 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1974 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic46 _ _ fact1973 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1975 : ¬(RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic71 _ _ _ fact1754 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1976 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic24 _ _ fact1975 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1977 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact1669 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1978 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic24 _ _ fact1977 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1979 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact1668 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1980 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic46 _ _ fact1979 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1981 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic72 _ _ _ fact1674 fact1757 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1982 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic48 _ _ fact1981 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1983 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic71 _ _ _ fact1747 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1984 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic46 _ _ fact1983 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1985 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic72 _ _ _ fact1679 fact1751 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1986 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic82 _ _ fact1985 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1987 : ¬(T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic71 _ _ _ fact1752 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1988 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic81 _ _ fact1987 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1989 : ¬(T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic71 _ _ _ fact1770 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1990 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic24 _ _ fact1989 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1991 : ¬(T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic71 _ _ _ fact1789 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1992 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic81 _ _ fact1991 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1993 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic81 _ _ fact1952 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1994 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic37 _ _ _ fact1749 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1995 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic24 _ _ fact1994 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1996 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic32 _ _ _ fact1894 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1997 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic24 _ _ fact1996 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1998 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic37 _ _ _ fact1756 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1999 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic81 _ _ fact1998 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2000 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1930 fact1759 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2001 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic48 _ _ fact2000 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2002 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic32 _ _ _ fact126 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2003 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic46 _ _ fact2002 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2004 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic37 _ _ _ fact1765 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2005 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic46 _ _ fact2004 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2006 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1284 fact1768 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2007 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic2 _ _ fact2006 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2008 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic37 _ _ _ fact1769 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2009 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic24 _ _ fact2008 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2010 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact1894 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact2011 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact2010 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact2012 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic32 _ _ _ fact2011 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2013 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic24 _ _ fact2012 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2014 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1926 fact1775 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2015 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1931 fact1762 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2016 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic83 _ _ _ fact2014 fact2015 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2017 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic32 _ _ _ fact2010 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2018 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic46 _ _ fact2017 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2019 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic37 _ _ _ fact1778 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2020 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic24 _ _ fact2019 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2021 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic32 _ _ _ fact1939 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2022 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic24 _ _ fact2021 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2023 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact1943 fact1782 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2024 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic48 _ _ fact2023 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2025 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact2026 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic32 _ _ _ fact2025 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2027 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic46 _ _ fact2026 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2028 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic37 _ _ _ fact1784 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2029 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic46 _ _ fact2028 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2030 : T0Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact163 fact1786 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2031 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic82 _ _ fact2030 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2032 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic37 _ _ _ fact1787 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2033 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic81 _ _ fact2032 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2034 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic37 _ _ _ fact1788 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2035 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic24 _ _ fact2034 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2036 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic37 _ _ _ fact1790 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact2037 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic81 _ _ fact2036 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2038 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic81 _ _ fact1994 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact2039 : ZeroDimensionalSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instZeroDimensionalSpace
theorem fact2040 : T0Space TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instT0Space
theorem fact2041 : TotallySeparatedSpace TopologyByExample.VaughanSpace :=
  propLogic11 _ _ _ fact2039 fact2040 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.VaughanSpace)))
theorem fact2042 : T2Space TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact2041 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact2043 : ¬(NormalSpace TopologyByExample.VaughanSpace) := TopologyByExample.VaughanSpace.not_normalSpace
theorem fact2044 : ¬(CompactSpace TopologyByExample.VaughanSpace) :=
  propLogic10 _ _ _ fact2042 fact2043 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact2045 : ¬(CompletelyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact2043 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact2046 : CompletelyRegularSpace TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact2039 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact2047 : TotallyDisconnectedSpace TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact2041 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.VaughanSpace)))
theorem fact2048 : ¬(TopologyByExample.FullyT4Space TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact2043 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact2049 : ¬(DiscreteTopology TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact2048 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.VaughanSpace)))
theorem fact2050 : ¬(PreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic10 _ _ _ fact2047 fact2049 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.VaughanSpace)))
theorem fact2051 : ¬(∀ S : Set (Set TopologyByExample.VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.VaughanSpace.not_countableChainCondition
theorem fact2052 : ∀ s : Set TopologyByExample.VaughanSpace, s.Countable → IsCompact (closure s) := fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs
theorem fact2053 : CountablyCompactSpace TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact2052 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.VaughanSpace)) (h1 := h1))
theorem fact2054 : FirstCountableTopology TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instFirstCountableTopology
theorem fact2055 : FrechetUrysohnSpace TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact2054 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact2056 : RegularSpace TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact2046 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact2057 : ¬(LindelofSpace TopologyByExample.VaughanSpace) :=
  propLogic14 _ _ _ fact2056 fact2043 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact2058 : ¬(PerfectlyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact2045 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact2059 : ¬(LocallyConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic10 _ _ _ fact2039 fact2058 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact2060 : ¬(LocallyPathConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact2059 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact2061 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact2050 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact2062 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact2051 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.VaughanSpace)))
theorem fact2063 : ¬(SecondCountableTopology TopologyByExample.VaughanSpace) :=
  propLogic3 _ _ fact2062 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact2064 : SequentialSpace TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact2055 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VaughanSpace)))
theorem fact2065 : SeqCompactSpace TopologyByExample.VaughanSpace :=
  propLogic7 _ _ _ fact2064 fact2053 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact2066 : ¬(SigmaCompactSpace TopologyByExample.VaughanSpace) :=
  propLogic4 _ _ fact2057 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact2067 : T1Space TopologyByExample.VaughanSpace :=
  propLogic1 _ _ fact2042 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact2068 : T25Space TopologyByExample.VaughanSpace :=
  propLogic2 _ _ fact2041 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact2069 : WeaklyLocallyCompactSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instWeaklyLocallyCompactSpace
theorem fact2070 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h3698 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition1348
  propLogic1 _ _ fact1359 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2071 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic19 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact2072 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic84 _ _ _ _ _ fact2070 fact2071 fact1347 («conditional_rule.wedge-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2073 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact1354 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2074 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact2073 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2075 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact2076 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact2075 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact2077 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic48 _ _ fact2076 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact2078 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic85 _ _ _ _ _ fact2070 fact2071 fact2074 fact2077 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition2079 : Nonempty TopologyByExample.CountableBouquet := by
  have h3715 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h3715
theorem fact2080 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h3716 : Nonempty TopologyByExample.CountableBouquet := condition2079
  propLogic20 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact2081 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic86 _ _ _ _ _ fact2070 fact2071 fact2080 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2082 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact2083 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic85 _ _ _ _ _ fact2070 fact2071 fact1364 fact2082 («conditional_rule.wedge-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2084 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic84 _ _ _ _ _ fact2070 fact2071 fact1370 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2085 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact2086 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic46 _ _ fact2085 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact2087 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic86 _ _ _ _ _ fact2070 fact2071 fact2086 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2088 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic19 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact2089 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic87 _ _ _ _ _ fact2070 fact2071 fact1369 fact2088 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2090 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact2091 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact2090 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact2092 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic48 _ _ fact2091 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact2093 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic87 _ _ _ _ _ fact2070 fact2071 fact1377 fact2092 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2094 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic88 _ _ _ _ _ fact2070 fact2071 fact1383 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2095 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic19 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact2096 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic87 _ _ _ _ _ fact2070 fact2071 fact1357 fact2095 («conditional_rule.wedge-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2097 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic88 _ _ _ _ _ fact2070 fact2071 fact1389 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2098 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h3749 : Nonempty TopologyByExample.CountableBouquet := condition2079
  propLogic20 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact2099 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic89 _ _ _ _ _ fact2070 fact2071 fact2098 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2100 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h3754 : Nonempty TopologyByExample.CountableBouquet := condition2079
  propLogic20 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact2101 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic89 _ _ _ _ _ fact2070 fact2071 fact2100 («conditional_rule.wedge-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2102 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact2085 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact2103 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic46 _ _ fact2102 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact2104 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic89 _ _ _ _ _ fact2070 fact2071 fact2103 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2105 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact2106 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic48 _ _ fact2105 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CountableBouquet)))
theorem fact2107 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic87 _ _ _ _ _ fact2070 fact2071 fact1397 fact2106 («conditional_rule.wedge-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2108 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic88 _ _ _ _ _ fact2070 fact2071 fact1506 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2109 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic88 _ _ _ _ _ fact2070 fact2071 fact1346 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact2110 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic88 _ _ _ _ _ fact2070 fact2071 fact1402 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared00
