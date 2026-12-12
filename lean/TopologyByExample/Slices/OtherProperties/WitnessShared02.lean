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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
import TopologyByExample.Spaces.ArensPlane
public import TopologyByExample.Spaces.ArensSquare
public import TopologyByExample.Spaces.BasicSeparation
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableCofinalityTopology
public import TopologyByExample.Spaces.DeletedIntegerContinuum
public import TopologyByExample.Spaces.DeletedOrdinalFunctions
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.DoubledDiscreteReals
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.EllentuckAlmostDisjoint
public import TopologyByExample.Spaces.EllentuckBaire
public import TopologyByExample.Spaces.EllentuckCompactness
public import TopologyByExample.Spaces.EllentuckNormality
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.IndiscreteSums
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLexicographicProduct
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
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
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OrdinalSupportHomeo
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
import TopologyByExample.Spaces.ScottArensBernsteinSpace
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.SwingleProfiles
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.VaughanSpace
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWRadial
public import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClopenExamples
import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtentEmbeddings
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.DeletedDiscArcs
public import TopologyByExample.Theorems.DeletedRadiusMetacompact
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
public import TopologyByExample.Theorems.EndomorphismMore
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FixedFree
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FixedPlanes
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomotopyMoreLong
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
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleOriginArcs
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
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
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
public import TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals
/-!
Generated shared intermediate witness facts (shard 02).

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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared02
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
theorem fact1 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact2 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact3 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact4 : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact5 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact6 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact7 : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic33 _ _ _ fact5 fact6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact8 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact9 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact10 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact11 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact12 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact13 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact14 : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact15 : FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact16 : TopologyByExample.SubmetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact17 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact18 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact19 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition20 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h26 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h26
theorem fact21 : TopologyByExample.HasClosedPoint TopologyByExample.SineInsertionConstruction.Space :=
  have _h27 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact22 : LindelofSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact23 : ¬(LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 _ _ fact10 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact24 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact25 : NormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic9 _ _ _ fact1 fact24 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact26 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact27 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic15 _ _ _ fact18 fact26 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact28 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact29 : SequentialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact15 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact30 : SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic16 _ _ _ fact29 fact9 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact31 : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact32 : T0Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact33 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic12 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact34 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 _ _ fact33 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact35 : T25Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact36 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic131 _ _ _ _ fact13 fact19 fact12 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact37 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_pseudocompactSpace
theorem fact38 : ¬(CountablyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
theorem fact39 : ¬(CompactSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact40 : T2Space TopologyByExample.ArensSquare := inferInstance
theorem fact41 : Countable TopologyByExample.ArensSquare := inferInstance
theorem fact42 : SigmaCompactSpace TopologyByExample.ArensSquare :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact43 : TotallyDisconnectedSpace TopologyByExample.ArensSquare := inferInstance
theorem fact44 : T1Space TopologyByExample.ArensSquare :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSquare)))
theorem fact45 : T0Space TopologyByExample.ArensSquare :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ArensSquare)))
theorem fact46 : ¬(T25Space TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_t25Space
theorem fact47 : ¬(TotallySeparatedSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact48 : ¬(ZeroDimensionalSpace TopologyByExample.ArensSquare) :=
  propLogic19 _ _ _ fact45 fact47 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSquare)))
theorem fact49 : ¬(NormalSpace TopologyByExample.ArensSquare) :=
  propLogic132 _ _ _ _ _ fact40 fact42 fact43 fact48 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.ArensSquare)))
theorem fact50 : ¬(CompletelyNormalSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact49 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ArensSquare)))
theorem fact51 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact46 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact52 : ¬(CompletelyRegularSpace TopologyByExample.ArensSquare) :=
  propLogic2 _ _ _ fact45 fact51 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ArensSquare)))
theorem fact53 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic8 _ _ fact37 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.ArensSquare)))
theorem fact54 : ¬(PreconnectedSpace TopologyByExample.ArensSquare) :=
  propLogic18 _ _ _ fact41 fact53 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.ArensSquare)))
theorem fact55 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ArensSquare) := TopologyByExample.ArensSquare.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition56 : Nonempty TopologyByExample.ArensSquare := by
  have h88 : Nonempty TopologyByExample.ArensSquare := ⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ArensSquare.isArensSet.left_mem⟩⟩
  exact h88
theorem fact57 : ¬(Subsingleton TopologyByExample.ArensSquare) :=
  have _h89 : Nonempty TopologyByExample.ArensSquare := condition56
  propLogic8 _ _ fact55 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.ArensSquare)))
theorem fact58 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ArensSquare) :=
  propLogic133 _ _ _ fact55 fact57 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.ArensSquare)) (h2 := h2))
theorem fact59 : ¬(DiscreteTopology TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ArensSquare)))
theorem fact60 : SecondCountableTopology TopologyByExample.ArensSquare := inferInstance
theorem fact61 : FirstCountableTopology TopologyByExample.ArensSquare :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSquare)))
theorem fact62 : LindelofSpace TopologyByExample.ArensSquare :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ArensSquare)))
theorem fact63 : ¬(LocallyConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic10 _ _ _ fact43 fact59 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ArensSquare)))
theorem fact64 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ArensSquare :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ArensSquare)))
theorem fact65 : ¬(LocallyPathConnectedSpace TopologyByExample.ArensSquare) :=
  propLogic6 _ _ _ fact64 fact59 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ArensSquare)))
theorem fact66 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.ArensSquare) :=
  propLogic8 _ _ fact51 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ArensSquare)))
theorem fact67 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ArensSquare) :=
  propLogic1 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ArensSquare)))
theorem fact68 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ArensSquare) :=
  propLogic15 _ _ _ fact64 fact57 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ArensSquare)))
theorem fact69 : ¬(PerfectlyNormalSpace TopologyByExample.ArensSquare) :=
  propLogic8 _ _ fact50 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ArensSquare)))
theorem fact70 : ¬(RegularSpace TopologyByExample.ArensSquare) :=
  propLogic24 _ _ _ fact45 fact46 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ArensSquare)))
theorem fact71 : TopologicalSpace.SeparableSpace TopologyByExample.ArensSquare :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ArensSquare)))
theorem fact72 : ¬(SeqCompactSpace TopologyByExample.ArensSquare) :=
  propLogic8 _ _ fact38 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.ArensSquare)))
theorem fact73 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensSquare) :=
  propLogic25 _ _ _ fact40 fact70 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ArensSquare)))
theorem fact74 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact75 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact76 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact77 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact78 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact79 : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-pseudometrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact80 : TopologyByExample.EmbedsInWGroup TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.pseudometrizable-implies-embeds-in-w-group» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact81 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact82 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact83 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact84 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact85 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact84 fact75 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact86 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact87 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic24 _ _ _ fact83 fact74 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact88 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact87 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact89 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact90 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact91 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact92 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact93 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition94 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h150 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h150
theorem fact95 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h151 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition94
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact96 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact97 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact98 : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ fact75 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact99 : ¬(LocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic78 _ _ _ _ fact82 fact76 fact74 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact100 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact101 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact92 fact88 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact102 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact103 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact104 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic33 _ _ _ fact102 fact103 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact105 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h169 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition94
  propLogic8 _ _ fact97 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact106 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic15 _ _ _ fact92 fact105 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact107 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact108 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact83 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact109 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic25 _ _ _ fact76 fact75 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact110 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact83 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact111 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact112 : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic12 _ _ _ fact82 fact88 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact113 : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ fact112 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact114 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact115 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic25 _ _ _ fact107 fact99 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact116 : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic12 _ _ _ fact82 fact98 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact117 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact118 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact119 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact120 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact121 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic11 _ _ _ fact119 fact120 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact122 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact123 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact124 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact123 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact125 : NormalSpace TopologyByExample.Butterfly :=
  propLogic11 _ _ _ fact119 fact124 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact126 : R0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact127 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic33 _ _ _ fact125 fact126 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact128 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact129 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact130 : ¬(CountablyCompactSpace TopologyByExample.Butterfly) :=
  propLogic6 _ _ _ fact124 fact118 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Butterfly)))
theorem fact131 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact132 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact117 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact133 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact134 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact135 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact136 : IsGδ (Set.diagonal TopologyByExample.Butterfly) :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.Butterfly)))
theorem fact137 : ∀ x : TopologyByExample.Butterfly, IsGδ ({x} : Set TopologyByExample.Butterfly) :=
  propLogic4 _ _ fact136 (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.Butterfly)) (h1 := h1))
theorem fact138 : T1Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact137 (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.Butterfly)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition139 : Nonempty TopologyByExample.Butterfly := by
  have h223 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h223
theorem fact140 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h224 : Nonempty TopologyByExample.Butterfly := condition139
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact141 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact142 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact143 : ¬(PreirreducibleSpace TopologyByExample.Butterfly) :=
  propLogic2 _ _ _ fact119 fact142 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact144 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact143 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact145 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact146 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact147 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact148 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact149 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic2 _ _ _ fact148 fact141 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact150 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic11 _ _ _ fact119 fact124 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact151 : ¬(SeqCompactSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ fact130 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact152 : T0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact153 : T25Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact154 : T2Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact155 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic12 _ _ _ fact129 fact132 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact156 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ fact155 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact157 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic22 _ _ _ fact126 fact142 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact158 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic12 _ _ _ fact129 fact142 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact159 : Finite Bool :=
  have h259 : Finite Bool := inferInstance
  let : Finite Bool := h259
  (by
    let X := Bool
    let h_finite := h259
    exact (inferInstance))
theorem fact160 : CompactSpace Bool :=
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact161 : CompactSpace (ℕ → Bool) :=
  propLogic29 _ _ fact160 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact162 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact163 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h263 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h262 : CompletelyNormalSpace (ℕ → Bool) := propLogic0 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact162 h263
    exact h262
theorem fact164 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact165 : CompletelyRegularSpace Bool :=
  propLogic4 _ _ fact164 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact166 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic29 _ _ fact165 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact167 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact168 : ¬(Subsingleton Bool) :=
  have h272 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h272
  (by
    let X := Bool
    let h_nontrivial := h272
    exact (not_subsingleton X))
theorem fact169 : ¬(PreconnectedSpace Bool) :=
  propLogic24 _ _ _ fact167 fact168 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact170 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic26 _ _ fact169 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact171 : CountablyCompactSpace (ℕ → Bool) :=
  propLogic4 _ _ fact161 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (ℕ → Bool)))
theorem fact172 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact173 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic29 _ _ fact172 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact174 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic4 _ _ fact173 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact175 : TopologyByExample.CountablyParacompactSpace (ℕ → Bool) :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℕ → Bool)))
theorem fact176 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic115 _ _ fact168 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact177 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact178 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact177 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact179 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact180 : FirstCountableTopology (ℕ → Bool) :=
  propLogic29 _ _ fact179 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact181 : TopologyByExample.DoorSpace Bool :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition182 : Nonempty Bool := by
  have h298 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h298
  have h297 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h298
    exact (inferInstance))
  exact h297
theorem fact183 : TopologyByExample.HasClosedPoint Bool :=
  have _h299 : Nonempty Bool := condition182
  propLogic4 _ _ fact181 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (Bool)))
theorem fact184 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic84 _ _ fact183 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact185 : SecondCountableTopology (ℕ → Bool) :=
  propLogic29 _ _ fact178 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact186 : LindelofSpace (ℕ → Bool) :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
theorem fact187 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic118 _ _ _ fact169 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact188 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic8 _ _ fact169 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact189 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic119 _ _ _ fact188 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact190 : NormalSpace (ℕ → Bool) :=
  propLogic4 _ _ fact163 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact191 : ParacompactSpace (ℕ → Bool) :=
  propLogic4 _ _ fact173 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact192 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic26 _ _ fact188 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact193 : RegularSpace Bool :=
  propLogic4 _ _ fact165 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact194 : RegularSpace (ℕ → Bool) :=
  propLogic29 _ _ fact193 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact195 : TopologicalSpace.SeparableSpace Bool :=
  propLogic4 _ _ fact178 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact196 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic29 _ _ fact195 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact197 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact198 : SeqCompactSpace Bool :=
  propLogic13 _ _ _ fact160 fact197 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact199 : SeqCompactSpace (ℕ → Bool) :=
  propLogic29 _ _ fact198 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem fact200 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic123 _ _ fact160 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact201 : TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool) :=
  propLogic4 _ _ fact185 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℕ → Bool)))
theorem fact202 : T0Space Bool :=
  propLogic4 _ _ fact197 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact203 : T0Space (ℕ → Bool) :=
  propLogic29 _ _ fact202 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact204 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogic13 _ _ _ fact167 fact159 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem fact205 : T1Space Bool :=
  propLogic4 _ _ fact204 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact206 : T1Space (ℕ → Bool) :=
  propLogic29 _ _ fact205 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact207 : T2Space Bool :=
  propLogic4 _ _ fact172 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact208 : T2Space (ℕ → Bool) :=
  propLogic29 _ _ fact207 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact209 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact210 : TotallyDisconnectedSpace Bool :=
  propLogic121 _ _ _ _ fact160 fact177 fact209 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact211 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic29 _ _ fact210 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact212 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact213 : TotallySeparatedSpace Bool :=
  propLogic103 _ _ _ fact212 fact169 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact214 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic29 _ _ fact213 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact215 : T25Space Bool :=
  propLogic4 _ _ fact213 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact216 : T25Space (ℕ → Bool) :=
  propLogic29 _ _ fact215 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact217 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic123 _ _ fact160 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact218 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact219 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic29 _ _ fact218 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact220 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.arcConnectedSpace_circle
