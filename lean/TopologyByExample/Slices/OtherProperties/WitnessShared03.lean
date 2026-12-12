/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.OtherProperties.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointBlowUp
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AlexandroffPlank
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CofiniteNat
import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedIntegerContinuum
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DivisorMetacompactness
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.IndiscreteSums
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.NestedInterval
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OrdinalSupportHomeo
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandroffCountablyMetacompact
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDimensionObstructions
import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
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
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubledCircleArcs
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FixedFree
public import TopologyByExample.Theorems.FixedMore
import TopologyByExample.Theorems.FixedPointProperty
import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.InterlockingMetacompact
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocalSeparation
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderMoreCozero
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalRayArcs
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RightOrderTopologies
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.SpecializingArcEndpoints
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
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UpperMetacompactness
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 03).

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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared03
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : ¬(LindelofSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_lindelofSpace
theorem fact1 : ¬(SigmaCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact2 : ¬(CompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact3 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AlexandroffPlank := TopologyByExample.AlexandroffPlank.countablyMetacompactSpace
theorem fact4 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_countablyParacompactSpace
theorem fact5 : ¬(NormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic26 _ _ _ fact3 fact4 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact6 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact7 : ¬(RegularSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_regularSpace
theorem fact8 : ¬(CompletelyRegularSpace TopologyByExample.AlexandroffPlank) :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact9 : ¬(PreconnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_preconnectedSpace
theorem fact10 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffPlank.not_countableChainCondition
theorem fact11 : ¬(CountablyCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact12 : ¬(FirstCountableTopology TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_firstCountableTopology
theorem fact13 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.AlexandroffPlank := TopologyByExample.AlexandroffPlank.functionallyHausdorffSpace
theorem fact14 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_locallyConnectedSpace
theorem fact15 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact16 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffPlank) :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact17 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact18 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact19 : ¬(SecondCountableTopology TopologyByExample.AlexandroffPlank) :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact20 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffPlank) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact21 : T25Space TopologyByExample.AlexandroffPlank :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact22 : T2Space TopologyByExample.AlexandroffPlank :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact23 : T1Space TopologyByExample.AlexandroffPlank :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact24 : T0Space TopologyByExample.AlexandroffPlank :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact25 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlexandroffPlank) := TopologyByExample.AlexandroffPlank.not_totallyPathDisconnectedSpace
theorem fact26 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic3 _ _ fact25 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact27 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffPlank) :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact28 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AlexandroffPlank) :=
  propLogic17 _ _ _ fact22 fact7 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact29 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffPlank) :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffPlank)))
theorem fact30 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasDispersionPoint
theorem fact31 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact32 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact33 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact32 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact34 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact35 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact36 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact37 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic30 _ _ _ fact35 fact36 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact38 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact37 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact39 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact40 : PreconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact41 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact42 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact43 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact44 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact45 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact46 : FirstCountableTopology TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact47 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasClosedPoint
theorem fact48 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact49 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact50 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact51 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact52 : ¬(T2Space TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact53 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact52 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact54 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact55 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
theorem fact56 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact57 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact58 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact59 : ¬(TotallyDisconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact60 : ¬(TotallySeparatedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact61 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact55 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact62 : ¬(T25Space TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact52 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact63 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact64 : ¬(ZeroDimensionalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic26 _ _ _ fact35 fact60 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact65 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact66 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact67 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact68 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact69 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact70 : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-pseudometrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact71 : TopologyByExample.EmbedsInWGroup TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.pseudometrizable-implies-embeds-in-w-group» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact72 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact73 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact74 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact75 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact76 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ _ fact75 fact66 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact77 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact78 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact74 fact65 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact79 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact80 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact81 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact82 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact83 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact84 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition85 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h118 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h118
theorem fact86 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h119 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition85
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact87 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact88 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact89 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact90 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact91 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ _ fact83 fact79 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact92 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact93 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact94 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ _ fact92 fact93 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact95 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h135 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition85
  propLogic4 _ _ fact88 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact96 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic28 _ _ _ fact83 fact95 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact97 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact98 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact99 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic17 _ _ _ fact67 fact66 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact100 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact74 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact101 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact102 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact73 fact79 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact103 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact104 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact105 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact75 fact65 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact106 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact73 fact89 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact107 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact108 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic3 _ _ fact107 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact109 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact110 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact111 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic19 _ _ _ fact109 fact110 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact112 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact111 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact113 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact114 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact113 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact115 : NormalSpace TopologyByExample.Butterfly :=
  propLogic19 _ _ _ fact109 fact114 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact116 : R0Space TopologyByExample.Butterfly :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact117 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ _ fact115 fact116 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact118 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact119 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact120 : ¬(CountablyCompactSpace TopologyByExample.Butterfly) :=
  propLogic11 _ _ _ fact114 fact108 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Butterfly)))
theorem fact121 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact111 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact122 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic3 _ _ fact107 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact123 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact124 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact125 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact124 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact126 : IsGδ (Set.diagonal TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact124 (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.Butterfly)))
theorem fact127 : ∀ x : TopologyByExample.Butterfly, IsGδ ({x} : Set TopologyByExample.Butterfly) :=
  propLogic2 _ _ fact126 (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.Butterfly)) (h1 := h1))
theorem fact128 : T1Space TopologyByExample.Butterfly :=
  propLogic2 _ _ fact127 (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.Butterfly)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition129 : Nonempty TopologyByExample.Butterfly := by
  have h189 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h189
theorem fact130 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h190 : Nonempty TopologyByExample.Butterfly := condition129
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact131 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact132 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic3 _ _ fact131 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact133 : ¬(PreirreducibleSpace TopologyByExample.Butterfly) :=
  propLogic20 _ _ _ fact109 fact132 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact134 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic3 _ _ fact133 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact135 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact136 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic2 _ _ fact135 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact137 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact138 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact139 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic20 _ _ _ fact138 fact131 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact140 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic19 _ _ _ fact109 fact114 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact141 : ¬(SeqCompactSpace TopologyByExample.Butterfly) :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact142 : T0Space TopologyByExample.Butterfly :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact143 : T25Space TopologyByExample.Butterfly :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact144 : T2Space TopologyByExample.Butterfly :=
  propLogic1 _ _ fact143 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact145 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic6 _ _ _ fact119 fact122 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact146 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact147 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic23 _ _ _ fact116 fact132 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact148 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic6 _ _ _ fact119 fact132 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact149 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact150 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact151 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact152 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact153 : PerfectlyNormalSpace Circle :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact154 : CompletelyNormalSpace Circle :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact155 : CompletelyRegularSpace Circle :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Circle)))
theorem fact156 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact157 : PreconnectedSpace Circle :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact158 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact159 : CountablyCompactSpace Circle :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact160 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact161 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact162 : ¬(DiscreteTopology Circle) :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact163 : FirstCountableTopology Circle :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact164 : FrechetUrysohnSpace Circle :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)))
theorem fact165 : TopologyByExample.SubmetrizableSpace Circle :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Circle)))
theorem fact166 : TopologyByExample.FunctionallyHausdorffSpace Circle :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Circle)))
theorem fact167 : T2Space Circle :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact168 : T1Space Circle :=
  propLogic1 _ _ fact167 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition169 : Nonempty Circle := by
  have h249 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h249
theorem fact170 : TopologyByExample.HasClosedPoint Circle :=
  have _h250 : Nonempty Circle := condition169
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Circle)))
theorem fact171 : SigmaCompactSpace Circle :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact172 : LindelofSpace Circle :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Circle)))
theorem fact173 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact174 : LocallyConnectedSpace Circle :=
  propLogic2 _ _ fact160 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact175 : LocallyPathConnectedSpace Circle :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact176 : NormalSpace Circle :=
  propLogic0 _ _ _ fact151 fact167 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact177 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact178 : RegularSpace Circle :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact179 : TopologicalSpace.SeparableSpace Circle :=
  propLogic7 _ _ _ fact160 fact151 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact180 : SecondCountableTopology Circle :=
  propLogic0 _ _ _ fact152 fact179 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact181 : SequentialSpace Circle :=
  propLogic2 _ _ fact164 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Circle)))
theorem fact182 : SeqCompactSpace Circle :=
  propLogic7 _ _ _ fact181 fact159 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)))
theorem fact183 : T0Space Circle :=
  propLogic7 _ _ _ fact179 fact158 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact184 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact185 : ¬(TotallySeparatedSpace Circle) :=
  propLogic4 _ _ fact184 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact186 : T25Space Circle :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Circle)))