theorem fact221 : ¬(TopologyByExample.ClosedRetracts TopologyByExample.CircleTwoOrigins) := TopologyByExample.WithOrigins.not_closedRetracts
theorem fact222 : CompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.compactSpace
theorem fact223 : ¬(PrespectralSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_prespectralSpace
theorem fact224 : T1Space TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.t1Space
theorem fact225 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_semiregularSpace
theorem fact226 : ¬(RegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact227 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic15 _ _ _ fact224 fact226 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact228 : ¬(NormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact229 : ¬(CompletelyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact228 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact230 : ¬(CompletelyRegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact231 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact232 : PreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact233 : CountablyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact234 : SecondCountableTopology TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.secondCountableTopology
theorem fact235 : FirstCountableTopology TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact236 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_fixedPointProperty
theorem fact237 : FrechetUrysohnSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact235 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CircleTwoOrigins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition238 : Nonempty TopologyByExample.CircleTwoOrigins := by
  have h393 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  exact h393
theorem fact239 : TopologyByExample.HasClosedPoint TopologyByExample.CircleTwoOrigins :=
  have _h394 : Nonempty TopologyByExample.CircleTwoOrigins := condition238
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact240 : LindelofSpace TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact241 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.locallyArcConnectedSpace
theorem fact242 : LocallyCompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_locallyCompactSpace
theorem fact243 : LocallyPathConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact241 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact244 : LocallyConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact243 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact245 : ¬(T2Space TopologyByExample.CircleTwoOrigins) :=
  propLogic8 _ _ fact221 (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact246 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact245 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact247 : ¬(PerfectlyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic8 _ _ fact229 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact248 : TopologicalSpace.SeparableSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact249 : SequentialSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact250 : SeqCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic16 _ _ _ fact249 fact233 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact251 : SigmaCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact252 : ¬(Subsingleton TopologyByExample.CircleTwoOrigins) :=
  have _h417 : Nonempty TopologyByExample.CircleTwoOrigins := condition238
  propLogic8 _ _ fact236 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact253 : T0Space TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact254 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic19 _ _ _ fact231 fact252 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact255 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact254 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact256 : ¬(TotallySeparatedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic8 _ _ fact245 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact257 : ¬(T25Space TopologyByExample.CircleTwoOrigins) :=
  propLogic8 _ _ fact245 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact258 : WeaklyLocallyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact259 : ¬(ZeroDimensionalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic22 _ _ _ fact242 fact223 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact260 : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h434 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h434
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem fact261 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h436 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h437 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h436
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h437
  have h438 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h436
    let h_uncountable := h437
    exact (inferInstance))
  let : Infinite ℝ := h438
  (by
    let X := ℝ
    let h_continuum := h436
    let h_uncountable := h437
    let h_infinite := h438
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact262 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact263 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact264 : TopologyByExample.HereditarilyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact263 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact265 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact266 : ∀ S : Set (Set (CofiniteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (CofiniteTopology ℝ)))
theorem fact267 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact268 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact269 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h452 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h453 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h452
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h453
  (by
    let X := ℝ
    let h_continuum := h452
    let h_uncountable := h453
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact270 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic12 _ _ _ fact268 fact269 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact271 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic134 _ _ _ _ _ fact264 fact266 fact267 fact270 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (CofiniteTopology ℝ)) (h2 := h2))
theorem fact272 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact271 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact273 : T0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact274 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h463 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h464 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h463
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h464
  have h465 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h463
    let h_uncountable := h464
    exact (inferInstance))
  let : Infinite ℝ := h465
  (by
    let X := ℝ
    let h_continuum := h463
    let h_uncountable := h464
    let h_infinite := h465
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact275 : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogic8 _ _ fact274 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact276 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogic24 _ _ _ fact273 fact275 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact277 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact276 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact278 : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h470 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h471 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h470
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h471
  have h472 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h470
    let h_uncountable := h471
    exact (inferInstance))
  let : Infinite ℝ := h472
  (by
    let X := ℝ
    let h_continuum := h470
    let h_uncountable := h471
    let h_infinite := h472
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition279 : Nonempty (CofiniteTopology ℝ) := by
  have h475 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h476 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h475
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h476
  have h477 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h475
    let h_uncountable := h476
    exact (inferInstance))
  let : Infinite ℝ := h477
  have h474 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h475
    let h_uncountable := h476
    let h_infinite := h477
    exact (inferInstance))
  exact h474
theorem fact280 : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have _h478 : Nonempty (CofiniteTopology ℝ) := condition279
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact281 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h481 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h482 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h481
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h482
  have h483 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h481
    let h_uncountable := h482
    exact (inferInstance))
  let : Infinite ℝ := h483
  (by
    let X := ℝ
    let h_continuum := h481
    let h_uncountable := h482
    let h_infinite := h483
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact282 : SigmaCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact283 : LindelofSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact284 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h489 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h489
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact285 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact286 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact287 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact274 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact288 : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact260 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact289 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic8 _ _ fact269 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact290 : SeqCompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact291 : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogic8 _ _ fact261 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact292 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic12 _ _ _ fact278 fact291 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact293 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic8 _ _ fact274 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact294 : WeaklyLocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact295 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic19 _ _ _ fact273 fact293 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact296 : TopologyByExample.ArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.arcConnectedSpace
theorem fact297 : CompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.compactSpace
theorem fact298 : CompletelyNormalSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.completelyNormalSpace
theorem fact299 : T2Space TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.t2Space
theorem fact300 : TopologyByExample.RealcompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic9 _ _ _ fact297 fact299 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact301 : CompletelyRegularSpace TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact302 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic4 _ _ fact296 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact303 : PreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact302 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact304 : ¬(∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_ccc
theorem fact305 : CountablyCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic4 _ _ fact297 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact306 : ¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactUncountableStar.not_perfectlyNormalSpace
theorem fact307 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic1 _ _ fact306 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact308 : ¬(DiscreteTopology TopologyByExample.CompactUncountableStar) :=
  propLogic1 _ _ fact307 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact309 : ¬(FirstCountableTopology TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_firstCountable
theorem fact310 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactHausdorff.compactUncountableStar_hereditarilyParacompact
theorem fact311 : FrechetUrysohnSpace TopologyByExample.CompactUncountableStar :=
  propLogic135 _ _ _ _ fact297 fact299 fact310 (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact312 : SigmaCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic4 _ _ fact297 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact313 : LindelofSpace TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact312 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact314 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.locallyArcConnectedSpace
theorem fact315 : LocallyPathConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic4 _ _ fact314 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact316 : LocallyConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact315 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact317 : NormalSpace TopologyByExample.CompactUncountableStar :=
  propLogic4 _ _ fact298 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact318 : WeaklyLocallyCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic4 _ _ fact297 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact319 : RegularSpace TopologyByExample.CompactUncountableStar :=
  propLogic33 _ _ _ fact299 fact318 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact320 : ¬(SecondCountableTopology TopologyByExample.CompactUncountableStar) :=
  propLogic8 _ _ fact309 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact321 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogic8 _ _ fact304 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact322 : SequentialSpace TopologyByExample.CompactUncountableStar :=
  propLogic4 _ _ fact311 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact323 : SeqCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic16 _ _ _ fact322 fact305 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact324 : T1Space TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact325 : T0Space TopologyByExample.CompactUncountableStar :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact326 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactUncountableStar) :=
  propLogic12 _ _ _ fact303 fact308 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact327 : ¬(TotallySeparatedSpace TopologyByExample.CompactUncountableStar) :=
  propLogic8 _ _ fact326 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact328 : T25Space TopologyByExample.CompactUncountableStar :=
  propLogic16 _ _ _ fact325 fact319 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact329 : ¬(ZeroDimensionalSpace TopologyByExample.CompactUncountableStar) :=
  propLogic12 _ _ _ fact316 fact306 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact330 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
theorem fact331 : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact330 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact332 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact333 : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact332 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
theorem fact334 : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact333 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact335 : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact334 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact336 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact332 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.CompleteErdos)))
theorem fact337 : CompletelyRegularSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact336 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact338 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact339 : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem fact340 : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
theorem fact341 : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogic1 _ _ fact340 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem fact342 : ¬(PreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic2 _ _ _ fact339 fact341 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact343 : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact333 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact344 : ¬(CountablyCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic6 _ _ _ fact343 fact331 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact345 : FirstCountableTopology TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CompleteErdos)))
theorem fact346 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic10 _ _ _ fact339 fact341 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem fact347 : ¬(LocallyPathConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic8 _ _ fact346 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact348 : T2Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
theorem fact349 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogic33 _ _ _ fact343 fact348 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact350 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompleteErdos := TopologyByExample.PolishSpaces.completeErdos_nowhereLocallyCompact
theorem fact351 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic8 _ _ fact342 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompleteErdos)))
theorem fact352 : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact333 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact353 : TopologicalSpace.SeparableSpace TopologyByExample.CompleteErdos := inferInstance
theorem fact354 : ¬(SeqCompactSpace TopologyByExample.CompleteErdos) :=
  propLogic25 _ _ _ fact333 fact331 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact355 : T1Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact348 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
theorem fact356 : T0Space TopologyByExample.CompleteErdos :=
  propLogic0 _ _ fact355 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompleteErdos)))
theorem fact357 : T25Space TopologyByExample.CompleteErdos :=
  propLogic4 _ _ fact338 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CompleteErdos)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition358 : Nonempty TopologyByExample.CompleteErdos := by
  have h605 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  exact h605
theorem fact359 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CompleteErdos) :=
  have _h606 : Nonempty TopologyByExample.CompleteErdos := condition358
  propLogic136 _ _ fact350 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CompleteErdos)))
theorem fact360 : ¬(WeaklyLocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) := TopologyByExample.OpenProblemFrontierSpaces.countableCofinalityOrdinals_not_wlc
theorem fact361 : ¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic1 _ _ fact360 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact362 : CompletelyNormalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
theorem fact363 : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.countableCofinality_zeroDimensional
theorem fact364 : CompletelyRegularSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic0 _ _ fact363 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact365 : SeqCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
theorem fact366 : CountablyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic0 _ _ fact365 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact367 : ¬(LindelofSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic22 _ _ _ fact366 fact361 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact368 : NormalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic4 _ _ fact362 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact369 : RegularSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic4 _ _ fact364 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact370 : TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.scatteredSpace
theorem fact371 : ¬(SigmaCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic8 _ _ fact367 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact372 : T0Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic4 _ _ fact370 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact373 : T2Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
theorem fact374 : T1Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic0 _ _ fact373 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact375 : TotallyDisconnectedSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic13 _ _ _ fact370 fact374 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact376 : TotallySeparatedSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic11 _ _ _ fact363 fact372 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact377 : T25Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic4 _ _ fact376 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact378 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact379 : ¬(Finite ℕ) :=
  have h637 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h637
  (by
    let X := ℕ
    let h_infinite := h637
    exact (Infinite.not_finite))
theorem fact380 : ¬(CompactSpace ℕ) :=
  propLogic24 _ _ _ fact378 fact379 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition381 : Nonempty ℕ := by
  have h640 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h640
  have h639 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h640
    exact (inferInstance))
  exact h639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition382 : Nonempty (WithTopology (ℝ) ⊤) := by
  have h643 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h643
  have h642 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h643
    exact (inferInstance))
  exact h642
theorem fact383 : ¬(CompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h641 : Nonempty ℕ := condition381
  have _h644 : Nonempty (WithTopology (ℝ) ⊤) := condition382
  propLogic38 _ _ _ fact380 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact384 : ¬(CompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic26 _ _ fact383 («conditional_rule.countable-power-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact385 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact386 : CompletelyRegularSpace ℕ :=
  propLogic4 _ _ fact385 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact387 : RegularSpace ℕ :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact388 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact389 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact390 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact389 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact391 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact390 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact392 : RegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic40 _ _ _ fact387 fact391 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact393 : RegularSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic29 _ _ fact392 («conditional_rule.countable-power-regular» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact394 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact395 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact394 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact396 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact397 : SecondCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic40 _ _ _ fact395 fact396 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact398 : SecondCountableTopology (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic29 _ _ fact397 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact399 : HereditarilyLindelofSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic0 _ _ fact398 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact400 : PerfectlyNormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic11 _ _ _ fact393 fact399 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact401 : CompletelyNormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic0 _ _ fact400 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact402 : CompletelyRegularSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic40 _ _ _ fact386 fact390 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact403 : CompletelyRegularSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic29 _ _ fact402 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact404 : Countable ℕ :=
  have h684 : Countable ℕ := inferInstance
  let : Countable ℕ := h684
  (by
    let X := ℕ
    let h_countable := h684
    exact (inferInstance))
theorem fact405 : LindelofSpace ℕ :=
  propLogic4 _ _ fact404 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact406 : ¬(CountablyCompactSpace ℕ) :=
  propLogic6 _ _ _ fact405 fact380 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact407 : ¬(CountablyCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h687 : Nonempty (WithTopology (ℝ) ⊤) := condition382
  propLogic41 _ _ fact406 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact408 : ¬(CountablyCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic46 _ _ fact407 («conditional_rule.countable-power-countably-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact409 : FirstCountableTopology ℕ :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact410 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact411 : FirstCountableTopology TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic40 _ _ _ fact409 fact410 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact412 : FirstCountableTopology (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic29 _ _ fact411 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact413 : LindelofSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic0 _ _ fact398 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact414 : ¬(Subsingleton ℕ) :=
  propLogic8 _ _ fact379 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact415 : ¬(PreconnectedSpace ℕ) :=
  propLogic24 _ _ _ fact378 fact414 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact416 : ¬(PreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h706 : Nonempty ℕ := condition381
  have _h707 : Nonempty (WithTopology (ℝ) ⊤) := condition382
  propLogic38 _ _ _ fact415 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact417 : ¬(LocallyConnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic118 _ _ _ fact416 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact418 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic8 _ _ fact415 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact419 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h714 : Nonempty ℕ := condition381
  have _h715 : Nonempty (WithTopology (ℝ) ⊤) := condition382
  propLogic38 _ _ _ fact418 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact420 : ¬(LocallyPathConnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic119 _ _ _ fact419 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact421 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact388 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact422 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h725 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h725
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h725
    exact (not_subsingleton X))
theorem fact423 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic12 _ _ _ fact421 fact422 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact424 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact423 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact425 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h728 : Nonempty ℕ := condition381
  have _h729 : Nonempty (WithTopology (ℝ) ⊤) := condition382
  propLogic43 _ _ _ fact424 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact426 : ¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic26 _ _ fact425 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact427 : NormalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic11 _ _ _ fact393 fact413 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))))
theorem fact428 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact404 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact429 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact396 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact430 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic40 _ _ _ fact428 fact429 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact431 : TopologicalSpace.SeparableSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic29 _ _ fact430 («conditional_rule.countable-power-separable» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact432 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact378 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact433 : ¬(SeqCompactSpace ℕ) :=
  propLogic25 _ _ _ fact432 fact380 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact434 : ¬(SeqCompactSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h748 : Nonempty ℕ := condition381
  have _h749 : Nonempty (WithTopology (ℝ) ⊤) := condition382
  propLogic45 _ _ _ fact433 («conditional_rule.product-sequentially-compact-reflection» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact435 : ¬(SeqCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic26 _ _ fact434 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact436 : ¬(SigmaCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic107 _ _ fact383 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact437 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic12 _ _ _ fact388 fact422 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact438 : ¬(T0Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h758 : Nonempty ℕ := condition381
  have _h759 : Nonempty (WithTopology (ℝ) ⊤) := condition382
  propLogic43 _ _ _ fact437 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact439 : ¬(T0Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic26 _ _ fact438 («conditional_rule.countable-power-t0» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact440 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ fact437 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact441 : ¬(T1Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h766 : Nonempty ℕ := condition381
  have _h767 : Nonempty (WithTopology (ℝ) ⊤) := condition382
  propLogic43 _ _ _ fact440 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact442 : ¬(T1Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic26 _ _ fact441 («conditional_rule.countable-power-t1» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact443 : ¬(T2Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h772 : Nonempty ℕ := condition381
  have _h773 : Nonempty (WithTopology (ℝ) ⊤) := condition382
  propLogic43 _ _ _ fact423 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact444 : ¬(T2Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic26 _ _ fact443 («conditional_rule.countable-power-t2» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact445 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact388 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact446 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic18 _ _ _ fact388 fact422 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact447 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic12 _ _ _ fact445 fact446 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact448 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h784 : Nonempty ℕ := condition381
  have _h785 : Nonempty (WithTopology (ℝ) ⊤) := condition382
  propLogic43 _ _ _ fact447 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact449 : ¬(TotallyDisconnectedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic26 _ _ fact448 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact450 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ fact423 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact451 : ¬(TotallySeparatedSpace TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h792 : Nonempty ℕ := condition381
  have _h793 : Nonempty (WithTopology (ℝ) ⊤) := condition382
  propLogic43 _ _ _ fact450 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact452 : ¬(TotallySeparatedSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic26 _ _ fact451 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact453 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ fact423 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact454 : ¬(T25Space TopologyByExample.DeletedIntegerContinuum.Space) :=
  have _h800 : Nonempty ℕ := condition381
  have _h801 : Nonempty (WithTopology (ℝ) ⊤) := condition382
  propLogic43 _ _ _ fact453 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact455 : ¬(T25Space (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic26 _ _ fact454 («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact456 : ¬(WeaklyLocallyCompactSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space))) :=
  propLogic107 _ _ fact383 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact457 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact378 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact458 : ZeroDimensionalSpace TopologyByExample.DeletedIntegerContinuum.Space :=
  propLogic40 _ _ _ fact457 fact389 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact459 : ZeroDimensionalSpace (ℕ → (TopologyByExample.DeletedIntegerContinuum.Space)) :=
  propLogic29 _ _ fact458 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.DeletedIntegerContinuum.Space)))
theorem fact460 : T2Space TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact461 : ¬(NormalSpace TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_normalSpace
theorem fact462 : ¬(CompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic2 _ _ _ fact460 fact461 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact463 : ¬(CompletelyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic1 _ _ fact461 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact464 : TopologyByExample.ScatteredSpace TopologyByExample.DeletedOrdinalSquare := TopologyByExample.DeletedOrdinalSquare.scatteredSpace
theorem fact465 : T1Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic0 _ _ fact460 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact466 : TotallyDisconnectedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic13 _ _ _ fact464 fact465 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact467 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_finiteRank
theorem fact468 : ¬(DiscreteTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact469 : ¬(PreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic2 _ _ _ fact466 fact468 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact470 : ¬(∀ S : Set (Set TopologyByExample.DeletedOrdinalSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.DeletedOrdinalSquare.not_countableChainCondition
theorem fact471 : ¬(FirstCountableTopology TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_firstCountableTopology
theorem fact472 : WeaklyLocallyCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact473 : RegularSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic33 _ _ _ fact460 fact472 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact474 : ¬(LindelofSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic15 _ _ _ fact473 fact461 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact475 : ZeroDimensionalSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact476 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic6 _ _ _ fact472 fact471 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact477 : ¬(LocallyConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic2 _ _ _ fact475 fact476 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact478 : ¬(LocallyPathConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic8 _ _ fact477 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact479 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic8 _ _ fact471 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact480 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic8 _ _ fact469 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact481 : ¬(SecondCountableTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic8 _ _ fact471 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact482 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic8 _ _ fact470 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact483 : SeqCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact484 : ¬(SigmaCompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic8 _ _ fact474 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact485 : T0Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic4 _ _ fact464 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact486 : TotallySeparatedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic11 _ _ _ fact475 fact485 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact487 : T25Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic16 _ _ _ fact485 fact473 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact488 : ¬(SigmaCompactSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_sigmaCompactSpace
theorem fact489 : ¬(CompactSpace TopologyByExample.DeletedRadius) :=
  propLogic1 _ _ fact488 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact490 : TopologyByExample.GDeltaSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.gdeltaSpace
theorem fact491 : R0Space TopologyByExample.DeletedRadius :=
  propLogic4 _ _ fact490 (fun _ ↦ «conditional_rule.gdelta-space-implies-r0» (X := (TopologyByExample.DeletedRadius)))
theorem fact492 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_semiregularSpace
theorem fact493 : ¬(RegularSpace TopologyByExample.DeletedRadius) :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DeletedRadius)))
theorem fact494 : ¬(CompletelyRegularSpace TopologyByExample.DeletedRadius) :=
  propLogic1 _ _ fact493 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedRadius)))
theorem fact495 : ¬(NormalSpace TopologyByExample.DeletedRadius) :=
  propLogic10 _ _ _ fact491 fact494 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.DeletedRadius)))
theorem fact496 : ¬(CompletelyNormalSpace TopologyByExample.DeletedRadius) :=
  propLogic1 _ _ fact495 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedRadius)))
theorem fact497 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.pathPreconnectedSpace
theorem fact498 : PreconnectedSpace TopologyByExample.DeletedRadius :=
  propLogic0 _ _ fact497 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact499 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_pseudocompactSpace
theorem fact500 : ¬(CountablyCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic1 _ _ fact499 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.DeletedRadius)))
theorem fact501 : FirstCountableTopology TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.firstCountableTopology
theorem fact502 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_fixedPointProperty
theorem fact503 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.submetrizableSpace
theorem fact504 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedRadius :=
  propLogic0 _ _ fact503 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedRadius)))
theorem fact505 : IsGδ (Set.diagonal TopologyByExample.DeletedRadius) :=
  propLogic0 _ _ fact503 (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.DeletedRadius)))
theorem fact506 : ∀ x : TopologyByExample.DeletedRadius, IsGδ ({x} : Set TopologyByExample.DeletedRadius) :=
  propLogic4 _ _ fact505 (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.DeletedRadius)) (h1 := h1))
theorem fact507 : T1Space TopologyByExample.DeletedRadius :=
  propLogic4 _ _ fact506 (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.DeletedRadius)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition508 : Nonempty TopologyByExample.DeletedRadius := by
  have h875 : Nonempty TopologyByExample.DeletedRadius := inferInstance
  exact h875
theorem fact509 : TopologyByExample.HasClosedPoint TopologyByExample.DeletedRadius :=
  have _h876 : Nonempty TopologyByExample.DeletedRadius := condition508
  propLogic0 _ _ fact507 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DeletedRadius)))
theorem fact510 : ¬(SecondCountableTopology TopologyByExample.DeletedRadius) := TopologyByExample.DeletedRadius.not_secondCountableTopology
theorem fact511 : ¬(IndiscreteTopology TopologyByExample.DeletedRadius) :=
  propLogic1 _ _ fact510 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.DeletedRadius)))
theorem fact512 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.separableSpace
theorem fact513 : TopologyByExample.MetacompactSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.metacompactSpace
theorem fact514 : LindelofSpace TopologyByExample.DeletedRadius :=
  propLogic40 _ _ _ fact512 fact513 (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.DeletedRadius)))
theorem fact515 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedRadius := TopologyByExample.DeletedRadius.locallyArcConnectedSpace
theorem fact516 : LocallyPathConnectedSpace TopologyByExample.DeletedRadius :=
  propLogic4 _ _ fact515 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact517 : LocallyConnectedSpace TopologyByExample.DeletedRadius :=
  propLogic0 _ _ fact516 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedRadius)))
theorem fact518 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedRadius) :=
  propLogic2 _ _ _ fact512 fact510 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DeletedRadius)))