theorem fact187 : WeaklyLocallyCompactSpace Circle :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact188 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic136 _ _ _ _ _ fact151 fact167 fact152 fact161 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact189 : ¬(TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_basic
theorem fact190 : Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne = Cardinal.aleph 1 := TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
theorem fact191 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
theorem fact192 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact191 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact193 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact194 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_semiregularSpace
theorem fact195 : ¬(RegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact194 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact196 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic28 _ _ _ fact193 fact195 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact197 : ¬(NormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact196 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact198 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact199 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact195 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact200 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
theorem fact201 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic40 _ _ _ fact200 fact193 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact202 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
theorem fact203 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact202 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact204 : ¬(PreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic20 _ _ _ fact201 fact203 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact205 : ¬(Countable TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic21 _ _ fact190 (fun h1 ↦ «conditional_rule.cardinality-aleph-one-implies-uncountable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)) (h1 := h1))
theorem fact206 : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
theorem fact207 : CountablyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic1 _ _ fact206 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact208 : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact209 : ¬(LindelofSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic23 _ _ _ fact207 fact192 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact210 : ¬(LocallyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic25 _ _ _ fact201 fact203 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact211 : ¬(TopologyByExample.LocallyHausdorffSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.LocallyHausdorffSpace.left
theorem fact212 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact210 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact213 : ¬(T2Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact211 (fun _ ↦ «conditional_rule.t2-implies-locally-hausdorff» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact214 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact213 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact215 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact189 (fun _ ↦ «conditional_rule.strongly-connected-implies-basically-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact216 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic30 _ _ _ fact200 fact215 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact217 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact198 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact218 : ¬(SecondCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic23 _ _ _ fact200 fact205 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact219 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
theorem fact220 : ¬(SigmaCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact221 : T0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact222 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact213 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact223 : ¬(T25Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact213 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact224 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.weaklyLocallyCompactSpace
theorem fact225 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact199 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact226 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact227 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h339 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h339
  (by
    let X := ℕ
    let h_infinite := h339
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact228 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact229 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h343 : Countable ℕ := inferInstance
  let : Countable ℕ := h343
  have h344 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h344
  (by
    let X := ℕ
    let h_countable := h343
    let h_infinite := h344
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact230 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact229 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact231 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic30 _ _ _ fact228 fact230 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact232 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact231 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact233 : Countable (CofiniteTopology ℕ) :=
  have h350 : Countable ℕ := inferInstance
  let : Countable ℕ := h350
  (by
    let X := ℕ
    let h_countable := h350
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact234 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h353 : Countable ℕ := inferInstance
  let : Countable ℕ := h353
  (by
    let X := ℕ
    let h_countable := h353
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact235 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact236 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h356 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h356
  (by
    let X := ℕ
    let h_infinite := h356
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact237 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition238 : Nonempty (CofiniteTopology ℕ) := by
  have h358 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h358
  have h357 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h358
    exact (inferInstance))
  exact h357
theorem fact239 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h359 : Nonempty (CofiniteTopology ℕ) := condition238
  propLogic65 _ _ _ _ _ _ fact226 fact234 fact235 fact236 fact237 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact240 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic8 _ _ _ fact233 fact239 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact241 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h363 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h363
  (by
    let X := ℕ
    let h_infinite := h363
    exact (inferInstance))
theorem fact242 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact243 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact244 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact245 : TopologyByExample.HasClosedPoint (CofiniteTopology ℕ) :=
  have _h371 : Nonempty (CofiniteTopology ℕ) := condition238
  propLogic1 _ _ fact235 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact246 : LindelofSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact247 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact248 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic34 _ _ _ fact241 fact229 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact249 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h380 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h380
  (by
    let X := ℕ
    let h_infinite := h380
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact250 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact249 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact251 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact232 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact252 : T0Space (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact235 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact253 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact249 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact254 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic8 _ _ _ fact252 fact253 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact255 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact256 : SeqCompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact257 : SigmaCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact258 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic6 _ _ _ fact241 fact243 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact259 : TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℕ) :=
  propLogic40 _ _ _ fact233 fact235 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem fact260 : ¬(TotallySeparatedSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact249 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact261 : WeaklyLocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact262 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_biconnected
theorem fact263 : ¬(TopologyByExample.ClosedRetracts TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_closedRetracts
theorem fact264 : CompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.compactSpace
theorem fact265 : PreirreducibleSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.preirreducible
theorem fact266 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact265 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact267 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.totallyPathDisconnected
theorem fact268 : ¬(Subsingleton TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact269 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic28 _ _ _ fact267 fact268 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact270 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact269 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact271 : ¬(NormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic30 _ _ _ fact266 fact270 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact272 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact271 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact273 : T1Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact274 : T0Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact275 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact266 fact268 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact276 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic20 _ _ _ fact274 fact275 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact277 : PreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic1 _ _ fact266 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact278 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_separable
theorem fact279 : ¬(Countable TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact278 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact280 : ∀ S : Set (Set TopologyByExample.CofiniteRightRayOmegaOnePlusOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact265 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact281 : CountablyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact264 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact282 : ¬(DiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic17 _ _ _ fact280 fact279 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (h1 := h1))
theorem fact283 : ¬(SequentialSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
theorem fact284 : ¬(FrechetUrysohnSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact283 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact285 : ¬(FirstCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact284 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition286 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := by
  have h437 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := inferInstance
  exact h437
theorem fact287 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  have _h438 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := condition286
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact288 : SigmaCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact264 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact289 : LindelofSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic1 _ _ fact288 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact290 : LocallyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact265 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact291 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic34 _ _ _ fact277 fact269 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact292 : ¬(T2Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact263 (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact293 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact292 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact294 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact281 fact285 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact295 : ¬(T25Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact296 : ¬(RegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic8 _ _ _ fact274 fact295 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact297 : ¬(SecondCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic3 _ _ fact278 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact298 : SeqCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.seqCompactSpace
theorem fact299 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact277 fact282 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact300 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact301 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic2 _ _ fact264 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact302 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic26 _ _ _ fact274 fact300 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact303 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact304 : TopologicalSpace.MetrizableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact303 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact305 : T2Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact304 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact306 : TotallyDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact307 : ¬(TotallySeparatedSpace TopologyByExample.ClopenTransversalSeed.Space) := TopologyByExample.ClopenTransversalSeed.not_totallySeparatedSpace
theorem fact308 : ¬(TopologyByExample.ConnectedQuasicomponents TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic8 _ _ _ fact306 fact307 (fun _ _ ↦ «conditional_rule.totally-disconnected-connected-quasicomponents-implies-totally-separated» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact309 : ¬(CompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic20 _ _ _ fact305 fact308 (fun _ _ ↦ «conditional_rule.compact-t2-implies-connected-quasicomponents» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact310 : PerfectlyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact304 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact311 : CompletelyNormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact312 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact303 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact313 : CompletelyRegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact312 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact314 : ¬(TopologyByExample.LocalHomotopy.OpenComponents (TopologyByExample.ClopenTransversalSeed.Space)) :=
  propLogic4 _ _ fact308 (fun h1 ↦ «conditional_rule.open-components-implies-connected-quasicomponents» (X := (TopologyByExample.ClopenTransversalSeed.Space)) (h1 := h1))
theorem fact315 : ¬(PreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic3 _ _ fact314 (fun _ ↦ «conditional_rule.connected-implies-open-components» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact316 : SecondCountableTopology TopologyByExample.ClopenTransversalSeed.Space := inferInstance
theorem fact317 : LindelofSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact316 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact318 : ¬(CountablyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic11 _ _ _ fact317 fact309 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact319 : FirstCountableTopology TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact316 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact320 : ¬(LocallyConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic3 _ _ fact314 (fun _ ↦ «conditional_rule.locally-connected-implies-open-components» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact321 : ¬(LocallyPathConnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic4 _ _ fact320 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact322 : ParacompactSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact304 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact323 : NormalSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic5 _ _ _ fact322 fact305 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact324 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic4 _ _ fact315 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact325 : TopologyByExample.PunctiformSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact306 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact326 : RegularSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact304 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact327 : TopologicalSpace.SeparableSpace TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic2 _ _ fact316 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact328 : ¬(SeqCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic17 _ _ _ fact304 fact309 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact329 : T1Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact306 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact330 : ¬(ZeroDimensionalSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic4 _ _ fact308 (fun _ ↦ «conditional_rule.zero-dimensional-implies-connected-quasicomponents» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact331 : ¬(SigmaCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic137 _ _ _ _ _ fact326 fact329 fact325 fact330 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact332 : T0Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic1 _ _ fact329 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact333 : T25Space TopologyByExample.ClopenTransversalSeed.Space :=
  propLogic7 _ _ _ fact332 fact326 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact334 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ClopenTransversalSeed.Space) :=
  propLogic138 _ _ _ _ fact305 fact306 fact330 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ClopenTransversalSeed.Space)))
theorem fact335 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
theorem fact336 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic3 _ _ fact335 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact337 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact338 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact337 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
theorem fact339 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact338 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact340 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic1 _ _ fact339 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact341 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact337 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.CompleteErdos)))
theorem fact342 : CompletelyRegularSpace TopologyByExample.CompleteErdos :=
  propLogic1 _ _ fact341 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact343 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact344 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic1 _ _ fact343 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact345 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
theorem fact346 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic3 _ _ fact345 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact347 : ¬(PreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic20 _ _ _ fact344 fact346 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact348 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact338 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact349 : ¬(CountablyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic11 _ _ _ fact348 fact336 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact350 : FirstCountableTopology TopologyByExample.CompleteErdos :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompleteErdos)))
theorem fact351 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic25 _ _ _ fact344 fact346 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact352 : ¬(LocallyPathConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic4 _ _ fact351 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact353 : T2Space TopologyByExample.CompleteErdos :=
  propLogic1 _ _ fact343 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
theorem fact354 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic5 _ _ _ fact348 fact353 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact355 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic4 _ _ fact347 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact356 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact338 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact357 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact358 : ¬(SeqCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic17 _ _ _ fact338 fact336 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact359 : T1Space TopologyByExample.CompleteErdos :=
  propLogic1 _ _ fact353 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
theorem fact360 : T0Space TopologyByExample.CompleteErdos :=
  propLogic1 _ _ fact359 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompleteErdos)))
theorem fact361 : T25Space TopologyByExample.CompleteErdos :=
  propLogic2 _ _ fact343 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CompleteErdos)))
theorem fact362 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic138 _ _ _ _ fact353 fact344 fact345 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact363 : CompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := inferInstance
theorem fact364 : Countable (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.countable
theorem fact365 : T1Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.t1Space
theorem fact366 : CountablyCompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic2 _ _ fact363 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact367 : ¬(FirstCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) := TopologyByExample.ConvergingSequenceNonHausdorff.not_firstCountableTopology
theorem fact368 : ¬(PerfectlyNormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic6 _ _ _ fact366 fact367 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact369 : ¬(NormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic75 _ _ _ _ fact364 fact365 fact368 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact370 : ¬(CompletelyNormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic3 _ _ fact369 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact371 : T0Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic1 _ _ fact365 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact372 : LindelofSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic2 _ _ fact364 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact373 : ¬(TopologyByExample.LocallyHausdorffSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) := TopologyByExample.LocallyHausdorffSpace.sequence
theorem fact374 : ¬(T2Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic4 _ _ fact373 (fun _ ↦ «conditional_rule.t2-implies-locally-hausdorff» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact375 : ¬(TopologyByExample.RealcompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic3 _ _ fact374 (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact376 : ¬(CompletelyRegularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic24 _ _ _ _ fact371 fact372 fact375 (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact377 : TopologyByExample.ScatteredSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.scatteredSpace
theorem fact378 : TotallyDisconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic40 _ _ _ fact377 fact365 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact379 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic4 _ _ fact367 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact380 : ¬(DiscreteTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic3 _ _ fact379 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact381 : ¬(PreconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic20 _ _ _ fact378 fact380 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact382 : ¬(LocallyConnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic25 _ _ _ fact378 fact380 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact383 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic40 _ _ _ fact364 fact365 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact384 : ¬(LocallyPathConnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic11 _ _ _ fact383 fact380 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact385 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic4 _ _ fact381 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact386 : ¬(T25Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic4 _ _ fact374 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact387 : ¬(RegularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic8 _ _ _ fact371 fact386 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact388 : ¬(SecondCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic4 _ _ fact367 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact389 : TopologicalSpace.SeparableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic2 _ _ fact364 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact390 : ¬(TotallySeparatedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic4 _ _ fact374 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact391 : WeaklyLocallyCompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic2 _ _ fact363 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact392 : ¬(ZeroDimensionalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic26 _ _ _ fact371 fact390 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact393 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact394 : ¬(Finite ℕ) :=
  have h622 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h622
  (by
    let X := ℕ
    let h_infinite := h622
    exact (Infinite.not_finite))
theorem fact395 : ¬(CompactSpace ℕ) :=
  propLogic8 _ _ _ fact393 fact394 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition396 : Nonempty ℕ := by
  have h625 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h625
  have h624 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h625
    exact (inferInstance))
  exact h624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition397 : Nonempty Prop := by
  have h627 : Nonempty Prop := inferInstance
  exact h627
theorem fact398 : ¬(CompactSpace (ℕ × Prop)) :=
  have _h626 : Nonempty ℕ := condition396
  have _h628 : Nonempty Prop := condition397
  propLogic41 _ _ _ fact395 («conditional_rule.product-compact» (X := (ℕ)) (Y := (Prop)))
theorem fact399 : CompletelyNormalSpace Prop := inferInstance
theorem fact400 : CompletelyNormalSpace (ℕ × Prop) :=
  have _h631 : Nonempty ℕ := condition396
  propLogic95 _ _ _ fact393 fact399 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (Prop)))
theorem fact401 : T0Space Prop := inferInstance
theorem fact402 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact403 : ¬(R0Space Prop) :=
  propLogic30 _ _ _ fact401 fact402 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact404 : ¬(RegularSpace Prop) :=
  propLogic4 _ _ fact403 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact405 : ¬(CompletelyRegularSpace Prop) :=
  propLogic3 _ _ fact404 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact406 : ¬(CompletelyRegularSpace (ℕ × Prop)) :=
  have _h640 : Nonempty ℕ := condition396
  have _h641 : Nonempty Prop := condition397
  propLogic31 _ _ _ fact405 («conditional_rule.product-completely-regular» (X := (ℕ)) (Y := (Prop)))
theorem fact407 : ¬(Subsingleton ℕ) :=
  propLogic4 _ _ fact394 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact408 : ¬(PreconnectedSpace ℕ) :=
  propLogic8 _ _ _ fact393 fact407 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact409 : ¬(PreconnectedSpace (ℕ × Prop)) :=
  have _h648 : Nonempty ℕ := condition396
  have _h649 : Nonempty Prop := condition397
  propLogic41 _ _ _ fact408 («conditional_rule.product-connected» (X := (ℕ)) (Y := (Prop)))
theorem fact410 : Countable ℕ :=
  have h655 : Countable ℕ := inferInstance
  let : Countable ℕ := h655
  (by
    let X := ℕ
    let h_countable := h655
    exact (inferInstance))
theorem fact411 : LindelofSpace ℕ :=
  propLogic2 _ _ fact410 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact412 : ¬(CountablyCompactSpace ℕ) :=
  propLogic11 _ _ _ fact411 fact395 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact413 : ¬(CountablyCompactSpace (ℕ × Prop)) :=
  have _h658 : Nonempty Prop := condition397
  propLogic12 _ _ fact412 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact414 : Finite Prop := inferInstance
theorem fact415 : CompactSpace Prop :=
  propLogic1 _ _ fact414 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact416 : LindelofSpace (ℕ × Prop) :=
  propLogic139 _ _ _ _ _ fact411 fact415 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact417 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact418 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact419 : LocallyConnectedSpace Prop :=
  propLogic1 _ _ fact418 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact420 : LocallyConnectedSpace (ℕ × Prop) :=
  propLogic7 _ _ _ fact417 fact419 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact421 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact422 : LocallyPathConnectedSpace ℕ :=
  propLogic2 _ _ fact421 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact423 : LocallyPathConnectedSpace (ℕ × Prop) :=
  propLogic7 _ _ _ fact422 fact418 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact424 : ¬(T2Space Prop) :=
  propLogic4 _ _ fact402 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact425 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic3 _ _ fact424 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact426 : ¬(TopologicalSpace.MetrizableSpace (ℕ × Prop)) :=
  have _h681 : Nonempty ℕ := condition396
  have _h682 : Nonempty Prop := condition397
  propLogic31 _ _ _ fact425 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (Prop)))
theorem fact427 : NormalSpace Prop :=
  propLogic2 _ _ fact399 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact428 : NormalSpace (ℕ × Prop) :=
  have _h687 : Nonempty ℕ := condition396
  propLogic97 _ _ _ fact393 fact427 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (Prop)))
theorem fact429 : TopologyByExample.PSpace ℕ :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (ℕ)))
theorem fact430 : AlexandrovDiscrete Prop :=
  propLogic1 _ _ fact414 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
theorem fact431 : TopologyByExample.PSpace Prop :=
  propLogic2 _ _ fact430 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (Prop)))
theorem fact432 : TopologyByExample.PSpace (ℕ × Prop) :=
  propLogic7 _ _ _ fact429 fact431 (fun _ _ ↦ «conditional_rule.product-p-space» (X := (ℕ)) (Y := (Prop)))
theorem fact433 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic4 _ _ fact408 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact434 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × Prop)) :=
  have _h700 : Nonempty ℕ := condition396
  have _h701 : Nonempty Prop := condition397
  propLogic41 _ _ _ fact433 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (Prop)))
theorem fact435 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic3 _ _ fact403 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact436 : ¬(PerfectlyNormalSpace (ℕ × Prop)) :=
  have _h706 : Nonempty ℕ := condition396
  propLogic12 _ _ fact435 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact437 : ¬(RegularSpace (ℕ × Prop)) :=
  have _h709 : Nonempty ℕ := condition396
  have _h710 : Nonempty Prop := condition397
  propLogic31 _ _ _ fact404 («conditional_rule.product-regular» (X := (ℕ)) (Y := (Prop)))
theorem fact438 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact410 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact439 : SecondCountableTopology Prop :=
  propLogic2 _ _ fact414 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact440 : TopologicalSpace.SeparableSpace Prop :=
  propLogic2 _ _ fact439 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Prop)))
theorem fact441 : TopologicalSpace.SeparableSpace (ℕ × Prop) :=
  propLogic7 _ _ _ fact438 fact440 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (Prop)))
theorem fact442 : ¬(SeqCompactSpace (ℕ × Prop)) :=
  propLogic4 _ _ fact413 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ × Prop)))
theorem fact443 : SigmaCompactSpace ℕ :=
  propLogic2 _ _ fact410 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact444 : SigmaCompactSpace Prop :=
  propLogic2 _ _ fact415 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Prop)))
theorem fact445 : SigmaCompactSpace (ℕ × Prop) :=
  propLogic7 _ _ _ fact443 fact444 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact446 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact447 : T0Space ℕ :=
  propLogic2 _ _ fact446 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact448 : T0Space (ℕ × Prop) :=
  propLogic7 _ _ _ fact447 fact401 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact449 : ¬(T1Space (ℕ × Prop)) :=
  have _h735 : Nonempty ℕ := condition396
  have _h736 : Nonempty Prop := condition397
  propLogic31 _ _ _ fact402 («conditional_rule.product-t1» (X := (ℕ)) (Y := (Prop)))
theorem fact450 : ¬(T2Space (ℕ × Prop)) :=
  have _h739 : Nonempty ℕ := condition396
  have _h740 : Nonempty Prop := condition397
  propLogic31 _ _ _ fact424 («conditional_rule.product-t2» (X := (ℕ)) (Y := (Prop)))
theorem fact451 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic4 _ _ fact402 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact452 : ¬(TotallyDisconnectedSpace (ℕ × Prop)) :=
  have _h745 : Nonempty ℕ := condition396
  have _h746 : Nonempty Prop := condition397
  propLogic31 _ _ _ fact451 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (Prop)))
theorem fact453 : ¬(TotallySeparatedSpace Prop) :=
  propLogic4 _ _ fact424 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact454 : ¬(TotallySeparatedSpace (ℕ × Prop)) :=
  have _h751 : Nonempty ℕ := condition396
  have _h752 : Nonempty Prop := condition397
  propLogic31 _ _ _ fact453 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (Prop)))
theorem fact455 : ¬(T25Space Prop) :=
  propLogic4 _ _ fact424 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact456 : ¬(T25Space (ℕ × Prop)) :=
  have _h757 : Nonempty ℕ := condition396
  have _h758 : Nonempty Prop := condition397
  propLogic31 _ _ _ fact455 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (Prop)))
theorem fact457 : WeaklyLocallyCompactSpace ℕ :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact458 : WeaklyLocallyCompactSpace Prop :=
  propLogic2 _ _ fact415 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Prop)))
theorem fact459 : WeaklyLocallyCompactSpace (ℕ × Prop) :=
  propLogic7 _ _ _ fact457 fact458 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact460 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic26 _ _ _ fact401 fact453 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact461 : ¬(ZeroDimensionalSpace (ℕ × Prop)) :=
  have _h769 : Nonempty ℕ := condition396
  have _h770 : Nonempty Prop := condition397
  propLogic31 _ _ _ fact460 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition462 : Nonempty (WithTopology (ℝ) ⊤) := by
  have h775 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h775
  have h774 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h775
    exact (inferInstance))
  exact h774
theorem fact463 : ¬(CompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h773 : Nonempty ℕ := condition396
  have _h776 : Nonempty (WithTopology (ℝ) ⊤) := condition462
  propLogic72 _ _ _ fact395 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact464 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact465 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact464 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact466 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact465 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact467 : CompletelyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h784 : Nonempty ℕ := condition396
  propLogic51 _ _ _ fact393 fact466 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact468 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact469 : CompletelyRegularSpace ℕ :=
  propLogic2 _ _ fact468 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact470 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact464 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact471 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact470 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact472 : CompletelyRegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact469 fact471 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact473 : ¬(PreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h795 : Nonempty ℕ := condition396
  have _h796 : Nonempty (WithTopology (ℝ) ⊤) := condition462
  propLogic72 _ _ _ fact408 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact474 : ¬(CountablyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h799 : Nonempty (WithTopology (ℝ) ⊤) := condition462
  propLogic42 _ _ fact412 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact475 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact465 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact476 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h804 : Nonempty ℕ := condition396
  propLogic51 _ _ _ fact393 fact475 («conditional_rule.product-with-discrete-first-factor-countably-paracompact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact477 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact478 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact477 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact479 : FirstCountableTopology ℕ :=
  propLogic1 _ _ fact478 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact480 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact481 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact480 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact482 : FirstCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact479 fact481 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact483 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact484 : LindelofSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic140 _ _ _ _ _ fact411 fact483 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact485 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact486 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact485 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact487 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact486 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact488 : LocallyConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact417 fact487 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact489 : LocallyPathConnectedSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact422 fact486 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact490 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact464 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact491 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h832 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h832
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h832
    exact (not_subsingleton X))
theorem fact492 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact490 fact491 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact493 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic3 _ _ fact492 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact494 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h835 : Nonempty ℕ := condition396
  have _h836 : Nonempty (WithTopology (ℝ) ⊤) := condition462
  propLogic71 _ _ _ fact493 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact495 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact464 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact496 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact495 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact497 : NormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h843 : Nonempty ℕ := condition396
  propLogic53 _ _ _ fact393 fact496 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact498 : TopologyByExample.PartitionTopologySpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact464 (fun _ ↦ «conditional_rule.indiscrete-implies-partition-topology» (X := (WithTopology (ℝ) ⊤)))
theorem fact499 : AlexandrovDiscrete (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact498 (fun _ ↦ «conditional_rule.partition-topology-implies-alexandrov» (X := (WithTopology (ℝ) ⊤)))
theorem fact500 : TopologyByExample.PSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact499 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (WithTopology (ℝ) ⊤)))
theorem fact501 : TopologyByExample.PSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact429 fact500 (fun _ _ ↦ «conditional_rule.product-p-space» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact502 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h854 : Nonempty ℕ := condition396
  have _h855 : Nonempty (WithTopology (ℝ) ⊤) := condition462
  propLogic72 _ _ _ fact433 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact503 : PerfectlyNormalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  have _h858 : Nonempty ℕ := condition396
  propLogic53 _ _ _ fact393 fact465 («conditional_rule.product-with-discrete-first-factor-perfectly-normal» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact504 : RegularSpace ℕ :=
  propLogic2 _ _ fact469 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact505 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact471 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact506 : RegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact504 fact505 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact507 : SecondCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact478 fact480 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact508 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact480 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact509 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact438 fact508 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact510 : ¬(SeqCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  propLogic4 _ _ fact474 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact511 : SigmaCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact483 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact512 : SigmaCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact443 fact511 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact513 : TopologyByExample.SigmaLocallyFiniteBase ℕ :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (ℕ)))
theorem fact514 : TopologyByExample.SigmaLocallyFiniteBase (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact480 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (WithTopology (ℝ) ⊤)))
theorem fact515 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact513 fact514 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact516 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact464 fact491 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact517 : ¬(T0Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h887 : Nonempty ℕ := condition396
  have _h888 : Nonempty (WithTopology (ℝ) ⊤) := condition462
  propLogic71 _ _ _ fact516 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact518 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact516 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact519 : ¬(T1Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h893 : Nonempty ℕ := condition396
  have _h894 : Nonempty (WithTopology (ℝ) ⊤) := condition462
  propLogic71 _ _ _ fact518 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact520 : ¬(T2Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h897 : Nonempty ℕ := condition396
  have _h898 : Nonempty (WithTopology (ℝ) ⊤) := condition462
  propLogic71 _ _ _ fact492 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact521 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic1 _ _ fact464 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact522 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic30 _ _ _ fact464 fact491 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact523 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic6 _ _ _ fact521 fact522 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact524 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h907 : Nonempty ℕ := condition396
  have _h908 : Nonempty (WithTopology (ℝ) ⊤) := condition462
  propLogic71 _ _ _ fact523 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact525 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact492 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact526 : ¬(TotallySeparatedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h913 : Nonempty ℕ := condition396
  have _h914 : Nonempty (WithTopology (ℝ) ⊤) := condition462
  propLogic71 _ _ _ fact525 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact527 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic4 _ _ fact492 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact528 : ¬(T25Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h919 : Nonempty ℕ := condition396
  have _h920 : Nonempty (WithTopology (ℝ) ⊤) := condition462
  propLogic71 _ _ _ fact527 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact529 : WeaklyLocallyCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic2 _ _ fact483 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact530 : WeaklyLocallyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact457 fact529 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact531 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact532 : ZeroDimensionalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic62 _ _ _ fact531 fact470 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact533 : AlexandrovDiscrete TopologyByExample.DivisorTopology := inferInstance
theorem fact534 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_locallyRelativelyCompactSpace
theorem fact535 : ¬(CompactSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact534 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact536 : ¬(CompletelyNormalSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_completelyNormalSpace
theorem fact537 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_semiregularSpace
theorem fact538 : ¬(RegularSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact537 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DivisorTopology)))
theorem fact539 : ¬(CompletelyRegularSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact538 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact540 : TopologyByExample.UltraconnectedSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.ultraconnectedSpace
theorem fact541 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact540 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact542 : PreconnectedSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact541 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact543 : Countable TopologyByExample.DivisorTopology := inferInstance
theorem fact544 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DivisorTopology) := TopologyByExample.DivisorTopology.not_countablyMetacompactSpace
theorem fact545 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact544 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact546 : ¬(CountablyCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact545 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact547 : FirstCountableTopology TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact533 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact548 : LindelofSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact543 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.DivisorTopology)))
theorem fact549 : LocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact533 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact550 : LocallyPathConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact533 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact551 : LocallyConnectedSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact550 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DivisorTopology)))
theorem fact552 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact544 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact553 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DivisorTopology) :=
  propLogic3 _ _ fact538 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact554 : NormalSpace TopologyByExample.DivisorTopology :=
  propLogic1 _ _ fact540 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact555 : ¬(PerfectlyNormalSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact536 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DivisorTopology)))
theorem fact556 : TopologyByExample.ScatteredSpace TopologyByExample.DivisorTopology := TopologyByExample.DivisorTopology.scatteredSpace
theorem fact557 : SecondCountableTopology TopologyByExample.DivisorTopology :=
  propLogic40 _ _ _ fact543 fact547 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.DivisorTopology)))
theorem fact558 : TopologicalSpace.SeparableSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact543 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.DivisorTopology)))
theorem fact559 : ¬(SeqCompactSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact546 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact560 : SigmaCompactSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact543 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact561 : T0Space TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact556 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DivisorTopology)))
theorem fact562 : ¬(T1Space TopologyByExample.DivisorTopology) :=
  propLogic6 _ _ _ fact543 fact552 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact563 : ¬(T2Space TopologyByExample.DivisorTopology) :=
  propLogic17 _ _ _ fact560 fact552 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.DivisorTopology)))
theorem fact564 : ¬(TotallyDisconnectedSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact562 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.DivisorTopology)))
theorem fact565 : ¬(TotallySeparatedSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact563 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact566 : ¬(T25Space TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact563 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DivisorTopology)))
theorem fact567 : WeaklyLocallyCompactSpace TopologyByExample.DivisorTopology :=
  propLogic2 _ _ fact549 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DivisorTopology)))
theorem fact568 : ¬(ZeroDimensionalSpace TopologyByExample.DivisorTopology) :=
  propLogic4 _ _ fact539 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DivisorTopology)))
theorem fact569 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact570 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h987 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h986 : CompactSpace TopologyByExample.DoubleArrow := propLogic1 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact569 h987
    exact h986
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact571 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h990 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h989 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact569 h990
    exact h989
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact572 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h991 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h988 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic1 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact571 h991
    exact h988
theorem fact573 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact574 : T2Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact575 : TopologyByExample.RealcompactSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ _ fact570 fact574 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.DoubleArrow)))
theorem fact576 : CompletelyRegularSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact575 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact577 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact578 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact577 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem fact579 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact570 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact580 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact581 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic20 _ _ _ fact577 fact580 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact582 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ fact581 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact583 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact584 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact585 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1007 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h1006 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic84 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact570 fact571 fact583 h1007
    exact h1006
theorem fact586 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact584 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact587 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact588 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic25 _ _ _ fact587 fact582 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact589 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact587 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact590 : ¬(LocallyPathConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic11 _ _ _ fact589 fact582 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact591 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ _ fact570 fact574 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact592 : T1Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact574 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact593 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic141 _ _ _ _ _ fact585 fact578 fact591 fact592 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact594 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact570 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact595 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ _ fact574 fact594 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact596 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1029 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h1028 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic7 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) fact571 fact579 h1029
    exact h1028