theorem fact519 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedRadius) :=
  propLogic8 _ _ fact496 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DeletedRadius)))
theorem fact520 : ¬(SeqCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic8 _ _ fact500 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact521 : ¬(Subsingleton TopologyByExample.DeletedRadius) :=
  have _h893 : Nonempty TopologyByExample.DeletedRadius := condition508
  propLogic8 _ _ fact502 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.DeletedRadius)))
theorem fact522 : T0Space TopologyByExample.DeletedRadius :=
  propLogic0 _ _ fact507 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedRadius)))
theorem fact523 : T25Space TopologyByExample.DeletedRadius :=
  propLogic4 _ _ fact504 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedRadius)))
theorem fact524 : T2Space TopologyByExample.DeletedRadius :=
  propLogic0 _ _ fact523 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedRadius)))
theorem fact525 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedRadius) :=
  propLogic12 _ _ _ fact498 fact521 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.DeletedRadius)))
theorem fact526 : ¬(TotallySeparatedSpace TopologyByExample.DeletedRadius) :=
  propLogic8 _ _ fact525 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedRadius)))
theorem fact527 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedRadius) :=
  propLogic12 _ _ _ fact514 fact488 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DeletedRadius)))
theorem fact528 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedRadius) :=
  propLogic12 _ _ _ fact498 fact511 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DeletedRadius)))
theorem fact529 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact530 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h910 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h909 : CompactSpace TopologyByExample.DoubleArrow := propLogic0 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact529 h910
    exact h909
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact531 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h913 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h912 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic4 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact529 h913
    exact h912
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact532 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h914 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h911 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic0 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact531 h914
    exact h911
theorem fact533 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact534 : T2Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact533 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact535 : TopologyByExample.RealcompactSpace TopologyByExample.DoubleArrow :=
  propLogic9 _ _ _ fact530 fact534 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.DoubleArrow)))
theorem fact536 : CompletelyRegularSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact535 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact537 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact538 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact537 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem fact539 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact530 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact540 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact541 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic2 _ _ _ fact537 fact540 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact542 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic1 _ _ fact541 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact543 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact544 : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact543 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact545 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact546 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h932 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h931 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic7 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact530 fact531 fact543 h932
    exact h931
theorem fact547 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact545 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact548 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact533 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact549 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic10 _ _ _ fact548 fact542 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact550 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact548 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact551 : ¬(LocallyPathConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic6 _ _ _ fact550 fact542 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact552 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic9 _ _ _ fact530 fact534 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact553 : T1Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact534 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact554 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic91 _ _ _ _ _ fact546 fact538 fact552 fact553 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact555 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact530 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact556 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic33 _ _ _ fact534 fact555 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact557 : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact544 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)))
theorem fact558 : SeqCompactSpace TopologyByExample.DoubleArrow :=
  propLogic16 _ _ _ fact557 fact539 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact559 : SigmaCompactSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact530 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact560 : T0Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact553 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact561 : T25Space TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact533 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact562 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic57 _ _ _ _ fact534 fact548 fact555 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem fact563 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact564 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h969 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h969
  have h970 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h969
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h970
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h969
    let h_infinite := h970
    exact (Infinite.not_finite))
theorem fact565 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic24 _ _ _ fact563 fact564 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition566 : Nonempty (WithDiscreteTopology ℝ) := by
  have h973 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h973
  have h974 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h973
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h974
  have h972 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h973
    let h_infinite := h974
    exact (inferInstance))
  exact h972
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition567 : Nonempty (WithTopology Bool ⊤) := by
  have h977 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h977
  have h976 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h977
    exact (inferInstance))
  exact h976