theorem fact597 : SigmaCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact570 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact598 : T0Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact592 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact599 : T25Space TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact573 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact600 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic45 _ _ _ _ fact574 fact587 fact594 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem fact601 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h1043 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1043
  (by
    let X := ℝ
    let h_uncountable := h1043
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact602 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact601 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact603 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition604 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h1049 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1049
  have h1048 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h1049
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h1048
theorem fact605 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have _h1050 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition604
  propLogic1 _ _ fact603 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact606 : TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact603 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact607 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
theorem fact608 : ¬(TopologyByExample.FixedPointProperty (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact607 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact609 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic32 _ _ _ _ fact605 fact606 fact608 (fun _ _ _ ↦ «conditional_rule.ultraconnected-closed-point-d-space-implies-fixed-point-property» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact610 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic30 _ _ _ fact602 fact609 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact611 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact610 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition612 : Nonempty (WithTopology Bool ⊤) := by
  have h1060 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1060
  have h1059 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1060
    exact (inferInstance))
  exact h1059
theorem fact613 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1061 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic12 _ _ fact611 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact614 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact603 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact615 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h1070 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1070
  (by
    let X := ℝ
    let h_uncountable := h1070
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact616 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact615 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact617 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic8 _ _ _ fact602 fact616 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact618 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic20 _ _ _ fact614 fact617 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact619 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1074 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition604
  have _h1075 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic142 _ _ _ fact618 («conditional_rule.product-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact620 : TopologyByExample.RadialMore.SigmaConnected (TopologyByExample.CocountableTopology ℝ) :=
  have h1080 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1080
  (by
    let X := ℝ
    let h_uncountable := h1080
    exact (TopologyByExample.RadialMore.cocountable))
theorem fact621 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact620 (fun _ ↦ «conditional_rule.sigma-connected-implies-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact622 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact623 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact622 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact624 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic0 _ _ _ fact621 fact623 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact625 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact626 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ _ fact625 fact603 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact627 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact628 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact627 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact629 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic11 _ _ _ fact626 fact628 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact630 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact629 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact631 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1096 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic12 _ _ fact630 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact632 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact601 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact633 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact622 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact634 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact633 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact635 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic0 _ _ _ fact632 fact634 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact636 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact626 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact637 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic11 _ _ _ fact636 fact628 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact638 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1111 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition604
  have _h1112 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic142 _ _ _ fact637 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact639 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1115 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic12 _ _ fact610 («conditional_rule.product-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact640 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic28 _ _ _ fact636 fact616 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact641 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1120 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition604
  have _h1121 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic142 _ _ _ fact640 («conditional_rule.product-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact642 : ExtremallyDisconnected (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact601 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact643 : ¬(TopologyByExample.CountableDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h1130 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1130
  (by
    let X := ℝ
    let h_uncountable := h1130
    exact (TopologyByExample.CocountableTopology.not_countableDimensional))
theorem fact644 : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact643 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact645 : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic34 _ _ _ fact642 fact644 (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact646 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact645 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact647 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1134 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition604
  have _h1135 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic142 _ _ _ fact646 («conditional_rule.product-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact648 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h1140 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1140
  (by
    let X := ℝ
    let h_uncountable := h1140
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact649 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact648 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact650 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1142 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic12 _ _ fact649 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact651 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1145 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic12 _ _ fact648 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact652 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1150 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1150
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1150
    exact (not_subsingleton X))
theorem fact653 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact622 fact652 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact654 : ¬(T0Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1152 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition604
  have _h1153 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic143 _ _ _ fact653 («conditional_rule.product-t0» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact655 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact653 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact656 : ¬(T1Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1158 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition604
  have _h1159 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic143 _ _ _ fact655 («conditional_rule.product-t1» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact657 : ¬(TopologyByExample.ClosedRetracts (TopologyByExample.CocountableTopology ℝ)) :=
  have h1164 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1164
  (by
    let X := ℝ
    let h_uncountable := h1164
    exact (TopologyByExample.CocountableTopology.not_closedRetracts))
theorem fact658 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact657 (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact659 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1166 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition604
  have _h1167 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic142 _ _ _ fact658 («conditional_rule.product-t2» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact660 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact658 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact661 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1172 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition604
  have _h1173 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic142 _ _ _ fact660 («conditional_rule.product-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact662 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact663 : ¬(TopologyByExample.CoverGames.SigmaRelative (TopologyByExample.CocountableTopology ℝ)) :=
  have h1180 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1180
  (by
    let X := ℝ
    let h_uncountable := h1180
    exact (TopologyByExample.CoverGames.not_sigma_cocountable))
theorem fact664 : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact663 (fun _ ↦ «conditional_rule.sigma-compact-implies-sigma-relatively-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact665 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact662 fact664 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact666 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1183 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition604
  have _h1184 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic142 _ _ _ fact665 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact667 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition668 : Nonempty ℝ := by
  have h1187 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1187
theorem fact669 : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1188 : Nonempty ℝ := condition668
  have _h1189 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic41 _ _ _ fact667 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact670 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact671 : PreconnectedSpace ℝ :=
  propLogic1 _ _ fact670 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact672 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic7 _ _ _ fact671 fact623 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact673 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact674 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic11 _ _ _ fact673 fact667 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact675 : ¬(CountablyCompactSpace ℝ) :=
  propLogic3 _ _ fact674 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact676 : ¬(CountablyCompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1200 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic12 _ _ fact675 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact677 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact678 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact677 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact679 : LindelofSpace ℝ :=
  propLogic1 _ _ fact678 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact680 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact681 : LindelofSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic139 _ _ _ _ _ fact679 fact680 («conditional_rule.product-lindelof-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact682 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact622 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact683 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact684 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact683 fact652 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact685 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic23 _ _ _ fact682 fact684 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact686 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact685 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact687 : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1218 : Nonempty ℝ := condition668
  have _h1219 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic31 _ _ _ fact686 («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact688 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic2 _ _ fact678 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact689 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact690 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact689 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
theorem fact691 : TopologicalSpace.SeparableSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic7 _ _ _ fact688 fact690 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact692 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact693 : SigmaCompactSpace ℝ :=
  propLogic1 _ _ fact692 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact694 : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact680 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact695 : SigmaCompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic7 _ _ _ fact693 fact694 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact696 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1235 : Nonempty ℝ := condition668
  have _h1236 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic31 _ _ _ fact653 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact697 : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1239 : Nonempty ℝ := condition668
  have _h1240 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic31 _ _ _ fact655 («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact698 : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1243 : Nonempty ℝ := condition668
  have _h1244 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic31 _ _ _ fact685 («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact699 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic30 _ _ _ fact622 fact652 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact700 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact623 fact699 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact701 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1251 : Nonempty ℝ := condition668
  have _h1252 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic31 _ _ _ fact700 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact702 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact685 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact703 : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1257 : Nonempty ℝ := condition668
  have _h1258 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic31 _ _ _ fact702 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact704 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact685 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact705 : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1263 : Nonempty ℝ := condition668
  have _h1264 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic31 _ _ _ fact704 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact706 : WeaklyLocallyCompactSpace ℝ :=
  propLogic2 _ _ fact692 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact707 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact680 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact708 : WeaklyLocallyCompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic7 _ _ _ fact706 fact707 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact709 : ¬(IndiscreteTopology ℝ) :=
  propLogic4 _ _ fact667 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact710 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic6 _ _ _ fact671 fact709 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact711 : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1277 : Nonempty ℝ := condition668
  have _h1278 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic41 _ _ _ fact710 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact712 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact713 : Finite Bool :=
  have h1284 : Finite Bool := inferInstance
  let : Finite Bool := h1284
  (by
    let X := Bool
    let h_finite := h1284
    exact (inferInstance))
theorem fact714 : CompactSpace Bool :=
  propLogic1 _ _ fact713 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact715 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic44 _ _ _ fact712 fact714 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact716 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact717 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact716 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact718 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact719 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact718 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact720 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic28 _ _ _ fact717 fact719 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact721 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic41 _ _ _ fact720 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition722 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1297 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition723 : Nonempty Bool := by
  have h1300 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1300
  have h1299 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1300
    exact (inferInstance))
  exact h1299
theorem fact724 : ¬(PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  have _h1298 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition722
  have _h1301 : Nonempty Bool := condition723
  propLogic29 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact725 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact712 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact726 : CountablyCompactSpace Bool :=
  propLogic2 _ _ fact714 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact727 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic44 _ _ _ fact725 fact726 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact728 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact729 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact728 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact730 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact731 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact730 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact732 : FirstCountableTopology Bool :=
  propLogic1 _ _ fact731 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact733 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic44 _ _ _ fact729 fact732 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact734 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact735 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact734 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact736 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have _h1322 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition722
  propLogic0 _ _ _ fact712 fact735 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact737 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic144 _ _ _ fact736 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact738 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact712 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact739 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact738 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact740 : LindelofSpace Bool :=
  propLogic1 _ _ fact731 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Bool)))
theorem fact741 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic44 _ _ _ fact739 fact740 («conditional_rule.sum-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact742 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact728 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact743 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact742 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact744 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact745 : LocallyConnectedSpace Bool :=
  propLogic2 _ _ fact744 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact746 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic44 _ _ _ fact743 fact745 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact747 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic2 _ _ fact744 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact748 : LocallyPathConnectedSpace Bool :=
  propLogic2 _ _ fact747 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact749 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic44 _ _ _ fact742 fact748 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact750 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h1353 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1353
  have h1354 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1353
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1354
  have h1355 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1353
    let h_nontrivial := h1354
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1355
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1353
    let h_nontrivial := h1354
    let h_nonempty := h1355
    exact (inferInstance))
theorem fact751 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact750 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact752 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1358 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1358
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1358
    exact (not_countable))
theorem fact753 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic39 _ _ _ _ _ fact712 fact751 fact729 fact752 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact754 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact753 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact755 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic41 _ _ _ fact754 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact756 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact716 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact757 : TopologyByExample.FullyT4Space Bool :=
  propLogic2 _ _ fact744 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact758 : NormalSpace Bool :=
  propLogic2 _ _ fact757 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact759 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic44 _ _ _ fact756 fact758 («conditional_rule.sum-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact760 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  have _h1371 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition722
  have _h1372 : Nonempty Bool := condition723
  propLogic29 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact761 : ¬(R0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact716 fact719 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact762 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact761 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact763 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic41 _ _ _ fact762 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact764 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact712 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact765 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic25 _ _ _ fact764 fact720 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact766 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic41 _ _ _ fact765 («conditional_rule.sum-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact767 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact744 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact768 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic44 _ _ _ fact751 fact767 («conditional_rule.sum-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact769 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ fact751 fact752 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact770 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic41 _ _ _ fact769 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact771 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6 _ _ _ fact750 fact752 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact772 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact771 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact773 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic41 _ _ _ fact772 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact774 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ _ fact712 fact716 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact775 : SeqCompactSpace Bool :=
  propLogic40 _ _ _ fact714 fact767 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact776 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic44 _ _ _ fact774 fact775 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact777 : SigmaCompactSpace Bool :=
  propLogic2 _ _ fact714 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact778 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic44 _ _ _ fact738 fact777 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact779 : T0Space Bool :=
  propLogic2 _ _ fact767 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact780 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic44 _ _ _ fact735 fact779 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact781 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic21 _ _ fact750 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact782 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact728 fact781 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact783 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic41 _ _ _ fact782 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact784 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic41 _ _ _ fact753 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact785 : TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.OpenExtension.fixedPointProperty))
theorem fact786 : PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact785 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact787 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact786 fact781 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact788 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic41 _ _ _ fact787 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact789 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact753 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact790 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic41 _ _ _ fact789 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact791 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact753 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact792 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic41 _ _ _ fact791 («conditional_rule.sum-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact793 : WeaklyLocallyCompactSpace Bool :=
  propLogic2 _ _ fact744 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact794 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic44 _ _ _ fact764 fact793 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact795 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact786 fact719 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact796 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic41 _ _ _ fact795 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact797 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact798 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
theorem fact799 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic20 _ _ _ fact797 fact798 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact800 : ¬(CompletelyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_completelyNormalSpace
theorem fact801 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact802 : CompletelyRegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact801 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact803 : ¬(PerfectlyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact800 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact804 : ¬(IndiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact803 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact805 : ¬(PreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic20 _ _ _ fact801 fact804 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact806 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
theorem fact807 : SigmaCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact808 : LindelofSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact807 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact809 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic11 _ _ _ fact808 fact799 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact810 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
theorem fact811 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact810 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact812 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact811 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact813 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.CompactTests.finiteSupport
theorem fact814 : ¬(LocallyConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic20 _ _ _ fact801 fact803 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact815 : ¬(LocallyPathConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact814 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact816 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_submetrizableSpace
theorem fact817 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact816 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact818 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact805 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact819 : RegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic2 _ _ fact802 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact820 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic4 _ _ fact806 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact821 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact820 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact822 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact797 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact823 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact822 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact824 : TotallySeparatedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic19 _ _ _ fact801 fact823 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact825 : TotallyDisconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact824 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact826 : T25Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic7 _ _ _ fact823 fact819 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact827 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic23 _ _ _ fact807 fact813 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact828 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact829 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact830 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact829 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact831 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic10 _ _ fact830 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact832 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic51 _ _ _ fact828 fact831 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition833 : Nonempty TopologyByExample.CountableBouquet := by
  have h1499 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h1499
theorem fact834 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h1500 : Nonempty TopologyByExample.CountableBouquet := condition833
  propLogic29 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact835 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic52 _ _ _ fact828 fact834 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact836 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact837 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic51 _ _ _ fact828 fact836 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact838 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact839 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic9 _ _ fact838 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact840 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic52 _ _ _ fact828 fact839 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact841 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact842 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic53 _ _ _ fact828 fact841 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact843 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact844 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact843 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact845 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic10 _ _ fact844 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact846 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic53 _ _ _ fact828 fact845 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact847 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.locallyArcConnectedSpace
theorem fact848 : LocallyPathConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact847 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact849 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic10 _ _ fact848 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact850 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic53 _ _ _ fact828 fact849 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact851 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h1530 : Nonempty TopologyByExample.CountableBouquet := condition833
  propLogic29 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact852 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic55 _ _ _ fact828 fact851 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact853 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic3 _ _ fact852 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact854 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact855 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic53 _ _ _ fact828 fact854 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact856 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h1540 : Nonempty TopologyByExample.CountableBouquet := condition833
  propLogic29 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact857 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic55 _ _ _ fact828 fact856 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact858 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact838 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact859 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic9 _ _ fact858 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact860 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic55 _ _ _ fact828 fact859 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact861 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact862 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic10 _ _ fact861 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CountableBouquet)))
theorem fact863 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic53 _ _ _ fact828 fact862 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact864 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact865 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic53 _ _ _ fact828 fact864 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact866 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic57 _ _ fact828 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact867 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic4 _ _ fact866 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact868 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact869 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic53 _ _ _ fact828 fact868 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact870 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic25 _ _ _ fact869 fact852 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact871 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic57 _ _ fact828 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact872 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic3 _ _ fact871 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact873 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic4 _ _ fact870 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact874 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic4 _ _ fact870 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))))
theorem fact875 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic57 _ _ fact828 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact876 : CompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (WithTopology Bool ⊤)))
theorem fact877 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact622 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact878 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact877 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact879 : CompletelyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic46 _ _ fact878 («conditional_rule.open-extension-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact880 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1586 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic29 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact881 : PreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (WithTopology Bool ⊤)))
theorem fact882 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact883 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact689 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact884 : FirstCountableTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic46 _ _ fact883 («conditional_rule.open-extension-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact885 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (WithTopology Bool ⊤)))
theorem fact886 : LindelofSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := (WithTopology Bool ⊤)))
theorem fact887 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic46 _ _ fact634 («conditional_rule.open-extension-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact888 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic46 _ _ fact633 («conditional_rule.open-extension-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact889 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1605 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic29 _ («conditional_rule.open-extension-not-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact890 : NormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (WithTopology Bool ⊤)))
theorem fact891 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact892 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1612 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic29 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact893 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1615 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic29 _ («conditional_rule.open-extension-not-regular» (X := (WithTopology Bool ⊤)))
theorem fact894 : SecondCountableTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic46 _ _ fact689 («conditional_rule.open-extension-second-countable» (X := (WithTopology Bool ⊤)))
theorem fact895 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic46 _ _ fact690 («conditional_rule.open-extension-separable» (X := (WithTopology Bool ⊤)))
theorem fact896 : SeqCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact897 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact898 : ¬(T0Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic60 _ _ fact653 («conditional_rule.open-extension-t0» (X := (WithTopology Bool ⊤)))
theorem fact899 : ¬(T1Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1628 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic29 _ («conditional_rule.open-extension-not-t1» (X := (WithTopology Bool ⊤)))
theorem fact900 : ¬(T2Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1631 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic29 _ («conditional_rule.open-extension-not-t2» (X := (WithTopology Bool ⊤)))
theorem fact901 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1634 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic29 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact902 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1637 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic29 _ («conditional_rule.open-extension-not-totally-separated» (X := (WithTopology Bool ⊤)))
theorem fact903 : ¬(T25Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1640 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic29 _ («conditional_rule.open-extension-not-urysohn» (X := (WithTopology Bool ⊤)))
theorem fact904 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact905 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1645 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic29 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact906 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact907 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_biconnected
theorem fact908 : ¬(Subsingleton TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact907 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact909 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic8 _ _ _ fact906 fact908 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact910 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact911 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact912 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact913 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic3 _ _ fact912 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact914 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic3 _ _ fact913 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact915 : TopologyByExample.HasCutPoint TopologyByExample.IntegerBroom := TopologyByExample.CutMore.integerBroom
theorem fact916 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic1 _ _ fact915 (fun _ ↦ «conditional_rule.has-cut-point-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact917 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact910 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact918 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact919 : ¬(DiscreteTopology TopologyByExample.IntegerBroom) :=
  propLogic3 _ _ fact918 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact920 : FirstCountableTopology TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.firstCountableTopology
theorem fact921 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition922 : Nonempty TopologyByExample.IntegerBroom := by
  have h1662 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h1662
theorem fact923 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h1663 : Nonempty TopologyByExample.IntegerBroom := condition922
  propLogic0 _ _ _ fact910 fact921 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact924 : LindelofSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact906 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.IntegerBroom)))
theorem fact925 : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact918 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact926 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic3 _ _ fact913 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact927 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact928 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic1 _ _ fact927 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact929 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic1 _ _ fact927 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact930 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact911 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact931 : SecondCountableTopology TopologyByExample.IntegerBroom :=
  propLogic40 _ _ _ fact906 fact920 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.IntegerBroom)))
theorem fact932 : TopologicalSpace.SeparableSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact906 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.IntegerBroom)))
theorem fact933 : SeqCompactSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ _ fact910 fact927 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact934 : SigmaCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact910 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact935 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic59 _ _ _ _ fact906 fact928 fact930 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact936 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact910 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact937 : ¬(T2Space TopologyByExample.IntegerBroom) :=
  propLogic25 _ _ _ fact936 fact913 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact938 : ¬(TotallyDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic6 _ _ _ fact916 fact919 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IntegerBroom)))
theorem fact939 : ¬(TotallySeparatedSpace TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact937 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact940 : ¬(T25Space TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact937 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact941 : ¬(ZeroDimensionalSpace TopologyByExample.IntegerBroom) :=
  propLogic4 _ _ fact914 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact942 : AlexandrovDiscrete TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instAlexandrovDiscrete
theorem fact943 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact944 : ¬(CountablyCompactSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_countablyCompactSpace
theorem fact945 : ¬(CompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic3 _ _ fact944 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact946 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact947 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact948 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic3 _ _ fact947 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact949 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic28 _ _ _ fact946 fact948 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact950 : TopologyByExample.StronglyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact946 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact951 : ¬(IndiscreteTopology TopologyByExample.InterlockingInterval) :=
  propLogic3 _ _ fact947 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact952 : ¬(CompletelyRegularSpace TopologyByExample.InterlockingInterval) :=
  propLogic28 _ _ _ fact950 fact951 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact953 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact943 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact954 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic1 _ _ fact953 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact955 : TopologyByExample.MetacompactSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.metacompactSpace
theorem fact956 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.InterlockingInterval :=
  propLogic1 _ _ fact955 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact957 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic25 _ _ _ fact946 fact944 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact958 : SecondCountableTopology TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instSecondCountableTopology
theorem fact959 : FirstCountableTopology TopologyByExample.InterlockingInterval :=
  propLogic1 _ _ fact958 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact960 : LindelofSpace TopologyByExample.InterlockingInterval :=
  propLogic1 _ _ fact958 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.InterlockingInterval)))
theorem fact961 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact962 : LocallyCompactSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact942 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact963 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact946 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact964 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact961 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact965 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact966 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact965 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact967 : ¬(T2Space TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact966 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact968 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.InterlockingInterval) :=
  propLogic3 _ _ fact967 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact969 : ¬(NormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic26 _ _ _ fact956 fact957 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact970 : ¬(PerfectlyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact957 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact971 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact958 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.InterlockingInterval)))
theorem fact972 : ¬(RegularSpace TopologyByExample.InterlockingInterval) :=
  propLogic25 _ _ _ fact971 fact957 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact973 : TopologicalSpace.SeparableSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact958 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact974 : ¬(SeqCompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact944 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact975 : WeaklyLocallyCompactSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact962 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact976 : SigmaCompactSpace TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ _ fact960 fact975 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact977 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact966 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact978 : ¬(TotallySeparatedSpace TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact967 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact979 : ¬(T25Space TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact967 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact980 : ¬(ZeroDimensionalSpace TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact952 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact981 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.IrregularLattice := TopologyByExample.LocalOrder.irregular
theorem fact982 : TopologyByExample.LocallyPseudoMetrizableSpace TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact981 (fun _ ↦ «conditional_rule.locally-metrizable-implies-locally-pseudometrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact983 : R0Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact982 (fun _ ↦ «conditional_rule.locally-pseudometrizable-implies-r0» (X := (TopologyByExample.IrregularLattice)))
theorem fact984 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact985 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact984 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact986 : ¬(CompletelyRegularSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact985 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact987 : ¬(NormalSpace TopologyByExample.IrregularLattice) :=
  propLogic25 _ _ _ fact983 fact986 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact988 : ¬(CompletelyNormalSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact987 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.IrregularLattice)))
theorem fact989 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_pseudocompactSpace
theorem fact990 : ¬(CountablyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic3 _ _ fact989 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.IrregularLattice)))
theorem fact991 : SecondCountableTopology TopologyByExample.IrregularLattice := inferInstance
theorem fact992 : FirstCountableTopology TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact991 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrregularLattice)))
theorem fact993 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact994 : TopologicalSpace.SeparableSpace TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact991 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrregularLattice)))
theorem fact995 : T0Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact993 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact996 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact997 : T2Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact996 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IrregularLattice)))
theorem fact998 : T1Space TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact997 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrregularLattice)))
theorem fact999 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic1 _ _ fact996 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact1000 : T25Space TopologyByExample.IrregularLattice :=
  propLogic2 _ _ fact996 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.IrregularLattice)))
theorem fact1001 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrregularLattice) :=
  propLogic17 _ _ _ fact997 fact985 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact1002 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLattice) :=
  propLogic4 _ _ fact986 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact1003 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.LeftRay) := TopologyByExample.OrdinalRayArcs.left.1
theorem fact1004 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact1005 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1004 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1006 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1005 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1007 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact1008 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact1009 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact1010 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic30 _ _ _ fact1008 fact1009 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1011 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1010 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1012 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1011 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact1013 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instPathPreconnectedSpace
theorem fact1014 : PreconnectedSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1013 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1015 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact1016 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1015 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1017 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact1016 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1018 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1017 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LeftRay)))
theorem fact1019 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace
theorem fact1020 : ExtremallyDisconnected TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1019 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.LeftRay)))
theorem fact1021 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact1022 : TopologyByExample.ScatteredSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.scatteredSpace
theorem fact1023 : ¬(Subsingleton TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1003 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1024 : TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay :=
  propLogic145 _ _ _ fact1022 fact1023 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.LeftRay)) (h2 := h2))
theorem fact1025 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact1026 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1025 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1027 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1009 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1028 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1027 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1029 : NormalSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact1007 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact1030 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1010 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1031 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1004 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1032 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact1033 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact1019 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1034 : ¬(TotallyDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1009 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1035 : ¬(TotallySeparatedSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1027 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1036 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay :=
  propLogic40 _ _ _ fact1029 fact1033 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LeftRay)))
theorem fact1037 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1027 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1038 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact1039 : ¬(ZeroDimensionalSpace TopologyByExample.LeftRay) :=
  propLogic26 _ _ _ fact1008 fact1035 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LeftRay)))
theorem fact1040 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact1041 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact1040 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1042 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact1043 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact1044 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact1043 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1045 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic115 _ _ _ _ fact1041 fact1042 fact1044 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1046 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1047 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1846 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1845 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic1 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact1046 h1846
    exact h1845
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1048 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1849 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h1848 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1046 h1849
    exact h1848
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1049 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1850 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h1847 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic1 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1048 h1850
    exact h1847
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1050 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1854 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h1853 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic2 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact1048 h1854
    exact h1853
theorem fact1051 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1047 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1052 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ _ fact1050 fact1051 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1053 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ _ fact1052 fact1051 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1054 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact1055 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1047 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1056 : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.LexicographicHilbertCube) := TopologyByExample.CozeroMore.not_lex_cube
theorem fact1057 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact1056 (fun _ ↦ «conditional_rule.perfectly-normal-implies-cozero-complemented» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1058 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact1057 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1059 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact1058 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1060 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1061 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h1868 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h1868
theorem fact1062 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h1869 : Nonempty TopologyByExample.LexicographicHilbertCube := condition1061
  propLogic1 _ _ fact1041 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1063 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1047 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1064 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact1063 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1065 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic11 _ _ _ fact1040 fact1059 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1066 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2 _ _ fact1049 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1067 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact1045 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1068 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic28 _ _ _ fact1040 fact1067 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1069 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact1043 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1070 : ¬(SecondCountableTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic3 _ _ fact1069 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1071 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h1888 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h1887 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic7 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact1048 fact1055 h1888
    exact h1887
theorem fact1072 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic1 _ _ fact1041 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1073 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic6 _ _ _ fact1042 fact1057 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1074 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic35 _ _ _ _ fact1050 fact1051 fact1073 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1075 : ¬(TotallySeparatedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic4 _ _ fact1074 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1076 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic7 _ _ _ fact1072 fact1052 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1077 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1078 : Nonempty TopologyByExample.LongRay := by
  have h1900 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1900
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1079 : Nonempty TopologyByExample.ContinuumCube := by
  have h1902 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h1902
theorem fact1080 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1901 : Nonempty TopologyByExample.LongRay := condition1078
  have _h1903 : Nonempty TopologyByExample.ContinuumCube := condition1079
  propLogic41 _ _ _ fact1077 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1081 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact1082 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact1081 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1083 : TopologyByExample.EmbedsInWGroup TopologyByExample.LongRay := TopologyByExample.PointGames.longRay.2
theorem fact1084 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1083 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact1085 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact1086 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact1087 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ _ fact1085 fact1086 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1088 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1087 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1089 : CompletelyRegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1084 fact1088 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1090 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact1091 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1090 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact1092 : TopologyByExample.FixedPointProperty TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.fixedPointProperty
theorem fact1093 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1092 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1094 : PreconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1091 fact1093 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1095 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact1096 : T1Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1086 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact1097 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact1098 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic36 _ _ fact1097 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact1099 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic37 _ _ _ _ fact1085 fact1096 fact1098 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact1100 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1928 : Nonempty TopologyByExample.LongRay := condition1078
  propLogic12 _ _ fact1099 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1101 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1102 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1934 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h1933 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact1101 h1934
    exact h1933
theorem fact1103 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact1102 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact1104 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h1936 : Nonempty TopologyByExample.LongRay := condition1078
  propLogic1 _ _ fact1103 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact1105 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h1939 : Nonempty TopologyByExample.ContinuumCube := condition1079
  propLogic1 _ _ fact1096 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact1106 : TopologyByExample.HasClosedPoint (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1104 fact1105 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1107 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact1082 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1108 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable
theorem fact1109 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact1108 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1110 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1947 : Nonempty TopologyByExample.ContinuumCube := condition1079
  propLogic12 _ _ fact1109 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1111 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1112 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact1111 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1113 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1112 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1114 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact1115 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact1114 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1116 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1115 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1117 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1113 fact1116 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1118 : LocallyPathConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1112 fact1115 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1119 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact1120 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact1119 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1121 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact1120 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1122 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1966 : Nonempty TopologyByExample.LongRay := condition1078
  have _h1967 : Nonempty TopologyByExample.ContinuumCube := condition1079
  propLogic31 _ _ _ fact1121 («conditional_rule.product-metrizable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1123 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact1124 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact1123 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1125 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1090 fact1124 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1126 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact1127 : ¬(PerfectlyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1974 : Nonempty TopologyByExample.ContinuumCube := condition1079
  propLogic12 _ _ fact1126 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1128 : RegularSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact1084 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact1129 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact1085 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1130 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ _ fact1086 fact1129 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1131 : RegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1128 fact1130 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1132 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact1133 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact1132 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact1134 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact1133 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1135 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1989 : Nonempty TopologyByExample.ContinuumCube := condition1079
  propLogic12 _ _ fact1134 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1136 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1992 : Nonempty TopologyByExample.ContinuumCube := condition1079
  propLogic12 _ _ fact1133 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1137 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact1138 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact1109 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1139 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1997 : Nonempty TopologyByExample.LongRay := condition1078
  have _h1998 : Nonempty TopologyByExample.ContinuumCube := condition1079
  propLogic41 _ _ _ fact1138 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1140 : T0Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact1103 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact1141 : T0Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact1096 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact1142 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1140 fact1141 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1143 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1103 fact1096 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1144 : T2Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1102 fact1086 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1145 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact1146 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic34 _ _ _ fact1085 fact1145 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1147 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact1146 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact1148 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic6 _ _ _ fact1093 fact1147 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact1149 : ¬(TotallyDisconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2017 : Nonempty TopologyByExample.LongRay := condition1078
  have _h2018 : Nonempty TopologyByExample.ContinuumCube := condition1079
  propLogic31 _ _ _ fact1148 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1150 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact1148 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1151 : ¬(TotallySeparatedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2023 : Nonempty TopologyByExample.LongRay := condition1078
  have _h2024 : Nonempty TopologyByExample.ContinuumCube := condition1079
  propLogic31 _ _ _ fact1150 («conditional_rule.product-totally-separated» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1152 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact1081 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1153 : T25Space TopologyByExample.LongRay :=
  propLogic7 _ _ _ fact1140 fact1128 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1154 : T25Space TopologyByExample.ContinuumCube :=
  propLogic7 _ _ _ fact1141 fact1130 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact1155 : T25Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1153 fact1154 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1156 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact1157 : WeaklyLocallyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1156 fact1129 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1158 : ¬(IndiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact1145 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1159 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic6 _ _ _ fact1093 fact1158 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact1160 : ¬(ZeroDimensionalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2041 : Nonempty TopologyByExample.LongRay := condition1078
  have _h2042 : Nonempty TopologyByExample.ContinuumCube := condition1079
  propLogic31 _ _ _ fact1159 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1161 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2047 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2047
  have h2048 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2047
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2048
  have h2049 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2049
  have h2050 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2050
  have h2051 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2047
    let h_nonempty := h2048
    let h_no_bot := h2049
    let h_countable := h2050
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2047
    let h_nonempty := h2048
    let h_no_bot := h2049
    let h_countable := h2050
    let h_countable_coinitial := h2051
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact1162 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic3 _ _ fact1161 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1163 : Nonempty (Topology.WithUpper ℕᵒᵈ) := by
  have h2054 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2054
  have h2055 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2054
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2055
  have h2053 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2054
    let h_nonempty := h2055
    exact (inferInstance))
  exact h2053
theorem fact1164 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2056 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1163
  have _h2057 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic142 _ _ _ fact1162 («conditional_rule.product-compact» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1165 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1166 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact1165 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1167 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h2063 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic95 _ _ _ fact622 fact1166 («conditional_rule.product-indiscrete-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1168 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1165 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1169 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact1170 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h2073 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2073
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2073
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1171 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic20 _ _ _ fact1169 fact1170 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1172 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ _ fact1168 fact1171 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1173 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic3 _ _ fact1172 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1174 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2077 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1163
  have _h2078 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic142 _ _ _ fact1173 («conditional_rule.product-completely-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1175 : Countable (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := by let : Countable (Topology.WithUpper ℕᵒᵈ) := Function.Injective.countable Topology.WithUpper.ofUpper.injective; infer_instance
theorem fact1176 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2081 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic12 _ _ fact1161 («conditional_rule.product-countably-compact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1177 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h2085 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2085
  have h2086 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h2085
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h2085
    let h_countable_cofinal_below := h2086
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
theorem fact1178 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic0 _ _ _ fact1177 fact883 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1179 : LindelofSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1175 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1180 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1165 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1181 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact1180 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1182 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic0 _ _ _ fact1181 fact634 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1183 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic0 _ _ _ fact1180 fact633 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1184 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2099 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1163
  have _h2100 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic143 _ _ _ fact686 («conditional_rule.product-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1185 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1166 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1186 : NormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h2105 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic97 _ _ _ fact622 fact1185 («conditional_rule.product-indiscrete-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1187 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2111 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2111
  have h2112 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2111
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2112
  have h2113 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2113
  have h2114 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2114
  have h2115 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2111
    let h_nonempty := h2112
    let h_no_bot := h2113
    let h_countable := h2114
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2111
    let h_nonempty := h2112
    let h_no_bot := h2113
    let h_countable := h2114
    let h_countable_coinitial := h2115
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1188 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact1187 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1189 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact1188 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1190 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2118 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic12 _ _ fact1189 («conditional_rule.product-perfectly-normal-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1191 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2121 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1163
  have _h2122 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic142 _ _ _ fact1172 («conditional_rule.product-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1192 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h2127 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2127
  (by
    let X := ℕᵒᵈ
    let h_countable := h2127
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1193 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic40 _ _ _ fact1192 fact1177 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1194 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic0 _ _ _ fact1193 fact689 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1195 : TopologicalSpace.SeparableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1175 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1196 : ¬(SeqCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact1176 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1197 : SigmaCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1175 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact1198 : ¬(T0Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2137 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1163
  have _h2138 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic143 _ _ _ fact653 («conditional_rule.product-t0» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1199 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2141 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1163
  have _h2142 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic143 _ _ _ fact655 («conditional_rule.product-t1» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1200 : ¬(T2Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2145 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1163
  have _h2146 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic143 _ _ _ fact685 («conditional_rule.product-t2» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1201 : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2149 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1163
  have _h2150 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic143 _ _ _ fact700 («conditional_rule.product-totally-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1202 : ¬(TotallySeparatedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2153 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1163
  have _h2154 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic143 _ _ _ fact702 («conditional_rule.product-totally-separated» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1203 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1165 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1204 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact622 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact1205 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic0 _ _ _ fact1203 fact1204 (fun _ _ ↦ «conditional_rule.product-ultraconnected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1206 : ¬(T25Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2163 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1163
  have _h2164 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic143 _ _ _ fact704 («conditional_rule.product-urysohn» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1207 : WeaklyLocallyCompactSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem fact1208 : WeaklyLocallyCompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogic0 _ _ _ fact1207 fact707 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1209 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ _ fact1181 fact1189 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1210 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h2172 : Nonempty (Topology.WithUpper ℕᵒᵈ) := condition1163
  have _h2173 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic142 _ _ _ fact1209 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact1211 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1212 : CountablyCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1213 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact1214 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1213 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact1215 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact1214 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1216 : FirstCountableTopology (ℕ → WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact1215 («conditional_rule.countable-power-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1217 : FirstCountableTopology (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic46 _ _ fact1216 («conditional_rule.open-extension-first-countable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1218 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1219 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h2195 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2195
  have h2196 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2195
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h2196
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2195
    let h_infinite := h2196
    exact (Infinite.not_finite))
theorem fact1220 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact1219 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact1221 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ _ fact1213 fact1220 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact1222 : ¬(LocallyConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic15 _ _ _ fact1221 («conditional_rule.countable-power-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1223 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic60 _ _ fact1222 («conditional_rule.open-extension-locally-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1224 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact1221 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1225 : ¬(LocallyPathConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic16 _ _ _ fact1224 («conditional_rule.countable-power-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1226 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic60 _ _ fact1225 («conditional_rule.open-extension-locally-path-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1227 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1228 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h2214 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2214
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2214
    exact (not_countable))
theorem fact1229 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic25 _ _ _ fact1213 fact1228 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact1230 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact1229 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact1231 : ¬(TopologicalSpace.SeparableSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ fact1230 («conditional_rule.countable-power-separable» (X := (WithDiscreteTopology ℝ)))
theorem fact1232 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic60 _ _ fact1231 («conditional_rule.open-extension-separable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1233 : SeqCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1234 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1213 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact1235 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1234 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact1236 : T0Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact1235 («conditional_rule.countable-power-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact1237 : T0Space (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic46 _ _ fact1236 («conditional_rule.open-extension-t0» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1238 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1239 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
theorem fact1240 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact1241 : TopologyByExample.HereditarilyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact1240 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact1242 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1243 : ∀ S : Set (Set (CofiniteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact1242 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (CofiniteTopology ℝ)))
theorem fact1244 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1245 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1246 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact1245 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact1247 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h2247 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2248 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2247
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2248
  (by
    let X := ℝ
    let h_continuum := h2247
    let h_uncountable := h2248
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact1248 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ _ fact1246 fact1247 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1249 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic90 _ _ _ _ _ fact1241 fact1243 fact1244 fact1248 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (CofiniteTopology ℝ)) (h2 := h2))
theorem fact1250 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact1249 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact1251 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic9 _ _ fact1250 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1252 : Nonempty (CofiniteTopology ℝ) := by
  have h2255 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2256 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2255
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2256
  have h2257 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2255
    let h_uncountable := h2256
    exact (inferInstance))
  let : Infinite ℝ := h2257
  have h2254 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2255
    let h_uncountable := h2256
    let h_infinite := h2257
    exact (inferInstance))
  exact h2254
theorem fact1253 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2258 : Nonempty (CofiniteTopology ℝ) := condition1252
  propLogic29 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℝ)))
theorem fact1254 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℝ)))
theorem fact1255 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact1256 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h2266 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2267 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2266
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2267
  have h2268 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2266
    let h_uncountable := h2267
    exact (inferInstance))
  let : Infinite ℝ := h2268
  (by
    let X := ℝ
    let h_continuum := h2266
    let h_uncountable := h2267
    let h_infinite := h2268
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1257 : ExtremallyDisconnected (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic91 _ _ fact1256 («conditional_rule.open-extension-extremally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1258 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic9 _ _ fact1247 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1259 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact1260 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact1261 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1262 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic10 _ _ fact1261 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℝ)))
theorem fact1263 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h2282 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h2282
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact1264 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact1263 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1265 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic10 _ _ fact1264 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1266 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2286 : Nonempty (CofiniteTopology ℝ) := condition1252
  propLogic29 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact1267 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℝ)))
theorem fact1268 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1269 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2293 : Nonempty (CofiniteTopology ℝ) := condition1252
  propLogic29 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℝ)))
theorem fact1270 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2296 : Nonempty (CofiniteTopology ℝ) := condition1252
  propLogic29 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℝ)))
theorem fact1271 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact1247 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1272 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic9 _ _ fact1271 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact1273 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic10 _ _ fact1242 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℝ)))
theorem fact1274 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℝ)))
theorem fact1275 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact1276 : T0Space (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact1244 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact1277 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic10 _ _ fact1276 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact1278 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2313 : Nonempty (CofiniteTopology ℝ) := condition1252
  propLogic29 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact1279 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2316 : Nonempty (CofiniteTopology ℝ) := condition1252
  propLogic29 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact1280 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2319 : Nonempty (CofiniteTopology ℝ) := condition1252
  propLogic29 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1281 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2322 : Nonempty (CofiniteTopology ℝ) := condition1252
  propLogic29 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact1282 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2325 : Nonempty (CofiniteTopology ℝ) := condition1252
  propLogic29 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact1283 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact1284 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2330 : Nonempty (CofiniteTopology ℝ) := condition1252
  propLogic29 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact1285 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic9 _ _ fact613 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1286 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := by
  have h2336 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition604
  let : Nonempty (TopologyByExample.CocountableTopology ℝ) := h2336
  have h2337 : Nonempty (WithTopology Bool ⊤) := condition612
  let : Nonempty (WithTopology Bool ⊤) := h2337
  have h2335 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := inferInstance
  exact h2335
theorem fact1287 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2338 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1286
  propLogic29 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1288 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1289 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1290 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic9 _ _ fact631 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1291 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1292 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic10 _ _ fact635 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1293 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic9 _ _ fact638 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1294 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2353 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1286
  propLogic29 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1295 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1296 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1297 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2360 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1286
  propLogic29 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1298 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2363 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1286
  propLogic29 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1299 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic9 _ _ fact650 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1300 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic9 _ _ fact651 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1301 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1302 : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  propLogic9 _ _ fact654 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1303 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2374 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1286
  propLogic29 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1304 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2377 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1286
  propLogic29 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1305 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2380 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1286
  propLogic29 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1306 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2383 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1286
  propLogic29 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1307 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2386 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1286
  propLogic29 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1308 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1309 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤))) :=
  have _h2391 : Nonempty (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) := condition1286
  propLogic29 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)))
theorem fact1310 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1311 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1312 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact1313 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact1314 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ _ fact1312 fact1313 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1315 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact1316 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1315 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1317 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic11 _ _ _ fact1314 fact1316 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1318 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1317 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1319 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic60 _ _ fact1318 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1320 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1321 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact1322 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact1321 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1323 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic46 _ _ fact1322 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1324 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact1325 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic40 _ _ _ fact1324 fact1313 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1326 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic11 _ _ _ fact1325 fact1316 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1327 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic60 _ _ fact1326 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1328 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1329 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact1324 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1330 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic46 _ _ fact1329 («conditional_rule.open-extension-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1331 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1332 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact1313 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1333 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic46 _ _ fact1332 («conditional_rule.open-extension-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1334 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1335 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact1336 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact1337 : CompactSpace Unit :=
  propLogic62 _ _ _ fact1335 fact1336 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact1338 : CompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic146 _ _ _ fact1337 fact680 («conditional_rule.sum-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1339 : Subsingleton Unit := inferInstance
theorem fact1340 : IndiscreteTopology Unit :=
  propLogic1 _ _ fact1339 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact1341 : PerfectlyNormalSpace Unit :=
  propLogic2 _ _ fact1340 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact1342 : CompletelyNormalSpace Unit :=
  propLogic1 _ _ fact1341 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact1343 : CompletelyNormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic146 _ _ _ fact1342 fact878 («conditional_rule.sum-completely-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1344 : Nonempty Unit := by
  have h2446 : Nonempty Unit := inferInstance
  exact h2446
theorem fact1345 : ¬(PreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2447 : Nonempty Unit := condition1344
  have _h2448 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic29 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1346 : Countable (Unit ⊕ WithTopology Bool ⊤) := inferInstance
theorem fact1347 : CountablyCompactSpace Unit :=
  propLogic2 _ _ fact1337 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact1348 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact680 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact1349 : CountablyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic146 _ _ _ fact1347 fact1348 («conditional_rule.sum-countably-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1350 : DiscreteTopology Unit :=
  propLogic1 _ _ fact1339 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact1351 : ExtremallyDisconnected Unit :=
  propLogic2 _ _ fact1350 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact1352 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact622 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact1353 : ExtremallyDisconnected (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact1352 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact1354 : ExtremallyDisconnected (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic146 _ _ _ fact1351 fact1353 («conditional_rule.sum-extremally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1355 : SecondCountableTopology Unit :=
  propLogic2 _ _ fact1336 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact1356 : FirstCountableTopology Unit :=
  propLogic1 _ _ fact1355 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact1357 : FirstCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic146 _ _ _ fact1356 fact883 («conditional_rule.sum-first-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1358 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact1359 : T0Space Unit :=
  propLogic2 _ _ fact1358 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact1360 : TopologyByExample.HasClosedPoint Unit :=
  have _h2476 : Nonempty Unit := condition1344
  propLogic0 _ _ _ fact1337 fact1359 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact1361 : TopologyByExample.HasClosedPoint (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic147 _ _ _ fact1360 («conditional_rule.sum-has-closed-point» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1362 : ¬(PreirreducibleSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2480 : Nonempty Unit := condition1344
  have _h2481 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic29 _ («conditional_rule.sum-not-hyperconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1363 : LindelofSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1346 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1364 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact1365 : LocallyConnectedSpace Unit :=
  propLogic2 _ _ fact1364 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact1366 : LocallyConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic146 _ _ _ fact1365 fact634 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1367 : LocallyPathConnectedSpace Unit :=
  propLogic2 _ _ fact1364 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-path-connected» (X := (Unit)))
theorem fact1368 : LocallyPathConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic146 _ _ _ fact1367 fact633 («conditional_rule.sum-locally-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1369 : ¬(TopologicalSpace.MetrizableSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic143 _ _ _ fact686 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1370 : T2Space Unit :=
  propLogic2 _ _ fact1364 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact1371 : NormalSpace Unit :=
  propLogic0 _ _ _ fact1337 fact1370 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact1372 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact1204 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact1373 : NormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic146 _ _ _ fact1371 fact1372 («conditional_rule.sum-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1374 : ¬(TopologyByExample.PathPreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2504 : Nonempty Unit := condition1344
  have _h2505 : Nonempty (WithTopology Bool ⊤) := condition612
  propLogic29 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1375 : SecondCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic146 _ _ _ fact1355 fact689 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1376 : TopologicalSpace.SeparableSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1346 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1377 : SeqCompactSpace Unit :=
  propLogic2 _ _ fact1340 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact1378 : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic40 _ _ _ fact680 fact683 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact1379 : SeqCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic146 _ _ _ fact1377 fact1378 («conditional_rule.sum-sequentially-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1380 : SigmaCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1346 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1381 : ¬(T0Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic143 _ _ _ fact653 («conditional_rule.sum-t0» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1382 : ¬(T1Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic143 _ _ _ fact655 («conditional_rule.sum-t1» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1383 : ¬(T2Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic143 _ _ _ fact685 («conditional_rule.sum-t2» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1384 : ¬(TotallyDisconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic143 _ _ _ fact700 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1385 : ¬(TotallySeparatedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic143 _ _ _ fact702 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1386 : ¬(T25Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic143 _ _ _ fact704 («conditional_rule.sum-urysohn» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1387 : WeaklyLocallyCompactSpace Unit :=
  propLogic2 _ _ fact1337 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact1388 : WeaklyLocallyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic146 _ _ _ fact1387 fact707 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1389 : T1Space TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.t1Space
theorem fact1390 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_semiregularSpace
theorem fact1391 : ¬(RegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1390 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1392 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic28 _ _ _ fact1389 fact1391 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1393 : ¬(NormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1392 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1394 : ¬(CompletelyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1393 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleTwoOrigins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1395 : Nonempty TopologyByExample.ConcentricCircles := by
  have h2544 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  exact h2544
theorem fact1396 : ¬(CompletelyNormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2545 : Nonempty TopologyByExample.ConcentricCircles := condition1395
  propLogic42 _ _ fact1394 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1397 : ¬(CompletelyRegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1391 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1398 : Nonempty TopologyByExample.CircleTwoOrigins := by
  have h2550 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  exact h2550
theorem fact1399 : ¬(CompletelyRegularSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2551 : Nonempty TopologyByExample.CircleTwoOrigins := condition1398
  have _h2552 : Nonempty TopologyByExample.ConcentricCircles := condition1395
  propLogic54 _ _ _ fact1397 («conditional_rule.product-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1400 : SecondCountableTopology TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.secondCountableTopology
theorem fact1401 : FirstCountableTopology TopologyByExample.CircleTwoOrigins :=
  propLogic1 _ _ fact1400 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1402 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
theorem fact1403 : FirstCountableTopology ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic5 _ _ _ fact1401 fact1402 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1404 : CompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.compactSpace
theorem fact1405 : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
theorem fact1406 : SigmaCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic2 _ _ fact1405 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1407 : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ fact1406 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1408 : LindelofSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic127 _ _ _ _ _ fact1404 fact1407 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1409 : ¬(TopologyByExample.ClosedRetracts TopologyByExample.CircleTwoOrigins) := TopologyByExample.WithOrigins.not_closedRetracts
theorem fact1410 : ¬(T2Space TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact1409 (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1411 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1410 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1412 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2569 : Nonempty TopologyByExample.CircleTwoOrigins := condition1398
  have _h2570 : Nonempty TopologyByExample.ConcentricCircles := condition1395
  propLogic54 _ _ _ fact1411 («conditional_rule.product-metrizable» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1413 : ¬(NormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2573 : Nonempty TopologyByExample.ConcentricCircles := condition1395
  propLogic42 _ _ fact1393 («conditional_rule.product-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1414 : ¬(PerfectlyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact1394 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1415 : ¬(PerfectlyNormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2578 : Nonempty TopologyByExample.ConcentricCircles := condition1395
  propLogic42 _ _ fact1414 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1416 : ¬(RegularSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2581 : Nonempty TopologyByExample.CircleTwoOrigins := condition1398
  have _h2582 : Nonempty TopologyByExample.ConcentricCircles := condition1395
  propLogic54 _ _ _ fact1391 («conditional_rule.product-regular» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1417 : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
theorem fact1418 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic4 _ _ fact1417 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1419 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic3 _ _ fact1418 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1420 : ¬(SecondCountableTopology ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2589 : Nonempty TopologyByExample.CircleTwoOrigins := condition1398
  propLogic42 _ _ fact1419 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1421 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2592 : Nonempty TopologyByExample.CircleTwoOrigins := condition1398
  propLogic42 _ _ fact1418 («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1422 : T0Space TopologyByExample.CircleTwoOrigins :=
  propLogic1 _ _ fact1389 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1423 : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
theorem fact1424 : T1Space TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ fact1423 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1425 : T0Space TopologyByExample.ConcentricCircles :=
  propLogic1 _ _ fact1424 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConcentricCircles)))
theorem fact1426 : T0Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic5 _ _ _ fact1422 fact1425 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1427 : T1Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic5 _ _ _ fact1389 fact1424 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1428 : ¬(T2Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2605 : Nonempty TopologyByExample.CircleTwoOrigins := condition1398
  have _h2606 : Nonempty TopologyByExample.ConcentricCircles := condition1395
  propLogic54 _ _ _ fact1410 («conditional_rule.product-t2» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1429 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.arcConnectedSpace_circle
theorem fact1430 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2 _ _ fact1429 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1431 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_fixedPointProperty
theorem fact1432 : ¬(Subsingleton TopologyByExample.CircleTwoOrigins) :=
  have _h2614 : Nonempty TopologyByExample.CircleTwoOrigins := condition1398
  propLogic4 _ _ fact1431 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1433 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic26 _ _ _ fact1430 fact1432 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1434 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic3 _ _ fact1433 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1435 : ¬(TotallyDisconnectedSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2618 : Nonempty TopologyByExample.CircleTwoOrigins := condition1398
  have _h2619 : Nonempty TopologyByExample.ConcentricCircles := condition1395
  propLogic54 _ _ _ fact1434 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1436 : ¬(TotallySeparatedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact1410 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1437 : ¬(TotallySeparatedSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2624 : Nonempty TopologyByExample.CircleTwoOrigins := condition1398
  have _h2625 : Nonempty TopologyByExample.ConcentricCircles := condition1395
  propLogic54 _ _ _ fact1436 («conditional_rule.product-totally-separated» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1438 : ¬(T25Space TopologyByExample.CircleTwoOrigins) :=
  propLogic4 _ _ fact1410 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1439 : ¬(T25Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2630 : Nonempty TopologyByExample.CircleTwoOrigins := condition1398
  have _h2631 : Nonempty TopologyByExample.ConcentricCircles := condition1395
  propLogic54 _ _ _ fact1438 («conditional_rule.product-urysohn» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1440 : LocallyCompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_locallyCompactSpace
theorem fact1441 : ¬(PrespectralSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_prespectralSpace
theorem fact1442 : ¬(ZeroDimensionalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic23 _ _ _ fact1440 fact1441 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1443 : ¬(ZeroDimensionalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2636 : Nonempty TopologyByExample.CircleTwoOrigins := condition1398
  have _h2637 : Nonempty TopologyByExample.ConcentricCircles := condition1395
  propLogic54 _ _ _ fact1442 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1444 : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.anticompactSpace))
theorem fact1445 : ¬(Countable (TopologyByExample.Fortissimo ℝ)) :=
  have h2644 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h2644
  (by
    let X := ℝ
    let h_uncountable := h2644
    exact (TopologyByExample.Fortissimo.not_countable))
theorem fact1446 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic6 _ _ _ fact1444 fact1445 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1447 : ¬(CompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic3 _ _ fact1446 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1448 : Nonempty (TopologyByExample.Fortissimo ℝ) := by
  have h2647 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  exact h2647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1449 : Nonempty (ℕ → Bool) := by
  have h2649 : Nonempty (ℕ → Bool) := inferInstance
  exact h2649
theorem fact1450 : ¬(CompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2648 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1448
  have _h2650 : Nonempty (ℕ → Bool) := condition1449
  propLogic54 _ _ _ fact1447 («conditional_rule.product-compact» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1451 : LindelofSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.lindelofSpace))
theorem fact1452 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) :=
  have h2658 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h2658
  (by
    let X := ℝ
    let h_uncountable := h2658
    exact (TopologyByExample.Fortissimo.almostDiscreteSpace))
theorem fact1453 : ¬(∀ S : Set (Set (TopologyByExample.Fortissimo ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6 _ _ _ fact1452 fact1445 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)) (h2 := h2))
theorem fact1454 : ¬(HereditarilyLindelofSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic4 _ _ fact1453 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1455 : ¬(PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic17 _ _ _ fact1451 fact1454 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1456 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogic40 _ _ _ fact744 fact713 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem fact1457 : T1Space Bool :=
  propLogic2 _ _ fact1456 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact1458 : T1Space (ℕ → Bool) :=
  propLogic10 _ _ fact1457 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact1459 : FirstCountableTopology (ℕ → Bool) :=
  propLogic10 _ _ fact732 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact1460 : ¬(Subsingleton Bool) :=
  have h2672 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2672
  (by
    let X := Bool
    let h_nontrivial := h2672
    exact (not_subsingleton X))
theorem fact1461 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic13 _ _ fact1460 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact1462 : ¬(CompletelyNormalSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  propLogic148 _ _ _ _ _ _ _ _ _ fact1455 fact1458 fact1459 fact1461 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1463 : ¬(CountablyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic11 _ _ _ fact1451 fact1447 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1464 : ¬(CountablyCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2678 : Nonempty (ℕ → Bool) := condition1449
  propLogic42 _ _ fact1463 («conditional_rule.product-countably-compact-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1465 : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic2 _ _ fact1452 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1466 : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
theorem fact1467 : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact1466 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1468 : RegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic2 _ _ fact1467 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1469 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Fortissimo ℝ) :=
  propLogic19 _ _ _ fact1465 fact1444 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1470 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic6 _ _ _ fact1451 fact1446 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1471 : ¬(FrechetUrysohnSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic93 _ _ _ _ _ fact1465 fact1468 fact1469 fact1470 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1472 : ¬(FirstCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic3 _ _ fact1471 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1473 : ¬(FirstCountableTopology ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2696 : Nonempty (ℕ → Bool) := condition1449
  propLogic42 _ _ fact1472 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1474 : CompactSpace (ℕ → Bool) :=
  propLogic10 _ _ fact714 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact1475 : LindelofSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic149 _ _ _ _ _ fact1451 fact1474 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1476 : ¬(PreconnectedSpace Bool) :=
  propLogic8 _ _ _ fact744 fact1460 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact1477 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic15 _ _ _ fact1476 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact1478 : ¬(LocallyConnectedSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2707 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1448
  have _h2708 : Nonempty (ℕ → Bool) := condition1449
  propLogic56 _ _ _ fact1477 («conditional_rule.product-locally-connected» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1479 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic4 _ _ fact1476 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact1480 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic16 _ _ _ fact1479 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact1481 : ¬(LocallyPathConnectedSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2715 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1448
  have _h2716 : Nonempty (ℕ → Bool) := condition1449
  propLogic56 _ _ _ fact1480 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1482 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic4 _ _ fact1453 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1483 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic22 _ _ _ fact1451 fact1482 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1484 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2723 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1448
  have _h2724 : Nonempty (ℕ → Bool) := condition1449
  propLogic54 _ _ _ fact1483 («conditional_rule.product-metrizable» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1485 : ¬(PerfectlyNormalSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2727 : Nonempty (ℕ → Bool) := condition1449
  propLogic42 _ _ fact1455 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1486 : ¬(SecondCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic22 _ _ _ fact1465 fact1446 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1487 : ¬(SecondCountableTopology ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2732 : Nonempty (ℕ → Bool) := condition1449
  propLogic42 _ _ fact1486 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1488 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2735 : Nonempty (ℕ → Bool) := condition1449
  propLogic42 _ _ fact1482 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1489 : ¬(SeqCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  propLogic4 _ _ fact1464 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))))
theorem fact1490 : ¬(SigmaCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2740 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1448
  have _h2741 : Nonempty (ℕ → Bool) := condition1449
  propLogic54 _ _ _ fact1446 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1491 : T0Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic2 _ _ fact1465 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1492 : T0Space (ℕ → Bool) :=
  propLogic10 _ _ fact779 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact1493 : T0Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic5 _ _ _ fact1491 fact1492 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1494 : TopologyByExample.CountableSetsClosed (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.countableSetsClosed))
theorem fact1495 : TopologyByExample.StronglyKCSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic2 _ _ fact1494 (fun _ ↦ «conditional_rule.countable-sets-closed-implies-strongly-kc» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1496 : TopologyByExample.KCSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact1495 (fun _ ↦ «conditional_rule.strongly-kc-implies-kc-space» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1497 : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic2 _ _ fact1496 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1498 : T1Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact1497 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1499 : T1Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic5 _ _ _ fact1498 fact1458 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1500 : T25Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic7 _ _ _ fact1491 fact1468 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1501 : T2Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact1500 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1502 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact744 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact1503 : T2Space Bool :=
  propLogic2 _ _ fact1502 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact1504 : T2Space (ℕ → Bool) :=
  propLogic10 _ _ fact1503 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact1505 : T2Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic5 _ _ _ fact1501 fact1504 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1506 : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic19 _ _ _ fact1466 fact1491 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1507 : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic1 _ _ fact1506 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact1508 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic1 _ _ fact744 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact1509 : TotallyDisconnectedSpace Bool :=
  propLogic87 _ _ _ _ fact714 fact730 fact1508 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact1510 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic10 _ _ fact1509 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact1511 : TotallyDisconnectedSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic5 _ _ _ fact1507 fact1510 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1512 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact744 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact1513 : TotallySeparatedSpace Bool :=
  propLogic108 _ _ _ fact1512 fact1476 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact1514 : T25Space Bool :=
  propLogic2 _ _ fact1513 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact1515 : T25Space (ℕ → Bool) :=
  propLogic10 _ _ fact1514 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact1516 : T25Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic5 _ _ _ fact1500 fact1515 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1517 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2795 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1448
  have _h2796 : Nonempty (ℕ → Bool) := condition1449
  propLogic54 _ _ _ fact1470 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1518 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc
theorem fact1519 : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
theorem fact1520 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact1518 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1521 : PreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic1 _ _ fact1520 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1522 : ¬(∀ s : Set TopologyByExample.RadialPlane, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic21 _ _ fact1519 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialPlane)) (h1 := h1))
theorem fact1523 : ¬(FrechetUrysohnSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_frechetUrysohnSpace
theorem fact1524 : ¬(FirstCountableTopology TopologyByExample.RadialPlane) :=
  propLogic3 _ _ fact1523 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact1525 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace
theorem fact1526 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane :=
  propLogic1 _ _ fact1525 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialPlane)))
theorem fact1527 : IsGδ (Set.diagonal TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1525 (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.RadialPlane)))
theorem fact1528 : ∀ x : TopologyByExample.RadialPlane, IsGδ ({x} : Set TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact1527 (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.RadialPlane)) (h1 := h1))
theorem fact1529 : ¬(LindelofSpace TopologyByExample.RadialPlane) :=
  propLogic4 _ _ fact1522 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialPlane)))
theorem fact1530 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyArcConnectedSpace
theorem fact1531 : LocallyPathConnectedSpace TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact1530 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1532 : LocallyConnectedSpace TopologyByExample.RadialPlane :=
  propLogic1 _ _ fact1531 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1533 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_semiregularSpace
theorem fact1534 : ¬(RegularSpace TopologyByExample.RadialPlane) :=
  propLogic3 _ _ fact1533 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RadialPlane)))
theorem fact1535 : ¬(SecondCountableTopology TopologyByExample.RadialPlane) :=
  propLogic4 _ _ fact1524 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialPlane)))
theorem fact1536 : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.separableSpace
theorem fact1537 : ¬(SigmaCompactSpace TopologyByExample.RadialPlane) :=
  propLogic4 _ _ fact1529 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialPlane)))
theorem fact1538 : T1Space TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact1528 (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.RadialPlane)) (h1 := h1))
theorem fact1539 : T0Space TopologyByExample.RadialPlane :=
  propLogic1 _ _ fact1538 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialPlane)))
theorem fact1540 : T25Space TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact1526 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact1541 : T2Space TopologyByExample.RadialPlane :=
  propLogic1 _ _ fact1540 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialPlane)))
theorem fact1542 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialPlane) :=
  propLogic17 _ _ _ fact1541 fact1534 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact1543 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact1544 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact1545 : ¬(LocallyCompactSpace ℚ) :=
  propLogic3 _ _ fact1544 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1546 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic3 _ _ fact1545 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact1547 : Countable ℚ := inferInstance
theorem fact1548 : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogic1 _ _ fact1547 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact1549 : CompletelyRegularSpace ℚ :=
  propLogic2 _ _ fact1543 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
theorem fact1550 : ¬(DiscreteTopology ℚ) :=
  propLogic3 _ _ fact1544 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1551 : ZeroDimensionalSpace ℚ :=
  propLogic7 _ _ _ fact1547 fact1549 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact1552 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact1553 : FirstCountableTopology ℚ :=
  propLogic1 _ _ fact1552 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact1554 : SecondCountableTopology ℚ :=
  propLogic40 _ _ _ fact1547 fact1553 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact1555 : T2Space ℚ :=
  propLogic2 _ _ fact1552 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact1556 : T1Space ℚ :=
  propLogic1 _ _ fact1555 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact1557 : TopologyByExample.EmbeddableInRealLine ℚ :=
  propLogic150 _ _ _ _ fact1551 fact1554 fact1556 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℚ)))
theorem fact1558 : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogic26 _ _ _ fact1548 fact1550 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem fact1559 : ¬(LocallyConnectedSpace ℚ) :=
  propLogic25 _ _ _ fact1551 fact1546 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℚ)))
theorem fact1560 : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic11 _ _ _ fact1555 fact1558 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem fact1561 : TopologicalSpace.SeparableSpace ℚ :=
  propLogic2 _ _ fact1547 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
theorem fact1562 : T0Space ℚ :=
  propLogic1 _ _ fact1556 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact1563 : TopologyByExample.TotallyPathDisconnectedSpace ℚ :=
  propLogic40 _ _ _ fact1547 fact1556 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℚ)))
theorem fact1564 : TotallyDisconnectedSpace ℚ :=
  propLogic0 _ _ _ fact1557 fact1563 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (ℚ)))
theorem fact1565 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact1566 : ¬(CompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact1565 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1567 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1568 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact1567 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1569 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1570 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1571 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ fact1570 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1572 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_pseudocompactSpace
theorem fact1573 : ¬(CountablyCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact1572 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1574 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
theorem fact1575 : ¬(DiscreteTopology TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact1565 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1576 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1577 : T2Space TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1578 : T1Space TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ fact1577 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1579 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2883 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2883
theorem fact1580 : TopologyByExample.HasClosedPoint TopologyByExample.RealsContinuumPower :=
  have _h2884 : Nonempty TopologyByExample.RealsContinuumPower := condition1579
  propLogic1 _ _ fact1578 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1581 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic2 _ _ fact1569 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1582 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic28 _ _ _ fact1581 fact1567 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1583 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1584 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ fact1583 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1585 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1574 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1586 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1576 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1587 : ¬(ParacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic25 _ _ _ fact1577 fact1567 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1588 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1568 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1589 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1576 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1590 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1591 : ¬(SigmaCompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic25 _ _ _ fact1577 fact1585 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1592 : T0Space TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ fact1578 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1593 : ¬(TotallyDisconnectedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic6 _ _ _ fact1571 fact1575 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1594 : ¬(TotallySeparatedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1593 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1595 : T25Space TopologyByExample.RealsContinuumPower :=
  propLogic7 _ _ _ fact1592 fact1581 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1596 : ¬(ZeroDimensionalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic6 _ _ _ fact1584 fact1587 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1597 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
theorem fact1598 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
theorem fact1599 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic105 _ _ _ fact1597 fact1598 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
theorem fact1600 : CompactSpace (Ultrafilter ℕ) := inferInstance
theorem fact1601 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
theorem fact1602 : T2Space (Ultrafilter ℕ) := inferInstance
theorem fact1603 : TopologyByExample.RealcompactSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ _ fact1600 fact1602 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (Ultrafilter ℕ)))
theorem fact1604 : CompletelyRegularSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact1603 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (Ultrafilter ℕ)))
theorem fact1605 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact1600 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
theorem fact1606 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
theorem fact1607 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact1606 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
theorem fact1608 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
theorem fact1609 : T1Space (Ultrafilter ℕ) :=
  propLogic1 _ _ fact1602 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)))
theorem fact1610 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic37 _ _ _ _ fact1600 fact1609 fact1599 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (Ultrafilter ℕ)))
theorem fact1611 : NormalSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ _ fact1600 fact1602 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Ultrafilter ℕ)))
theorem fact1612 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
theorem fact1613 : ¬(TopologyByExample.UltraconnectedSpace (Ultrafilter ℕ)) :=
  propLogic6 _ _ _ fact1600 fact1612 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
theorem fact1614 : ¬(TopologyByExample.StronglyConnectedSpace (Ultrafilter ℕ)) :=
  propLogic34 _ _ _ fact1611 fact1613 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (Ultrafilter ℕ)))
theorem fact1615 : ¬(PreirreducibleSpace (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact1614 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Ultrafilter ℕ)))
theorem fact1616 : SigmaCompactSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact1600 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Ultrafilter ℕ)))
theorem fact1617 : LindelofSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact1616 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Ultrafilter ℕ)))
theorem fact1618 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic40 _ _ _ fact1608 fact1602 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)))
theorem fact1619 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic1 _ _ fact1618 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)))
theorem fact1620 : ¬(LocallyConnectedSpace (Ultrafilter ℕ)) :=
  propLogic25 _ _ _ fact1619 fact1607 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact1621 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ _ fact1608 fact1602 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
theorem fact1622 : TopologyByExample.TotallyPathDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact1621 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Ultrafilter ℕ)))
theorem fact1623 : ¬(LocallyPathConnectedSpace (Ultrafilter ℕ)) :=
  propLogic11 _ _ _ fact1622 fact1607 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact1624 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact1600 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact1625 : RegularSpace (Ultrafilter ℕ) :=
  propLogic5 _ _ _ fact1602 fact1624 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
theorem fact1626 : ¬(SecondCountableTopology (Ultrafilter ℕ)) :=
  propLogic4 _ _ fact1610 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Ultrafilter ℕ)))
theorem fact1627 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
theorem fact1628 : T0Space (Ultrafilter ℕ) :=
  propLogic1 _ _ fact1609 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Ultrafilter ℕ)))
theorem fact1629 : T25Space (Ultrafilter ℕ) :=
  propLogic2 _ _ fact1618 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Ultrafilter ℕ)))
theorem fact1630 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic45 _ _ _ _ fact1602 fact1619 fact1624 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
theorem fact1631 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1006 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1632 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1633 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1632 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1634 : ¬(CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1012 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1635 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1636 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1635 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1637 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1636 fact1016 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1638 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1636 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1639 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1638 fact1017 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1640 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1641 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1640 fact1021 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1642 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1004 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1643 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1644 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1643 fact1026 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1645 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1646 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1645 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1647 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact1632 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1648 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact1647 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1649 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1648 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1650 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1651 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ _ fact1635 fact1650 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1652 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1651 fact1029 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1653 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1647 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1654 : ¬(RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1011 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1655 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1656 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact1655 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1657 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1656 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1658 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1655 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1659 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1640 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1660 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1659 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1661 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ _ fact1660 fact1636 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1662 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1661 fact1015 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1663 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1005 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1664 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact1650 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1665 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact1664 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1666 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1665 fact1008 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1667 : ¬(T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1009 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1668 : ¬(T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1027 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1669 : ¬(T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1037 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1670 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1006 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1671 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1119 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1672 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1012 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1673 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact1085 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1674 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1673 fact1016 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1675 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact1673 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1676 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1675 fact1017 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1677 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1099 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1678 : TopologyByExample.HasClosedPoint ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic66 _ _ _ fact1105 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1679 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1004 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1680 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1116 fact1026 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1681 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1115 fact1025 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1682 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1121 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1683 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ _ fact1085 fact1086 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1684 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1683 fact1029 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1685 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1120 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1686 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1011 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1687 : ¬(TopologyByExample.CountableSpread TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_countableSpread
theorem fact1688 : ¬(HereditarilyLindelofSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact1687 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-spread» (X := (TopologyByExample.ContinuumCube)))
theorem fact1689 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact1688 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1690 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1689 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1691 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact1692 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1691 fact1032 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1693 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1145 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1694 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1005 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1695 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1141 fact1008 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1696 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1009 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1697 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1027 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1698 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1037 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1699 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1129 fact1038 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1700 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact1701 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic41 _ _ _ fact1700 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1702 : ¬(CompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic54 _ _ _ fact1701 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1703 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact1704 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact1705 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic38 _ _ _ fact1703 fact1704 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1706 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic42 _ _ fact1705 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1707 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic31 _ _ _ fact1706 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1708 : ¬(CompletelyNormalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic54 _ _ _ fact1707 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1709 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact1710 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact1711 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ _ fact1709 fact1710 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1712 : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ _ fact1711 fact1710 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1713 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact1714 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact1715 : CompletelyRegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic43 _ _ _ _ fact1713 fact1714 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact1716 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact1712 fact1715 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1717 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1718 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1717 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact1719 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact1718 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1720 : CompletelyRegularSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic50 _ _ _ fact1716 fact1719 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1721 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact1722 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact1721 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1723 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact1724 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic1 _ _ fact1723 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1725 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact1722 fact1724 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1726 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1727 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1726 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1728 : CountablyCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic50 _ _ _ fact1725 fact1727 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1729 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic23 _ _ _ fact1722 fact1700 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1730 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic41 _ _ _ fact1729 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1731 : ¬(LindelofSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic54 _ _ _ fact1730 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1732 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact1733 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic43 _ _ _ _ fact1713 fact1714 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1734 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact1732 fact1733 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1735 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1717 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1736 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact1735 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact1737 : NormalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic50 _ _ _ fact1734 fact1736 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1738 : RegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic43 _ _ _ _ fact1713 fact1714 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact1739 : RegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact1711 fact1738 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1740 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1719 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1741 : RegularSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic50 _ _ _ fact1739 fact1740 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1742 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact1721 fact1723 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1743 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact1744 : SeqCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic40 _ _ _ fact1726 fact1743 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1745 : SeqCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic50 _ _ _ fact1742 fact1744 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1746 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact1729 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1747 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic41 _ _ _ fact1746 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1748 : ¬(SigmaCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic54 _ _ _ fact1747 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1749 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h3161 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h3161
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h3161
    exact (not_subsingleton X))
theorem fact1750 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact1717 fact1749 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1751 : ¬(T0Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic56 _ _ _ fact1750 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1752 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact1750 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact1753 : ¬(T1Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic56 _ _ _ fact1752 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1754 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1717 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1755 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic8 _ _ _ fact1743 fact1749 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1756 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic23 _ _ _ fact1754 fact1755 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1757 : ¬(T2Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic56 _ _ _ fact1756 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1758 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact1717 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1759 : ¬(Finite (WithTopology (ℕ) ⊤)) := TopologyByExample.IndiscreteCardinality.nat_not_finite
theorem fact1760 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic22 _ _ _ fact1726 fact1759 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithTopology (ℕ) ⊤)))
theorem fact1761 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact1758 fact1760 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1762 : ¬(TotallyDisconnectedSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic56 _ _ _ fact1761 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1763 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact1756 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1764 : ¬(TotallySeparatedSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic56 _ _ _ fact1763 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1765 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact1756 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1766 : ¬(T25Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic56 _ _ _ fact1765 («conditional_rule.sum-urysohn» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1767 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic27 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact1768 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2 _ _ fact1767 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1769 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact1710 fact1768 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1770 : WeaklyLocallyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1726 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1771 : WeaklyLocallyCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic50 _ _ _ fact1769 fact1770 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1772 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact1773 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact1772 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1774 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic45 _ _ _ _ fact1709 fact1773 fact1710 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1775 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact1776 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic1 _ _ fact1775 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact1777 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic45 _ _ _ _ fact1713 fact1776 fact1714 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact1778 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic48 _ _ _ fact1777 fact1714 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact1779 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact1774 fact1778 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1780 : ZeroDimensionalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic50 _ _ _ fact1779 fact1718 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1781 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic73 _ _ _ fact1719 fact1604 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1782 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic73 _ _ _ fact1727 fact1605 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1783 : NormalSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic73 _ _ _ fact1736 fact1611 («conditional_rule.sum-normal» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1784 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic73 _ _ _ fact1740 fact1625 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1785 : SecondCountableTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1786 : TopologicalSpace.SeparableSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact1785 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℕ) ⊤)))
theorem fact1787 : TopologicalSpace.SeparableSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic73 _ _ _ fact1786 fact1627 («conditional_rule.sum-separable» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1788 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic71 _ _ _ fact1612 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1789 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic72 _ _ _ fact1750 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1790 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic72 _ _ _ fact1752 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1791 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic72 _ _ _ fact1756 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1792 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic72 _ _ _ fact1761 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1793 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic72 _ _ _ fact1763 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1794 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic72 _ _ _ fact1765 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1795 : WeaklyLocallyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic73 _ _ _ fact1770 fact1624 («conditional_rule.sum-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1796 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic73 _ _ _ fact1718 fact1630 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1797 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1006 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1798 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic9 _ _ fact232 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1799 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic56 _ _ _ fact1798 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1800 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1012 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1801 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1802 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1016 fact1801 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1803 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1804 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1017 fact1803 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1805 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact244 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1806 : FirstCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1021 fact1805 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1807 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1004 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1808 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact247 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1809 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1026 fact1808 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1810 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic9 _ _ fact248 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1811 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic56 _ _ _ fact1810 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1812 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1028 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1813 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1814 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1029 fact1813 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1815 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1030 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1816 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1011 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1817 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1031 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1818 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact255 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1819 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1032 fact1818 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1820 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1821 : SeqCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1015 fact1820 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1822 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1005 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1823 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact252 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1824 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1008 fact1823 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1825 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1009 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1826 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1027 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1827 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1037 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1828 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1829 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1038 fact1828 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1830 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact1831 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact1832 : T2Space TopologyByExample.Appert :=
  propLogic1 _ _ fact1831 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact1833 : T1Space TopologyByExample.Appert :=
  propLogic1 _ _ fact1832 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact1834 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact1835 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic3 _ _ fact1834 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact1836 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic82 _ _ _ _ fact1830 fact1833 fact1835 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1837 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic3 _ _ fact1836 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact1838 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic12 _ _ fact1837 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.Appert)))
theorem fact1839 : Countable TopologyByExample.Appert := inferInstance
theorem fact1840 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact1841 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact1840 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact1842 : NormalSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact1841 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact1843 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogic84 _ _ _ _ fact1839 fact1833 fact1842 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact1844 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic10 _ _ fact1843 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact1845 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic1 _ _ fact1844 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.Appert))))
theorem fact1846 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact1839 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact1847 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact1831 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact1848 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic83 _ _ _ _ _ fact1842 fact1832 fact1846 fact1847 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact1849 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact1848 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact1850 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic67 _ _ fact1849 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact1851 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.Appert)))
theorem fact1852 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic1 _ _ fact1851 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.Appert))))
theorem fact1853 : LindelofSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact1839 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact1854 : ¬(CountablyCompactSpace TopologyByExample.Appert) :=
  propLogic11 _ _ _ fact1853 fact1837 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Appert)))
theorem fact1855 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic9 _ _ fact1854 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.Appert)))
theorem fact1856 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic27 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.Appert)))
theorem fact1857 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic10 _ _ fact1853 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.Appert)))
theorem fact1858 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic25 _ _ _ fact1847 fact1835 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1859 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic12 _ _ fact1858 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.Appert)))
theorem fact1860 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Appert :=
  propLogic1 _ _ fact1843 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact1861 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic69 _ _ _ fact1842 fact1860 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact1862 : TopologyByExample.PseudonormalSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact1842 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.Appert)))