theorem fact568 : ¬(CompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h975 : Nonempty (WithDiscreteTopology ℝ) := condition566
  have _h978 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic66 _ _ _ fact565 («conditional_rule.product-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact569 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact570 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact571 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact570 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact572 : CompletelyNormalSpace TopologyByExample.DoubledDiscreteReals.Space :=
  have _h986 : Nonempty (WithDiscreteTopology ℝ) := condition566
  propLogic39 _ _ _ fact563 fact571 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact573 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact574 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact573 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact575 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact576 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact575 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact577 : CompletelyRegularSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic33 _ _ _ fact574 fact576 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact578 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ fact564 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact579 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic24 _ _ _ fact563 fact578 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact580 : ¬(PreconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1001 : Nonempty (WithDiscreteTopology ℝ) := condition566
  have _h1002 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic66 _ _ _ fact579 («conditional_rule.product-connected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact581 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact563 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
theorem fact582 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ _ fact581 fact565 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact583 : ¬(CountablyCompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1009 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic41 _ _ fact582 («conditional_rule.product-countably-compact-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact584 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact563 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact585 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact584 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact586 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact587 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact586 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact588 : FirstCountableTopology TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic33 _ _ _ fact585 fact587 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact589 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1024 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1024
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1024
    exact (not_countable))
theorem fact590 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic6 _ _ _ fact563 fact589 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
theorem fact591 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ fact590 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (WithDiscreteTopology ℝ)))
theorem fact592 : ¬(LindelofSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1027 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic41 _ _ fact591 («conditional_rule.product-lindelof-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact593 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact563 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact594 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact595 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact594 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact596 : LocallyConnectedSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic33 _ _ _ fact593 fact595 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact597 : TopologyByExample.LocallyArcConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact563 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact598 : LocallyPathConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact597 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact599 : LocallyPathConnectedSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic33 _ _ _ fact598 fact594 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact600 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact601 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact602 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1050 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1050
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1050
    exact (not_subsingleton X))
theorem fact603 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic24 _ _ _ fact601 fact602 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact604 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic22 _ _ _ fact600 fact603 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact605 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact604 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact606 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1054 : Nonempty (WithDiscreteTopology ℝ) := condition566
  have _h1055 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic64 _ _ _ fact605 («conditional_rule.product-metrizable» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact607 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact569 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact608 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact607 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact609 : NormalSpace TopologyByExample.DoubledDiscreteReals.Space :=
  have _h1062 : Nonempty (WithDiscreteTopology ℝ) := condition566
  propLogic44 _ _ _ fact563 fact608 («conditional_rule.product-with-discrete-first-factor-normal» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact610 : ParacompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact584 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (WithDiscreteTopology ℝ)))
theorem fact611 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact612 : ParacompactSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic60 _ _ _ fact610 fact611 («conditional_rule.product-paracompact-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact613 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ fact579 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact614 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1072 : Nonempty (WithDiscreteTopology ℝ) := condition566
  have _h1073 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic66 _ _ _ fact613 («conditional_rule.product-path-connected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact615 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact574 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact616 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact576 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact617 : RegularSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic33 _ _ _ fact615 fact616 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact618 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact563 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact619 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic22 _ _ _ fact618 fact589 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact620 : ¬(SecondCountableTopology TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1086 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic41 _ _ fact619 («conditional_rule.product-second-countable-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact621 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic10 _ _ _ fact563 fact589 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact622 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ fact621 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact623 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1093 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic41 _ _ fact622 («conditional_rule.product-separable-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact624 : ¬(SeqCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic25 _ _ _ fact584 fact565 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact625 : ¬(SeqCompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1098 : Nonempty (WithDiscreteTopology ℝ) := condition566
  have _h1099 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic120 _ _ _ fact624 («conditional_rule.product-sequentially-compact-reflection» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact626 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic8 _ _ fact591 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (WithDiscreteTopology ℝ)))
theorem fact627 : ¬(SigmaCompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1104 : Nonempty (WithDiscreteTopology ℝ) := condition566
  have _h1105 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic66 _ _ _ fact626 («conditional_rule.product-sigma-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact628 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact569 fact602 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact629 : ¬(T0Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1110 : Nonempty (WithDiscreteTopology ℝ) := condition566
  have _h1111 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic64 _ _ _ fact628 («conditional_rule.product-t0» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact630 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic8 _ _ fact628 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact631 : ¬(T1Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1116 : Nonempty (WithDiscreteTopology ℝ) := condition566
  have _h1117 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic64 _ _ _ fact630 («conditional_rule.product-t1» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact632 : ¬(T2Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1120 : Nonempty (WithDiscreteTopology ℝ) := condition566
  have _h1121 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic64 _ _ _ fact604 («conditional_rule.product-t2» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact633 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact634 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic18 _ _ _ fact569 fact602 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact635 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact633 fact634 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact636 : ¬(TotallyDisconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1130 : Nonempty (WithDiscreteTopology ℝ) := condition566
  have _h1131 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic64 _ _ _ fact635 («conditional_rule.product-totally-disconnected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact637 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ fact604 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact638 : ¬(TotallySeparatedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1136 : Nonempty (WithDiscreteTopology ℝ) := condition566
  have _h1137 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic64 _ _ _ fact637 («conditional_rule.product-totally-separated» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact639 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic8 _ _ fact604 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact640 : ¬(T25Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1142 : Nonempty (WithDiscreteTopology ℝ) := condition566
  have _h1143 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic64 _ _ _ fact639 («conditional_rule.product-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact641 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact563 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact642 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact611 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact643 : WeaklyLocallyCompactSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic33 _ _ _ fact641 fact642 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact644 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact563 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact645 : ZeroDimensionalSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic33 _ _ _ fact644 fact575 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact646 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_weaklyLocallyCompactSpace
theorem fact647 : ¬(CompactSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact646 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact648 : ¬(NormalSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_normalSpace
theorem fact649 : ¬(CompletelyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact648 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact650 : ZeroDimensionalSpace TopologyByExample.Ellentuck := inferInstance
theorem fact651 : CompletelyRegularSpace TopologyByExample.Ellentuck :=
  propLogic0 _ _ fact650 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact652 : ¬(∀ S : Set (Set TopologyByExample.Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.Ellentuck.not_countableChainCondition
theorem fact653 : ¬(∀ s : Set TopologyByExample.Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.Ellentuck.not_countableExtent
theorem fact654 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_countablyParacompactSpace
theorem fact655 : ¬(CountablyCompactSpace TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact654 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact656 : FirstCountableTopology TopologyByExample.Ellentuck := inferInstance
theorem fact657 : ¬(LindelofSpace TopologyByExample.Ellentuck) :=
  propLogic8 _ _ fact653 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Ellentuck)))
theorem fact658 : ¬(PerfectlyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic8 _ _ fact654 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact659 : ¬(LocallyConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic2 _ _ _ fact650 fact658 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact660 : ¬(LocallyPathConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic8 _ _ fact659 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact661 : RegularSpace TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact651 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact662 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Ellentuck) :=
  propLogic8 _ _ fact652 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ellentuck)))
theorem fact663 : ¬(SecondCountableTopology TopologyByExample.Ellentuck) :=
  propLogic1 _ _ fact662 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact664 : ¬(SeqCompactSpace TopologyByExample.Ellentuck) :=
  propLogic8 _ _ fact655 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact665 : ¬(SigmaCompactSpace TopologyByExample.Ellentuck) :=
  propLogic8 _ _ fact657 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact666 : T1Space TopologyByExample.Ellentuck := inferInstance
theorem fact667 : T0Space TopologyByExample.Ellentuck :=
  propLogic0 _ _ fact666 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact668 : TotallySeparatedSpace TopologyByExample.Ellentuck :=
  propLogic11 _ _ _ fact650 fact667 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Ellentuck)))
theorem fact669 : T2Space TopologyByExample.Ellentuck :=
  propLogic0 _ _ fact668 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact670 : T25Space TopologyByExample.Ellentuck :=
  propLogic4 _ _ fact668 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact671 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact672 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
theorem fact673 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ _ fact671 fact672 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact674 : ¬(CompletelyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_completelyNormalSpace
theorem fact675 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact676 : CompletelyRegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact675 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact677 : ¬(PerfectlyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic8 _ _ fact674 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact678 : ¬(IndiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact677 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact679 : ¬(PreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ _ fact675 fact678 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact680 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
theorem fact681 : SigmaCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact682 : LindelofSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact681 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact683 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic6 _ _ _ fact682 fact673 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact684 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
theorem fact685 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact684 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact686 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact685 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact687 : ¬(TopologyByExample.CompactTests.Hemicompact TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.CompactTests.finiteSupport
theorem fact688 : ¬(LocallyConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ _ fact675 fact677 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact689 : ¬(LocallyPathConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic8 _ _ fact688 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact690 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_submetrizableSpace
theorem fact691 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact690 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact692 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic8 _ _ fact679 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact693 : RegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact676 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact694 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic8 _ _ fact680 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact695 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact694 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact696 : ¬(SeqCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic8 _ _ fact683 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact697 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact671 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact698 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact697 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact699 : TotallySeparatedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic11 _ _ _ fact675 fact698 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact700 : TotallyDisconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact699 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact701 : T25Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic16 _ _ _ fact698 fact693 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact702 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic22 _ _ _ fact681 fact687 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact703 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h1236 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1236
  have h1237 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1236
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1237
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1236
    let h_infinite := h1237
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact704 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact703 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact705 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1243 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1243
  have h1244 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1243
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1244
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1243
    let h_infinite := h1244
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact706 : ¬(Subsingleton (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact705 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact707 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic18 _ _ _ fact704 fact706 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact708 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact709 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact703 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact710 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact711 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact710 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact712 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact713 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact712 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact714 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact704 fact713 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact715 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ fact703 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact716 : ¬(PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ _ fact714 fact715 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact717 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.PointGames.fort))
theorem fact718 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact708 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact719 : TopologyByExample.CountablyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact718 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact720 : ¬(TopologyByExample.CozeroComplementedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1268 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1268
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1268
    exact (TopologyByExample.CozeroMore.fort))
theorem fact721 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1270 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1270
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1270
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition722 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := by
  have h1272 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1272
theorem fact723 : TopologyByExample.HasClosedPoint (OnePoint (WithDiscreteTopology ℝ)) :=
  have _h1273 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition722
  propLogic0 _ _ fact713 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact724 : SigmaCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact708 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact725 : LindelofSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact724 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact726 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact720 (fun _ ↦ «conditional_rule.perfectly-normal-implies-cozero-complemented» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact727 : ¬(LocallyConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ _ fact710 fact726 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact728 : ¬(LocallyPathConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact727 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact729 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact721 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact730 : NormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ _ fact708 fact712 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact731 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact712 fact707 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact732 : TopologyByExample.ProximalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact717 (fun _ ↦ «conditional_rule.corson-compact-implies-proximal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact733 : RegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact711 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact734 : ¬(SecondCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ fact721 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact735 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ _ fact732 fact734 (fun _ _ ↦ «conditional_rule.proximal-separable-implies-second-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact736 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
theorem fact737 : T0Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact713 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact738 : TotallySeparatedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ _ fact710 fact737 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact739 : T25Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic16 _ _ _ fact737 fact733 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact740 : WeaklyLocallyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact708 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact741 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact742 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact743 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact744 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic33 _ _ _ fact742 fact743 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact745 : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic33 _ _ _ fact744 fact743 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact746 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact747 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact746 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact748 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact747 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact749 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact750 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact749 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact751 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact750 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact752 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact753 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic22 _ _ _ fact747 fact741 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact754 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact755 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact754 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact756 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic57 _ _ _ _ fact742 fact755 fact743 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact757 : ¬(LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ _ fact756 fact749 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact758 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact755 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact759 : ¬(LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic6 _ _ _ fact758 fact751 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact760 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact761 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact762 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic8 _ _ fact752 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact763 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact764 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic8 _ _ fact753 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact765 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact761 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact766 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact742 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact767 : T25Space TopologyByExample.FranklinRajagopalan :=
  propLogic4 _ _ fact754 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact768 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact769 : TopologyByExample.BiconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.biconnectedSpace
theorem fact770 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact771 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact770 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact772 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact773 : ¬(TopologyByExample.CountableEndomorphisms (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.MoreEndomorphisms.ultrafilter (Filter.hyperfilter ℕ)
theorem fact774 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ _ fact773 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact775 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic19 _ _ _ fact769 fact774 (fun _ _ ↦ «conditional_rule.hereditarily-connected-biconnected-implies-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact776 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic15 _ _ _ fact772 fact775 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact777 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact778 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact777 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact779 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic6 _ _ _ fact778 fact771 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact780 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact770 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact781 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact782 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic9 _ _ _ fact768 fact781 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact783 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic6 _ _ _ fact782 fact780 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact784 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact783 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact785 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact772 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact786 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic13 _ _ _ fact777 fact781 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact787 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic6 _ _ _ fact786 fact780 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact788 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic9 _ _ _ fact777 fact781 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact789 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact772 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact790 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic22 _ _ _ fact788 fact771 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact791 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic18 _ _ _ fact789 fact790 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact792 : ¬(PerfectlyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ _ fact776 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact793 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ _ fact784 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact794 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact777 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact795 : ¬(SeqCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ _ _ fact768 fact774 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact796 : SigmaCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact777 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact797 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact781 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact798 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
theorem fact799 : ¬(ContractibleSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_contractibleSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition800 : Nonempty TopologyByExample.Gao.Space := by
  have h1389 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h1389
theorem fact801 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  have _h1390 : Nonempty TopologyByExample.Gao.Space := condition800
  propLogic2 _ _ _ fact798 fact799 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.Gao.Space)))
theorem fact802 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
theorem fact803 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
theorem fact804 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact803 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact805 : ¬(CompletelyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic15 _ _ _ fact802 fact804 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact806 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact802 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact807 : ¬(IndiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact803 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact808 : ¬(CompletelyRegularSpace TopologyByExample.Gao.Space) :=
  propLogic15 _ _ _ fact806 fact807 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Gao.Space)))
theorem fact809 : SimplyConnectedSpace TopologyByExample.Gao.Space := TopologyByExample.HomotopyMore.gaoSimple
theorem fact810 : PreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact809 (fun _ ↦ «conditional_rule.simply-connected-implies-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact811 : Countable TopologyByExample.Gao.Space := inferInstance
theorem fact812 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
theorem fact813 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic8 _ _ fact812 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact814 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact813 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact815 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_fullyT4Space
theorem fact816 : ¬(DiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact815 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Gao.Space)))
theorem fact817 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
theorem fact818 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact817 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
theorem fact819 : LindelofSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact817 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Gao.Space)))
theorem fact820 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
theorem fact821 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact802 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact822 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic8 _ _ fact812 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact823 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact811 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact824 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic25 _ _ _ fact823 fact822 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact825 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact824 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact826 : NormalSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact798 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.Gao.Space)))
theorem fact827 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact798 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact828 : ¬(PerfectlyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic8 _ _ fact813 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact829 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact817 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Gao.Space)))
theorem fact830 : ¬(RegularSpace TopologyByExample.Gao.Space) :=
  propLogic10 _ _ _ fact829 fact813 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact831 : TopologicalSpace.SeparableSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact817 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Gao.Space)))
theorem fact832 : ¬(SeqCompactSpace TopologyByExample.Gao.Space) :=
  propLogic8 _ _ fact814 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact833 : T0Space TopologyByExample.Gao.Space := inferInstance
theorem fact834 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic12 _ _ _ fact811 fact822 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact835 : ¬(TotallyDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic12 _ _ _ fact810 fact816 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Gao.Space)))
theorem fact836 : ¬(TotallySeparatedSpace TopologyByExample.Gao.Space) :=
  propLogic8 _ _ fact824 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact837 : ¬(T25Space TopologyByExample.Gao.Space) :=
  propLogic8 _ _ fact824 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact838 : WeaklyLocallyCompactSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact820 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact839 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic12 _ _ _ fact821 fact803 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact840 : TopologyByExample.PartitionTopologySpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.indiscrete-implies-partition-topology» (X := (WithTopology (ℝ) ⊤)))
theorem fact841 : AlexandrovDiscrete (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact840 (fun _ ↦ «conditional_rule.partition-topology-implies-alexandrov» (X := (WithTopology (ℝ) ⊤)))
theorem fact842 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact843 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact844 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact843 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact845 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact843 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact846 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact847 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact846 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact848 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact847 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact849 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact388 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact850 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic0 _ _ fact849 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact851 : TopologyByExample.PSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact841 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (WithTopology (ℝ) ⊤)))
theorem fact852 : SigmaCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact842 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact853 : TopologyByExample.SigmaLocallyFiniteBase (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact396 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (WithTopology (ℝ) ⊤)))
theorem fact854 : WeaklyLocallyCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact842 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact855 : AlexandrovDiscrete TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instAlexandrovDiscrete
theorem fact856 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact857 : ¬(CountablyCompactSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_countablyCompactSpace
theorem fact858 : ¬(CompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact857 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact859 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact860 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact861 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact860 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact862 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic15 _ _ _ fact859 fact861 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact863 : TopologyByExample.StronglyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact859 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact864 : ¬(IndiscreteTopology TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact860 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact865 : ¬(CompletelyRegularSpace TopologyByExample.InterlockingInterval) :=
  propLogic15 _ _ _ fact863 fact864 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact866 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact856 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact867 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ fact866 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact868 : TopologyByExample.MetacompactSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.metacompactSpace
theorem fact869 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ fact868 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact870 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic10 _ _ _ fact859 fact857 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact871 : SecondCountableTopology TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instSecondCountableTopology
theorem fact872 : FirstCountableTopology TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ fact871 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact873 : LindelofSpace TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ fact871 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.InterlockingInterval)))
theorem fact874 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact875 : LocallyCompactSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact855 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact876 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact859 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact877 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact874 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact878 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact879 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic8 _ _ fact878 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact880 : ¬(T2Space TopologyByExample.InterlockingInterval) :=
  propLogic8 _ _ fact879 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact881 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact880 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact882 : ¬(NormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic19 _ _ _ fact869 fact870 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact883 : ¬(PerfectlyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic8 _ _ fact870 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact884 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact871 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.InterlockingInterval)))
theorem fact885 : ¬(RegularSpace TopologyByExample.InterlockingInterval) :=
  propLogic10 _ _ _ fact884 fact870 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact886 : TopologicalSpace.SeparableSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact871 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact887 : ¬(SeqCompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic8 _ _ fact857 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact888 : WeaklyLocallyCompactSpace TopologyByExample.InterlockingInterval :=
  propLogic4 _ _ fact875 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact889 : SigmaCompactSpace TopologyByExample.InterlockingInterval :=
  propLogic9 _ _ _ fact873 fact888 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact890 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic8 _ _ fact879 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact891 : ¬(TotallySeparatedSpace TopologyByExample.InterlockingInterval) :=
  propLogic8 _ _ fact880 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact892 : ¬(T25Space TopologyByExample.InterlockingInterval) :=
  propLogic8 _ _ fact880 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact893 : ¬(ZeroDimensionalSpace TopologyByExample.InterlockingInterval) :=
  propLogic8 _ _ fact865 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact894 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact895 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KirchSpace) := TopologyByExample.ArithProgSpace.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition896 : Nonempty TopologyByExample.KirchSpace := by
  have h1539 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h1539
theorem fact897 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1540 : Nonempty TopologyByExample.KirchSpace := condition896
  propLogic8 _ _ fact895 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.KirchSpace)))
theorem fact898 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic24 _ _ _ fact894 fact897 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact899 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
theorem fact900 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact901 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact902 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact901 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact903 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic137 _ _ _ _ fact899 fact900 fact902 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact904 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact903 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact905 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact900 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact906 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.KirchSpace) :=
  propLogic15 _ _ _ fact905 fact902 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact907 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact906 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.KirchSpace)))
theorem fact908 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact907 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact909 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact902 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact910 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact911 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic21 _ _ _ fact910 fact897 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact912 : LindelofSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact894 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KirchSpace)))
theorem fact913 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact914 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic13 _ _ _ fact894 fact905 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact915 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ _ fact914 fact911 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact916 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact902 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact917 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ _ fact900 fact898 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact918 : ¬(PerfectlyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic8 _ _ fact908 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact919 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic13 _ _ _ fact894 fact899 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
theorem fact920 : TopologicalSpace.SeparableSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact894 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KirchSpace)))
theorem fact921 : ¬(SeqCompactSpace TopologyByExample.KirchSpace) :=
  propLogic8 _ _ fact903 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact922 : SigmaCompactSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact894 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact923 : T0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact905 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact924 : ¬(TotallyDisconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic12 _ _ _ fact910 fact897 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact925 : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem fact926 : ¬(TotallySeparatedSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact925 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact927 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic25 _ _ _ fact900 fact902 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact928 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic8 _ _ fact909 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact929 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact930 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact931 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1592 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h1591 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact930 h1592
    exact h1591
theorem fact932 : TopologyByExample.EmbedsInWGroup TopologyByExample.LongRay := TopologyByExample.PointGames.longRay.2
theorem fact933 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact932 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact934 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact935 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact934 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact936 : ¬(ContractibleSpace TopologyByExample.LongRay) := TopologyByExample.HomotopyMore.longRay
theorem fact937 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact938 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact939 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1600 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h1599 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact930 h1600
    exact h1599
theorem fact940 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact939 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition941 : Nonempty TopologyByExample.LongRay := by
  have h1602 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1602
theorem fact942 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h1603 : Nonempty TopologyByExample.LongRay := condition941
  propLogic0 _ _ fact940 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact943 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact944 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact943 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact945 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable
theorem fact946 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact945 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact947 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact948 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact947 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact949 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact948 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact950 : RegularSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact933 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact951 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic8 _ _ fact937 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact952 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact951 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact953 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic8 _ _ fact946 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact954 : ¬(Subsingleton TopologyByExample.LongRay) :=
  have _h1622 : Nonempty TopologyByExample.LongRay := condition941
  propLogic8 _ _ fact936 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.LongRay)))
theorem fact955 : T0Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact940 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact956 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic12 _ _ _ fact935 fact954 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
theorem fact957 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic8 _ _ fact956 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact958 : T25Space TopologyByExample.LongRay :=
  propLogic16 _ _ _ fact955 fact950 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact959 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact960 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic12 _ _ _ fact935 fact944 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition961 : Nonempty TopologyByExample.ContinuumCube := by
  have h1636 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h1636
theorem fact962 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1635 : Nonempty TopologyByExample.LongRay := condition941
  have _h1637 : Nonempty TopologyByExample.ContinuumCube := condition961
  propLogic49 _ _ _ fact929 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact963 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact964 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact963 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact965 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact966 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact967 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic9 _ _ _ fact965 fact966 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact968 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact967 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact969 : CompletelyRegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact933 fact968 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact970 : TopologyByExample.FixedPointProperty TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.fixedPointProperty
theorem fact971 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact970 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact972 : PreconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact935 fact971 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact973 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact974 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact966 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact975 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact976 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic69 _ _ fact975 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact977 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic70 _ _ _ _ fact965 fact974 fact976 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact978 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1658 : Nonempty TopologyByExample.LongRay := condition941
  propLogic46 _ _ fact977 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact979 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h1662 : Nonempty TopologyByExample.ContinuumCube := condition961
  propLogic0 _ _ fact974 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact980 : TopologyByExample.HasClosedPoint (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact942 fact979 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact981 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic8 _ _ fact964 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact982 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1668 : Nonempty TopologyByExample.ContinuumCube := condition961
  propLogic46 _ _ fact946 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact983 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact984 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact983 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact985 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact984 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact986 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact949 fact985 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact987 : LocallyPathConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact948 fact984 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact988 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact989 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ fact988 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact990 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact989 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact991 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1683 : Nonempty TopologyByExample.LongRay := condition941
  have _h1684 : Nonempty TopologyByExample.ContinuumCube := condition961
  propLogic51 _ _ _ fact990 («conditional_rule.product-metrizable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact992 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact993 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact992 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact994 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact934 fact993 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact995 : ¬(PerfectlyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1691 : Nonempty TopologyByExample.ContinuumCube := condition961
  propLogic46 _ _ fact943 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact996 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact965 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact997 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic33 _ _ _ fact966 fact996 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact998 : RegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact950 fact997 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact999 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1700 : Nonempty TopologyByExample.ContinuumCube := condition961
  propLogic46 _ _ fact952 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1000 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1703 : Nonempty TopologyByExample.ContinuumCube := condition961
  propLogic46 _ _ fact951 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1001 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact1002 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1706 : Nonempty TopologyByExample.LongRay := condition941
  have _h1707 : Nonempty TopologyByExample.ContinuumCube := condition961
  propLogic49 _ _ _ fact953 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1003 : T0Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact974 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact1004 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact955 fact1003 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1005 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact940 fact974 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1006 : T2Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact939 fact966 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1007 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact1008 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic14 _ _ _ fact965 fact1007 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1009 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact1008 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact1010 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact971 fact1009 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact1011 : ¬(TotallyDisconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1724 : Nonempty TopologyByExample.LongRay := condition941
  have _h1725 : Nonempty TopologyByExample.ContinuumCube := condition961
  propLogic51 _ _ _ fact1010 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1012 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ fact1010 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1013 : ¬(TotallySeparatedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1730 : Nonempty TopologyByExample.LongRay := condition941
  have _h1731 : Nonempty TopologyByExample.ContinuumCube := condition961
  propLogic51 _ _ _ fact1012 («conditional_rule.product-totally-separated» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1014 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic8 _ _ fact963 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1015 : T25Space TopologyByExample.ContinuumCube :=
  propLogic16 _ _ _ fact1003 fact997 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact1016 : T25Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact958 fact1015 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1017 : WeaklyLocallyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic16 _ _ _ fact959 fact996 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1018 : ¬(IndiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact1007 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1019 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic12 _ _ _ fact971 fact1018 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact1020 : ¬(ZeroDimensionalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h1746 : Nonempty TopologyByExample.LongRay := condition941
  have _h1747 : Nonempty TopologyByExample.ContinuumCube := condition961
  propLogic51 _ _ _ fact1019 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1021 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier < Cardinal.continuum) := TopologyByExample.NovakSpace.not_cardinalityLessThanContinuum
theorem fact1022 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier = Cardinal.continuum) := TopologyByExample.NovakSpace.not_cardinalityContinuum
theorem fact1023 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier ≤ Cardinal.continuum) :=
  propLogic97 _ _ _ fact1021 fact1022 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.NovakSpace.Carrier)) (h1 := h1) (h2 := h2))
theorem fact1024 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem fact1025 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact1024 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1026 : ¬(CompletelyNormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_completelyNormalSpace
theorem fact1027 : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact1028 : TopologicalSpace.SeparableSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.separableSpace
theorem fact1029 : ∀ S : Set (Set TopologyByExample.NovakSpace.Carrier), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact1028 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1030 : ¬(TopologyByExample.CountableSpread TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_countableSpread
theorem fact1031 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact1032 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact1033 : ¬(DiscreteTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact1032 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1034 : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.extremallyDisconnected
theorem fact1035 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact1036 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic98 _ _ _ _ fact1035 fact1029 fact1023 (fun _ h2 _ ↦ «conditional_rule.first-countable-ccc-hausdorff-cardinality» (X := (TopologyByExample.NovakSpace.Carrier)) (h2 := h2))
theorem fact1037 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact1035 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1038 : Nonempty TopologyByExample.NovakSpace.Carrier := by
  have h1762 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  exact h1762
theorem fact1039 : TopologyByExample.HasClosedPoint TopologyByExample.NovakSpace.Carrier :=
  have _h1763 : Nonempty TopologyByExample.NovakSpace.Carrier := condition1038
  propLogic0 _ _ fact1037 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1040 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic8 _ _ fact1026 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1041 : ¬(HereditarilyLindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic8 _ _ fact1030 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-spread» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1042 : RegularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic4 _ _ fact1027 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1043 : ¬(NormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_normalSpace
theorem fact1044 : ¬(LindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic15 _ _ _ fact1042 fact1043 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1045 : TotallySeparatedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic13 _ _ _ fact1034 fact1035 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1046 : TotallyDisconnectedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact1045 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1047 : ¬(LocallyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic10 _ _ _ fact1046 fact1033 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1048 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic9 _ _ _ fact1034 fact1035 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1049 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic4 _ _ fact1048 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1050 : ¬(LocallyPathConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic6 _ _ _ fact1049 fact1033 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1051 : ¬(SecondCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic8 _ _ fact1041 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1052 : TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic4 _ _ fact1042 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1053 : ¬(SeqCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_seqCompactSpace
theorem fact1054 : T0Space TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact1037 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1055 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic8 _ _ fact1043 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1056 : T25Space TopologyByExample.NovakSpace.Carrier :=
  propLogic4 _ _ fact1045 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1057 : ZeroDimensionalSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic13 _ _ _ fact1034 fact1052 (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1058 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Appert)))
theorem fact1059 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact1060 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact1059 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact1061 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic29 _ _ fact1060 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.Appert)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1062 : Nonempty TopologyByExample.Appert := by
  have h1804 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h1804
theorem fact1063 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h1805 : Nonempty TopologyByExample.Appert := condition1062
  propLogic28 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact1064 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.Appert)))
theorem fact1065 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.Appert)))
theorem fact1066 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact1067 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact1068 : T2Space TopologyByExample.Appert :=
  propLogic0 _ _ fact1067 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact1069 : T1Space TopologyByExample.Appert :=
  propLogic0 _ _ fact1068 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact1070 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic9 _ _ _ fact1066 fact1069 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact1071 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact1072 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact1071 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact1073 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic6 _ _ _ fact1070 fact1072 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1074 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact1073 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact1075 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic26 _ _ fact1074 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Appert)))
theorem fact1076 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.Appert)))
theorem fact1077 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.Appert)))
theorem fact1078 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact1067 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact1079 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic10 _ _ _ fact1078 fact1072 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1080 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic26 _ _ fact1079 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact1081 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic8 _ _ fact1079 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact1082 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic26 _ _ fact1081 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.Appert)))
theorem fact1083 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h1840 : Nonempty TopologyByExample.Appert := condition1062
  propLogic28 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.Appert)))