theorem fact1863 : RegularSpace TopologyByExample.Appert :=
  propLogic19 _ _ _ fact1833 fact1862 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact1864 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic2 _ _ fact1863 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.Appert)))
theorem fact1865 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic20 _ _ _ fact1833 fact1835 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1866 : ¬(Finite TopologyByExample.Appert) :=
  propLogic4 _ _ fact1865 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact1867 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic0 _ _ _ fact1830 fact1833 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact1868 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Appert) :=
  propLogic36 _ _ fact1867 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Appert)))
theorem fact1869 : ¬(SeqCompactSpace TopologyByExample.Appert) :=
  propLogic85 _ _ _ fact1866 fact1868 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Appert)) (h2 := h2))
theorem fact1870 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic9 _ _ fact1869 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.Appert)))
theorem fact1871 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic10 _ _ fact1846 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact1872 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic2 _ _ fact1840 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact1873 : T0Space TopologyByExample.Appert :=
  propLogic2 _ _ fact1872 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact1874 : T0Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic67 _ _ fact1873 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.Appert)))
theorem fact1875 : T1Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic67 _ _ fact1833 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.Appert)))
theorem fact1876 : T2Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic2 _ _ fact1832 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.Appert)))
theorem fact1877 : T25Space TopologyByExample.Appert :=
  propLogic2 _ _ fact1831 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Appert)))