theorem fact1084 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.Appert)))
theorem fact1085 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.Appert)))
theorem fact1086 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h1847 : Nonempty TopologyByExample.Appert := condition1062
  propLogic28 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact1087 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h1850 : Nonempty TopologyByExample.Appert := condition1062
  propLogic28 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.Appert)))
theorem fact1088 : ¬(SecondCountableTopology TopologyByExample.Appert) :=
  propLogic8 _ _ fact1074 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact1089 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogic26 _ _ fact1088 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Appert)))
theorem fact1090 : Countable TopologyByExample.Appert := inferInstance
theorem fact1091 : TopologicalSpace.SeparableSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact1090 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.Appert)))
theorem fact1092 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic29 _ _ fact1091 («conditional_rule.open-extension-separable» (X := (TopologyByExample.Appert)))
theorem fact1093 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.Appert)))
theorem fact1094 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic27 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact1095 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact1059 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact1096 : T0Space TopologyByExample.Appert :=
  propLogic4 _ _ fact1095 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact1097 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic29 _ _ fact1096 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Appert)))
theorem fact1098 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h1871 : Nonempty TopologyByExample.Appert := condition1062
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Appert)))
theorem fact1099 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h1874 : Nonempty TopologyByExample.Appert := condition1062
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Appert)))
theorem fact1100 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h1877 : Nonempty TopologyByExample.Appert := condition1062
  propLogic28 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact1101 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h1880 : Nonempty TopologyByExample.Appert := condition1062
  propLogic28 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.Appert)))
theorem fact1102 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h1883 : Nonempty TopologyByExample.Appert := condition1062
  propLogic28 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.Appert)))
theorem fact1103 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact1104 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h1888 : Nonempty TopologyByExample.Appert := condition1062
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact1105 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1106 : CountablyCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1107 : FirstCountableTopology (ℕ → WithDiscreteTopology ℝ) :=
  propLogic29 _ _ fact585 («conditional_rule.countable-power-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1108 : FirstCountableTopology (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic58 _ _ fact1107 («conditional_rule.open-extension-first-countable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1109 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1110 : LindelofSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1111 : ¬(LocallyConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic118 _ _ _ fact579 («conditional_rule.countable-power-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1112 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic83 _ _ fact1111 («conditional_rule.open-extension-locally-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1113 : ¬(LocallyPathConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic119 _ _ _ fact613 («conditional_rule.countable-power-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1114 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic83 _ _ fact1113 («conditional_rule.open-extension-locally-path-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1115 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1116 : ¬(SecondCountableTopology (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic26 _ _ fact619 («conditional_rule.countable-power-second-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1117 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic83 _ _ fact1116 («conditional_rule.open-extension-second-countable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1118 : ¬(TopologicalSpace.SeparableSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic26 _ _ fact622 («conditional_rule.countable-power-separable» (X := (WithDiscreteTopology ℝ)))
theorem fact1119 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic83 _ _ fact1118 («conditional_rule.open-extension-separable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1120 : SeqCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1121 : SigmaCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-sigma-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1122 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact618 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact1123 : T0Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic29 _ _ fact1122 («conditional_rule.countable-power-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact1124 : T0Space (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic58 _ _ fact1123 («conditional_rule.open-extension-t0» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1125 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1126 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
theorem fact1127 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic26 _ _ fact272 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℝ)))
theorem fact1128 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1937 : Nonempty (CofiniteTopology ℝ) := condition279
  propLogic28 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℝ)))
theorem fact1129 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℝ)))
theorem fact1130 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact1131 : ExtremallyDisconnected (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic105 _ _ fact281 («conditional_rule.open-extension-extremally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1132 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic26 _ _ fact269 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1133 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact1134 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact1135 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ _ fact285 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℝ)))
theorem fact1136 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ _ fact286 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1137 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1956 : Nonempty (CofiniteTopology ℝ) := condition279
  propLogic28 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact1138 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℝ)))
theorem fact1139 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1140 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1963 : Nonempty (CofiniteTopology ℝ) := condition279
  propLogic28 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℝ)))
theorem fact1141 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1966 : Nonempty (CofiniteTopology ℝ) := condition279
  propLogic28 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℝ)))
theorem fact1142 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic26 _ _ fact289 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact1143 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ _ fact265 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℝ)))
theorem fact1144 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℝ)))
theorem fact1145 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact1146 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic29 _ _ fact273 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact1147 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1979 : Nonempty (CofiniteTopology ℝ) := condition279
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact1148 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1982 : Nonempty (CofiniteTopology ℝ) := condition279
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact1149 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1985 : Nonempty (CofiniteTopology ℝ) := condition279
  propLogic28 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1150 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1988 : Nonempty (CofiniteTopology ℝ) := condition279
  propLogic28 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact1151 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1991 : Nonempty (CofiniteTopology ℝ) := condition279
  propLogic28 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact1152 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact1153 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1996 : Nonempty (CofiniteTopology ℝ) := condition279
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact1154 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1155 : PerfectlyNormalSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1156 : CompletelyNormalSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1155 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1157 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic58 _ _ fact1156 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.RadialInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1158 : Nonempty TopologyByExample.RadialInterval := by
  have h2005 : Nonempty TopologyByExample.RadialInterval := inferInstance
  exact h2005
theorem fact1159 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2006 : Nonempty TopologyByExample.RadialInterval := condition1158
  propLogic28 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1160 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1161 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) := TopologyByExample.RadialInterval.not_firstCountableTopology
theorem fact1162 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic83 _ _ fact1161 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1163 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1164 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1165 : TopologyByExample.CWComplexSpace TopologyByExample.RadialInterval := TopologyByExample.CWComplexes.radialInterval_cw
theorem fact1166 : LocallyConnectedSpace TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1165 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1167 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic58 _ _ fact1166 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1168 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.locallyArcConnectedSpace
theorem fact1169 : LocallyPathConnectedSpace TopologyByExample.RadialInterval :=
  propLogic4 _ _ fact1168 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1170 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic58 _ _ fact1169 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1171 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2025 : Nonempty TopologyByExample.RadialInterval := condition1158
  propLogic28 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.RadialInterval)))
theorem fact1172 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1173 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2030 : Nonempty TopologyByExample.RadialInterval := condition1158
  propLogic28 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1174 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2033 : Nonempty TopologyByExample.RadialInterval := condition1158
  propLogic28 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1175 : ¬(SecondCountableTopology TopologyByExample.RadialInterval) :=
  propLogic8 _ _ fact1161 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1176 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic83 _ _ fact1175 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1177 : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
theorem fact1178 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1155 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialInterval)))
theorem fact1179 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialInterval) :=
  propLogic138 _ _ _ fact1177 fact1178 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RadialInterval)) (h2 := h2))
theorem fact1180 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  propLogic83 _ _ fact1179 («conditional_rule.open-extension-separable» (X := (TopologyByExample.RadialInterval)))
theorem fact1181 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1182 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1183 : T1Space TopologyByExample.RadialInterval := inferInstance
theorem fact1184 : T0Space TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1183 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1185 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic58 _ _ fact1184 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1186 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2054 : Nonempty TopologyByExample.RadialInterval := condition1158
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RadialInterval)))
theorem fact1187 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2057 : Nonempty TopologyByExample.RadialInterval := condition1158
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1188 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2060 : Nonempty TopologyByExample.RadialInterval := condition1158
  propLogic28 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.RadialInterval)))
theorem fact1189 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2063 : Nonempty TopologyByExample.RadialInterval := condition1158
  propLogic28 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.RadialInterval)))