theorem fact1878 : T25Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic67 _ _ fact1877 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.Appert)))
theorem fact1879 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic70 _ _ fact1837 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact1880 : TopologyByExample.AnticompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.anticompactSpace
theorem fact1881 : ¬(Countable TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_countable
theorem fact1882 : ¬(SigmaCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic6 _ _ _ fact1880 fact1881 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1883 : ¬(CompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1882 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1884 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h3409 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h3409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1885 : Nonempty TopologyByExample.FortissimoSierpinski := by
  have h3411 : Nonempty TopologyByExample.FortissimoSierpinski := inferInstance
  exact h3411
theorem fact1886 : ¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3410 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1884
  have _h3412 : Nonempty TopologyByExample.FortissimoSierpinski := condition1885
  propLogic71 _ _ _ fact1883 («conditional_rule.product-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1887 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic12 _ _ fact1886 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1888 : ¬(R0Space TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_r0Space
theorem fact1889 : ¬(PerfectlyNormalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1888 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1890 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1891 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact1890 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1892 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact1893 : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ fact1892 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1894 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact1895 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic3 _ _ fact1894 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1896 : ¬(CompletelyNormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic123 _ _ _ _ _ _ _ _ _ fact1889 fact1891 fact1893 fact1895 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1897 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic12 _ _ fact1896 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1898 : ¬(RegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact1888 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1899 : ¬(CompletelyRegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1898 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1900 : ¬(CompletelyRegularSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3433 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1884
  have _h3434 : Nonempty TopologyByExample.FortissimoSierpinski := condition1885
  propLogic71 _ _ _ fact1899 («conditional_rule.product-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1901 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic70 _ _ fact1900 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1902 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1903 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic1 _ _ fact1902 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))))
theorem fact1904 : ¬(∀ s : Set TopologyByExample.FortissimoSierpinski, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.FortissimoSierpinski.not_limitPointCompact
theorem fact1905 : ¬(CountablyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1904 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1906 : ¬(CountablyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3445 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1884
  propLogic42 _ _ fact1905 («conditional_rule.product-countably-compact-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1907 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic9 _ _ fact1906 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1908 : ¬(SequentialSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_sequentialSpace
theorem fact1909 : ¬(FrechetUrysohnSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1908 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1910 : ¬(FirstCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact1909 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1911 : ¬(FirstCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3454 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1884
  propLogic42 _ _ fact1910 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1912 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic9 _ _ fact1911 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1913 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1914 : LindelofSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.lindelofSpace
theorem fact1915 : LindelofSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic125 _ _ _ _ _ fact1913 fact1914 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1916 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic10 _ _ fact1915 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1917 : ¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3463 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1884
  have _h3464 : Nonempty TopologyByExample.FortissimoSierpinski := condition1885
  propLogic72 _ _ _ fact1894 («conditional_rule.product-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1918 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic12 _ _ fact1917 («conditional_rule.uniform-cone-locally-connected-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1919 : ¬(LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic4 _ _ fact1894 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1920 : ¬(LocallyPathConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3471 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1884
  have _h3472 : Nonempty TopologyByExample.FortissimoSierpinski := condition1885
  propLogic72 _ _ _ fact1919 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1921 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic12 _ _ fact1920 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1922 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1923 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact1922 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact1924 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.almostDiscreteSpace
theorem fact1925 : CompletelyNormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact1924 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1926 : NormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact1925 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1927 : ParacompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.paracompactSpace
theorem fact1928 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FortissimoSierpinski :=
  propLogic1 _ _ fact1927 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1929 : NormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic126 _ _ _ _ _ _ _ _ _ _ _ fact1913 fact1923 fact1892 fact1926 fact1928 («conditional_rule.product-normal-compact-regular-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1930 : ParacompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic124 _ _ _ fact1913 fact1927 («conditional_rule.product-compact-paracompact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1931 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic1 _ _ fact1930 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1932 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic69 _ _ _ fact1929 fact1931 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1933 : ¬(PerfectlyNormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3493 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1884
  propLogic42 _ _ fact1889 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1934 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic9 _ _ fact1933 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1935 : ¬(RegularSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3498 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1884
  have _h3499 : Nonempty TopologyByExample.FortissimoSierpinski := condition1885
  propLogic71 _ _ _ fact1898 («conditional_rule.product-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1936 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic12 _ _ fact1935 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1937 : TopologyByExample.ScatteredSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact1924 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1938 : ¬(SecondCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic22 _ _ _ fact1937 fact1882 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1939 : ¬(SecondCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3508 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1884
  propLogic42 _ _ fact1938 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1940 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic12 _ _ fact1939 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1941 : ¬(∀ S : Set (Set TopologyByExample.FortissimoSierpinski), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6 _ _ _ fact1924 fact1881 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)) (h2 := h2))
theorem fact1942 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact1941 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1943 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3517 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1884
  propLogic42 _ _ fact1942 («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1944 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic9 _ _ fact1943 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1945 : ¬(SeqCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic4 _ _ fact1906 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1946 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic9 _ _ fact1945 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1947 : ¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h3526 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition1884
  have _h3527 : Nonempty TopologyByExample.FortissimoSierpinski := condition1885
  propLogic71 _ _ _ fact1882 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1948 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic9 _ _ fact1947 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1949 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic70 _ _ fact1886 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1950 : ¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1080 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1951 : ¬(CompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1950 («conditional_rule.uniform-cone-compact-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1952 : ¬(CompletelyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact232 («conditional_rule.sum-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1953 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1952 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1954 : ¬(CompletelyRegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact240 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1955 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic70 _ _ fact1954 («conditional_rule.uniform-cone-completely-regular» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1956 : CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact242 fact1095 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1957 : CountablyCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic10 _ _ fact1956 («conditional_rule.uniform-cone-countably-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1958 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1100 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1959 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1958 («conditional_rule.uniform-cone-first-countable» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1960 : ¬(LindelofSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1110 («conditional_rule.sum-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1961 : ¬(LindelofSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1960 («conditional_rule.uniform-cone-lindelof» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1962 : LocallyConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact247 fact1117 («conditional_rule.sum-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1963 : LocallyConnectedSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic2 _ _ fact1962 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1964 : ¬(LocallyPathConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact248 («conditional_rule.sum-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1965 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1964 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1966 : ¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact250 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1967 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1966 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1968 : ¬(NormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact231 («conditional_rule.sum-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1969 : ¬(NormalSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1968 («conditional_rule.uniform-cone-normal-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1970 : ¬(PerfectlyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact251 («conditional_rule.sum-perfectly-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1971 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1970 («conditional_rule.uniform-cone-perfectly-normal» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1972 : ¬(RegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact254 («conditional_rule.sum-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1973 : ¬(RegularSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1972 («conditional_rule.uniform-cone-regular-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1974 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1135 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1975 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1974 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1976 : ¬(TopologicalSpace.SeparableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1136 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1977 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1976 («conditional_rule.uniform-cone-separable» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1978 : ¬(SeqCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1137 («conditional_rule.sum-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1979 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1978 («conditional_rule.uniform-cone-sequentially-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1980 : ¬(SigmaCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1139 («conditional_rule.sum-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1981 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1980 («conditional_rule.uniform-cone-sigma-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1982 : T0Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact252 fact1142 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1983 : T0Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic67 _ _ fact1982 («conditional_rule.uniform-cone-t0» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1984 : T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact235 fact1143 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1985 : T1Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic67 _ _ fact1984 («conditional_rule.uniform-cone-t1» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1986 : ¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact249 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1987 : ¬(T2Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1986 («conditional_rule.uniform-cone-t2-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1988 : ¬(T25Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact253 («conditional_rule.sum-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1989 : ¬(T25Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic70 _ _ fact1988 («conditional_rule.uniform-cone-urysohn» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1990 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic70 _ _ fact1950 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1991 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1992 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic56 _ _ _ fact1991 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1993 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic12 _ _ fact1992 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1994 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic54 _ _ _ fact1119 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1995 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic12 _ _ fact1994 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1996 : TopologyByExample.EmbedsInWGroup TopologyByExample.LongLine := TopologyByExample.PointGames.longLine.2
theorem fact1997 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1996 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1998 : CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1088 fact1997 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1999 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic67 _ _ fact1998 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2000 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact2001 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact2000 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact2002 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1673 fact2001 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2003 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic10 _ _ fact2002 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2004 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic54 _ _ _ fact1099 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2005 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic9 _ _ fact2004 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2006 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongLine) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded (fun hs ↦ (TopologyByExample.LongLine.bddAbove_bddBelow_of_countable hs).1)
theorem fact2007 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic3 _ _ fact2006 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact2008 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic56 _ _ _ fact2007 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2009 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic9 _ _ fact2008 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2010 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact2011 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact2010 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact2012 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact2011 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact2013 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1116 fact2012 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2014 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact2013 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2015 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1115 fact2011 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2016 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic14 _ _ fact2015 («conditional_rule.uniform-cone-locally-path-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2017 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic54 _ _ _ fact1121 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2018 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic12 _ _ fact2017 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2019 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2020 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3664 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h3663 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic1 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact2019 h3664
    exact h3663
theorem fact2021 : NormalSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact2020 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact2022 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1683 fact2021 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2023 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact2001 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact2024 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1675 fact2023 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2025 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic69 _ _ _ fact2022 fact2024 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2026 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic54 _ _ _ fact1120 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2027 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic9 _ _ fact2026 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2028 : RegularSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1997 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact2029 : RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1130 fact2028 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2030 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact2029 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2031 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic54 _ _ _ fact1689 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2032 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic12 _ _ fact2031 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2033 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact2034 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact2033 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact2035 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic56 _ _ _ fact2034 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2036 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic9 _ _ fact2035 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2037 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic54 _ _ _ fact1145 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2038 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic9 _ _ fact2037 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2039 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact2007 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact2040 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic56 _ _ _ fact2039 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2041 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic9 _ _ fact2040 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2042 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3707 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h3706 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact2019 h3707
    exact h3706
theorem fact2043 : T1Space TopologyByExample.LongLine :=
  propLogic1 _ _ fact2042 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact2044 : T0Space TopologyByExample.LongLine :=
  propLogic1 _ _ fact2043 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact2045 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1141 fact2044 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2046 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic67 _ _ fact2045 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2047 : T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1096 fact2043 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2048 : T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic67 _ _ fact2047 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2049 : T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1086 fact2042 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2050 : T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic2 _ _ fact2049 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2051 : T25Space TopologyByExample.LongLine :=
  propLogic7 _ _ _ fact2044 fact2028 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact2052 : T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact1154 fact2051 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2053 : T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic67 _ _ fact2052 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2054 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic70 _ _ fact1992 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2055 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact2056 : TopologyByExample.HasClosedPoint TopologyByExample.CountableBouquet :=
  have _h3730 : Nonempty TopologyByExample.CountableBouquet := condition833
  propLogic1 _ _ fact2055 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact2057 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic76 _ _ _ _ _ fact86 fact2056 fact66 («conditional_rule.wedge-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2058 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic77 _ _ _ _ _ fact86 fact2056 fact69 fact830 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2059 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact830 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact2060 : R0Space TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact2055 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact2061 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic5 _ _ _ fact2059 fact2060 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact2062 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic77 _ _ _ _ _ fact86 fact2056 fact72 fact2061 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2063 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact2064 : PreconnectedSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact2063 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact2065 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic77 _ _ _ _ _ fact86 fact2056 fact73 fact2064 («conditional_rule.wedge-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2066 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic76 _ _ _ _ _ fact86 fact2056 fact76 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2067 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic78 _ _ _ _ _ fact86 fact2056 fact838 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2068 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact2069 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact2068 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact2070 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic79 _ _ _ _ _ fact86 fact2056 fact75 fact2069 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2071 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic79 _ _ _ _ _ fact86 fact2056 fact90 fact844 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2072 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic80 _ _ _ _ _ fact86 fact2056 fact91 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2073 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic79 _ _ _ _ _ fact86 fact2056 fact94 fact2059 («conditional_rule.wedge-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2074 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic80 _ _ _ _ _ fact86 fact2056 fact96 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2075 : PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic79 _ _ _ _ _ fact86 fact2056 fact68 fact829 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2076 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact2061 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact2077 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic79 _ _ _ _ _ fact86 fact2056 fact97 fact2076 («conditional_rule.wedge-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2078 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic81 _ _ _ _ _ fact86 fact2056 fact858 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2079 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic79 _ _ _ _ _ fact86 fact2056 fact98 fact861 («conditional_rule.wedge-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2080 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic80 _ _ _ _ _ fact86 fact2056 fact99 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2081 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic80 _ _ _ _ _ fact86 fact2056 fact65 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2082 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic80 _ _ _ _ _ fact86 fact2056 fact105 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2083 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2084 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2085 : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic111 _ _ _ _ _ fact1105 fact2083 fact1085 fact2084 («conditional_rule.wedge-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2086 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic151 _ _ _ _ _ fact1105 fact2083 fact1119 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2087 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3789 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition85
  propLogic29 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2088 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic110 _ _ _ _ _ fact1105 fact2083 fact2087 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2089 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2090 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic111 _ _ _ _ _ fact1105 fact2083 fact1673 fact2089 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2091 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic151 _ _ _ _ _ fact1105 fact2083 fact1099 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2092 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact1085 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact2093 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact2092 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact2094 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2095 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic113 _ _ _ _ _ fact1105 fact2083 fact2093 fact2094 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2096 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact90 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2097 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic113 _ _ _ _ _ fact1105 fact2083 fact1116 fact2096 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2098 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic9 _ _ fact91 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2099 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic112 _ _ _ _ _ fact1105 fact2083 fact2098 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2100 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic114 _ _ _ _ _ fact1105 fact2083 fact1121 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2101 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2102 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic113 _ _ _ _ _ fact1105 fact2083 fact1683 fact2101 («conditional_rule.wedge-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2103 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic114 _ _ _ _ _ fact1105 fact2083 fact1120 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2104 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3824 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition85
  propLogic29 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2105 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic112 _ _ _ _ _ fact1105 fact2083 fact2104 («conditional_rule.wedge-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2106 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic114 _ _ _ _ _ fact1105 fact2083 fact1689 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2107 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact98 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2108 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic113 _ _ _ _ _ fact1105 fact2083 fact1691 fact2107 («conditional_rule.wedge-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2109 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic114 _ _ _ _ _ fact1105 fact2083 fact1145 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2110 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2111 : SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic113 _ _ _ _ _ fact1105 fact2083 fact2092 fact2110 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2112 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact101 («conditional_rule.open-extension-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2113 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic113 _ _ _ _ _ fact1105 fact2083 fact1141 fact2112 («conditional_rule.wedge-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2114 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3845 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition85
  propLogic29 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2115 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic112 _ _ _ _ _ fact1105 fact2083 fact2114 («conditional_rule.wedge-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2116 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3850 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition85
  propLogic29 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2117 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic112 _ _ _ _ _ fact1105 fact2083 fact2116 («conditional_rule.wedge-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2118 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3855 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition85
  propLogic29 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2119 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic112 _ _ _ _ _ fact1105 fact2083 fact2118 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2120 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2121 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic113 _ _ _ _ _ fact1105 fact2083 fact1129 fact2120 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared03