theorem fact1190 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2066 : Nonempty TopologyByExample.RadialInterval := condition1158
  propLogic28 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1191 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1192 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RadialInterval))) :=
  have _h2071 : Nonempty TopologyByExample.RadialInterval := condition1158
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RadialInterval)))
theorem fact1193 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact1194 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact1195 : CompactSpace Unit :=
  propLogic40 _ _ _ fact1193 fact1194 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact1196 : CompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic139 _ _ _ fact1195 fact611 («conditional_rule.sum-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1197 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact1198 : PerfectlyNormalSpace Unit :=
  propLogic4 _ _ fact1197 (fun _ ↦ «conditional_rule.cw-complex-implies-perfectly-normal» (X := (Unit)))
theorem fact1199 : CompletelyNormalSpace Unit :=
  propLogic0 _ _ fact1198 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact1200 : CompletelyNormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic139 _ _ _ fact1199 fact571 («conditional_rule.sum-completely-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1201 : Nonempty Unit := by
  have h2084 : Nonempty Unit := inferInstance
  exact h2084
theorem fact1202 : ¬(PreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2085 : Nonempty Unit := condition1201
  have _h2086 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic28 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1203 : Countable (Unit ⊕ WithTopology Bool ⊤) := inferInstance
theorem fact1204 : CountablyCompactSpace Unit :=
  propLogic4 _ _ fact1195 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact1205 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact611 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact1206 : CountablyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic139 _ _ _ fact1204 fact1205 («conditional_rule.sum-countably-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1207 : Subsingleton Unit := inferInstance
theorem fact1208 : DiscreteTopology Unit :=
  propLogic0 _ _ fact1207 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact1209 : ExtremallyDisconnected Unit :=
  propLogic4 _ _ fact1208 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact1210 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact1211 : ExtremallyDisconnected (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1210 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact1212 : ExtremallyDisconnected (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic139 _ _ _ fact1209 fact1211 («conditional_rule.sum-extremally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1213 : SecondCountableTopology Unit :=
  propLogic4 _ _ fact1194 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact1214 : FirstCountableTopology Unit :=
  propLogic0 _ _ fact1213 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact1215 : FirstCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic139 _ _ _ fact1214 fact587 («conditional_rule.sum-first-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1216 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact1217 : T0Space Unit :=
  propLogic4 _ _ fact1216 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact1218 : TopologyByExample.HasClosedPoint Unit :=
  have _h2114 : Nonempty Unit := condition1201
  propLogic9 _ _ _ fact1195 fact1217 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact1219 : TopologyByExample.HasClosedPoint (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic140 _ _ _ fact1218 («conditional_rule.sum-has-closed-point» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1220 : ¬(PreirreducibleSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2118 : Nonempty Unit := condition1201
  have _h2119 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic28 _ («conditional_rule.sum-not-hyperconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1221 : LindelofSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1203 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1222 : LocallyConnectedSpace Unit :=
  propLogic4 _ _ fact1197 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact1223 : LocallyConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic139 _ _ _ fact1222 fact595 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1224 : LocallyPathConnectedSpace Unit :=
  propLogic4 _ _ fact1197 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-path-connected» (X := (Unit)))
theorem fact1225 : LocallyPathConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic139 _ _ _ fact1224 fact594 («conditional_rule.sum-locally-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1226 : ¬(TopologicalSpace.MetrizableSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic48 _ _ _ fact605 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1227 : T2Space Unit :=
  propLogic4 _ _ fact1197 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact1228 : NormalSpace Unit :=
  propLogic9 _ _ _ fact1195 fact1227 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact1229 : NormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic139 _ _ _ fact1228 fact608 («conditional_rule.sum-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1230 : ¬(TopologyByExample.PathPreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2140 : Nonempty Unit := condition1201
  have _h2141 : Nonempty (WithTopology Bool ⊤) := condition567
  propLogic28 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1231 : SecondCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic139 _ _ _ fact1213 fact586 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1232 : TopologicalSpace.SeparableSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1203 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1233 : IndiscreteTopology Unit :=
  propLogic0 _ _ fact1207 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact1234 : SeqCompactSpace Unit :=
  propLogic4 _ _ fact1233 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact1235 : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic13 _ _ _ fact611 fact601 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact1236 : SeqCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic139 _ _ _ fact1234 fact1235 («conditional_rule.sum-sequentially-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1237 : SigmaCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic4 _ _ fact1203 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1238 : ¬(T0Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic48 _ _ _ fact628 («conditional_rule.sum-t0» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1239 : ¬(T1Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic48 _ _ _ fact630 («conditional_rule.sum-t1» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1240 : ¬(T2Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic48 _ _ _ fact604 («conditional_rule.sum-t2» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1241 : ¬(TotallyDisconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic48 _ _ _ fact635 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1242 : ¬(TotallySeparatedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic48 _ _ _ fact637 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1243 : ¬(T25Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic48 _ _ _ fact639 («conditional_rule.sum-urysohn» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1244 : WeaklyLocallyCompactSpace Unit :=
  propLogic4 _ _ fact1195 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact1245 : WeaklyLocallyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic139 _ _ _ fact1244 fact642 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1246 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1247 : Nonempty (WithTopology (ℕ) ⊤) := by
  have h2176 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2176
  have h2175 : Nonempty (WithTopology (ℕ) ⊤) := (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2176
    exact (inferInstance))
  exact h2175
theorem fact1248 : CompletelyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (WithTopology (ℕ) ⊤)) :=
  have _h2177 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  propLogic39 _ _ _ fact1246 fact709 («conditional_rule.product-indiscrete-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1249 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1246 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact1250 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1249 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1251 : CompletelyRegularSpace ((OnePoint (WithDiscreteTopology ℝ)) × (WithTopology (ℕ) ⊤)) :=
  propLogic33 _ _ _ fact711 fact1250 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1252 : SecondCountableTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1253 : LindelofSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1252 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (WithTopology (ℕ) ⊤)))
theorem fact1254 : LindelofSpace ((OnePoint (WithDiscreteTopology ℝ)) × (WithTopology (ℕ) ⊤)) :=
  propLogic113 _ _ _ _ _ fact708 fact1253 («conditional_rule.product-lindelof-compact-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1255 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1256 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1250 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1257 : NormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (WithTopology (ℕ) ⊤)) :=
  propLogic141 _ _ _ _ _ _ _ _ _ _ _ fact730 fact719 fact1255 fact1256 fact1252 («conditional_rule.product-normal-compact-regular-second-countable» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1258 : ¬(PerfectlyNormalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (WithTopology (ℕ) ⊤))) :=
  have _h2196 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  propLogic41 _ _ fact726 («conditional_rule.product-perfectly-normal-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1259 : RegularSpace ((OnePoint (WithDiscreteTopology ℝ)) × (WithTopology (ℕ) ⊤)) :=
  propLogic33 _ _ _ fact733 fact1256 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1260 : ¬(TopologicalSpace.SeparableSpace ((OnePoint (WithDiscreteTopology ℝ)) × (WithTopology (ℕ) ⊤))) :=
  have _h2201 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  propLogic41 _ _ fact735 («conditional_rule.product-separable-first-factor» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1261 : SigmaCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1255 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1262 : SigmaCompactSpace ((OnePoint (WithDiscreteTopology ℝ)) × (WithTopology (ℕ) ⊤)) :=
  propLogic33 _ _ _ fact724 fact1261 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1263 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h2210 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h2210
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h2210
    exact (not_subsingleton X))
theorem fact1264 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic12 _ _ _ fact1246 fact1263 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1265 : ¬(T0Space ((OnePoint (WithDiscreteTopology ℝ)) × (WithTopology (ℕ) ⊤))) :=
  have _h2212 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition722
  have _h2213 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  propLogic64 _ _ _ fact1264 («conditional_rule.product-t0» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1266 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic8 _ _ fact1264 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact1267 : ¬(T1Space ((OnePoint (WithDiscreteTopology ℝ)) × (WithTopology (ℕ) ⊤))) :=
  have _h2218 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition722
  have _h2219 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  propLogic64 _ _ _ fact1266 («conditional_rule.product-t1» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1268 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1246 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1269 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact1270 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic24 _ _ _ fact1269 fact1263 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1271 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic22 _ _ _ fact1268 fact1270 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1272 : ¬(T2Space ((OnePoint (WithDiscreteTopology ℝ)) × (WithTopology (ℕ) ⊤))) :=
  have _h2228 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition722
  have _h2229 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  propLogic64 _ _ _ fact1271 («conditional_rule.product-t2» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1273 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1246 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1274 : ¬(Finite (WithTopology (ℕ) ⊤)) := TopologyByExample.BasicSeparation.indiscreteNat_not_finite
theorem fact1275 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic21 _ _ _ fact1255 fact1274 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithTopology (ℕ) ⊤)))
theorem fact1276 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic12 _ _ _ fact1273 fact1275 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1277 : ¬(TotallyDisconnectedSpace ((OnePoint (WithDiscreteTopology ℝ)) × (WithTopology (ℕ) ⊤))) :=
  have _h2238 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition722
  have _h2239 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  propLogic64 _ _ _ fact1276 («conditional_rule.product-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1278 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic8 _ _ fact1271 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1279 : ¬(TotallySeparatedSpace ((OnePoint (WithDiscreteTopology ℝ)) × (WithTopology (ℕ) ⊤))) :=
  have _h2244 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition722
  have _h2245 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  propLogic64 _ _ _ fact1278 («conditional_rule.product-totally-separated» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1280 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic8 _ _ fact1271 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1281 : ¬(T25Space ((OnePoint (WithDiscreteTopology ℝ)) × (WithTopology (ℕ) ⊤))) :=
  have _h2250 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition722
  have _h2251 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  propLogic64 _ _ _ fact1280 («conditional_rule.product-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1282 : ZeroDimensionalSpace ((OnePoint (WithDiscreteTopology ℝ)) × (WithTopology (ℕ) ⊤)) :=
  propLogic33 _ _ _ fact710 fact1249 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (OnePoint (WithDiscreteTopology ℝ))) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1283 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1284 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic26 _ _ fact1283 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1285 : Nonempty (ℕ → TopologyByExample.OmegaOne) := by
  have h2259 : Nonempty (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h2259
theorem fact1286 : ¬(CompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2258 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  have _h2260 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1285
  propLogic64 _ _ _ fact1284 («conditional_rule.product-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1287 : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePower.not_completelyNormalSpace
theorem fact1288 : ¬(CompletelyNormalSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2263 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  propLogic41 _ _ fact1287 («conditional_rule.product-completely-normal-second-factor» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1289 : TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne := TopologyByExample.PointGames.omegaOne.2
theorem fact1290 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1289 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1291 : CompletelyRegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic29 _ _ fact1290 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1292 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic33 _ _ _ fact1250 fact1291 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1293 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
theorem fact1294 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1295 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1294 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1296 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2277 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h2274 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic16 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact1293 fact1295 h2277
    exact h2274
theorem fact1297 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic29 _ _ fact1296 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1298 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1297 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1299 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic113 _ _ _ _ _ fact1255 fact1298 («conditional_rule.product-countably-compact-compact-factor» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1300 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OmegaOne.bddAbove_of_countable
theorem fact1301 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1300 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1302 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ fact1301 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1303 : ¬(LindelofSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2286 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  propLogic41 _ _ fact1302 («conditional_rule.product-lindelof-second-factor» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1304 : NormalSpace (ℕ → TopologyByExample.OmegaOne) := TopologyByExample.OmegaOnePower.instNormalSpace
theorem fact1305 : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1298 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1306 : NormalSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic142 _ _ _ _ _ _ _ _ _ _ _ fact1255 fact1256 fact1252 fact1304 fact1305 («conditional_rule.product-normal-compact-regular-second-countable» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1307 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact1290 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1308 : RegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic29 _ _ fact1307 («conditional_rule.countable-power-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1309 : RegularSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic33 _ _ _ fact1256 fact1308 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1310 : SeqCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic13 _ _ _ fact1255 fact1269 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1311 : SeqCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic33 _ _ _ fact1310 fact1297 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1312 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic107 _ _ fact1283 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1313 : ¬(SigmaCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2305 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  have _h2306 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1285
  propLogic64 _ _ _ fact1312 («conditional_rule.product-sigma-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1314 : ¬(T0Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2309 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  have _h2310 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1285
  propLogic66 _ _ _ fact1264 («conditional_rule.product-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1315 : ¬(T1Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2313 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  have _h2314 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1285
  propLogic66 _ _ _ fact1266 («conditional_rule.product-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1316 : ¬(T2Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2317 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  have _h2318 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1285
  propLogic66 _ _ _ fact1271 («conditional_rule.product-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1317 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2321 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  have _h2322 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1285
  propLogic66 _ _ _ fact1276 («conditional_rule.product-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1318 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2325 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  have _h2326 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1285
  propLogic66 _ _ _ fact1278 («conditional_rule.product-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1319 : ¬(T25Space ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2329 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  have _h2330 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1285
  propLogic66 _ _ _ fact1280 («conditional_rule.product-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1320 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic107 _ _ fact1283 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1321 : ¬(WeaklyLocallyCompactSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2335 : Nonempty (WithTopology (ℕ) ⊤) := condition1247
  have _h2336 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1285
  propLogic64 _ _ _ fact1320 («conditional_rule.product-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1322 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2342 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h2341 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1293 h2342
    exact h2341
theorem fact1323 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1324 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1322 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1325 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic13 _ _ _ fact1323 fact1324 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1326 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1327 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic57 _ _ _ _ fact1322 fact1325 fact1326 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1328 : ZeroDimensionalSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic29 _ _ fact1327 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1329 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) × (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic33 _ _ _ fact1249 fact1328 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (WithTopology (ℕ) ⊤)) (Y := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1330 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact1331 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic143 _ _ fact1330 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1332 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact1333 : CompletelyRegularSpace ℝ :=
  propLogic4 _ _ fact1332 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact1334 : CompletelyRegularSpace (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact1333 fact1333 («conditional_rule.sum-completely-regular» (X := (ℝ)) (Y := (ℝ)))
theorem fact1335 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact1336 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic6 _ _ _ fact1335 fact1330 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact1337 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact1336 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact1338 : ¬(CountablyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic143 _ _ fact1337 («conditional_rule.sum-countably-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1339 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact1340 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact1339 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact1341 : FirstCountableTopology ℝ :=
  propLogic0 _ _ fact1340 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact1342 : FirstCountableTopology (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact1341 fact1341 («conditional_rule.sum-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact1343 : LindelofSpace ℝ :=
  propLogic0 _ _ fact1340 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact1344 : LindelofSpace (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact1343 fact1343 («conditional_rule.sum-lindelof» (X := (ℝ)) (Y := (ℝ)))
theorem fact1345 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact1346 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact1345 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact1347 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact1346 fact1346 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
theorem fact1348 : RegularSpace ℝ :=
  propLogic4 _ _ fact1333 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact1349 : RegularSpace (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact1348 fact1348 («conditional_rule.sum-regular» (X := (ℝ)) (Y := (ℝ)))
theorem fact1350 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact1351 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic4 _ _ fact1350 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact1352 : ¬(SeqCompactSpace ℝ) :=
  propLogic25 _ _ _ fact1351 fact1330 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℝ)))
theorem fact1353 : ¬(SeqCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic143 _ _ fact1352 («conditional_rule.sum-sequentially-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1354 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact1355 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact1354 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact1356 : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact1355 fact1355 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1357 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact1358 : T2Space ℝ :=
  propLogic4 _ _ fact1357 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact1359 : T1Space ℝ :=
  propLogic0 _ _ fact1358 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact1360 : T0Space ℝ :=
  propLogic0 _ _ fact1359 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact1361 : T0Space (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact1360 fact1360 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℝ)))
theorem fact1362 : T1Space (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact1359 fact1359 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
theorem fact1363 : T2Space (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact1358 fact1358 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℝ)))
theorem fact1364 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic4 _ _ fact1351 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact1365 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic0 _ _ fact1364 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact1366 : T25Space ℝ :=
  propLogic4 _ _ fact1365 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact1367 : T25Space (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact1366 fact1366 («conditional_rule.sum-urysohn» (X := (ℝ)) (Y := (ℝ)))
theorem fact1368 : WeaklyLocallyCompactSpace ℝ :=
  propLogic4 _ _ fact1354 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact1369 : WeaklyLocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic144 _ _ fact1368 fact1368 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1370 : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1371 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem fact1372 : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic2 _ _ _ fact1370 fact1371 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1373 : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem fact1374 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1375 : T1Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1370 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1376 : R0Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1375 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1377 : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic33 _ _ _ fact1374 fact1376 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1378 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
theorem fact1379 : ¬(CountablyCompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1378 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1380 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_scatteredSpace
theorem fact1381 : ¬(DiscreteTopology TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1380 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1382 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1383 : ¬(FirstCountableTopology TopologyByExample.RudinDowker.Space) :=
  propLogic145 _ _ _ _ fact1382 fact1375 fact1381 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1384 : TopologyByExample.PseudonormalSpace TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact1374 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1385 : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic11 _ _ _ fact1375 fact1384 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1386 : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogic13 _ _ _ fact1382 fact1385 (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1387 : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogic8 _ _ fact1373 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1388 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic2 _ _ _ fact1386 fact1387 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1389 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogic9 _ _ _ fact1382 fact1375 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1390 : T0Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1375 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1391 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic4 _ _ fact1389 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1392 : T25Space TopologyByExample.RudinDowker.Space :=
  propLogic16 _ _ _ fact1390 fact1385 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1393 : ¬(CompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ _ fact962 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1394 : ¬(CompletelyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ _ fact964 («conditional_rule.sum-completely-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1395 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic56 _ _ _ _ fact939 fact959 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact1396 : CompletelyRegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic67 _ _ _ fact1395 fact969 («conditional_rule.sum-completely-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1397 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic27 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem fact1398 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact1397 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1399 : CountablyCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic67 _ _ _ fact1398 fact973 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1400 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic81 _ _ _ fact940 fact946 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
theorem fact1401 : ¬(FirstCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic66 _ _ _ fact1400 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1402 : ¬(LindelofSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ _ fact982 («conditional_rule.sum-lindelof» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1403 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
theorem fact1404 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic80 _ _ _ fact929 fact935 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1405 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h2470 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h2467 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic16 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact1403 fact1404 h2470
    exact h2467
theorem fact1406 : LocallyConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic67 _ _ _ fact1405 fact986 («conditional_rule.sum-locally-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1407 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact1408 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic14 _ _ _ fact1404 fact1407 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1409 : ¬(LocallyPathConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic66 _ _ _ fact1408 («conditional_rule.sum-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1410 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic41 _ _ fact943 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact1411 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact1410 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1412 : ¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic66 _ _ _ fact1411 («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1413 : ¬(NormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ _ fact963 («conditional_rule.sum-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1414 : ¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic66 _ _ _ fact1410 («conditional_rule.sum-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1415 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic56 _ _ _ _ fact939 fact959 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact1416 : RegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic67 _ _ _ fact1415 fact998 («conditional_rule.sum-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1417 : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic41 _ _ fact952 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)))
theorem fact1418 : ¬(SecondCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic66 _ _ _ fact1417 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1419 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic83 _ _ fact951 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
theorem fact1420 : ¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic66 _ _ _ fact1419 («conditional_rule.sum-separable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1421 : ¬(SeqCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ _ fact1001 («conditional_rule.sum-sequentially-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1422 : ¬(SigmaCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic64 _ _ _ fact1002 («conditional_rule.sum-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1423 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic58 _ _ fact955 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact1424 : T0Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic67 _ _ _ fact1423 fact1004 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1425 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic58 _ _ fact940 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact1426 : T1Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic67 _ _ _ fact1425 fact1005 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1427 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic59 _ _ _ fact939 fact959 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact1428 : T2Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic67 _ _ _ fact1427 fact1006 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1429 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic61 _ _ _ fact939 fact959 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1430 : T25Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic67 _ _ _ fact1429 fact1016 («conditional_rule.sum-urysohn» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1431 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1432 : CompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1397 fact1431 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1433 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1434 : ¬(CompletelyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic64 _ _ _ fact1433 («conditional_rule.sum-completely-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1435 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1436 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1435 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1437 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic8 _ _ fact1433 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1438 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic19 _ _ _ fact1436 fact1437 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1439 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact1438 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1440 : ¬(CompletelyRegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic64 _ _ _ fact1439 («conditional_rule.sum-completely-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1441 : Nonempty (OnePoint TopologyByExample.LongRay) := by
  have h2533 : Nonempty (OnePoint TopologyByExample.LongRay) := inferInstance
  exact h2533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1442 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2535 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2535
theorem fact1443 : ¬(PreconnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  have _h2534 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1441
  have _h2536 : Nonempty TopologyByExample.PosetTwoZeros := condition1442
  propLogic28 _ («conditional_rule.sum-not-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1444 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1431 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1445 : CountablyCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1398 fact1444 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1446 : ¬(FirstCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic66 _ _ _ fact1400 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1447 : SigmaCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact1397 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1448 : LindelofSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic0 _ _ fact1447 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1449 : LindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1435 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1450 : LindelofSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1448 fact1449 («conditional_rule.sum-lindelof» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1451 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1452 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1451 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1453 : LocallyConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1405 fact1452 («conditional_rule.sum-locally-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1454 : ¬(LocallyPathConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic66 _ _ _ fact1408 («conditional_rule.sum-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1455 : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic56 _ _ _ _ fact939 fact959 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem fact1456 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1457 : NormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1455 fact1456 («conditional_rule.sum-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1458 : ¬(TopologyByExample.PathPreconnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  have _h2563 : Nonempty (OnePoint TopologyByExample.LongRay) := condition1441
  have _h2564 : Nonempty TopologyByExample.PosetTwoZeros := condition1442
  propLogic28 _ («conditional_rule.sum-not-path-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1459 : ¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic66 _ _ _ fact1410 («conditional_rule.sum-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1460 : ¬(RegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic64 _ _ _ fact1438 («conditional_rule.sum-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1461 : ¬(SecondCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic66 _ _ _ fact1417 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1462 : ¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic66 _ _ _ fact1419 («conditional_rule.sum-separable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1463 : SeqCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic84 _ _ fact938 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.LongRay)))
theorem fact1464 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact1465 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic13 _ _ _ fact1431 fact1464 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1466 : SeqCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1463 fact1465 («conditional_rule.sum-sequentially-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1467 : SigmaCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1431 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1468 : SigmaCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1447 fact1467 («conditional_rule.sum-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1469 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic4 _ _ fact1397 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1470 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1431 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1471 : WeaklyLocallyCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1469 fact1470 («conditional_rule.sum-weakly-locally-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1472 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1473 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic64 _ _ _ fact1472 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1474 : ¬(CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic43 _ _ _ fact1473 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1475 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact988 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1476 : ¬(CompletelyNormalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic43 _ _ _ fact1475 («conditional_rule.sum-completely-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1477 : TopologyByExample.HasGenericPoint (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h2603 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h2603
    exact (TopologyByExample.ClosedRayTopologies.hasGenericPoint h_has_top))
theorem fact1478 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact1477 (fun _ ↦ «conditional_rule.has-generic-point-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1479 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact1480 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1479 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1481 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic12 _ _ _ fact1478 fact1480 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1482 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1481 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1483 : ¬(CompletelyRegularSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic38 _ _ _ fact1482 («conditional_rule.sum-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1484 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := by
  have h2612 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h2613 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2612
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h2613
  have h2611 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2612
    let h_nonempty := h2613
    exact (inferInstance))
  exact h2611
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1485 : Nonempty ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) := by
  have h2616 : Nonempty TopologyByExample.ContinuumCube := condition961
  let : Nonempty TopologyByExample.ContinuumCube := h2616
  have h2615 : Nonempty ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) := inferInstance
  exact h2615
theorem fact1486 : ¬(PreconnectedSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  have _h2614 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition1484
  have _h2617 : Nonempty ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) := condition1485
  propLogic28 _ («conditional_rule.sum-not-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1487 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h2622 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2622
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact1488 : CountablyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact1487 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1489 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact965 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1490 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1491 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1490 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1492 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact1489 fact1491 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1493 : CountablyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic90 _ _ _ fact1488 fact1492 («conditional_rule.sum-countably-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1494 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact1488 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1495 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact1489 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1496 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1491 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1497 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact1495 fact1496 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1498 : TopologyByExample.CountablyParacompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic90 _ _ _ fact1494 fact1497 («conditional_rule.sum-countably-paracompact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1499 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact977 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1500 : ¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic43 _ _ _ fact1499 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1501 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongLine) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded (fun hs ↦ (TopologyByExample.LongLine.bddAbove_bddBelow_of_countable hs).1)
theorem fact1502 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact1501 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1503 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic64 _ _ _ fact1502 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1504 : ¬(LindelofSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic43 _ _ _ fact1503 («conditional_rule.sum-lindelof» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1505 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1506 : LocallyPathConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact1505 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1507 : LocallyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact1506 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1508 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1509 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1508 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1510 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1509 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1511 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact985 fact1510 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1512 : LocallyConnectedSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic90 _ _ _ fact1507 fact1511 («conditional_rule.sum-locally-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1513 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact984 fact1509 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1514 : LocallyPathConnectedSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic90 _ _ _ fact1506 fact1513 («conditional_rule.sum-locally-path-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1515 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact1516 : CompletelyNormalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact1515 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1517 : NormalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact1516 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1518 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic9 _ _ _ fact965 fact966 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1519 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1520 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2679 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2678 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1519 h2679
    exact h2678
theorem fact1521 : NormalSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1520 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1522 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact1518 fact1521 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1523 : NormalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic90 _ _ _ fact1517 fact1522 («conditional_rule.sum-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1524 : ¬(TopologyByExample.PathPreconnectedSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  have _h2684 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition1484
  have _h2685 : Nonempty ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) := condition1485
  propLogic28 _ («conditional_rule.sum-not-path-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1525 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1526 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact1527 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic8 _ _ fact1526 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1528 : ¬(R0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ _ fact1525 fact1527 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1529 : ¬(PerfectlyNormalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1528 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1530 : ¬(PerfectlyNormalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic38 _ _ _ fact1529 («conditional_rule.sum-perfectly-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1531 : ¬(RegularSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic38 _ _ _ fact1481 («conditional_rule.sum-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1532 : ¬(TopologyByExample.CountableSpread TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_countableSpread
theorem fact1533 : ¬(HereditarilyLindelofSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ fact1532 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-spread» (X := (TopologyByExample.ContinuumCube)))
theorem fact1534 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ fact1533 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1535 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact1534 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1536 : ¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic43 _ _ _ fact1535 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1537 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact1538 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic8 _ _ fact1537 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact1539 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic64 _ _ _ fact1538 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1540 : ¬(TopologicalSpace.SeparableSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic43 _ _ _ fact1539 («conditional_rule.sum-separable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1541 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact1007 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1542 : ¬(SeqCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic43 _ _ _ fact1541 («conditional_rule.sum-sequentially-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1543 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic8 _ _ fact1502 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1544 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic64 _ _ _ fact1543 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1545 : ¬(SigmaCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic43 _ _ _ fact1544 («conditional_rule.sum-sigma-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1546 : WeaklyLocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact1487 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1547 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1548 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact996 fact1547 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1549 : WeaklyLocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic90 _ _ _ fact1546 fact1548 («conditional_rule.sum-weakly-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1550 : TopologyByExample.EmbedsInWGroup TopologyByExample.LongLine := TopologyByExample.PointGames.longLine.2
theorem fact1551 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1550 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1552 : CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact968 fact1551 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1553 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact990 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1554 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact989 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1555 : RegularSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1551 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1556 : RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact997 fact1555 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1557 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2744 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h2743 : T2Space TopologyByExample.LongLine := propLogic4 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1519 h2744
    exact h2743
theorem fact1558 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact1557 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1559 : T0Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact1558 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1560 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact1003 fact1559 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1561 : T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact974 fact1558 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1562 : T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact966 fact1557 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1563 : T25Space TopologyByExample.LongLine :=
  propLogic16 _ _ _ fact1559 fact1555 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1564 : T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact1015 fact1563 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1565 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1566 : CompletelyRegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic0 _ _ fact1565 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1567 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic90 _ _ _ fact1250 fact1566 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1568 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1255 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1569 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1570 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1569 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1571 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic90 _ _ _ fact1568 fact1570 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1572 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact1246 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1573 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1572 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact1574 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1575 : NormalSpace TopologyByExample.StoneCechRemainder :=
  propLogic9 _ _ _ fact1569 fact1574 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1576 : NormalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic90 _ _ _ fact1573 fact1575 («conditional_rule.sum-normal» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1577 : RegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1566 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1578 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic90 _ _ _ fact1256 fact1577 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1579 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem fact1580 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic8 _ _ fact1579 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1581 : ¬(TopologicalSpace.SeparableSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic43 _ _ _ fact1580 («conditional_rule.sum-separable» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1582 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem fact1583 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic43 _ _ _ fact1582 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1584 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic38 _ _ _ fact1264 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1585 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic38 _ _ _ fact1266 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1586 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic38 _ _ _ fact1271 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1587 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic38 _ _ _ fact1276 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1588 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic38 _ _ _ fact1278 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1589 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder))) :=
  propLogic38 _ _ _ fact1280 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1590 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (TopologyByExample.StoneCechRemainder)) :=
  propLogic90 _ _ _ fact1249 fact1565 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (TopologyByExample.StoneCechRemainder)))
theorem fact1591 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact1592 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic8 _ _ fact1591 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1593 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact1592 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1594 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic38 _ _ _ fact1593 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1595 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact1596 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact1595 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1597 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1598 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1599 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic39 _ _ _ fact1597 fact1598 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1600 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic90 _ _ _ fact1596 fact1599 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1601 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic38 _ _ _ fact1591 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1602 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact1603 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact1602 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1604 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic29 _ _ fact100 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1605 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic44 _ _ _ fact1597 fact1604 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1606 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic90 _ _ _ fact1603 fact1605 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1607 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic26 _ _ fact101 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1608 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic75 _ _ _ fact1597 fact1607 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1609 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic43 _ _ _ fact1608 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1610 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact1611 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic29 _ _ fact108 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1612 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic44 _ _ _ fact1597 fact1611 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1613 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic90 _ _ _ fact1610 fact1612 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1614 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic38 _ _ _ fact1592 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1615 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic73 _ _ fact1597 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1616 : ¬(T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic43 _ _ _ fact1615 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1617 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic8 _ _ fact1615 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1618 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))) :=
  propLogic43 _ _ _ fact1617 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1619 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact1620 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1621 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic44 _ _ _ fact1597 fact1620 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1622 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic90 _ _ _ fact1619 fact1621 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))))
theorem fact1623 : ¬(CompactSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic66 _ _ _ fact1472 («conditional_rule.sum-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1624 : ¬(CompletelyNormalSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic64 _ _ _ fact1433 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1625 : ¬(CompletelyRegularSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic64 _ _ _ fact1439 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1626 : CountablyCompactSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1491 fact1444 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1627 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1444 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1628 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1496 fact1627 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1629 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact1630 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1631 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1630 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1632 : FirstCountableTopology ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1629 fact1631 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1633 : ¬(LindelofSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic66 _ _ _ fact1502 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1634 : LocallyConnectedSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1510 fact1452 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1635 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1630 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1636 : LocallyPathConnectedSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1509 fact1635 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1637 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact1638 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact1637 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact1639 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic66 _ _ _ fact1638 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1640 : NormalSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1521 fact1456 («conditional_rule.sum-normal» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1641 : ¬(PerfectlyNormalSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic66 _ _ _ fact1637 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1642 : ¬(RegularSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic64 _ _ _ fact1438 («conditional_rule.sum-regular» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1643 : ¬(SecondCountableTopology TopologyByExample.LongLine) :=
  propLogic1 _ _ fact1538 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongLine)))
theorem fact1644 : ¬(SecondCountableTopology ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic66 _ _ _ fact1643 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1645 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic66 _ _ _ fact1538 («conditional_rule.sum-separable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1646 : SeqCompactSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1490 fact1465 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1647 : ¬(SigmaCompactSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic66 _ _ _ fact1543 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1648 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1464 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1649 : T0Space ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic67 _ _ _ fact1559 fact1648 («conditional_rule.sum-t0» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1650 : TopologyByExample.ArtinianSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.artinian
theorem fact1651 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact1652 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic12 _ _ _ fact1650 fact1651 (fun _ _ ↦ «conditional_rule.artinian-t1-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1653 : ¬(T1Space ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic64 _ _ _ fact1652 («conditional_rule.sum-t1» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1654 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic8 _ _ fact1652 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1655 : ¬(T2Space ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic64 _ _ _ fact1654 («conditional_rule.sum-t2» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1656 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic8 _ _ fact1654 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1657 : ¬(T25Space ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic64 _ _ _ fact1656 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1658 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic46 _ _ fact75 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1659 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic29 _ _ fact77 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1660 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic0 _ _ fact1659 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1661 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic93 _ _ fact81 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1662 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1663 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic0 _ _ fact1662 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1664 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic26 _ _ fact85 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1665 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic29 _ _ fact89 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1666 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1667 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic29 _ _ fact84 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1668 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1669 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic46 _ _ fact101 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1670 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact107 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1671 : T2Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact103 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1672 : SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact83 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1673 : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic146 _ _ _ _ fact1670 fact1671 fact1672 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1674 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic94 _ _ _ fact104 fact86 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1675 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic29 _ _ fact108 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1676 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic26 _ _ fact109 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1677 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic26 _ _ fact74 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1678 : T0Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic93 _ _ fact111 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1679 : T1Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic93 _ _ fact93 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1680 : T25Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic93 _ _ fact114 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1681 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic95 _ _ fact75 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1682 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
theorem fact1683 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
theorem fact1684 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic2 _ _ _ fact1682 fact1683 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1685 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic46 _ _ fact1684 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1686 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic1 _ _ fact1683 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1687 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic46 _ _ fact1686 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1688 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1689 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact1688 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))))
theorem fact1690 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
theorem fact1691 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic0 _ _ fact1690 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1692 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic29 _ _ fact1691 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1693 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
theorem fact1694 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic26 _ _ fact1693 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1695 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
theorem fact1696 : RegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic33 _ _ _ fact1682 fact1695 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1697 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic15 _ _ _ fact1696 fact1683 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1698 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic26 _ _ fact1697 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1699 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
theorem fact1700 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic6 _ _ _ fact1695 fact1693 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1701 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic2 _ _ _ fact1699 fact1700 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1702 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic46 _ _ fact1701 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1703 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic8 _ _ fact1701 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1704 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic46 _ _ fact1703 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1705 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic46 _ _ fact1683 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1706 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic26 _ _ fact1700 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1707 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic8 _ _ fact1693 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1708 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic46 _ _ fact1707 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1709 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
theorem fact1710 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic29 _ _ fact1709 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1711 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic29 _ _ fact1690 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1712 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic8 _ _ fact1697 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1713 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic26 _ _ fact1712 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1714 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
theorem fact1715 : T0Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact1714 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1716 : T0Space (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic93 _ _ fact1715 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1717 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan))) :=
  propLogic95 _ _ fact1684 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact1718 : CompletelyRegularSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1719 : RegularSpace TopologyByExample.LongLexicographicProduct :=
  propLogic4 _ _ fact1718 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1720 : ¬(NormalSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_normalSpace
theorem fact1721 : ¬(ParacompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic10 _ _ _ fact1719 fact1720 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1722 : ¬(CompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic1 _ _ fact1721 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1723 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic46 _ _ fact1722 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1724 : ¬(CompletelyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic1 _ _ fact1720 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1725 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic46 _ _ fact1724 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1726 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic93 _ _ fact1718 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1727 : SeqCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instSeqCompactSpace
theorem fact1728 : CountablyCompactSpace TopologyByExample.LongLexicographicProduct :=
  propLogic0 _ _ fact1727 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1729 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic29 _ _ fact1728 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1730 : ¬(FirstCountableTopology TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_firstCountableTopology
theorem fact1731 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic26 _ _ fact1730 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1732 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic27 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1733 : ¬(LindelofSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic15 _ _ _ fact1719 fact1720 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1734 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic26 _ _ fact1733 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1735 : LocallyConnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1736 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic4 _ _ fact1735 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1737 : PreconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1738 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1739 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_biconnectedSpace
theorem fact1740 : ¬(Subsingleton TopologyByExample.LongLexicographicProduct) :=
  propLogic8 _ _ fact1739 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1741 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic15 _ _ _ fact1738 fact1740 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1742 : ¬(LocallyPathConnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic14 _ _ _ fact1737 fact1741 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1743 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic46 _ _ fact1742 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1744 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic46 _ _ fact1720 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1745 : WeaklyLocallyCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instWeaklyLocallyCompactSpace
theorem fact1746 : ¬(PerfectlyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic6 _ _ _ fact1745 fact1730 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1747 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic26 _ _ fact1746 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1748 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic4 _ _ fact1719 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1749 : ¬(SecondCountableTopology TopologyByExample.LongLexicographicProduct) :=
  propLogic8 _ _ fact1730 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1750 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic46 _ _ fact1749 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1751 : ¬(∀ S : Set (Set TopologyByExample.LongLexicographicProduct), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLexicographicProduct.not_countableChainCondition
theorem fact1752 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic8 _ _ fact1751 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1753 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic26 _ _ fact1752 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1754 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic29 _ _ fact1727 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1755 : ¬(SigmaCompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic8 _ _ fact1733 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1756 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic26 _ _ fact1755 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1757 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogic95 _ _ fact1722 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.LongLexicographicProduct)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1758 : Nonempty TopologyByExample.LongLexicographicProduct := by
  have h3077 : Nonempty TopologyByExample.LongLexicographicProduct := inferInstance
  exact h3077
theorem fact1759 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  have _h3078 : Nonempty TopologyByExample.LongLexicographicProduct := condition1758
  propLogic28 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1760 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ fact962 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1761 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ fact964 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1762 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic93 _ _ fact969 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1763 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ _ fact973 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1764 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic26 _ _ fact978 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1765 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic27 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1766 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic26 _ _ fact982 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1767 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact986 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1768 : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic84 _ _ fact987 («conditional_rule.uniform-cone-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1769 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ fact991 («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1770 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ fact963 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1771 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic26 _ _ fact995 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1772 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact998 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1773 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic46 _ _ fact999 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1774 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic26 _ _ fact1000 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1775 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic26 _ _ fact1001 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1776 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic26 _ _ fact1002 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1777 : T0Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic93 _ _ fact1004 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1778 : T1Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic93 _ _ fact1005 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1779 : T2Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact1006 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1780 : T25Space (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic93 _ _ fact1016 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1781 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic95 _ _ fact962 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1782 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := by
  have h3125 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  exact h3125
theorem fact1783 : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h3126 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition1782
  propLogic28 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1784 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1593 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1785 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic46 _ _ fact1784 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1786 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1787 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic66 _ _ _ fact1786 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1788 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic46 _ _ fact1787 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1789 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact1790 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact1791 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic18 _ _ _ fact1789 fact1790 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1792 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic8 _ _ fact1791 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1793 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact1792 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact1794 : ¬(CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1793 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1795 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic95 _ _ fact1794 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1796 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1797 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1796 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1798 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic67 _ _ _ fact1797 fact1596 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1799 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic29 _ _ fact1798 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1800 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1801 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact1802 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic67 _ _ _ fact1800 fact1801 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1803 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic29 _ _ fact1802 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1804 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1591 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1805 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic26 _ _ fact1804 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1806 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1807 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic67 _ _ _ fact1806 fact1603 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1808 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic4 _ _ fact1807 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1809 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1810 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic66 _ _ _ fact1809 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1811 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic46 _ _ fact1810 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1812 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic8 _ _ fact1786 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1813 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1812 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1814 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic66 _ _ _ fact1813 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1815 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic46 _ _ fact1814 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1816 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1817 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic9 _ _ _ fact1796 fact1816 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1818 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact1819 : NormalSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact1818 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact1820 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic67 _ _ _ fact1817 fact1819 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1821 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1797 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1822 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact1596 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1823 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic67 _ _ _ fact1821 fact1822 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1824 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic94 _ _ _ fact1820 fact1823 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1825 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic66 _ _ _ fact1812 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1826 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic26 _ _ fact1825 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1827 : ¬(RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1792 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1828 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic46 _ _ fact1827 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1829 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1830 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1829 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1831 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic66 _ _ _ fact1830 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1832 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic46 _ _ fact1831 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1833 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic66 _ _ _ fact1829 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1834 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic26 _ _ fact1833 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1835 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1800 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1836 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1835 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1837 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic16 _ _ _ fact1836 fact1797 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1838 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic67 _ _ _ fact1837 fact1595 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1839 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic29 _ _ fact1838 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1840 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1592 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1841 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic26 _ _ fact1840 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1842 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1816 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1843 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1842 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1844 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic67 _ _ _ fact1843 fact1789 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1845 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic93 _ _ fact1844 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1846 : ¬(T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1790 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1847 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic95 _ _ fact1846 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1848 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic8 _ _ fact1790 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1849 : ¬(T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1848 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1850 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic46 _ _ fact1849 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1851 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic8 _ _ fact1848 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1852 : ¬(T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic64 _ _ _ fact1851 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1853 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic95 _ _ fact1852 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1854 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic95 _ _ fact1784 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1855 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic66 _ _ _ fact1593 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1856 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1855 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1857 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic46 _ _ fact1856 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1858 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic38 _ _ _ fact988 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1859 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic46 _ _ fact1858 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1860 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic66 _ _ _ fact1793 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1861 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1860 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1862 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic95 _ _ fact1861 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1863 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1864 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic67 _ _ _ fact1596 fact1863 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1865 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic90 _ _ _ fact1489 fact1864 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1866 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic29 _ _ fact1865 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1867 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic38 _ _ _ fact977 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1868 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic26 _ _ fact1867 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1869 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic66 _ _ _ fact1591 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1870 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1869 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1871 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic26 _ _ fact1870 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1872 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1873 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ _ fact1872 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1874 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic67 _ _ _ fact1603 fact1873 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1875 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic90 _ _ _ fact985 fact1874 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1876 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic4 _ _ fact1875 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1877 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h3297 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3297
  (by
    let X := ℕ
    let h_infinite := h3297
    exact (inferInstance))
theorem fact1878 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h3299 : Countable ℕ := inferInstance
  let : Countable ℕ := h3299
  have h3300 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3300
  (by
    let X := ℕ
    let h_countable := h3299
    let h_infinite := h3300
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1879 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic14 _ _ _ fact1877 fact1878 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1880 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic26 _ _ fact1879 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1881 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic64 _ _ _ fact1880 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1882 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1881 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1883 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic46 _ _ fact1882 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1884 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic38 _ _ _ fact990 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1885 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic46 _ _ fact1884 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1886 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1887 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic67 _ _ _ fact1819 fact1886 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1888 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic90 _ _ _ fact1518 fact1887 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1889 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1890 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic67 _ _ _ fact1822 fact1889 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1891 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic90 _ _ _ fact1495 fact1890 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1892 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic94 _ _ _ fact1888 fact1891 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1893 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic38 _ _ _ fact989 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1894 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic26 _ _ fact1893 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1895 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic66 _ _ _ fact1792 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1896 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1895 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1897 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic46 _ _ fact1896 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1898 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic38 _ _ _ fact1534 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1899 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic46 _ _ fact1898 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1900 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact1901 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1902 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ _ fact1901 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1903 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic67 _ _ _ fact1610 fact1902 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1904 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic90 _ _ _ fact1900 fact1903 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1905 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic29 _ _ fact1904 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1906 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic38 _ _ _ fact1007 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1907 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic26 _ _ fact1906 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1908 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic66 _ _ _ fact1592 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1909 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1908 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1910 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic26 _ _ fact1909 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1911 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1912 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact1911 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1913 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic29 _ _ fact1912 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1914 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic67 _ _ _ fact1789 fact1913 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1915 : T0Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic90 _ _ _ fact1003 fact1914 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1916 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic93 _ _ fact1915 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1917 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic66 _ _ _ fact1790 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1918 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1917 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1919 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic95 _ _ fact1918 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1920 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic66 _ _ _ fact1848 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1921 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1920 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1922 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic46 _ _ fact1921 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1923 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic66 _ _ _ fact1851 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1924 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic43 _ _ _ fact1923 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1925 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic95 _ _ fact1924 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1926 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic95 _ _ fact1856 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1927 : ZeroDimensionalSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instZeroDimensionalSpace
theorem fact1928 : T0Space TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instT0Space
theorem fact1929 : TotallySeparatedSpace TopologyByExample.VaughanSpace :=
  propLogic11 _ _ _ fact1927 fact1928 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.VaughanSpace)))
theorem fact1930 : T2Space TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1929 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1931 : ¬(NormalSpace TopologyByExample.VaughanSpace) := TopologyByExample.VaughanSpace.not_normalSpace
theorem fact1932 : ¬(CompactSpace TopologyByExample.VaughanSpace) :=
  propLogic2 _ _ _ fact1930 fact1931 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1933 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic41 _ _ fact1932 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1934 : ¬(CompletelyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1931 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1935 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic41 _ _ fact1934 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1936 : CompletelyRegularSpace TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1927 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1937 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic124 _ _ fact1936 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1938 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1939 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic0 _ _ fact1938 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))))
theorem fact1940 : ∀ s : Set TopologyByExample.VaughanSpace, s.Countable → IsCompact (closure s) := fun _ hs ↦ TopologyByExample.VaughanSpace.isCompact_closure_of_countable hs
theorem fact1941 : CountablyCompactSpace TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1940 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.VaughanSpace)) (h1 := h1))
theorem fact1942 : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic58 _ _ fact1941 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1943 : FirstCountableTopology TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instFirstCountableTopology
theorem fact1944 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic58 _ _ fact1943 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1945 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic27 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.VaughanSpace)))
theorem fact1946 : RegularSpace TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1936 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1947 : ¬(LindelofSpace TopologyByExample.VaughanSpace) :=
  propLogic15 _ _ _ fact1946 fact1931 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1948 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic83 _ _ fact1947 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1949 : ¬(PerfectlyNormalSpace TopologyByExample.VaughanSpace) :=
  propLogic8 _ _ fact1934 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1950 : ¬(LocallyConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic2 _ _ _ fact1927 fact1949 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1951 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic41 _ _ fact1950 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1952 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic41 _ _ fact1931 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1953 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic83 _ _ fact1949 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1954 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic0 _ _ fact1946 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.VaughanSpace)))
theorem fact1955 : ¬(∀ S : Set (Set TopologyByExample.VaughanSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.VaughanSpace.not_countableChainCondition
theorem fact1956 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.VaughanSpace) :=
  propLogic8 _ _ fact1955 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.VaughanSpace)))
theorem fact1957 : ¬(SecondCountableTopology TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1956 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1958 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic41 _ _ fact1957 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.VaughanSpace)))
theorem fact1959 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic83 _ _ fact1956 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.VaughanSpace)))
theorem fact1960 : FrechetUrysohnSpace TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1943 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1961 : SequentialSpace TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1960 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VaughanSpace)))
theorem fact1962 : SeqCompactSpace TopologyByExample.VaughanSpace :=
  propLogic16 _ _ _ fact1961 fact1941 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1963 : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic58 _ _ fact1962 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1964 : ¬(SigmaCompactSpace TopologyByExample.VaughanSpace) :=
  propLogic8 _ _ fact1947 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.VaughanSpace)))
theorem fact1965 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic83 _ _ fact1964 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1966 : T0Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic124 _ _ fact1928 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.VaughanSpace)))
theorem fact1967 : T1Space TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1930 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1968 : T1Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic124 _ _ fact1967 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.VaughanSpace)))
theorem fact1969 : T2Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic0 _ _ fact1930 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.VaughanSpace)))
theorem fact1970 : T25Space TopologyByExample.VaughanSpace :=
  propLogic4 _ _ fact1929 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1971 : T25Space (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace)) :=
  propLogic124 _ _ fact1970 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.VaughanSpace)))
theorem fact1972 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.VaughanSpace))) :=
  propLogic95 _ _ fact1932 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.VaughanSpace)))
theorem fact1973 : TotallyDisconnectedSpace TopologyByExample.VaughanSpace :=
  propLogic0 _ _ fact1929 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1974 : ¬(TopologyByExample.FullyT4Space TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1931 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.VaughanSpace)))
theorem fact1975 : ¬(DiscreteTopology TopologyByExample.VaughanSpace) :=
  propLogic1 _ _ fact1974 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.VaughanSpace)))
theorem fact1976 : ¬(PreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic2 _ _ _ fact1973 fact1975 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.VaughanSpace)))
theorem fact1977 : ¬(LocallyPathConnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic8 _ _ fact1950 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1978 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.VaughanSpace) :=
  propLogic8 _ _ fact1976 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.VaughanSpace)))
theorem fact1979 : WeaklyLocallyCompactSpace TopologyByExample.VaughanSpace := TopologyByExample.VaughanSpace.instWeaklyLocallyCompactSpace
theorem fact1980 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1981 : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic147 _ _ _ _ _ fact979 fact1597 fact965 fact1980 («conditional_rule.wedge-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1982 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic148 _ _ _ _ _ fact979 fact1597 fact988 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1983 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3488 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition94
  propLogic28 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1984 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic149 _ _ _ _ _ fact979 fact1597 fact1983 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1985 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic147 _ _ _ _ _ fact979 fact1597 fact1489 fact1598 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1986 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic148 _ _ _ _ _ fact979 fact1597 fact977 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1987 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact965 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1988 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1987 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1989 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1990 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic150 _ _ _ _ _ fact979 fact1597 fact1988 fact1989 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1991 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic150 _ _ _ _ _ fact979 fact1597 fact985 fact1604 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1992 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic151 _ _ _ _ _ fact979 fact1597 fact1607 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1993 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic152 _ _ _ _ _ fact979 fact1597 fact990 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1994 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1995 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic150 _ _ _ _ _ fact979 fact1597 fact1518 fact1994 («conditional_rule.wedge-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1996 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic152 _ _ _ _ _ fact979 fact1597 fact989 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1997 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3517 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition94
  propLogic28 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1998 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic151 _ _ _ _ _ fact979 fact1597 fact1997 («conditional_rule.wedge-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1999 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic152 _ _ _ _ _ fact979 fact1597 fact1534 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2000 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic150 _ _ _ _ _ fact979 fact1597 fact1900 fact1611 («conditional_rule.wedge-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2001 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic152 _ _ _ _ _ fact979 fact1597 fact1007 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2002 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2003 : SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic150 _ _ _ _ _ fact979 fact1597 fact1987 fact2002 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2004 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic29 _ _ fact111 («conditional_rule.open-extension-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2005 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic150 _ _ _ _ _ fact979 fact1597 fact1003 fact2004 («conditional_rule.wedge-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2006 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3536 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition94
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2007 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic151 _ _ _ _ _ fact979 fact1597 fact2006 («conditional_rule.wedge-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2008 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3541 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition94
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2009 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic151 _ _ _ _ _ fact979 fact1597 fact2008 («conditional_rule.wedge-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2010 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3546 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition94
  propLogic28 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2011 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic151 _ _ _ _ _ fact979 fact1597 fact2010 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2012 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic150 _ _ _ _ _ fact979 fact1597 fact996 fact1620 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared02
