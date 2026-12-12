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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedDiameter
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.DoubleOriginPlane
public import TopologyByExample.Spaces.DoubledDiscreteReals
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FiniteSupportSequences
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.IndiscreteSums
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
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
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DeletedDiscArcs
import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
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
public import TopologyByExample.Theorems.DoubleOriginPlaneArcs
public import TopologyByExample.Theorems.DoubledCircleArcs
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.EuclideanEmbedding
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
import TopologyByExample.Theorems.FixedPointProperty
import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MADLabelled
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalRayArcs
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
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
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
public import TopologyByExample.Theorems.SpecializationPairs
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TriageBatch8Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 01).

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
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Shared01
open TopologyByExample.Slices.OtherProperties.Witnesses.Core
theorem fact0 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
theorem fact1 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact2 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact3 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact4 : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact5 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact6 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact7 : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic23 _ _ _ fact5 fact6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact8 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact9 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact10 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact11 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact12 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact13 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact14 : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact15 : FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact14 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact16 : TopologyByExample.SubmetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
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
  propLogic9 _ _ fact10 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact24 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact25 : NormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic41 _ _ _ fact1 fact24 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact26 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic9 _ _ fact0 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact27 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic10 _ _ _ fact18 fact26 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact28 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact29 : SequentialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact15 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact30 : SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic11 _ _ _ fact29 fact9 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact31 : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact32 : T0Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact19 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact33 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic31 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact34 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic9 _ _ fact33 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact35 : T25Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact36 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic98 _ _ _ _ fact13 fact19 fact12 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact37 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact38 : ¬(Finite ℕ) :=
  have h63 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h63
  (by
    let X := ℕ
    let h_infinite := h63
    exact (Infinite.not_finite))
theorem fact39 : ¬(CompactSpace ℕ) :=
  propLogic17 _ _ _ fact37 fact38 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact40 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic18 _ _ fact39 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact41 : ZeroDimensionalSpace ℕ :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact42 : CompletelyRegularSpace ℕ :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact43 : CompletelyRegularSpace (ℕ → ℕ) :=
  propLogic19 _ _ fact42 («conditional_rule.countable-power-completely-regular» (X := (ℕ)))
theorem fact44 : ¬(Subsingleton ℕ) :=
  propLogic9 _ _ fact38 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact45 : ¬(PreconnectedSpace ℕ) :=
  propLogic17 _ _ _ fact37 fact44 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact46 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic18 _ _ fact45 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact47 : Countable ℕ :=
  have h82 : Countable ℕ := inferInstance
  let : Countable ℕ := h82
  (by
    let X := ℕ
    let h_countable := h82
    exact (inferInstance))
theorem fact48 : LindelofSpace ℕ :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact49 : ¬(CountablyCompactSpace ℕ) :=
  propLogic8 _ _ _ fact48 fact39 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact50 : ¬(CountablyCompactSpace (ℕ → ℕ)) :=
  propLogic20 _ _ fact49 («conditional_rule.countable-power-countably-compact» (X := (ℕ)))
theorem fact51 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic27 _ _ fact44 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact52 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact53 : SecondCountableTopology ℕ :=
  propLogic5 _ _ fact52 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact54 : FirstCountableTopology ℕ :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact55 : FirstCountableTopology (ℕ → ℕ) :=
  propLogic19 _ _ fact54 («conditional_rule.countable-power-first-countable» (X := (ℕ)))
theorem fact56 : TopologyByExample.DoorSpace ℕ :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition57 : Nonempty ℕ := by
  have h99 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h99
  have h98 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h99
    exact (inferInstance))
  exact h98
theorem fact58 : TopologyByExample.HasClosedPoint ℕ :=
  have _h100 : Nonempty ℕ := condition57
  propLogic5 _ _ fact56 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (ℕ)))
theorem fact59 : TopologyByExample.HasClosedPoint (ℕ → ℕ) :=
  propLogic28 _ _ fact58 («conditional_rule.countable-power-has-closed-point» (X := (ℕ)))
theorem fact60 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic19 _ _ fact53 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact61 : LindelofSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact62 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic21 _ _ _ fact45 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact63 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic9 _ _ fact45 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact64 : ¬(LocallyPathConnectedSpace (ℕ → ℕ)) :=
  propLogic22 _ _ _ fact63 («conditional_rule.countable-power-locally-path-connected» (X := (ℕ)))
theorem fact65 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact66 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic19 _ _ fact65 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact67 : ParacompactSpace (ℕ → ℕ) :=
  propLogic5 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → ℕ)))
theorem fact68 : T2Space ℕ :=
  propLogic5 _ _ fact65 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact69 : T2Space (ℕ → ℕ) :=
  propLogic19 _ _ fact68 («conditional_rule.countable-power-t2» (X := (ℕ)))
theorem fact70 : NormalSpace (ℕ → ℕ) :=
  propLogic23 _ _ _ fact67 fact69 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℕ → ℕ)))
theorem fact71 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic18 _ _ fact63 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem fact72 : RegularSpace ℕ :=
  propLogic5 _ _ fact65 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact73 : RegularSpace (ℕ → ℕ) :=
  propLogic19 _ _ fact72 («conditional_rule.countable-power-regular» (X := (ℕ)))
theorem fact74 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact75 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic19 _ _ fact74 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact76 : ¬(SeqCompactSpace ℕ) :=
  propLogic25 _ _ _ fact65 fact39 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact77 : ¬(SeqCompactSpace (ℕ → ℕ)) :=
  propLogic18 _ _ fact76 («conditional_rule.countable-power-sequentially-compact» (X := (ℕ)))
theorem fact78 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic26 _ _ fact39 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact79 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact80 : T0Space ℕ :=
  propLogic5 _ _ fact79 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact81 : T0Space (ℕ → ℕ) :=
  propLogic19 _ _ fact80 («conditional_rule.countable-power-t0» (X := (ℕ)))
theorem fact82 : T1Space ℕ :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact83 : T1Space (ℕ → ℕ) :=
  propLogic19 _ _ fact82 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact84 : TotallySeparatedSpace ℕ :=
  propLogic6 _ _ _ fact41 fact80 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact85 : TotallyDisconnectedSpace ℕ :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact86 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic19 _ _ fact85 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact87 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic19 _ _ fact84 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
theorem fact88 : T25Space ℕ :=
  propLogic11 _ _ _ fact80 fact72 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact89 : T25Space (ℕ → ℕ) :=
  propLogic19 _ _ fact88 («conditional_rule.countable-power-urysohn» (X := (ℕ)))
theorem fact90 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic26 _ _ fact39 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
theorem fact91 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic19 _ _ fact41 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact92 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact93 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact92 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact94 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic18 _ _ fact93 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.Butterfly)))
theorem fact95 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic32 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact96 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact97 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact98 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact99 : ¬(PreirreducibleSpace TopologyByExample.Butterfly) :=
  propLogic4 _ _ _ fact96 fact98 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact100 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact101 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic18 _ _ fact100 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.Butterfly)))
theorem fact102 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic10 _ _ _ fact95 fact101 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition103 : Nonempty TopologyByExample.Butterfly := by
  have h185 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h185
theorem fact104 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h186 : Nonempty TopologyByExample.Butterfly := condition103
  propLogic33 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.Butterfly)))
theorem fact105 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact106 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic32 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact107 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact108 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact109 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact110 : ¬(CountablyCompactSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ _ fact109 fact93 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Butterfly)))
theorem fact111 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic18 _ _ fact110 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact112 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact113 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic19 _ _ fact112 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.Butterfly)))
theorem fact114 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact115 : IsGδ (Set.diagonal TopologyByExample.Butterfly) :=
  propLogic0 _ _ fact114 (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.Butterfly)))
theorem fact116 : ∀ x : TopologyByExample.Butterfly, IsGδ ({x} : Set TopologyByExample.Butterfly) :=
  propLogic5 _ _ fact115 (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.Butterfly)) (h1 := h1))
theorem fact117 : T1Space TopologyByExample.Butterfly :=
  propLogic5 _ _ fact116 (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.Butterfly)) (h1 := h1))
theorem fact118 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h209 : Nonempty TopologyByExample.Butterfly := condition103
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact119 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic5 _ _ fact118 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact120 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic19 _ _ fact109 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact121 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic32 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact122 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact123 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h220 : Nonempty TopologyByExample.Butterfly := condition103
  propLogic33 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.Butterfly)))
theorem fact124 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact125 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic5 _ _ fact95 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact126 : R0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact127 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic24 _ _ _ fact126 fact98 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact128 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic18 _ _ fact127 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact129 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic14 _ _ _ fact125 fact128 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact130 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h234 : Nonempty TopologyByExample.Butterfly := condition103
  propLogic33 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact131 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic18 _ _ fact97 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact132 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic32 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.Butterfly)))
theorem fact133 : ¬(SeqCompactSpace TopologyByExample.Butterfly) :=
  propLogic9 _ _ fact110 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact134 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic18 _ _ fact133 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.Butterfly)))
theorem fact135 : SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic19 _ _ fact108 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.Butterfly)))
theorem fact136 : T0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact137 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic19 _ _ fact136 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.Butterfly)))
theorem fact138 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h251 : Nonempty TopologyByExample.Butterfly := condition103
  propLogic33 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.Butterfly)))
theorem fact139 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h254 : Nonempty TopologyByExample.Butterfly := condition103
  propLogic33 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact140 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h257 : Nonempty TopologyByExample.Butterfly := condition103
  propLogic33 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.Butterfly)))
theorem fact141 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic9 _ _ fact123 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact142 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic18 _ _ fact92 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact143 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h264 : Nonempty TopologyByExample.Butterfly := condition103
  propLogic33 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.Butterfly)))
theorem fact144 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
theorem fact145 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
theorem fact146 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
theorem fact147 : RegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic5 _ _ fact146 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact148 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic5 _ _ fact145 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact149 : CompletelyRegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic23 _ _ _ fact147 fact148 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact150 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
theorem fact151 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact152 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic5 _ _ fact145 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact153 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
theorem fact154 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact155 : TopologyByExample.EuclideanEmbeddable TopologyByExample.ClosedInfiniteBroom := TopologyByExample.EuclideanEmbeddable.planar
theorem fact156 : FirstCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact157 : FrechetUrysohnSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic5 _ _ fact156 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact158 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic5 _ _ fact146 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact159 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition160 : Nonempty TopologyByExample.ClosedInfiniteBroom := by
  have h287 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  exact h287
theorem fact161 : TopologyByExample.HasClosedPoint TopologyByExample.ClosedInfiniteBroom :=
  have _h288 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition160
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact162 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic9 _ _ fact153 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact163 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic1 _ _ fact162 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact164 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic5 _ _ fact144 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact165 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic5 _ _ fact155 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact166 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic5 _ _ fact165 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact167 : SequentialSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic5 _ _ fact157 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact168 : SeqCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic11 _ _ _ fact167 fact152 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact169 : SigmaCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic5 _ _ fact145 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact170 : T0Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact159 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact171 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic31 _ _ _ fact151 fact154 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact172 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic9 _ _ fact171 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact173 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic31 _ _ _ fact151 fact163 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact174 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact175 : ¬(TopologyByExample.ArcConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.OrdinalRayArcs.closedRay.1
theorem fact176 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h316 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h316
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact177 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact178 : CompletelyNormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact179 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact177 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact180 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact179 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact181 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h328 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h328
  have h329 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h328
    let h_countable_bounded := h329
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact182 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact181 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact183 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact182 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact184 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic10 _ _ _ fact180 fact183 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact185 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact177 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact186 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact187 : PreconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact186 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact188 : CountablyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact189 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact188 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact190 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact191 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact174 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact192 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition193 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h348 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h349 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h348
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h349
  have h347 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h348
    let h_nonempty := h349
    exact (inferInstance))
  exact h347
theorem fact194 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have _h350 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition193
  propLogic41 _ _ _ fact176 fact192 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact195 : SigmaCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact196 : LindelofSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact197 : LocallyPathConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact174 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact198 : LocallyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact199 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact190 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact200 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact199 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact201 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact200 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact202 : NormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact178 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact203 : ¬(R0Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic14 _ _ _ fact192 fact199 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact204 : ¬(PerfectlyNormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact203 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact205 : ¬(RegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact203 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact206 : SeqCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic41 _ _ _ fact176 fact185 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact207 : ¬(TotallyDisconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact199 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact208 : ¬(TotallySeparatedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact200 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact209 : ¬(T25Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact200 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact210 : WeaklyLocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact211 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact184 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact212 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact213 : BaireSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
theorem fact214 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h388 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h388
  (by
    let X := ℝ
    let h_uncountable := h388
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact215 : ¬(TopologyByExample.ClosedRetracts (TopologyByExample.CocountableTopology ℝ)) :=
  have h390 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h390
  (by
    let X := ℝ
    let h_uncountable := h390
    exact (TopologyByExample.CocountableTopology.not_closedRetracts))
theorem fact216 : ¬(TopologyByExample.CoverGames.SigmaRelative (TopologyByExample.CocountableTopology ℝ)) :=
  have h394 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h394
  (by
    let X := ℝ
    let h_uncountable := h394
    exact (TopologyByExample.CoverGames.not_sigma_cocountable))
theorem fact217 : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.sigma-compact-implies-sigma-relatively-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact218 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact217 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact219 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact220 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h401 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h401
  (by
    let X := ℝ
    let h_uncountable := h401
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact221 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic5 _ _ fact220 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact222 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition223 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h407 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h407
  have h406 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h407
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h406
theorem fact224 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have _h408 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition223
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact225 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic24 _ _ _ fact224 fact218 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact226 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic14 _ _ _ fact221 fact225 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact227 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact228 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact229 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ fact214 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact230 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic17 _ _ _ fact221 fact229 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact231 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ _ fact228 fact230 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact232 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact233 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact234 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic8 _ _ _ fact233 fact218 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact235 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ fact219 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact236 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic41 _ _ _ fact212 fact222 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact237 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic8 _ _ _ fact236 fact235 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact238 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact237 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact239 : ¬(∀ x : (TopologyByExample.CocountableTopology ℝ), IsGδ ({x} : Set (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic99 _ _ _ _ fact213 fact220 fact229 (fun _ _ h3 ↦ «conditional_rule.baire-hyperconnected-gdelta-points-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)) (h3 := h3))
theorem fact240 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic5 _ _ fact220 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact241 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic5 _ _ fact236 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact242 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic8 _ _ _ fact241 fact235 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact243 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h444 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h444
  (by
    let X := ℝ
    let h_uncountable := h444
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact244 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic35 _ _ _ fact233 fact243 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact245 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic10 _ _ _ fact241 fact229 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact246 : ¬(PerfectlyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic7 _ _ _ fact222 fact239 (fun _ _ ↦ «conditional_rule.perfectly-normal-t1-implies-gdelta-points» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact247 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ fact215 (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact248 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ fact247 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact249 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic17 _ _ _ fact228 fact248 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact250 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact251 : ¬(TotallyDisconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic25 _ _ _ fact240 fact235 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact252 : ¬(TotallySeparatedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ fact247 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact253 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic31 _ _ _ fact233 fact217 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact254 : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic16 _ _ _ fact228 fact252 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact255 : Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne = Cardinal.aleph 1 := TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
theorem fact256 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
theorem fact257 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact256 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact258 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact259 : R0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic0 _ _ fact258 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact260 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_semiregularSpace
theorem fact261 : ¬(RegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact262 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact261 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact263 : ¬(NormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic7 _ _ _ fact259 fact262 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact264 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact263 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact265 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
theorem fact266 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic3 _ _ _ fact265 fact258 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact267 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
theorem fact268 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact269 : ¬(PreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ _ fact266 fact268 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact270 : ¬(Countable TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic79 _ _ fact255 (fun h1 ↦ «conditional_rule.cardinality-aleph-one-implies-uncountable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)) (h1 := h1))
theorem fact271 : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
theorem fact272 : CountablyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic0 _ _ fact271 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact273 : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact274 : ¬(LindelofSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic24 _ _ _ fact272 fact257 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact275 : ¬(LocallyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic7 _ _ _ fact266 fact268 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact276 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic9 _ _ fact275 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact277 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact261 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact278 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic9 _ _ fact269 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact279 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic9 _ _ fact264 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact280 : ¬(SecondCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic24 _ _ _ fact265 fact270 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact281 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
theorem fact282 : ¬(SigmaCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic9 _ _ fact274 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact283 : T0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic0 _ _ fact258 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact284 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.weaklyLocallyCompactSpace
theorem fact285 : ¬(T2Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic7 _ _ _ fact284 fact261 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact286 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic9 _ _ fact285 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact287 : ¬(T25Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic9 _ _ fact285 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact288 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic9 _ _ fact262 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact289 : CompactSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.compactSpace
theorem fact290 : CompletelyNormalSpace TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.completelyNormalSpace
theorem fact291 : T2Space TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.t2Space
theorem fact292 : TopologyByExample.RealcompactSpace TopologyByExample.ConcentricCircles :=
  propLogic41 _ _ _ fact289 fact291 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact293 : CompletelyRegularSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact292 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConcentricCircles)))
theorem fact294 : ¬(PreconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_preconnectedSpace
theorem fact295 : ¬(∀ S : Set (Set TopologyByExample.ConcentricCircles), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ConcentricCircles.not_countableChainCondition
theorem fact296 : CountablyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic5 _ _ fact289 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact297 : ¬(TopologyByExample.DyadicSpace TopologyByExample.ConcentricCircles) :=
  propLogic9 _ _ fact295 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.ConcentricCircles)))
theorem fact298 : FirstCountableTopology TopologyByExample.ConcentricCircles := TopologyByExample.ConcentricCircles.firstCountableTopology
theorem fact299 : FrechetUrysohnSpace TopologyByExample.ConcentricCircles :=
  propLogic5 _ _ fact298 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConcentricCircles)))
theorem fact300 : T1Space TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact291 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConcentricCircles)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition301 : Nonempty TopologyByExample.ConcentricCircles := by
  have h527 : Nonempty TopologyByExample.ConcentricCircles := inferInstance
  exact h527
theorem fact302 : TopologyByExample.HasClosedPoint TopologyByExample.ConcentricCircles :=
  have _h528 : Nonempty TopologyByExample.ConcentricCircles := condition301
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConcentricCircles)))
theorem fact303 : ¬(HereditarilyLindelofSpace TopologyByExample.ConcentricCircles) :=
  propLogic9 _ _ fact295 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
theorem fact304 : SigmaCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic5 _ _ fact289 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact305 : LindelofSpace TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact304 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConcentricCircles)))
theorem fact306 : ¬(LocallyConnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_locallyConnectedSpace
theorem fact307 : ¬(LocallyPathConnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic9 _ _ fact306 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact308 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConcentricCircles) :=
  propLogic31 _ _ _ fact289 fact297 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.ConcentricCircles)))
theorem fact309 : NormalSpace TopologyByExample.ConcentricCircles :=
  propLogic5 _ _ fact290 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ConcentricCircles)))
theorem fact310 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic9 _ _ fact294 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact311 : ¬(PerfectlyNormalSpace TopologyByExample.ConcentricCircles) :=
  propLogic25 _ _ _ fact305 fact303 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.ConcentricCircles)))
theorem fact312 : WeaklyLocallyCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic5 _ _ fact289 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact313 : RegularSpace TopologyByExample.ConcentricCircles :=
  propLogic23 _ _ _ fact291 fact312 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConcentricCircles)))
theorem fact314 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConcentricCircles) :=
  propLogic9 _ _ fact295 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ConcentricCircles)))
theorem fact315 : ¬(SecondCountableTopology TopologyByExample.ConcentricCircles) :=
  propLogic1 _ _ fact314 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConcentricCircles)))
theorem fact316 : SequentialSpace TopologyByExample.ConcentricCircles :=
  propLogic5 _ _ fact299 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConcentricCircles)))
theorem fact317 : SeqCompactSpace TopologyByExample.ConcentricCircles :=
  propLogic11 _ _ _ fact316 fact296 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConcentricCircles)))
theorem fact318 : T0Space TopologyByExample.ConcentricCircles :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConcentricCircles)))
theorem fact319 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConcentricCircles) := TopologyByExample.ConcentricCircles.not_totallyPathDisconnectedSpace
theorem fact320 : ¬(TotallyDisconnectedSpace TopologyByExample.ConcentricCircles) :=
  propLogic1 _ _ fact319 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact321 : ¬(TotallySeparatedSpace TopologyByExample.ConcentricCircles) :=
  propLogic9 _ _ fact320 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConcentricCircles)))
theorem fact322 : T25Space TopologyByExample.ConcentricCircles :=
  propLogic11 _ _ _ fact318 fact313 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConcentricCircles)))
theorem fact323 : ¬(ZeroDimensionalSpace TopologyByExample.ConcentricCircles) :=
  propLogic16 _ _ _ fact318 fact321 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ConcentricCircles)))
theorem fact324 : CompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := inferInstance
theorem fact325 : Countable (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.countable
theorem fact326 : T1Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.t1Space
theorem fact327 : CountablyCompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic5 _ _ fact324 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact328 : ¬(FirstCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) := TopologyByExample.ConvergingSequenceNonHausdorff.not_firstCountableTopology
theorem fact329 : ¬(PerfectlyNormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic31 _ _ _ fact327 fact328 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact330 : ¬(NormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic100 _ _ _ _ fact325 fact326 fact329 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact331 : ¬(CompletelyNormalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic1 _ _ fact330 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact332 : HereditarilyLindelofSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic5 _ _ fact325 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact333 : ¬(RegularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic16 _ _ _ fact332 fact329 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact334 : ¬(CompletelyRegularSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic1 _ _ fact333 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact335 : TopologyByExample.ScatteredSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) := TopologyByExample.ConvergingSequenceNonHausdorff.scatteredSpace
theorem fact336 : TotallyDisconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic3 _ _ _ fact335 fact326 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact337 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic9 _ _ fact328 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact338 : ¬(DiscreteTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic1 _ _ fact337 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact339 : ¬(PreconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic4 _ _ _ fact336 fact338 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact340 : IsGδ (Set.diagonal (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic41 _ _ _ fact325 fact326 (fun _ _ ↦ «conditional_rule.countable-t1-implies-gdelta-diagonal» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact341 : ∀ x : (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)), IsGδ ({x} : Set (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic5 _ _ fact340 (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) (h1 := h1))
theorem fact342 : ¬(LocallyConnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic7 _ _ _ fact336 fact338 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact343 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic3 _ _ _ fact325 fact326 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact344 : ¬(LocallyPathConnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic8 _ _ _ fact343 fact338 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact345 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic9 _ _ fact339 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact346 : ¬(SecondCountableTopology (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic9 _ _ fact328 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact347 : TopologicalSpace.SeparableSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic5 _ _ fact325 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact348 : T0Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic0 _ _ fact326 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact349 : WeaklyLocallyCompactSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)) :=
  propLogic5 _ _ fact324 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact350 : ¬(T2Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic101 _ _ _ _ fact349 fact341 fact328 (fun _ _ h3 ↦ «conditional_rule.weakly-locally-compact-t2-gdelta-points-implies-first-countable» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) (h3 := h3))
theorem fact351 : ¬(TotallySeparatedSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic9 _ _ fact350 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact352 : ¬(T25Space (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic9 _ _ fact350 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact353 : ¬(ZeroDimensionalSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))) :=
  propLogic9 _ _ fact334 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))))
theorem fact354 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact355 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic9 _ _ fact354 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact356 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact355 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition357 : Nonempty TopologyByExample.LeftRay := by
  have h624 : Nonempty TopologyByExample.LeftRay := ⟨(⊥ : TopologyByExample.LeftRay)⟩
  exact h624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition358 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h626 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h626
theorem fact359 : ¬(CompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h625 : Nonempty TopologyByExample.LeftRay := condition357
  have _h627 : Nonempty TopologyByExample.PosetTwoZeros := condition358
  propLogic74 _ _ _ fact356 («conditional_rule.product-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact360 : ¬(CompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic18 _ _ fact359 («conditional_rule.countable-power-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact361 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact362 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h632 : Nonempty TopologyByExample.LeftRay := condition357
  propLogic48 _ _ fact361 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact363 : ¬(CompletelyNormalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic20 _ _ fact362 («conditional_rule.countable-power-completely-normal» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact364 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact365 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact366 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic14 _ _ _ fact364 fact365 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact367 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic9 _ _ fact366 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact368 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact367 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact369 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h643 : Nonempty TopologyByExample.LeftRay := condition357
  have _h644 : Nonempty TopologyByExample.PosetTwoZeros := condition358
  propLogic74 _ _ _ fact368 («conditional_rule.product-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact370 : ¬(CompletelyRegularSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic18 _ _ fact369 («conditional_rule.countable-power-completely-regular» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact371 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact372 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact373 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact374 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ _ fact372 fact373 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact375 : SeqCompactSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic23 _ _ _ fact371 fact374 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact376 : SeqCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic19 _ _ fact375 («conditional_rule.countable-power-sequentially-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact377 : CountablyCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic0 _ _ fact376 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))))
theorem fact378 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace
theorem fact379 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact380 : PreirreducibleSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic23 _ _ _ fact378 fact379 (fun _ _ ↦ «conditional_rule.product-hyperconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact381 : PreirreducibleSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic19 _ _ fact380 («conditional_rule.countable-power-hyperconnected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact382 : ExtremallyDisconnected (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic0 _ _ fact381 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))))
theorem fact383 : ¬(LindelofSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h663 : Nonempty TopologyByExample.PosetTwoZeros := condition358
  propLogic48 _ _ fact354 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact384 : ¬(LindelofSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic20 _ _ fact383 («conditional_rule.countable-power-lindelof» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact385 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact386 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact387 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact379 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact388 : LocallyConnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic23 _ _ _ fact386 fact387 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact389 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instPathPreconnectedSpace
theorem fact390 : PreconnectedSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact389 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LeftRay)))
theorem fact391 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact379 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact392 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact391 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact393 : PreconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic23 _ _ _ fact390 fact392 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact394 : LocallyConnectedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic102 _ _ _ fact388 fact393 («conditional_rule.countable-power-locally-connected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact395 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic9 _ _ fact365 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact396 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact395 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact397 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h688 : Nonempty TopologyByExample.LeftRay := condition357
  have _h689 : Nonempty TopologyByExample.PosetTwoZeros := condition358
  propLogic74 _ _ _ fact396 («conditional_rule.product-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact398 : ¬(TopologicalSpace.MetrizableSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic18 _ _ fact397 («conditional_rule.countable-power-metrizable» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact399 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact400 : NormalSpace TopologyByExample.LeftRay :=
  propLogic5 _ _ fact399 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact401 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay :=
  propLogic5 _ _ fact378 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.LeftRay)))
theorem fact402 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ _ fact400 fact401 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LeftRay)))
theorem fact403 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact404 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ _ fact403 fact391 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact405 : TopologyByExample.UltraconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic23 _ _ _ fact402 fact404 (fun _ _ ↦ «conditional_rule.product-ultraconnected.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact406 : TopologyByExample.UltraconnectedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic19 _ _ fact405 («conditional_rule.countable-power-ultraconnected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact407 : NormalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic0 _ _ fact406 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))))
theorem fact408 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact366 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact409 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h710 : Nonempty TopologyByExample.PosetTwoZeros := condition358
  propLogic48 _ _ fact408 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact410 : ¬(PerfectlyNormalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic20 _ _ fact409 («conditional_rule.countable-power-perfectly-normal» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact411 : ¬(RegularSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h715 : Nonempty TopologyByExample.LeftRay := condition357
  have _h716 : Nonempty TopologyByExample.PosetTwoZeros := condition358
  propLogic74 _ _ _ fact367 («conditional_rule.product-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact412 : ¬(RegularSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic18 _ _ fact411 («conditional_rule.countable-power-regular» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact413 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic9 _ _ fact354 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact414 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h723 : Nonempty TopologyByExample.PosetTwoZeros := condition358
  propLogic48 _ _ fact413 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact415 : ¬(SecondCountableTopology (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic18 _ _ fact414 («conditional_rule.countable-power-second-countable» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact416 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact417 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact418 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact417 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact419 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic23 _ _ _ fact416 fact418 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact420 : TopologicalSpace.SeparableSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic19 _ _ fact419 («conditional_rule.countable-power-separable» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact421 : ¬(SigmaCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic26 _ _ fact359 («conditional_rule.countable-power-sigma-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact422 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact373 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact423 : T0Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)) :=
  propLogic23 _ _ _ fact364 fact422 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact424 : T0Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  propLogic19 _ _ fact423 («conditional_rule.countable-power-t0» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact425 : ¬(T1Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h742 : Nonempty TopologyByExample.LeftRay := condition357
  have _h743 : Nonempty TopologyByExample.PosetTwoZeros := condition358
  propLogic74 _ _ _ fact365 («conditional_rule.product-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact426 : ¬(T1Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic18 _ _ fact425 («conditional_rule.countable-power-t1» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact427 : ¬(T2Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h748 : Nonempty TopologyByExample.LeftRay := condition357
  have _h749 : Nonempty TopologyByExample.PosetTwoZeros := condition358
  propLogic74 _ _ _ fact395 («conditional_rule.product-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact428 : ¬(T2Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic18 _ _ fact427 («conditional_rule.countable-power-t2» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact429 : ¬(TotallyDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic9 _ _ fact365 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact430 : ¬(TotallyDisconnectedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h756 : Nonempty TopologyByExample.LeftRay := condition357
  have _h757 : Nonempty TopologyByExample.PosetTwoZeros := condition358
  propLogic74 _ _ _ fact429 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact431 : ¬(TotallyDisconnectedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic18 _ _ fact430 («conditional_rule.countable-power-totally-disconnected» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact432 : ¬(TotallySeparatedSpace TopologyByExample.LeftRay) :=
  propLogic9 _ _ fact395 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact433 : ¬(TotallySeparatedSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h764 : Nonempty TopologyByExample.LeftRay := condition357
  have _h765 : Nonempty TopologyByExample.PosetTwoZeros := condition358
  propLogic74 _ _ _ fact432 («conditional_rule.product-totally-separated» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact434 : ¬(TotallySeparatedSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic18 _ _ fact433 («conditional_rule.countable-power-totally-separated» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact435 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic9 _ _ fact395 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact436 : ¬(T25Space ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h772 : Nonempty TopologyByExample.LeftRay := condition357
  have _h773 : Nonempty TopologyByExample.PosetTwoZeros := condition358
  propLogic74 _ _ _ fact435 («conditional_rule.product-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact437 : ¬(T25Space (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic18 _ _ fact436 («conditional_rule.countable-power-urysohn» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact438 : ¬(WeaklyLocallyCompactSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic26 _ _ fact359 («conditional_rule.countable-power-weakly-locally-compact» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact439 : ¬(ZeroDimensionalSpace TopologyByExample.LeftRay) :=
  propLogic16 _ _ _ fact364 fact432 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LeftRay)))
theorem fact440 : ¬(ZeroDimensionalSpace ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))) :=
  have _h782 : Nonempty TopologyByExample.LeftRay := condition357
  have _h783 : Nonempty TopologyByExample.PosetTwoZeros := condition358
  propLogic74 _ _ _ fact439 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact441 : ¬(ZeroDimensionalSpace (ℕ → ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros)))) :=
  propLogic18 _ _ fact440 («conditional_rule.countable-power-zero-dimensional» (X := ((TopologyByExample.LeftRay) × (TopologyByExample.PosetTwoZeros))))
theorem fact442 : ∃ s : Set TopologyByExample.DeletedDiameter, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.DeletedDiameter.exists_closed_discrete_continuum_le
theorem fact443 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedDiameter) := TopologyByExample.DeletedDiameter.not_pseudocompactSpace
theorem fact444 : ¬(CountablyCompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic1 _ _ fact443 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.DeletedDiameter)))
theorem fact445 : ¬(CompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic1 _ _ fact444 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DeletedDiameter)))
theorem fact446 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.separableSpace
theorem fact447 : ¬(NormalSpace TopologyByExample.DeletedDiameter) :=
  propLogic103 _ _ _ fact446 fact442 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.DeletedDiameter)) (h2 := h2))
theorem fact448 : ¬(CompletelyNormalSpace TopologyByExample.DeletedDiameter) :=
  propLogic1 _ _ fact447 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedDiameter)))
theorem fact449 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedDiameter) := TopologyByExample.DeletedDiameter.not_semiregularSpace
theorem fact450 : ¬(RegularSpace TopologyByExample.DeletedDiameter) :=
  propLogic1 _ _ fact449 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact451 : ¬(CompletelyRegularSpace TopologyByExample.DeletedDiameter) :=
  propLogic1 _ _ fact450 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact452 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.pathPreconnectedSpace
theorem fact453 : PreconnectedSpace TopologyByExample.DeletedDiameter :=
  propLogic0 _ _ fact452 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact454 : ¬(∀ s : Set TopologyByExample.DeletedDiameter, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic79 _ _ fact442 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.DeletedDiameter)) (h1 := h1))
theorem fact455 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic103 _ _ _ fact446 fact442 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.DeletedDiameter)) (h2 := h2))
theorem fact456 : ¬(TopologyByExample.Develop.Developable TopologyByExample.DeletedDiameter) := TopologyByExample.Develop.diameter_not_dev
theorem fact457 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedDiameter) :=
  propLogic9 _ _ fact456 (fun _ ↦ «conditional_rule.metrizable-implies-developable» (X := (TopologyByExample.DeletedDiameter)))
theorem fact458 : ¬(DiscreteTopology TopologyByExample.DeletedDiameter) :=
  propLogic1 _ _ fact457 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DeletedDiameter)))
theorem fact459 : FirstCountableTopology TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.firstCountableTopology
theorem fact460 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.submetrizableSpace
theorem fact461 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedDiameter :=
  propLogic0 _ _ fact460 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedDiameter)))
theorem fact462 : ¬(LindelofSpace TopologyByExample.DeletedDiameter) :=
  propLogic9 _ _ fact454 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.DeletedDiameter)))
theorem fact463 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedDiameter := TopologyByExample.DeletedDiameter.locallyArcConnectedSpace
theorem fact464 : LocallyPathConnectedSpace TopologyByExample.DeletedDiameter :=
  propLogic5 _ _ fact463 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact465 : LocallyConnectedSpace TopologyByExample.DeletedDiameter :=
  propLogic0 _ _ fact464 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact466 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedDiameter) :=
  propLogic9 _ _ fact455 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.DeletedDiameter)))
theorem fact467 : ¬(SecondCountableTopology TopologyByExample.DeletedDiameter) :=
  propLogic9 _ _ fact462 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DeletedDiameter)))
theorem fact468 : TopologyByExample.Develop.Semi TopologyByExample.DeletedDiameter := TopologyByExample.Develop.diameter
theorem fact469 : ¬(SigmaCompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic9 _ _ fact462 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DeletedDiameter)))
theorem fact470 : TopologyByExample.Develop.Symmetrizable TopologyByExample.DeletedDiameter :=
  propLogic5 _ _ fact468 (fun _ ↦ «conditional_rule.semimetrizable-implies-symmetrizable» (X := (TopologyByExample.DeletedDiameter)))
theorem fact471 : T1Space TopologyByExample.DeletedDiameter :=
  propLogic5 _ _ fact470 (fun _ ↦ «conditional_rule.symmetrizable-implies-t1» (X := (TopologyByExample.DeletedDiameter)))
theorem fact472 : T0Space TopologyByExample.DeletedDiameter :=
  propLogic0 _ _ fact471 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedDiameter)))
theorem fact473 : T25Space TopologyByExample.DeletedDiameter :=
  propLogic5 _ _ fact461 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedDiameter)))
theorem fact474 : T2Space TopologyByExample.DeletedDiameter :=
  propLogic0 _ _ fact473 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedDiameter)))
theorem fact475 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedDiameter) :=
  propLogic31 _ _ _ fact453 fact458 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedDiameter)))
theorem fact476 : ¬(TotallySeparatedSpace TopologyByExample.DeletedDiameter) :=
  propLogic9 _ _ fact475 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedDiameter)))
theorem fact477 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedDiameter) :=
  propLogic25 _ _ _ fact474 fact450 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact478 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedDiameter) :=
  propLogic9 _ _ fact451 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DeletedDiameter)))
theorem fact479 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_countablyParacompactSpace
theorem fact480 : ¬(CountablyCompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic1 _ _ fact479 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact481 : ¬(CompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic1 _ _ fact480 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact482 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.submetrizableSpace
theorem fact483 : IsGδ (Set.diagonal TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic0 _ _ fact482 (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact484 : ∀ x : TopologyByExample.DeletedSequenceOfIntervals, IsGδ ({x} : Set TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic5 _ _ fact483 (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.DeletedSequenceOfIntervals)) (h1 := h1))
theorem fact485 : T1Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic5 _ _ fact484 (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.DeletedSequenceOfIntervals)) (h1 := h1))
theorem fact486 : R0Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic0 _ _ fact485 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact487 : SecondCountableTopology TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.instSecondCountableTopology
theorem fact488 : LindelofSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic0 _ _ fact487 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact489 : ¬(ParacompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic9 _ _ fact479 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact490 : ¬(RegularSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic16 _ _ _ fact488 fact489 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact491 : ¬(CompletelyRegularSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic1 _ _ fact490 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact492 : ¬(NormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic7 _ _ _ fact486 fact491 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact493 : ¬(CompletelyNormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact494 : PreconnectedSpace TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.preconnectedSpace
theorem fact495 : FirstCountableTopology TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic0 _ _ fact487 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact496 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic0 _ _ fact482 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition497 : Nonempty TopologyByExample.DeletedSequenceOfIntervals := by
  have h869 : Nonempty TopologyByExample.DeletedSequenceOfIntervals := inferInstance
  exact h869
theorem fact498 : TopologyByExample.HasClosedPoint TopologyByExample.DeletedSequenceOfIntervals :=
  have _h870 : Nonempty TopologyByExample.DeletedSequenceOfIntervals := condition497
  propLogic0 _ _ fact485 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact499 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_pathPreconnectedSpace
theorem fact500 : ¬(IndiscreteTopology TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic1 _ _ fact499 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact501 : ¬(LocallyConnectedSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_locallyConnectedSpace
theorem fact502 : ¬(LocallyPathConnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic9 _ _ fact501 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact503 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic9 _ _ fact479 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact504 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact505 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic5 _ _ fact487 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact506 : ¬(SeqCompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic9 _ _ fact480 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact507 : SigmaCompactSpace TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.instSigmaCompactSpace
theorem fact508 : T0Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic0 _ _ fact485 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact509 : T25Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic5 _ _ fact496 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact510 : T2Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic0 _ _ fact509 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact511 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_totallyPathDisconnectedSpace
theorem fact512 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic1 _ _ fact511 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact513 : ¬(TotallySeparatedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic9 _ _ fact512 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact514 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic25 _ _ _ fact510 fact490 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact515 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic31 _ _ _ fact494 fact500 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact516 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h900 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h899 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic5 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact37 h900
    exact h899
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact517 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h901 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h898 : CompletelyNormalSpace ℕ := propLogic0 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact516 h901
    exact h898
theorem fact518 : TopologyByExample.FullyT4Space ℕ :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact519 : TopologyByExample.CountablyParacompactSpace ℕ :=
  propLogic0 _ _ fact518 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (ℕ)))
theorem fact520 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact521 : LocallyConnectedSpace ℕ :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact522 : LocallyPathConnectedSpace ℕ :=
  propLogic5 _ _ fact520 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact523 : NormalSpace ℕ :=
  propLogic5 _ _ fact518 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact524 : TopologyByExample.PSpace ℕ :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (ℕ)))
theorem fact525 : ParacompactSpace ℕ :=
  propLogic5 _ _ fact65 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact526 : SigmaCompactSpace ℕ :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact527 : TopologyByExample.SigmaLocallyFiniteBase ℕ :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (ℕ)))
theorem fact528 : WeaklyLocallyCompactSpace ℕ :=
  propLogic5 _ _ fact37 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact529 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact530 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h925 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h924 : CompactSpace TopologyByExample.DoubleArrow := propLogic0 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact529 h925
    exact h924
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact531 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h928 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h927 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic5 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact529 h928
    exact h927
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact532 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h929 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h926 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic0 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact531 h929
    exact h926
theorem fact533 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact534 : T2Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact533 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact535 : TopologyByExample.RealcompactSpace TopologyByExample.DoubleArrow :=
  propLogic41 _ _ _ fact530 fact534 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.DoubleArrow)))
theorem fact536 : CompletelyRegularSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact535 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact537 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact538 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact537 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem fact539 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact530 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact540 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact541 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic4 _ _ _ fact537 fact540 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact542 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic1 _ _ fact541 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact543 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact544 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact545 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h945 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h944 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic104 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact530 fact531 fact543 h945
    exact h944
theorem fact546 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact544 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact547 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact533 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact548 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic7 _ _ _ fact547 fact542 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact549 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact547 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact550 : ¬(LocallyPathConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic8 _ _ _ fact549 fact542 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact551 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic41 _ _ _ fact530 fact534 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact552 : T1Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact534 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact553 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic105 _ _ _ _ _ fact545 fact538 fact551 fact552 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact554 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact530 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact555 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic23 _ _ _ fact534 fact554 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact556 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h967 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h966 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic11 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) fact531 fact539 h967
    exact h966
theorem fact557 : SigmaCompactSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact530 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact558 : T0Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact552 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact559 : T25Space TopologyByExample.DoubleArrow :=
  propLogic5 _ _ fact533 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact560 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic78 _ _ _ _ fact534 fact547 fact554 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem fact561 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DoubleOriginPlane) := TopologyByExample.DoubleOriginPlane.not_pseudocompactSpace
theorem fact562 : ¬(CountablyCompactSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic1 _ _ fact561 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact563 : ¬(CompactSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic1 _ _ fact562 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact564 : T2Space TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.t2Space
theorem fact565 : T1Space TopologyByExample.DoubleOriginPlane :=
  propLogic0 _ _ fact564 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact566 : R0Space TopologyByExample.DoubleOriginPlane :=
  propLogic0 _ _ fact565 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact567 : T0Space TopologyByExample.DoubleOriginPlane :=
  propLogic0 _ _ fact565 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact568 : ¬(T25Space TopologyByExample.DoubleOriginPlane) := TopologyByExample.DoubleOriginPlane.not_t25Space
theorem fact569 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic1 _ _ fact568 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact570 : ¬(CompletelyRegularSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic4 _ _ _ fact567 fact569 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact571 : ¬(NormalSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic7 _ _ _ fact566 fact570 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact572 : ¬(CompletelyNormalSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic1 _ _ fact571 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact573 : TopologyByExample.PathPreconnectedSpace TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.pathPreconnectedSpace
theorem fact574 : PreconnectedSpace TopologyByExample.DoubleOriginPlane :=
  propLogic0 _ _ fact573 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact575 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic9 _ _ fact561 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact576 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic15 _ _ _ fact573 fact575 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact577 : ¬(DiscreteTopology TopologyByExample.DoubleOriginPlane) :=
  propLogic1 _ _ fact576 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact578 : SecondCountableTopology TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.secondCountableTopology
theorem fact579 : FirstCountableTopology TopologyByExample.DoubleOriginPlane :=
  propLogic0 _ _ fact578 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DoubleOriginPlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition580 : Nonempty TopologyByExample.DoubleOriginPlane := by
  have h1005 : Nonempty TopologyByExample.DoubleOriginPlane := inferInstance
  exact h1005
theorem fact581 : TopologyByExample.HasClosedPoint TopologyByExample.DoubleOriginPlane :=
  have _h1006 : Nonempty TopologyByExample.DoubleOriginPlane := condition580
  propLogic0 _ _ fact565 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact582 : LindelofSpace TopologyByExample.DoubleOriginPlane :=
  propLogic0 _ _ fact578 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact583 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.locallyArcConnectedSpace
theorem fact584 : LocallyPathConnectedSpace TopologyByExample.DoubleOriginPlane :=
  propLogic5 _ _ fact583 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact585 : LocallyConnectedSpace TopologyByExample.DoubleOriginPlane :=
  propLogic0 _ _ fact584 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact586 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic9 _ _ fact569 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact587 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic1 _ _ fact586 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact588 : ¬(PerfectlyNormalSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic9 _ _ fact572 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact589 : ¬(RegularSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic17 _ _ _ fact567 fact568 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact590 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleOriginPlane :=
  propLogic5 _ _ fact578 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact591 : ¬(SeqCompactSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic9 _ _ fact562 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact592 : SigmaCompactSpace TopologyByExample.DoubleOriginPlane := TopologyByExample.DoubleOriginPlane.sigmaCompactSpace
theorem fact593 : ¬(TotallyDisconnectedSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic31 _ _ _ fact574 fact577 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact594 : ¬(TotallySeparatedSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic1 _ _ fact568 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact595 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic25 _ _ _ fact564 fact589 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleOriginPlane)))
theorem fact596 : ¬(ZeroDimensionalSpace TopologyByExample.DoubleOriginPlane) :=
  propLogic16 _ _ _ fact567 fact594 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DoubleOriginPlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition597 : Nonempty (WithTopology Bool ⊤) := by
  have h1036 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1036
  have h1035 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1036
    exact (inferInstance))
  exact h1035
theorem fact598 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1037 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic20 _ _ fact227 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact599 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1040 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition223
  have _h1041 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic106 _ _ _ fact231 («conditional_rule.product-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact600 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact601 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact600 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact602 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic41 _ _ _ fact232 fact601 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact603 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1049 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic20 _ _ fact238 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact604 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact600 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact605 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact604 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact606 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic41 _ _ _ fact240 fact605 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact607 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1058 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition223
  have _h1059 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic106 _ _ _ fact242 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact608 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1062 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic20 _ _ fact226 («conditional_rule.product-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact609 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1065 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition223
  have _h1066 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic106 _ _ _ fact245 («conditional_rule.product-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact610 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1069 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition223
  have _h1070 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic106 _ _ _ fact249 («conditional_rule.product-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact611 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1073 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic20 _ _ fact250 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact612 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1076 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic20 _ _ fact243 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact613 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1081 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1081
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1081
    exact (not_subsingleton X))
theorem fact614 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic31 _ _ _ fact600 fact613 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact615 : ¬(T0Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1083 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition223
  have _h1084 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic107 _ _ _ fact614 («conditional_rule.product-t0» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact616 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic9 _ _ fact614 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact617 : ¬(T1Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1089 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition223
  have _h1090 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic107 _ _ _ fact616 («conditional_rule.product-t1» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact618 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1093 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition223
  have _h1094 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic106 _ _ _ fact247 («conditional_rule.product-t2» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact619 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1097 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition223
  have _h1098 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic106 _ _ _ fact248 («conditional_rule.product-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact620 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1101 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition223
  have _h1102 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic106 _ _ _ fact253 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact621 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition622 : Nonempty ℝ := by
  have h1105 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1105
theorem fact623 : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1106 : Nonempty ℝ := condition622
  have _h1107 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic84 _ _ _ fact621 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact624 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact625 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact624 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact626 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic11 _ _ _ fact625 fact601 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact627 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact628 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic8 _ _ _ fact627 fact621 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact629 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact628 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact630 : ¬(CountablyCompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1118 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic20 _ _ fact629 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact631 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact632 : SecondCountableTopology ℝ :=
  propLogic5 _ _ fact631 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact633 : LindelofSpace ℝ :=
  propLogic0 _ _ fact632 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact634 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact635 : LindelofSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic108 _ _ _ _ _ fact633 fact634 («conditional_rule.product-lindelof-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact636 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact600 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact637 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact638 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic17 _ _ _ fact637 fact613 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact639 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic24 _ _ _ fact636 fact638 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact640 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact639 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact641 : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1136 : Nonempty ℝ := condition622
  have _h1137 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic34 _ _ _ fact640 («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact642 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic5 _ _ fact632 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact643 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact644 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact643 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
theorem fact645 : TopologicalSpace.SeparableSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic11 _ _ _ fact642 fact644 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact646 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact647 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact646 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact648 : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact634 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact649 : SigmaCompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic11 _ _ _ fact647 fact648 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact650 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1153 : Nonempty ℝ := condition622
  have _h1154 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic34 _ _ _ fact614 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact651 : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1157 : Nonempty ℝ := condition622
  have _h1158 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic34 _ _ _ fact616 («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact652 : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1161 : Nonempty ℝ := condition622
  have _h1162 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic34 _ _ _ fact639 («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact653 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic14 _ _ _ fact600 fact613 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact654 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic31 _ _ _ fact601 fact653 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact655 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1169 : Nonempty ℝ := condition622
  have _h1170 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic34 _ _ _ fact654 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact656 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic9 _ _ fact639 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact657 : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1175 : Nonempty ℝ := condition622
  have _h1176 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic34 _ _ _ fact656 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact658 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic9 _ _ fact639 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact659 : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1181 : Nonempty ℝ := condition622
  have _h1182 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic34 _ _ _ fact658 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact660 : WeaklyLocallyCompactSpace ℝ :=
  propLogic5 _ _ fact646 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact661 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact634 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact662 : WeaklyLocallyCompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic11 _ _ _ fact660 fact661 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact663 : ¬(IndiscreteTopology ℝ) :=
  propLogic9 _ _ fact621 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact664 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic31 _ _ _ fact625 fact663 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact665 : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1195 : Nonempty ℝ := condition622
  have _h1196 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic84 _ _ _ fact664 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact666 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact667 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1202 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1202
  have h1203 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1202
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1203
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1202
    let h_infinite := h1203
    exact (Infinite.not_finite))
theorem fact668 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact666 fact667 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition669 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1206 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1206
  have h1207 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1206
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1207
  have h1205 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1206
    let h_infinite := h1207
    exact (inferInstance))
  exact h1205
theorem fact670 : ¬(CompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1208 : Nonempty (WithDiscreteTopology ℝ) := condition669
  have _h1209 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic74 _ _ _ fact668 («conditional_rule.product-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact671 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact666 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact672 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact671 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact673 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact600 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact674 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact673 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact675 : CompletelyRegularSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic23 _ _ _ fact672 fact674 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact676 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ fact667 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact677 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact666 fact676 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact678 : ¬(PreconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1226 : Nonempty (WithDiscreteTopology ℝ) := condition669
  have _h1227 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic74 _ _ _ fact677 («conditional_rule.product-connected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact679 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact666 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
theorem fact680 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ _ fact679 fact668 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact681 : ¬(CountablyCompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1234 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic48 _ _ fact680 («conditional_rule.product-countably-compact-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact682 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact666 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact683 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact682 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact684 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact643 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact685 : FirstCountableTopology TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic23 _ _ _ fact683 fact684 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact686 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1248 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1248
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1248
    exact (not_countable))
theorem fact687 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic8 _ _ _ fact666 fact686 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
theorem fact688 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ fact687 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (WithDiscreteTopology ℝ)))
theorem fact689 : ¬(LindelofSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1251 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic48 _ _ fact688 («conditional_rule.product-lindelof-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact690 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact666 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact691 : LocallyConnectedSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic23 _ _ _ fact690 fact605 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact692 : TopologyByExample.LocallyArcConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact666 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact693 : LocallyPathConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact692 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact694 : LocallyPathConnectedSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic23 _ _ _ fact693 fact604 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact695 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1264 : Nonempty (WithDiscreteTopology ℝ) := condition669
  have _h1265 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic75 _ _ _ fact640 («conditional_rule.product-metrizable» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact696 : ParacompactSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact682 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (WithDiscreteTopology ℝ)))
theorem fact697 : ParacompactSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic109 _ _ _ fact696 fact634 («conditional_rule.product-paracompact-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact698 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ fact677 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact699 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1274 : Nonempty (WithDiscreteTopology ℝ) := condition669
  have _h1275 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic74 _ _ _ fact698 («conditional_rule.product-path-connected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact700 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact682 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact701 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact674 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact702 : RegularSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic23 _ _ _ fact700 fact701 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact703 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact666 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact704 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic24 _ _ _ fact703 fact686 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact705 : ¬(SecondCountableTopology TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1288 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic48 _ _ fact704 («conditional_rule.product-second-countable-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact706 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic7 _ _ _ fact666 fact686 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact707 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ fact706 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact708 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1295 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic48 _ _ fact707 («conditional_rule.product-separable-first-factor» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact709 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ fact688 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (WithDiscreteTopology ℝ)))
theorem fact710 : ¬(SigmaCompactSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1300 : Nonempty (WithDiscreteTopology ℝ) := condition669
  have _h1301 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic74 _ _ _ fact709 («conditional_rule.product-sigma-compact» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact711 : ¬(T0Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1304 : Nonempty (WithDiscreteTopology ℝ) := condition669
  have _h1305 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic75 _ _ _ fact614 («conditional_rule.product-t0» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact712 : ¬(T1Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1308 : Nonempty (WithDiscreteTopology ℝ) := condition669
  have _h1309 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic75 _ _ _ fact616 («conditional_rule.product-t1» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact713 : ¬(T2Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1312 : Nonempty (WithDiscreteTopology ℝ) := condition669
  have _h1313 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic75 _ _ _ fact639 («conditional_rule.product-t2» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact714 : ¬(TotallyDisconnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1316 : Nonempty (WithDiscreteTopology ℝ) := condition669
  have _h1317 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic75 _ _ _ fact654 («conditional_rule.product-totally-disconnected» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact715 : ¬(TotallySeparatedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1320 : Nonempty (WithDiscreteTopology ℝ) := condition669
  have _h1321 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic75 _ _ _ fact656 («conditional_rule.product-totally-separated» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact716 : ¬(T25Space TopologyByExample.DoubledDiscreteReals.Space) :=
  have _h1324 : Nonempty (WithDiscreteTopology ℝ) := condition669
  have _h1325 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic75 _ _ _ fact658 («conditional_rule.product-urysohn» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact717 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact666 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact718 : WeaklyLocallyCompactSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic23 _ _ _ fact717 fact661 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact719 : ZeroDimensionalSpace TopologyByExample.DoubledDiscreteReals.Space :=
  propLogic23 _ _ _ fact671 fact673 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (WithDiscreteTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact720 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact721 : Finite Bool :=
  have h1337 : Finite Bool := inferInstance
  let : Finite Bool := h1337
  (by
    let X := Bool
    let h_finite := h1337
    exact (inferInstance))
theorem fact722 : CompactSpace Bool :=
  propLogic0 _ _ fact721 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact723 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic110 _ _ _ fact720 fact722 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact724 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact725 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact724 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact726 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact727 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact726 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact728 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic10 _ _ _ fact725 fact727 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact729 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic84 _ _ _ fact728 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition730 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1350 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition731 : Nonempty Bool := by
  have h1353 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1353
  have h1352 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h1353
    exact (inferInstance))
  exact h1352
theorem fact732 : ¬(PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  have _h1351 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition730
  have _h1354 : Nonempty Bool := condition731
  propLogic33 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact733 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact720 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact734 : CountablyCompactSpace Bool :=
  propLogic5 _ _ fact722 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact735 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic110 _ _ _ fact733 fact734 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact736 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact737 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact736 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact738 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact739 : SecondCountableTopology Bool :=
  propLogic5 _ _ fact738 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact740 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact739 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact741 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic110 _ _ _ fact737 fact740 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact742 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact743 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact742 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact744 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have _h1375 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition730
  propLogic41 _ _ _ fact720 fact743 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact745 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic111 _ _ _ fact744 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact746 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact720 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact747 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact746 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact748 : LindelofSpace Bool :=
  propLogic0 _ _ fact739 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Bool)))
theorem fact749 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic110 _ _ _ fact747 fact748 («conditional_rule.sum-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact750 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact736 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact751 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact750 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact752 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact753 : LocallyConnectedSpace Bool :=
  propLogic5 _ _ fact752 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact754 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic110 _ _ _ fact751 fact753 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact755 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic5 _ _ fact752 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact756 : LocallyPathConnectedSpace Bool :=
  propLogic5 _ _ fact755 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact757 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic110 _ _ _ fact750 fact756 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact758 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h1406 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1406
  have h1407 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1406
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1407
  have h1408 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1406
    let h_nontrivial := h1407
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1408
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1406
    let h_nontrivial := h1407
    let h_nonempty := h1408
    exact (inferInstance))
theorem fact759 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact758 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact760 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1411 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1411
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1411
    exact (not_countable))
theorem fact761 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic112 _ _ _ _ _ fact720 fact759 fact737 fact760 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact762 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact761 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact763 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic84 _ _ _ fact762 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact764 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact724 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact765 : TopologyByExample.FullyT4Space Bool :=
  propLogic5 _ _ fact752 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact766 : NormalSpace Bool :=
  propLogic5 _ _ fact765 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact767 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic110 _ _ _ fact764 fact766 («conditional_rule.sum-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact768 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  have _h1424 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition730
  have _h1425 : Nonempty Bool := condition731
  propLogic33 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact769 : ¬(R0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ _ fact724 fact727 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact770 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact769 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact771 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic84 _ _ _ fact770 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact772 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact720 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact773 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic7 _ _ _ fact772 fact728 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact774 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic84 _ _ _ fact773 («conditional_rule.sum-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact775 : TopologyByExample.ScatteredSpace Bool :=
  propLogic5 _ _ fact752 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact776 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic110 _ _ _ fact759 fact775 («conditional_rule.sum-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact777 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic24 _ _ _ fact759 fact760 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact778 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic84 _ _ _ fact777 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact779 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic31 _ _ _ fact758 fact760 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact780 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact779 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact781 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic84 _ _ _ fact780 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact782 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic41 _ _ _ fact720 fact724 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact783 : SeqCompactSpace Bool :=
  propLogic3 _ _ _ fact722 fact775 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact784 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic110 _ _ _ fact782 fact783 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact785 : SigmaCompactSpace Bool :=
  propLogic5 _ _ fact722 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact786 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic110 _ _ _ fact746 fact785 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact787 : T0Space Bool :=
  propLogic5 _ _ fact775 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact788 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic110 _ _ _ fact743 fact787 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact789 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic79 _ _ fact758 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact790 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic31 _ _ _ fact736 fact789 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact791 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic84 _ _ _ fact790 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact792 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic84 _ _ _ fact761 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact793 : TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.OpenExtension.fixedPointProperty))
theorem fact794 : PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact793 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact795 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic31 _ _ _ fact794 fact789 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact796 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic84 _ _ _ fact795 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact797 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact761 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact798 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic84 _ _ _ fact797 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact799 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic9 _ _ fact761 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact800 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic84 _ _ _ fact799 («conditional_rule.sum-urysohn» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact801 : WeaklyLocallyCompactSpace Bool :=
  propLogic5 _ _ fact752 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact802 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic110 _ _ _ fact772 fact801 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact803 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic31 _ _ _ fact794 fact727 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact804 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic84 _ _ _ fact803 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact805 : TopologyByExample.ArcConnectedSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.arcConnectedSpace
theorem fact806 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportSequences)) := TopologyByExample.FiniteSupportSequences.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition807 : Nonempty TopologyByExample.FiniteSupportSequences := by
  have h1499 : Nonempty TopologyByExample.FiniteSupportSequences := inferInstance
  exact h1499
theorem fact808 : ¬(BaireSpace TopologyByExample.FiniteSupportSequences) :=
  have _h1500 : Nonempty TopologyByExample.FiniteSupportSequences := condition807
  propLogic1 _ _ fact806 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact809 : TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.metrizableSpace
theorem fact810 : RegularSpace TopologyByExample.FiniteSupportSequences :=
  propLogic5 _ _ fact809 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact811 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic7 _ _ _ fact810 fact808 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact812 : ¬(CompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic1 _ _ fact811 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact813 : PerfectlyNormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic5 _ _ fact809 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact814 : CompletelyNormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic0 _ _ fact813 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact815 : TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportSequences :=
  propLogic5 _ _ fact805 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact816 : PreconnectedSpace TopologyByExample.FiniteSupportSequences :=
  propLogic0 _ _ fact815 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact817 : FirstCountableTopology TopologyByExample.FiniteSupportSequences :=
  propLogic0 _ _ fact809 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact818 : T2Space TopologyByExample.FiniteSupportSequences :=
  propLogic5 _ _ fact809 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact819 : T1Space TopologyByExample.FiniteSupportSequences :=
  propLogic0 _ _ fact818 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact820 : TopologyByExample.HasClosedPoint TopologyByExample.FiniteSupportSequences :=
  have _h1523 : Nonempty TopologyByExample.FiniteSupportSequences := condition807
  propLogic0 _ _ fact819 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact821 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.FiniteSupportSequences) :=
  propLogic1 _ _ fact806 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact822 : SigmaCompactSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.sigmaCompactSpace
theorem fact823 : LindelofSpace TopologyByExample.FiniteSupportSequences :=
  propLogic0 _ _ fact822 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact824 : ParacompactSpace TopologyByExample.FiniteSupportSequences :=
  propLogic5 _ _ fact809 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact825 : NormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic23 _ _ _ fact824 fact818 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact826 : TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportSequences :=
  propLogic11 _ _ _ fact809 fact823 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact827 : SecondCountableTopology TopologyByExample.FiniteSupportSequences :=
  propLogic41 _ _ _ fact809 fact826 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact828 : ¬(SeqCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic9 _ _ fact811 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact829 : ¬(Subsingleton TopologyByExample.FiniteSupportSequences) :=
  have _h1540 : Nonempty TopologyByExample.FiniteSupportSequences := condition807
  propLogic9 _ _ fact821 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact830 : T0Space TopologyByExample.FiniteSupportSequences :=
  propLogic0 _ _ fact819 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact831 : ¬(TotallyDisconnectedSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic31 _ _ _ fact816 fact829 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact832 : ¬(TotallySeparatedSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic9 _ _ fact831 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact833 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic25 _ _ _ fact810 fact808 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact834 : ¬(ZeroDimensionalSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic16 _ _ _ fact830 fact832 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact835 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo ℝ) :=
  have h1553 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h1553
  (by
    let X := ℝ
    let h_uncountable := h1553
    exact (TopologyByExample.Fortissimo.almostDiscreteSpace))
theorem fact836 : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.anticompactSpace))
theorem fact837 : ¬(Countable (TopologyByExample.Fortissimo ℝ)) :=
  have h1558 : Uncountable ℝ := inferInstance
  let : Uncountable ℝ := h1558
  (by
    let X := ℝ
    let h_uncountable := h1558
    exact (TopologyByExample.Fortissimo.not_countable))
theorem fact838 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic31 _ _ _ fact836 fact837 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact839 : ¬(CompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic1 _ _ fact838 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact840 : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic5 _ _ fact835 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact841 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Fortissimo ℝ) :=
  propLogic6 _ _ _ fact840 fact836 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact842 : ZeroDimensionalSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
theorem fact843 : CompletelyRegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact842 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact844 : ¬(∀ S : Set (Set (TopologyByExample.Fortissimo ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic31 _ _ _ fact835 fact837 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.Fortissimo ℝ)) (h2 := h2))
theorem fact845 : TopologyByExample.CountableSetsClosed (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.countableSetsClosed))
theorem fact846 : LindelofSpace (TopologyByExample.Fortissimo ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.Fortissimo.lindelofSpace))
theorem fact847 : ¬(CountablyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic8 _ _ _ fact846 fact839 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact848 : RegularSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic5 _ _ fact843 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact849 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic31 _ _ _ fact846 fact838 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact850 : ¬(FrechetUrysohnSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic113 _ _ _ _ _ fact840 fact848 fact841 fact849 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact851 : ¬(FirstCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic1 _ _ fact850 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact852 : ¬(HereditarilyLindelofSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic9 _ _ fact844 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact853 : TopologyByExample.StronglyKCSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic5 _ _ fact845 (fun _ ↦ «conditional_rule.countable-sets-closed-implies-strongly-kc» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact854 : TopologyByExample.KCSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact853 (fun _ ↦ «conditional_rule.strongly-kc-implies-kc-space» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact855 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic9 _ _ fact844 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact856 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic35 _ _ _ fact846 fact855 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact857 : ¬(PerfectlyNormalSpace (TopologyByExample.Fortissimo ℝ)) :=
  propLogic25 _ _ _ fact846 fact852 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact858 : ¬(SecondCountableTopology (TopologyByExample.Fortissimo ℝ)) :=
  propLogic35 _ _ _ fact840 fact838 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact859 : T0Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic5 _ _ fact840 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact860 : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic5 _ _ fact854 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact861 : T1Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact860 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact862 : T25Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic11 _ _ _ fact859 fact848 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact863 : T2Space (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact862 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact864 : TotallySeparatedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic6 _ _ _ fact842 fact859 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact865 : TotallyDisconnectedSpace (TopologyByExample.Fortissimo ℝ) :=
  propLogic0 _ _ fact864 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Fortissimo ℝ)))
theorem fact866 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact867 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact868 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact867 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact869 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact870 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact869 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact871 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact872 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact873 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic41 _ _ _ fact871 fact872 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact874 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic24 _ _ _ fact873 fact868 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact875 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic14 _ _ _ fact870 fact874 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact876 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact875 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact877 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact871 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact878 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ _ _ fact877 fact868 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact879 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact869 fact878 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact880 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact867 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact881 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic41 _ _ _ fact866 fact872 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact882 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ _ _ fact881 fact880 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact883 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact882 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact884 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact869 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact885 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ _ fact871 fact872 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact886 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic8 _ _ _ fact885 fact880 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact887 : ¬(PerfectlyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ fact879 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact888 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ fact883 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact889 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact871 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact890 : SigmaCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic5 _ _ fact871 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact891 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact872 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact892 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic32 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact893 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic32 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact894 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic50 _ _ _ fact892 fact893 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact895 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact896 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ fact895 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact897 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact896 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact898 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact899 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact898 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact900 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic73 _ _ _ fact897 fact899 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact901 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic19 _ _ fact900 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact902 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic50 _ _ _ fact892 fact901 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition903 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h1673 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h1673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition904 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := by
  have h1674 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition903
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h1674
  have h1672 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := inferInstance
  exact h1672
theorem fact905 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h1675 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition904
  propLogic33 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact906 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic59 _ _ _ fact892 fact905 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact907 : CountablyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic32 _ («conditional_rule.open-extension-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact908 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic50 _ _ _ fact892 fact907 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact909 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact910 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic75 _ _ _ fact909 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact911 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic18 _ _ fact910 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact912 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic59 _ _ _ fact892 fact911 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact913 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic32 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact914 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic52 _ _ _ fact892 fact913 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact915 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact916 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact917 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic5 _ _ fact916 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact918 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic73 _ _ _ fact915 fact917 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact919 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic19 _ _ fact918 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact920 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic52 _ _ _ fact892 fact919 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact921 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact922 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact923 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact924 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic17 _ _ _ fact922 fact923 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact925 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact924 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact926 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact921 fact925 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact927 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic74 _ _ _ fact926 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact928 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic18 _ _ fact927 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact929 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic60 _ _ _ fact892 fact928 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact930 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h1715 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition904
  propLogic33 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact931 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic60 _ _ _ fact892 fact930 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact932 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic1 _ _ fact931 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact933 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic32 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact934 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic52 _ _ _ fact892 fact933 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact935 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  have _h1725 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) := condition904
  propLogic33 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact936 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic60 _ _ _ fact892 fact935 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact937 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic9 _ _ fact909 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact938 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic75 _ _ _ fact937 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact939 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic18 _ _ fact938 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact940 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic60 _ _ _ fact892 fact939 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact941 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ fact922 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact942 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact943 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)) :=
  propLogic73 _ _ _ fact941 fact942 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact944 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic19 _ _ fact943 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact945 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic52 _ _ _ fact892 fact944 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact946 : SeqCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic32 _ («conditional_rule.open-extension-sequentially-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact947 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic52 _ _ _ fact892 fact946 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact948 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic32 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact949 : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic52 _ _ _ fact892 fact948 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact950 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic58 _ _ fact892 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact951 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic9 _ _ fact950 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact952 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))) :=
  propLogic32 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))
theorem fact953 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))) :=
  propLogic52 _ _ _ fact892 fact952 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact954 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic7 _ _ _ fact953 fact931 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact955 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic58 _ _ fact892 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact956 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic1 _ _ fact955 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact957 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic9 _ _ fact954 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact958 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic9 _ _ fact954 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))))
theorem fact959 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet))))) :=
  propLogic58 _ _ fact892 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.CountableBouquet)))))
theorem fact960 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact961 : T1Space TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact960 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition962 : Nonempty TopologyByExample.Helly.Space := by
  have h1777 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1777
theorem fact963 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h1778 : Nonempty TopologyByExample.Helly.Space := condition962
  propLogic0 _ _ fact961 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact964 : TopologyByExample.HasClosedPoint ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic114 _ _ _ fact963 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact965 : ¬(CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact356 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact966 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic54 _ _ _ fact964 fact965 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact967 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact968 : ¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact967 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact969 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic54 _ _ _ fact964 fact968 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact970 : ¬(CompletelyRegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact368 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact971 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic54 _ _ _ fact964 fact970 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact972 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact973 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact972 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact974 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic0 _ _ fact371 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact975 : CountablyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact973 fact974 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact976 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic55 _ _ _ fact964 fact975 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact977 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic5 _ _ fact976 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact978 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact979 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact980 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact978 fact979 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact981 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic55 _ _ _ fact964 fact980 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact982 : ¬(LindelofSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact354 («conditional_rule.sum-lindelof» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact983 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact964 fact982 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact984 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact985 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact984 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact986 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact985 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact987 : LocallyConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact986 fact386 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact988 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact964 fact987 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact989 : LocallyPathConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact985 fact385 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact990 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact964 fact989 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact991 : ¬(RegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact367 («conditional_rule.sum-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact992 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact964 fact991 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact993 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic1 _ _ fact992 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact994 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic41 _ _ _ fact972 fact960 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact995 : NormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact994 fact400 («conditional_rule.sum-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact996 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact964 fact995 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact997 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic9 _ _ fact967 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact998 : ¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact997 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact999 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact964 fact998 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1000 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact1001 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic9 _ _ fact1000 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1002 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1001 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1003 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact964 fact1002 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1004 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1005 : TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1004 fact416 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1006 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact964 fact1005 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1007 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact978 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact1008 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact1007 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact1009 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic11 _ _ _ fact1008 fact973 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1010 : SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1009 fact371 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1011 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact964 fact1010 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1012 : ¬(SigmaCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact355 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1013 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic56 _ _ _ fact964 fact1012 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1014 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic58 _ _ fact964 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1015 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1014 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1016 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact972 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1017 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact1018 : WeaklyLocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1016 fact1017 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1019 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic57 _ _ _ fact964 fact1018 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))))
theorem fact1020 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic7 _ _ _ fact1019 fact992 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1021 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1020 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)))))
theorem fact1022 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1023 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := by
  have h1880 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
  exact h1880
theorem fact1024 : TopologyByExample.HasClosedPoint (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  have _h1881 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := condition1023
  propLogic0 _ _ fact1022 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1025 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1026 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1027 : CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic5 _ _ fact1026 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1028 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem fact1029 : ¬(PerfectlyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic31 _ _ _ fact1027 fact1028 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1030 : ¬(NormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic100 _ _ _ _ fact1025 fact1022 fact1029 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1031 : ¬(CompletelyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic1 _ _ fact1030 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1032 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic59 _ _ _ fact1024 fact1031 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1033 : T0Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic0 _ _ fact1022 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1034 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1035 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic5 _ _ fact1034 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1036 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact1037 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic9 _ _ fact1036 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1038 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic17 _ _ _ fact1035 fact1037 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1039 : ¬(CompletelyRegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic4 _ _ _ fact1033 fact1038 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1040 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic59 _ _ _ fact1024 fact1039 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1041 : PreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic0 _ _ fact1035 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1042 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic50 _ _ _ fact1024 fact1041 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1043 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic50 _ _ _ fact1024 fact1027 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1044 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic59 _ _ _ fact1024 fact1028 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1045 : LocallyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic5 _ _ fact1034 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1046 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic52 _ _ _ fact1024 fact1045 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1047 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ _ fact1025 fact1022 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1048 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic10 _ _ _ fact1047 fact1037 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1049 : ¬(LocallyPathConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic15 _ _ _ fact1041 fact1048 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1050 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic60 _ _ _ fact1024 fact1049 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1051 : HereditarilyLindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic5 _ _ fact1025 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1052 : ¬(RegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic16 _ _ _ fact1051 fact1029 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1053 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic60 _ _ _ fact1024 fact1052 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1054 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic1 _ _ fact1053 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1055 : ¬(NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic60 _ _ _ fact1024 fact1030 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1056 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic60 _ _ _ fact1024 fact1048 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1057 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic60 _ _ _ fact1024 fact1029 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1058 : ¬(SecondCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic9 _ _ fact1028 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1059 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic60 _ _ _ fact1024 fact1058 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1060 : TopologicalSpace.SeparableSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic5 _ _ fact1025 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1061 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic52 _ _ _ fact1024 fact1060 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1062 : SeqCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic3 _ _ _ fact1026 fact1025 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1063 : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic52 _ _ _ fact1024 fact1062 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1064 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic58 _ _ fact1024 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1065 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic9 _ _ fact1064 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1066 : WeaklyLocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic5 _ _ fact1026 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1067 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic52 _ _ _ fact1024 fact1066 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1068 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic7 _ _ _ fact1067 fact1053 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1069 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic58 _ _ fact1024 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1070 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic1 _ _ fact1069 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1071 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic9 _ _ fact1068 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1072 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic9 _ _ fact1068 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))))
theorem fact1073 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily))) :=
  propLogic58 _ _ fact1024 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1074 : CompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ («conditional_rule.open-extension-compact» (X := (WithTopology Bool ⊤)))
theorem fact1075 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact600 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact1076 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1075 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact1077 : CompletelyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic68 _ _ fact1076 («conditional_rule.open-extension-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact1078 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1979 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic33 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact1079 : PreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ («conditional_rule.open-extension-connected» (X := (WithTopology Bool ⊤)))
theorem fact1080 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ («conditional_rule.open-extension-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact1081 : FirstCountableTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic68 _ _ fact684 («conditional_rule.open-extension-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact1082 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ («conditional_rule.open-extension-has-closed-point» (X := (WithTopology Bool ⊤)))
theorem fact1083 : LindelofSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ («conditional_rule.open-extension-lindelof» (X := (WithTopology Bool ⊤)))
theorem fact1084 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic68 _ _ fact605 («conditional_rule.open-extension-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact1085 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic68 _ _ fact604 («conditional_rule.open-extension-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1086 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h1996 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic33 _ («conditional_rule.open-extension-not-metrizable» (X := (WithTopology Bool ⊤)))
theorem fact1087 : NormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ («conditional_rule.open-extension-normal» (X := (WithTopology Bool ⊤)))
theorem fact1088 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ («conditional_rule.open-extension-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1089 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h2003 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic33 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact1090 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h2006 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic33 _ («conditional_rule.open-extension-not-regular» (X := (WithTopology Bool ⊤)))
theorem fact1091 : SecondCountableTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic68 _ _ fact643 («conditional_rule.open-extension-second-countable» (X := (WithTopology Bool ⊤)))
theorem fact1092 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic68 _ _ fact644 («conditional_rule.open-extension-separable» (X := (WithTopology Bool ⊤)))
theorem fact1093 : SeqCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ («conditional_rule.open-extension-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact1094 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ («conditional_rule.open-extension-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact1095 : ¬(T0Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic67 _ _ fact614 («conditional_rule.open-extension-t0» (X := (WithTopology Bool ⊤)))
theorem fact1096 : ¬(T1Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h2019 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic33 _ («conditional_rule.open-extension-not-t1» (X := (WithTopology Bool ⊤)))
theorem fact1097 : ¬(T2Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h2022 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic33 _ («conditional_rule.open-extension-not-t2» (X := (WithTopology Bool ⊤)))
theorem fact1098 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h2025 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic33 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact1099 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h2028 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic33 _ («conditional_rule.open-extension-not-totally-separated» (X := (WithTopology Bool ⊤)))
theorem fact1100 : ¬(T25Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h2031 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic33 _ («conditional_rule.open-extension-not-urysohn» (X := (WithTopology Bool ⊤)))
theorem fact1101 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogic32 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact1102 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h2036 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic33 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact1103 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact1104 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_biconnected
theorem fact1105 : ¬(Subsingleton TopologyByExample.IntegerBroom) :=
  propLogic9 _ _ fact1104 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1106 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic17 _ _ _ fact1103 fact1105 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem fact1107 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact1108 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact1109 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem fact1110 : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact1109 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem fact1111 : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact1110 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact1112 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact1113 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact1112 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1114 : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact1113 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1115 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic5 _ _ fact1107 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1116 : FirstCountableTopology TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.firstCountableTopology
theorem fact1117 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1118 : Nonempty TopologyByExample.IntegerBroom := by
  have h2053 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h2053
theorem fact1119 : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h2054 : Nonempty TopologyByExample.IntegerBroom := condition1118
  propLogic41 _ _ _ fact1107 fact1117 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem fact1120 : LindelofSpace TopologyByExample.IntegerBroom :=
  propLogic5 _ _ fact1103 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.IntegerBroom)))
theorem fact1121 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact1122 : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic9 _ _ fact1121 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1123 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact1110 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact1124 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact1112 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1125 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic9 _ _ fact1108 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1126 : SecondCountableTopology TopologyByExample.IntegerBroom :=
  propLogic3 _ _ _ fact1103 fact1116 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.IntegerBroom)))
theorem fact1127 : TopologicalSpace.SeparableSpace TopologyByExample.IntegerBroom :=
  propLogic5 _ _ fact1103 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.IntegerBroom)))
theorem fact1128 : SeqCompactSpace TopologyByExample.IntegerBroom :=
  propLogic41 _ _ _ fact1107 fact1112 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1129 : SigmaCompactSpace TopologyByExample.IntegerBroom :=
  propLogic5 _ _ fact1107 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1130 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic115 _ _ _ _ fact1103 fact1124 fact1125 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1131 : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic5 _ _ fact1107 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1132 : ¬(T2Space TopologyByExample.IntegerBroom) :=
  propLogic7 _ _ _ fact1131 fact1110 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact1133 : ¬(TotallyDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic9 _ _ fact1130 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.IntegerBroom)))
theorem fact1134 : ¬(TotallySeparatedSpace TopologyByExample.IntegerBroom) :=
  propLogic9 _ _ fact1132 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact1135 : ¬(T25Space TopologyByExample.IntegerBroom) :=
  propLogic9 _ _ fact1132 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem fact1136 : ¬(ZeroDimensionalSpace TopologyByExample.IntegerBroom) :=
  propLogic9 _ _ fact1111 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem fact1137 : TopologyByExample.ArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact1138 : ¬(SigmaCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_sigmaCompactSpace
theorem fact1139 : ¬(CompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic1 _ _ fact1138 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1140 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact1141 : TopologicalSpace.MetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic5 _ _ fact1140 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1142 : PerfectlyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic5 _ _ fact1141 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1143 : CompletelyNormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact1142 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1144 : TopologyByExample.DieudonneCompleteSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic5 _ _ fact1140 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1145 : CompletelyRegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact1144 (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1146 : TopologyByExample.PathPreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic5 _ _ fact1137 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1147 : PreconnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact1146 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1148 : SecondCountableTopology TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact1149 : LindelofSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact1148 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1150 : ¬(CountablyCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic8 _ _ _ fact1149 fact1139 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1151 : FirstCountableTopology TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact1148 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1152 : TopologyByExample.SubmetrizableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic5 _ _ fact1141 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1153 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact1152 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1154 : T2Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic5 _ _ fact1141 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1155 : T1Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact1154 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IrrationalCoordinatePlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1156 : Nonempty TopologyByExample.IrrationalCoordinatePlane := by
  have h2119 : Nonempty TopologyByExample.IrrationalCoordinatePlane := inferInstance
  exact h2119
theorem fact1157 : TopologyByExample.HasClosedPoint TopologyByExample.IrrationalCoordinatePlane :=
  have _h2120 : Nonempty TopologyByExample.IrrationalCoordinatePlane := condition1156
  propLogic0 _ _ fact1155 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1158 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.PolishSpaces.irrationalCoordinatePlane_not_hasCountableDispersionSet
theorem fact1159 : ¬(IndiscreteTopology TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic9 _ _ fact1139 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1160 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrrationalCoordinatePlane := inferInstance
theorem fact1161 : LocallyPathConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic5 _ _ fact1160 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1162 : LocallyConnectedSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact1161 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1163 : ParacompactSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic5 _ _ fact1141 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1164 : NormalSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic23 _ _ _ fact1163 fact1154 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1165 : RegularSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic5 _ _ fact1141 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1166 : TopologicalSpace.SeparableSpace TopologyByExample.IrrationalCoordinatePlane :=
  propLogic5 _ _ fact1148 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1167 : ¬(SeqCompactSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic25 _ _ _ fact1141 fact1139 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1168 : T0Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic0 _ _ fact1155 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1169 : ¬(TotallyDisconnectedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic9 _ _ fact1158 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1170 : ¬(TotallySeparatedSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic9 _ _ fact1169 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1171 : T25Space TopologyByExample.IrrationalCoordinatePlane :=
  propLogic5 _ _ fact1153 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1172 : ¬(WeaklyLocallyCompactSpace TopologyByExample.IrrationalCoordinatePlane) := TopologyByExample.IrrationalCoordinatePlane.not_weaklyLocallyCompactSpace
theorem fact1173 : ¬(ZeroDimensionalSpace TopologyByExample.IrrationalCoordinatePlane) :=
  propLogic31 _ _ _ fact1147 fact1159 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IrrationalCoordinatePlane)))
theorem fact1174 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem fact1175 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact1174 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1176 : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem fact1177 : ¬(∀ S : Set (Set TopologyByExample.LexicographicHilbertCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicHilbertCube.not_countableChainCondition
theorem fact1178 : ¬(PreirreducibleSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact1177 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1179 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic116 _ _ _ _ fact1175 fact1176 fact1178 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1180 : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1181 : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2155 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h2154 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) fact1180 h2155
    exact h2154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1182 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h2158 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h2157 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic5 (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1180 h2158
    exact h2157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1183 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2159 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube)
    have h2156 : CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube := propLogic0 (CompletelyNormalSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) fact1182 h2159
    exact h2156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1184 : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2163 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h2162 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic5 (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact1182 h2163
    exact h2162
theorem fact1185 : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ fact1181 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1186 : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic23 _ _ _ fact1184 fact1185 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1187 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic23 _ _ _ fact1186 fact1185 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1188 : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact1189 : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ fact1181 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1190 : ¬(TopologyByExample.DyadicSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact1177 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1191 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic31 _ _ _ fact1181 fact1190 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1192 : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact1191 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1193 : FirstCountableTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1194 : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h2177 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h2177
theorem fact1195 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h2178 : Nonempty TopologyByExample.LexicographicHilbertCube := condition1194
  propLogic0 _ _ fact1175 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1196 : ¬(HereditarilyLindelofSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact1177 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1197 : ¬(IndiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact1178 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1198 : SigmaCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ fact1181 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1199 : LindelofSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact1198 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1200 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic8 _ _ _ fact1174 fact1192 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1201 : NormalSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic5 _ _ fact1183 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1202 : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact1179 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1203 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic10 _ _ _ fact1174 fact1202 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1204 : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic25 _ _ _ fact1199 fact1196 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1205 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact1177 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1206 : ¬(SecondCountableTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogic1 _ _ fact1205 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1207 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h2203 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) → (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.LexicographicHilbertCube)
    have h2202 : SeqCompactSpace TopologyByExample.LexicographicHilbertCube := propLogic11 (CountablyCompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (SeqCompactSpace TopologyByExample.LexicographicHilbertCube) fact1182 fact1189 h2203
    exact h2202
theorem fact1208 : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogic0 _ _ fact1175 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1209 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic31 _ _ _ fact1188 fact1192 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1210 : ¬(TotallySeparatedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic9 _ _ fact1209 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1211 : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogic11 _ _ _ fact1208 fact1186 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1212 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic31 _ _ _ fact1188 fact1197 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact1213 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_sigmaCompactSpace
theorem fact1214 : ¬(CompactSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact1213 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1215 : ¬(CompletelyNormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_completelyNormalSpace
theorem fact1216 : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact1217 : ¬(TopologyByExample.CountableSpread TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_countableSpread
theorem fact1218 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact1219 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
theorem fact1220 : ¬(DiscreteTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact1219 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1221 : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.extremallyDisconnected
theorem fact1222 : ¬(SeqCompactSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_seqCompactSpace
theorem fact1223 : ¬(SequentialSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic35 _ _ _ fact1218 fact1222 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1224 : ¬(FrechetUrysohnSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact1223 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1225 : ¬(FirstCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic1 _ _ fact1224 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1226 : T2Space TopologyByExample.NovakSpace.Carrier := inferInstance
theorem fact1227 : T1Space TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact1226 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NovakSpace.Carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1228 : Nonempty TopologyByExample.NovakSpace.Carrier := by
  have h2227 : Nonempty TopologyByExample.NovakSpace.Carrier := inferInstance
  exact h2227
theorem fact1229 : TopologyByExample.HasClosedPoint TopologyByExample.NovakSpace.Carrier :=
  have _h2228 : Nonempty TopologyByExample.NovakSpace.Carrier := condition1228
  propLogic0 _ _ fact1227 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1230 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic9 _ _ fact1215 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1231 : ¬(HereditarilyLindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic9 _ _ fact1217 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-spread» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1232 : RegularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic5 _ _ fact1216 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1233 : ¬(NormalSpace TopologyByExample.NovakSpace.Carrier) := TopologyByExample.NovakSpace.not_normalSpace
theorem fact1234 : ¬(LindelofSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic10 _ _ _ fact1232 fact1233 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1235 : TotallySeparatedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic3 _ _ _ fact1221 fact1226 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1236 : TotallyDisconnectedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact1235 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1237 : ¬(LocallyConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic7 _ _ _ fact1236 fact1220 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1238 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic41 _ _ _ fact1221 fact1226 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1239 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic5 _ _ fact1238 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1240 : ¬(LocallyPathConnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic8 _ _ _ fact1239 fact1220 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1241 : ¬(SecondCountableTopology TopologyByExample.NovakSpace.Carrier) :=
  propLogic9 _ _ fact1231 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1242 : TopologyByExample.SemiregularSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic5 _ _ fact1232 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1243 : TopologicalSpace.SeparableSpace TopologyByExample.NovakSpace.Carrier := TopologyByExample.NovakSpace.separableSpace
theorem fact1244 : T0Space TopologyByExample.NovakSpace.Carrier :=
  propLogic0 _ _ fact1227 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1245 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.NovakSpace.Carrier) :=
  propLogic9 _ _ fact1233 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1246 : T25Space TopologyByExample.NovakSpace.Carrier :=
  propLogic5 _ _ fact1235 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1247 : ZeroDimensionalSpace TopologyByExample.NovakSpace.Carrier :=
  propLogic3 _ _ _ fact1221 fact1242 (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.NovakSpace.Carrier)))
theorem fact1248 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1249 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := TopologyByExample.omegaOne_not_finitelyManyOrbits
theorem fact1250 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic9 _ _ fact1249 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OmegaOne)))
theorem fact1251 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic14 _ _ _ fact1248 fact1250 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact1252 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1253 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1254 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2267 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h2266 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact1253 h2267
    exact h2266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1255 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2271 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h2270 : T2Space TopologyByExample.OmegaOne := propLogic5 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1253 h2271
    exact h2270
theorem fact1256 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1257 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic23 _ _ _ fact1255 fact1256 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1258 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic23 _ _ _ fact1257 fact1256 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1259 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1255 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1260 : TopologyByExample.HasIsolatedPoint TopologyByExample.OmegaOne :=
  propLogic61 _ _ _ fact1248 fact1250 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact1261 : ¬(PreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic117 _ _ _ _ fact1259 fact1260 fact1250 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact1262 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact1263 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1264 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact1263 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact1265 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic5 _ _ fact1264 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1266 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1267 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1266 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1268 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1267 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact1269 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1270 : Nonempty TopologyByExample.OmegaOne := by
  have h2289 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h2289
theorem fact1271 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h2290 : Nonempty TopologyByExample.OmegaOne := condition1270
  propLogic0 _ _ fact1259 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1272 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OmegaOne.bddAbove_of_countable
theorem fact1273 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1272 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1274 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic7 _ _ _ fact1248 fact1268 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact1275 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ _ fact1248 fact1259 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1276 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic7 _ _ _ fact1275 fact1268 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact1277 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic8 _ _ _ fact1255 fact1274 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1278 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic5 _ _ fact1254 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1279 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic8 _ _ _ fact1255 fact1251 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1280 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic9 _ _ fact1262 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact1281 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1280 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1282 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h2311 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h2310 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic11 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact1253 fact1264 h2311
    exact h2310
theorem fact1283 : ¬(SigmaCompactSpace TopologyByExample.OmegaOne) :=
  propLogic9 _ _ fact1273 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1284 : T0Space TopologyByExample.OmegaOne :=
  propLogic5 _ _ fact1248 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1285 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic78 _ _ _ _ fact1255 fact1275 fact1256 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1286 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic6 _ _ _ fact1285 fact1284 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1287 : T25Space TopologyByExample.OmegaOne :=
  propLogic11 _ _ _ fact1284 fact1257 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1288 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact1252 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1289 : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePower.not_completelyNormalSpace
theorem fact1290 : CompletelyRegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic19 _ _ fact1258 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1291 : ¬(PreconnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact1261 («conditional_rule.countable-power-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1292 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic19 _ _ fact1282 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1293 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1292 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1294 : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic5 _ _ fact1293 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1295 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic19 _ _ fact1269 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact1296 : TopologyByExample.HasClosedPoint (ℕ → TopologyByExample.OmegaOne) :=
  propLogic28 _ _ fact1271 («conditional_rule.countable-power-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1297 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic20 _ _ fact1273 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1298 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic21 _ _ _ fact1261 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1299 : ¬(LocallyPathConnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ _ fact1279 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1300 : ¬(TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact1267 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact1301 : NormalSpace (ℕ → TopologyByExample.OmegaOne) := TopologyByExample.OmegaOnePower.instNormalSpace
theorem fact1302 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact1279 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1303 : ¬(PerfectlyNormalSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact1289 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1304 : RegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic19 _ _ fact1257 («conditional_rule.countable-power-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1305 : ¬(SecondCountableTopology (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact1281 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact1306 : ¬(TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact1280 («conditional_rule.countable-power-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1307 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic26 _ _ fact1252 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1308 : T0Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic19 _ _ fact1284 («conditional_rule.countable-power-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1309 : T1Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic19 _ _ fact1259 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1310 : T2Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic19 _ _ fact1255 («conditional_rule.countable-power-t2» (X := (TopologyByExample.OmegaOne)))
theorem fact1311 : TotallyDisconnectedSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic19 _ _ fact1275 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1312 : TotallySeparatedSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic19 _ _ fact1286 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1313 : T25Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic19 _ _ fact1287 («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1314 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic26 _ _ fact1252 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1315 : ZeroDimensionalSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic19 _ _ fact1285 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1316 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1317 : CountablyCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-countably-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1318 : FirstCountableTopology (ℕ → WithDiscreteTopology ℝ) :=
  propLogic19 _ _ fact683 («conditional_rule.countable-power-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1319 : FirstCountableTopology (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic68 _ _ fact1318 («conditional_rule.open-extension-first-countable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1320 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1321 : ¬(LocallyConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact677 («conditional_rule.countable-power-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1322 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic67 _ _ fact1321 («conditional_rule.open-extension-locally-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1323 : ¬(LocallyPathConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic22 _ _ _ fact698 («conditional_rule.countable-power-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1324 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic67 _ _ fact1323 («conditional_rule.open-extension-locally-path-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1325 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1326 : ¬(TopologicalSpace.SeparableSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic18 _ _ fact707 («conditional_rule.countable-power-separable» (X := (WithDiscreteTopology ℝ)))
theorem fact1327 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ))) :=
  propLogic67 _ _ fact1326 («conditional_rule.open-extension-separable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1328 : SeqCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-sequentially-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1329 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic5 _ _ fact703 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact1330 : T0Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic19 _ _ fact1329 («conditional_rule.countable-power-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact1331 : T0Space (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic68 _ _ fact1330 («conditional_rule.open-extension-t0» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1332 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic32 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact1333 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1334 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1335 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic67 _ _ fact883 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1336 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1337 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic68 _ _ fact884 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1338 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic67 _ _ fact886 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1339 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1340 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic68 _ _ fact889 («conditional_rule.open-extension-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1341 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1342 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic68 _ _ fact891 («conditional_rule.open-extension-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1343 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1344 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact1345 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact1346 : CompactSpace Unit :=
  propLogic47 _ _ _ fact1344 fact1345 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact1347 : CompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic118 _ _ _ fact1346 fact634 («conditional_rule.sum-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1348 : Subsingleton Unit := inferInstance
theorem fact1349 : IndiscreteTopology Unit :=
  propLogic0 _ _ fact1348 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact1350 : PerfectlyNormalSpace Unit :=
  propLogic5 _ _ fact1349 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact1351 : CompletelyNormalSpace Unit :=
  propLogic0 _ _ fact1350 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact1352 : CompletelyNormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic118 _ _ _ fact1351 fact1076 («conditional_rule.sum-completely-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1353 : Nonempty Unit := by
  have h2443 : Nonempty Unit := inferInstance
  exact h2443
theorem fact1354 : ¬(PreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2444 : Nonempty Unit := condition1353
  have _h2445 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic33 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1355 : Countable (Unit ⊕ WithTopology Bool ⊤) := inferInstance
theorem fact1356 : CountablyCompactSpace Unit :=
  propLogic5 _ _ fact1346 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact1357 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact634 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact1358 : CountablyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic118 _ _ _ fact1356 fact1357 («conditional_rule.sum-countably-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1359 : DiscreteTopology Unit :=
  propLogic0 _ _ fact1348 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact1360 : ExtremallyDisconnected Unit :=
  propLogic5 _ _ fact1359 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact1361 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact600 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact1362 : ExtremallyDisconnected (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1361 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact1363 : ExtremallyDisconnected (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic118 _ _ _ fact1360 fact1362 («conditional_rule.sum-extremally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1364 : SecondCountableTopology Unit :=
  propLogic5 _ _ fact1345 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact1365 : FirstCountableTopology Unit :=
  propLogic0 _ _ fact1364 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact1366 : FirstCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic118 _ _ _ fact1365 fact684 («conditional_rule.sum-first-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1367 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact1368 : T0Space Unit :=
  propLogic5 _ _ fact1367 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact1369 : TopologyByExample.HasClosedPoint Unit :=
  have _h2473 : Nonempty Unit := condition1353
  propLogic41 _ _ _ fact1346 fact1368 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact1370 : TopologyByExample.HasClosedPoint (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic119 _ _ _ fact1369 («conditional_rule.sum-has-closed-point» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1371 : ¬(PreirreducibleSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2477 : Nonempty Unit := condition1353
  have _h2478 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic33 _ («conditional_rule.sum-not-hyperconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1372 : LindelofSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic5 _ _ fact1355 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1373 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact1374 : LocallyConnectedSpace Unit :=
  propLogic5 _ _ fact1373 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact1375 : LocallyConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic118 _ _ _ fact1374 fact605 («conditional_rule.sum-locally-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1376 : LocallyPathConnectedSpace Unit :=
  propLogic5 _ _ fact1373 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-path-connected» (X := (Unit)))
theorem fact1377 : LocallyPathConnectedSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic118 _ _ _ fact1376 fact604 («conditional_rule.sum-locally-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1378 : ¬(TopologicalSpace.MetrizableSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic107 _ _ _ fact640 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1379 : T2Space Unit :=
  propLogic5 _ _ fact1373 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact1380 : NormalSpace Unit :=
  propLogic41 _ _ _ fact1346 fact1379 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact1381 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact600 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact1382 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact1381 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact1383 : NormalSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic118 _ _ _ fact1380 fact1382 («conditional_rule.sum-normal» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1384 : ¬(TopologyByExample.PathPreconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  have _h2503 : Nonempty Unit := condition1353
  have _h2504 : Nonempty (WithTopology Bool ⊤) := condition597
  propLogic33 _ («conditional_rule.sum-not-path-connected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1385 : SecondCountableTopology (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic118 _ _ _ fact1364 fact643 («conditional_rule.sum-second-countable» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1386 : TopologicalSpace.SeparableSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic5 _ _ fact1355 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1387 : SeqCompactSpace Unit :=
  propLogic5 _ _ fact1349 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact1388 : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ _ fact634 fact637 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact1389 : SeqCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic118 _ _ _ fact1387 fact1388 («conditional_rule.sum-sequentially-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1390 : SigmaCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic5 _ _ fact1355 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (Unit ⊕ WithTopology Bool ⊤)))
theorem fact1391 : ¬(T0Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic107 _ _ _ fact614 («conditional_rule.sum-t0» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1392 : ¬(T1Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic107 _ _ _ fact616 («conditional_rule.sum-t1» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1393 : ¬(T2Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic107 _ _ _ fact639 («conditional_rule.sum-t2» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1394 : ¬(TotallyDisconnectedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic107 _ _ _ fact654 («conditional_rule.sum-totally-disconnected» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1395 : ¬(TotallySeparatedSpace (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic107 _ _ _ fact656 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1396 : ¬(T25Space (Unit ⊕ WithTopology Bool ⊤)) :=
  propLogic107 _ _ _ fact658 («conditional_rule.sum-urysohn» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1397 : WeaklyLocallyCompactSpace Unit :=
  propLogic5 _ _ fact1346 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact1398 : WeaklyLocallyCompactSpace (Unit ⊕ WithTopology Bool ⊤) :=
  propLogic118 _ _ _ fact1397 fact661 («conditional_rule.sum-weakly-locally-compact» (X := (Unit)) (Y := (WithTopology Bool ⊤)))
theorem fact1399 : TopologyByExample.AnticompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.anticompactSpace
theorem fact1400 : ¬(Countable TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_countable
theorem fact1401 : ¬(SigmaCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic31 _ _ _ fact1399 fact1400 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1402 : ¬(CompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1401 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1403 : Nonempty TopologyByExample.FortissimoSierpinski := by
  have h2540 : Nonempty TopologyByExample.FortissimoSierpinski := inferInstance
  exact h2540
theorem fact1404 : ¬(CompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2539 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  have _h2541 : Nonempty TopologyByExample.FortissimoSierpinski := condition1403
  propLogic49 _ _ _ fact1402 («conditional_rule.product-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1405 : ¬(R0Space TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_r0Space
theorem fact1406 : ¬(PerfectlyNormalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1405 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1407 : ¬(CompletelyNormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic120 _ _ _ _ _ _ _ _ _ fact1406 fact19 fact14 fact11 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1408 : ¬(RegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic9 _ _ fact1405 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1409 : ¬(CompletelyRegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1408 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1410 : ¬(CompletelyRegularSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2552 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  have _h2553 : Nonempty TopologyByExample.FortissimoSierpinski := condition1403
  propLogic49 _ _ _ fact1409 («conditional_rule.product-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1411 : ¬(∀ s : Set TopologyByExample.FortissimoSierpinski, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.FortissimoSierpinski.not_limitPointCompact
theorem fact1412 : ¬(CountablyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1411 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1413 : ¬(CountablyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2558 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  propLogic48 _ _ fact1412 («conditional_rule.product-countably-compact-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1414 : ParacompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.paracompactSpace
theorem fact1415 : ParacompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic121 _ _ _ fact1 fact1414 («conditional_rule.product-compact-paracompact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1416 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic0 _ _ fact1415 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1417 : ¬(SequentialSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_sequentialSpace
theorem fact1418 : ¬(FrechetUrysohnSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1417 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1419 : ¬(FirstCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1418 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1420 : ¬(FirstCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2569 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  propLogic48 _ _ fact1419 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1421 : LindelofSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.lindelofSpace
theorem fact1422 : LindelofSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic122 _ _ _ _ _ fact1 fact1421 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1423 : ¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2574 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  have _h2575 : Nonempty TopologyByExample.FortissimoSierpinski := condition1403
  propLogic46 _ _ _ fact10 («conditional_rule.product-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1424 : ¬(LocallyPathConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2578 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  have _h2579 : Nonempty TopologyByExample.FortissimoSierpinski := condition1403
  propLogic46 _ _ _ fact23 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1425 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic1 _ _ fact1408 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1426 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2584 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  have _h2585 : Nonempty TopologyByExample.FortissimoSierpinski := condition1403
  propLogic49 _ _ _ fact1425 («conditional_rule.product-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1427 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.almostDiscreteSpace
theorem fact1428 : CompletelyNormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic5 _ _ fact1427 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1429 : NormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic5 _ _ fact1428 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1430 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FortissimoSierpinski :=
  propLogic0 _ _ fact1414 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1431 : NormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic123 _ _ _ _ _ _ _ _ _ _ _ fact1 fact5 fact13 fact1429 fact1430 («conditional_rule.product-normal-compact-regular-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1432 : ¬(PerfectlyNormalSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2596 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  propLogic48 _ _ fact1406 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1433 : ¬(RegularSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2599 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  have _h2600 : Nonempty TopologyByExample.FortissimoSierpinski := condition1403
  propLogic49 _ _ _ fact1408 («conditional_rule.product-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1434 : TopologyByExample.ScatteredSpace TopologyByExample.FortissimoSierpinski :=
  propLogic5 _ _ fact1427 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1435 : ¬(SecondCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic35 _ _ _ fact1434 fact1401 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1436 : ¬(SecondCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2607 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  propLogic48 _ _ fact1435 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1437 : ¬(∀ S : Set (Set TopologyByExample.FortissimoSierpinski), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic31 _ _ _ fact1427 fact1400 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)) (h2 := h2))
theorem fact1438 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic9 _ _ fact1437 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1439 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2614 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  propLogic48 _ _ fact1438 («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1440 : ¬(SeqCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic9 _ _ fact1413 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1441 : ¬(SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2619 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  have _h2620 : Nonempty TopologyByExample.FortissimoSierpinski := condition1403
  propLogic49 _ _ _ fact1401 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1442 : T0Space TopologyByExample.FortissimoSierpinski :=
  propLogic5 _ _ fact1434 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1443 : T0Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)) :=
  propLogic47 _ _ _ fact32 fact1442 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1444 : ¬(T1Space TopologyByExample.FortissimoSierpinski) :=
  propLogic9 _ _ fact1405 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1445 : ¬(T1Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2629 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  have _h2630 : Nonempty TopologyByExample.FortissimoSierpinski := condition1403
  propLogic49 _ _ _ fact1444 («conditional_rule.product-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1446 : ¬(T2Space TopologyByExample.FortissimoSierpinski) :=
  propLogic9 _ _ fact1444 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1447 : ¬(T2Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2635 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  have _h2636 : Nonempty TopologyByExample.FortissimoSierpinski := condition1403
  propLogic49 _ _ _ fact1446 («conditional_rule.product-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1448 : ¬(T25Space TopologyByExample.FortissimoSierpinski) :=
  propLogic9 _ _ fact1446 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact1449 : ¬(T25Space ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  have _h2641 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition20
  have _h2642 : Nonempty TopologyByExample.FortissimoSierpinski := condition1403
  propLogic49 _ _ _ fact1448 («conditional_rule.product-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (TopologyByExample.FortissimoSierpinski)))
theorem fact1450 : T1Space TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.t1Space
theorem fact1451 : R0Space TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact1450 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1452 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_semiregularSpace
theorem fact1453 : ¬(RegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1452 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1454 : ¬(CompletelyRegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1453 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1455 : ¬(NormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic7 _ _ _ fact1451 fact1454 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1456 : ¬(CompletelyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1455 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1457 : ¬(CompletelyNormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2655 : Nonempty TopologyByExample.ConcentricCircles := condition301
  propLogic48 _ _ fact1456 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1458 : Nonempty TopologyByExample.CircleTwoOrigins := by
  have h2658 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  exact h2658
theorem fact1459 : ¬(CompletelyRegularSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2659 : Nonempty TopologyByExample.CircleTwoOrigins := condition1458
  have _h2660 : Nonempty TopologyByExample.ConcentricCircles := condition301
  propLogic74 _ _ _ fact1454 («conditional_rule.product-completely-regular» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1460 : SecondCountableTopology TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.secondCountableTopology
theorem fact1461 : FirstCountableTopology TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact1460 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1462 : FirstCountableTopology ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic23 _ _ _ fact1461 fact298 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1463 : CompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.compactSpace
theorem fact1464 : LindelofSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic76 _ _ _ _ _ fact1463 fact305 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1465 : ¬(TopologyByExample.ClosedRetracts TopologyByExample.CircleTwoOrigins) := TopologyByExample.WithOrigins.not_closedRetracts
theorem fact1466 : ¬(T2Space TopologyByExample.CircleTwoOrigins) :=
  propLogic9 _ _ fact1465 (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1467 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1466 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1468 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2673 : Nonempty TopologyByExample.CircleTwoOrigins := condition1458
  have _h2674 : Nonempty TopologyByExample.ConcentricCircles := condition301
  propLogic74 _ _ _ fact1467 («conditional_rule.product-metrizable» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1469 : ¬(NormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2677 : Nonempty TopologyByExample.ConcentricCircles := condition301
  propLogic48 _ _ fact1455 («conditional_rule.product-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1470 : ¬(PerfectlyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic9 _ _ fact1456 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1471 : ¬(PerfectlyNormalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2682 : Nonempty TopologyByExample.ConcentricCircles := condition301
  propLogic48 _ _ fact1470 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1472 : ¬(RegularSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2685 : Nonempty TopologyByExample.CircleTwoOrigins := condition1458
  have _h2686 : Nonempty TopologyByExample.ConcentricCircles := condition301
  propLogic74 _ _ _ fact1453 («conditional_rule.product-regular» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1473 : ¬(SecondCountableTopology ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2689 : Nonempty TopologyByExample.CircleTwoOrigins := condition1458
  propLogic48 _ _ fact315 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1474 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2692 : Nonempty TopologyByExample.CircleTwoOrigins := condition1458
  propLogic48 _ _ fact314 («conditional_rule.product-separable-second-factor» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1475 : T0Space TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact1450 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1476 : T0Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic23 _ _ _ fact1475 fact318 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1477 : T1Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles)) :=
  propLogic23 _ _ _ fact1450 fact300 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1478 : ¬(T2Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2701 : Nonempty TopologyByExample.CircleTwoOrigins := condition1458
  have _h2702 : Nonempty TopologyByExample.ConcentricCircles := condition301
  propLogic74 _ _ _ fact1466 («conditional_rule.product-t2» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1479 : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.arcConnectedSpace_circle
theorem fact1480 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic5 _ _ fact1479 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1481 : PreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic0 _ _ fact1480 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1482 : LocallyCompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_locallyCompactSpace
theorem fact1483 : ¬(PrespectralSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_prespectralSpace
theorem fact1484 : ¬(ZeroDimensionalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic24 _ _ _ fact1482 fact1483 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1485 : ¬(DiscreteTopology TopologyByExample.CircleTwoOrigins) :=
  propLogic1 _ _ fact1484 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1486 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic31 _ _ _ fact1481 fact1485 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1487 : ¬(TotallyDisconnectedSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2715 : Nonempty TopologyByExample.CircleTwoOrigins := condition1458
  have _h2716 : Nonempty TopologyByExample.ConcentricCircles := condition301
  propLogic74 _ _ _ fact1486 («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1488 : ¬(TotallySeparatedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic9 _ _ fact1466 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1489 : ¬(TotallySeparatedSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2721 : Nonempty TopologyByExample.CircleTwoOrigins := condition1458
  have _h2722 : Nonempty TopologyByExample.ConcentricCircles := condition301
  propLogic74 _ _ _ fact1488 («conditional_rule.product-totally-separated» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1490 : ¬(T25Space TopologyByExample.CircleTwoOrigins) :=
  propLogic9 _ _ fact1466 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact1491 : ¬(T25Space ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2727 : Nonempty TopologyByExample.CircleTwoOrigins := condition1458
  have _h2728 : Nonempty TopologyByExample.ConcentricCircles := condition301
  propLogic74 _ _ _ fact1490 («conditional_rule.product-urysohn» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
theorem fact1492 : ¬(ZeroDimensionalSpace ((TopologyByExample.CircleTwoOrigins) × (TopologyByExample.ConcentricCircles))) :=
  have _h2731 : Nonempty TopologyByExample.CircleTwoOrigins := condition1458
  have _h2732 : Nonempty TopologyByExample.ConcentricCircles := condition301
  propLogic74 _ _ _ fact1484 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)) (Y := (TopologyByExample.ConcentricCircles)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1493 : Nonempty (TopologyByExample.Fortissimo ℝ) := by
  have h2735 : Nonempty (TopologyByExample.Fortissimo ℝ) := (by
    let X := ℝ
    exact (inferInstance))
  exact h2735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1494 : Nonempty (ℕ → Bool) := by
  have h2737 : Nonempty (ℕ → Bool) := inferInstance
  exact h2737
theorem fact1495 : ¬(CompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2736 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1493
  have _h2738 : Nonempty (ℕ → Bool) := condition1494
  propLogic74 _ _ _ fact839 («conditional_rule.product-compact» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1496 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogic3 _ _ _ fact752 fact721 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem fact1497 : T1Space Bool :=
  propLogic5 _ _ fact1496 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact1498 : T1Space (ℕ → Bool) :=
  propLogic19 _ _ fact1497 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact1499 : FirstCountableTopology (ℕ → Bool) :=
  propLogic19 _ _ fact740 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact1500 : ¬(Subsingleton Bool) :=
  have h2751 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2751
  (by
    let X := Bool
    let h_nontrivial := h2751
    exact (not_subsingleton X))
theorem fact1501 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic27 _ _ fact1500 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact1502 : ¬(CompletelyNormalSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  propLogic124 _ _ _ _ _ _ _ _ _ fact857 fact1498 fact1499 fact1501 («conditional_rule.product-first-countable-not-completely-normal» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1503 : ¬(CountablyCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2755 : Nonempty (ℕ → Bool) := condition1494
  propLogic48 _ _ fact847 («conditional_rule.product-countably-compact-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1504 : ¬(FirstCountableTopology ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2758 : Nonempty (ℕ → Bool) := condition1494
  propLogic48 _ _ fact851 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1505 : CompactSpace (ℕ → Bool) :=
  propLogic19 _ _ fact722 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact1506 : LindelofSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic125 _ _ _ _ _ fact846 fact1505 («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1507 : ¬(PreconnectedSpace Bool) :=
  propLogic17 _ _ _ fact752 fact1500 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact1508 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic21 _ _ _ fact1507 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact1509 : ¬(LocallyConnectedSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2769 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1493
  have _h2770 : Nonempty (ℕ → Bool) := condition1494
  propLogic75 _ _ _ fact1508 («conditional_rule.product-locally-connected» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1510 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic9 _ _ fact1507 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact1511 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic22 _ _ _ fact1510 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact1512 : ¬(LocallyPathConnectedSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2777 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1493
  have _h2778 : Nonempty (ℕ → Bool) := condition1494
  propLogic75 _ _ _ fact1511 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1513 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2781 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1493
  have _h2782 : Nonempty (ℕ → Bool) := condition1494
  propLogic74 _ _ _ fact856 («conditional_rule.product-metrizable» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1514 : ¬(PerfectlyNormalSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2785 : Nonempty (ℕ → Bool) := condition1494
  propLogic48 _ _ fact857 («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1515 : ¬(SecondCountableTopology ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2788 : Nonempty (ℕ → Bool) := condition1494
  propLogic48 _ _ fact858 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1516 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2791 : Nonempty (ℕ → Bool) := condition1494
  propLogic48 _ _ fact855 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1517 : ¬(SeqCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  propLogic9 _ _ fact1503 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))))
theorem fact1518 : ¬(SigmaCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2796 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1493
  have _h2797 : Nonempty (ℕ → Bool) := condition1494
  propLogic74 _ _ _ fact838 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1519 : T0Space (ℕ → Bool) :=
  propLogic19 _ _ fact787 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact1520 : T0Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic23 _ _ _ fact859 fact1519 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1521 : T1Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic23 _ _ _ fact861 fact1498 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1522 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic5 _ _ fact752 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact1523 : T2Space Bool :=
  propLogic5 _ _ fact1522 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact1524 : T2Space (ℕ → Bool) :=
  propLogic19 _ _ fact1523 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact1525 : T2Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic23 _ _ _ fact863 fact1524 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1526 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact752 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact1527 : TotallyDisconnectedSpace Bool :=
  propLogic12 _ _ _ _ fact722 fact738 fact1526 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact1528 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic19 _ _ fact1527 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact1529 : TotallyDisconnectedSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic23 _ _ _ fact865 fact1528 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1530 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic5 _ _ fact752 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact1531 : TotallySeparatedSpace Bool :=
  propLogic30 _ _ _ fact1530 fact1507 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact1532 : T25Space Bool :=
  propLogic5 _ _ fact1531 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact1533 : T25Space (ℕ → Bool) :=
  propLogic19 _ _ fact1532 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact1534 : T25Space ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool)) :=
  propLogic23 _ _ _ fact862 fact1533 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1535 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.Fortissimo ℝ) × (ℕ → Bool))) :=
  have _h2832 : Nonempty (TopologyByExample.Fortissimo ℝ) := condition1493
  have _h2833 : Nonempty (ℕ → Bool) := condition1494
  propLogic74 _ _ _ fact849 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.Fortissimo ℝ)) (Y := (ℕ → Bool)))
theorem fact1536 : ∃ s : Set TopologyByExample.RadialInterval, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le
theorem fact1537 : PerfectlyNormalSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1538 : ¬(FirstCountableTopology TopologyByExample.RadialInterval) := TopologyByExample.RadialInterval.not_firstCountableTopology
theorem fact1539 : ¬(CountablyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic4 _ _ _ fact1537 fact1538 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1540 : ¬(CompactSpace TopologyByExample.RadialInterval) :=
  propLogic1 _ _ fact1539 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1541 : CompletelyNormalSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1537 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1542 : NormalSpace TopologyByExample.RadialInterval :=
  propLogic5 _ _ fact1541 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialInterval)))
theorem fact1543 : T1Space TopologyByExample.RadialInterval := inferInstance
theorem fact1544 : R0Space TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1543 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RadialInterval)))
theorem fact1545 : CompletelyRegularSpace TopologyByExample.RadialInterval :=
  propLogic23 _ _ _ fact1542 fact1544 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1546 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialInterval := inferInstance
theorem fact1547 : PreconnectedSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1546 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1548 : ¬(∀ s : Set TopologyByExample.RadialInterval, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic79 _ _ fact1536 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.RadialInterval)) (h1 := h1))
theorem fact1549 : TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1537 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialInterval)))
theorem fact1550 : T0Space TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1543 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialInterval)))
theorem fact1551 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialInterval :=
  propLogic41 _ _ _ fact1545 fact1550 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RadialInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1552 : Nonempty TopologyByExample.RadialInterval := by
  have h2858 : Nonempty TopologyByExample.RadialInterval := inferInstance
  exact h2858
theorem fact1553 : TopologyByExample.HasClosedPoint TopologyByExample.RadialInterval :=
  have _h2859 : Nonempty TopologyByExample.RadialInterval := condition1552
  propLogic0 _ _ fact1543 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialInterval)))
theorem fact1554 : ¬(LindelofSpace TopologyByExample.RadialInterval) :=
  propLogic9 _ _ fact1548 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.RadialInterval)))
theorem fact1555 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialInterval := TopologyByExample.RadialInterval.locallyArcConnectedSpace
theorem fact1556 : LocallyPathConnectedSpace TopologyByExample.RadialInterval :=
  propLogic5 _ _ fact1555 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1557 : LocallyConnectedSpace TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1556 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialInterval)))
theorem fact1558 : RegularSpace TopologyByExample.RadialInterval :=
  propLogic5 _ _ fact1545 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialInterval)))
theorem fact1559 : ¬(SecondCountableTopology TopologyByExample.RadialInterval) :=
  propLogic9 _ _ fact1538 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1560 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.RadialInterval) :=
  propLogic72 _ _ _ fact1536 fact1549 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RadialInterval)) (h2 := h2))
theorem fact1561 : ¬(SeqCompactSpace TopologyByExample.RadialInterval) :=
  propLogic9 _ _ fact1539 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.RadialInterval)))
theorem fact1562 : ¬(SigmaCompactSpace TopologyByExample.RadialInterval) :=
  propLogic9 _ _ fact1554 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RadialInterval)))
theorem fact1563 : T25Space TopologyByExample.RadialInterval :=
  propLogic5 _ _ fact1551 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialInterval)))
theorem fact1564 : T2Space TopologyByExample.RadialInterval :=
  propLogic0 _ _ fact1563 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialInterval)))
theorem fact1565 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialInterval) :=
  propLogic24 _ _ _ fact1537 fact1538 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.RadialInterval)))
theorem fact1566 : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1567 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem fact1568 : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic4 _ _ _ fact1566 fact1567 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1569 : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem fact1570 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1571 : T1Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1566 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1572 : R0Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1571 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1573 : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic23 _ _ _ fact1570 fact1572 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1574 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
theorem fact1575 : ¬(CountablyCompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1574 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1576 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_scatteredSpace
theorem fact1577 : ¬(DiscreteTopology TopologyByExample.RudinDowker.Space) :=
  propLogic1 _ _ fact1576 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1578 : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact1579 : ¬(FirstCountableTopology TopologyByExample.RudinDowker.Space) :=
  propLogic126 _ _ _ _ fact1578 fact1571 fact1577 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1580 : T0Space TopologyByExample.RudinDowker.Space :=
  propLogic0 _ _ fact1571 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1581 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinDowker.Space :=
  propLogic41 _ _ _ fact1573 fact1580 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1582 : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogic5 _ _ fact1573 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1583 : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogic3 _ _ _ fact1578 fact1582 (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1584 : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogic9 _ _ fact1569 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1585 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic4 _ _ _ fact1583 fact1584 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1586 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogic41 _ _ _ fact1578 fact1571 (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1587 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic5 _ _ fact1586 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1588 : T25Space TopologyByExample.RudinDowker.Space :=
  propLogic5 _ _ fact1581 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact1589 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact356 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1590 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1591 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1590 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1592 : ¬(CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact368 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1593 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1594 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact1593 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1595 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1594 fact974 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1596 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact1594 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1597 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic5 _ _ fact974 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1598 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1596 fact1597 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1599 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1600 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1599 fact979 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1601 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact354 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1602 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1603 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1602 fact386 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1604 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1605 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1604 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1606 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic9 _ _ fact1590 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1607 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1606 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1608 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1607 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1609 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1610 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic41 _ _ _ fact1593 fact1609 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1611 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1610 fact400 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1612 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1606 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1613 : ¬(RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact367 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1614 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1615 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1614 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1616 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1615 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1617 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic74 _ _ _ fact1614 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1618 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact1599 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1619 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ fact1618 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1620 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic11 _ _ _ fact1619 fact1594 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1621 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1620 fact371 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1622 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact355 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1623 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1609 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1624 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ fact1623 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1625 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic73 _ _ _ fact1624 fact364 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1626 : ¬(T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact365 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1627 : ¬(T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact395 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1628 : ¬(T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact435 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1629 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact1630 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic84 _ _ _ fact1629 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1631 : ¬(CompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic74 _ _ _ fact1630 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1632 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact1633 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact1634 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic103 _ _ _ fact1632 fact1633 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1635 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic48 _ _ fact1634 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1636 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic34 _ _ _ fact1635 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1637 : ¬(CompletelyNormalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic74 _ _ _ fact1636 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1638 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact1639 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact1640 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic23 _ _ _ fact1638 fact1639 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1641 : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic23 _ _ _ fact1640 fact1639 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1642 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact1643 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact1644 : CompletelyRegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic63 _ _ _ _ fact1642 fact1643 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact1645 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic110 _ _ _ fact1641 fact1644 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1646 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1647 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic5 _ _ fact1646 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact1648 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1647 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1649 : CompletelyRegularSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic73 _ _ _ fact1645 fact1648 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1650 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact1651 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact1650 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1652 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact1653 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact1652 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1654 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic110 _ _ _ fact1651 fact1653 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1655 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1656 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic5 _ _ fact1655 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1657 : CountablyCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic73 _ _ _ fact1654 fact1656 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1658 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic24 _ _ _ fact1651 fact1629 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1659 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic84 _ _ _ fact1658 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1660 : ¬(LindelofSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic74 _ _ _ fact1659 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1661 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact1662 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic63 _ _ _ _ fact1642 fact1643 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1663 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic110 _ _ _ fact1661 fact1662 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1664 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic5 _ _ fact1646 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1665 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1664 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact1666 : NormalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic73 _ _ _ fact1663 fact1665 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1667 : RegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic63 _ _ _ _ fact1642 fact1643 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact1668 : RegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic110 _ _ _ fact1640 fact1667 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1669 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic5 _ _ fact1648 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact1670 : RegularSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic73 _ _ _ fact1668 fact1669 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1671 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic110 _ _ _ fact1650 fact1652 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1672 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact1673 : SeqCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ _ fact1655 fact1672 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1674 : SeqCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic73 _ _ _ fact1671 fact1673 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1675 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic9 _ _ fact1658 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1676 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic84 _ _ _ fact1675 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1677 : ¬(SigmaCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic74 _ _ _ fact1676 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1678 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h3058 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h3058
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h3058
    exact (not_subsingleton X))
theorem fact1679 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic31 _ _ _ fact1646 fact1678 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1680 : ¬(T0Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic75 _ _ _ fact1679 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1681 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic9 _ _ fact1679 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact1682 : ¬(T1Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic75 _ _ _ fact1681 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1683 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic5 _ _ fact1646 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1684 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic17 _ _ _ fact1672 fact1678 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact1685 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic24 _ _ _ fact1683 fact1684 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1686 : ¬(T2Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic75 _ _ _ fact1685 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1687 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic0 _ _ fact1646 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact1688 : ¬(Finite (WithTopology (ℕ) ⊤)) := TopologyByExample.IndiscreteCardinality.nat_not_finite
theorem fact1689 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic35 _ _ _ fact1655 fact1688 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithTopology (ℕ) ⊤)))
theorem fact1690 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic31 _ _ _ fact1687 fact1689 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1691 : ¬(TotallyDisconnectedSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic75 _ _ _ fact1690 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1692 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic9 _ _ fact1685 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1693 : ¬(TotallySeparatedSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic75 _ _ _ fact1692 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1694 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic9 _ _ fact1685 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1695 : ¬(T25Space ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤))) :=
  propLogic75 _ _ _ fact1694 («conditional_rule.sum-urysohn» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1696 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic32 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact1697 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic5 _ _ fact1696 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1698 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic110 _ _ _ fact1639 fact1697 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1699 : WeaklyLocallyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic5 _ _ fact1655 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1700 : WeaklyLocallyCompactSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic73 _ _ _ fact1698 fact1699 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1701 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact1702 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact1701 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1703 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic78 _ _ _ _ fact1638 fact1702 fact1639 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact1704 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact1705 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic0 _ _ fact1704 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact1706 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic78 _ _ _ _ fact1642 fact1705 fact1643 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact1707 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic109 _ _ _ fact1706 fact1643 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact1708 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic110 _ _ _ fact1703 fact1707 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1709 : ZeroDimensionalSpace ((TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) ⊕ (WithTopology (ℕ) ⊤)) :=
  propLogic73 _ _ _ fact1708 fact1647 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) (Y := (WithTopology (ℕ) ⊤)))
theorem fact1710 : CompactSpace (Ultrafilter ℕ) := inferInstance
theorem fact1711 : T2Space (Ultrafilter ℕ) := inferInstance
theorem fact1712 : TopologyByExample.RealcompactSpace (Ultrafilter ℕ) :=
  propLogic41 _ _ _ fact1710 fact1711 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (Ultrafilter ℕ)))
theorem fact1713 : CompletelyRegularSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ fact1712 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (Ultrafilter ℕ)))
theorem fact1714 : CompletelyRegularSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic81 _ _ _ fact1648 fact1713 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1715 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic5 _ _ fact1710 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
theorem fact1716 : CountablyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic81 _ _ _ fact1656 fact1715 («conditional_rule.sum-countably-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1717 : NormalSpace (Ultrafilter ℕ) :=
  propLogic41 _ _ _ fact1710 fact1711 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Ultrafilter ℕ)))
theorem fact1718 : NormalSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic81 _ _ _ fact1665 fact1717 («conditional_rule.sum-normal» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1719 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic5 _ _ fact1710 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact1720 : RegularSpace (Ultrafilter ℕ) :=
  propLogic23 _ _ _ fact1711 fact1719 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
theorem fact1721 : RegularSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic81 _ _ _ fact1669 fact1720 («conditional_rule.sum-regular» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1722 : SecondCountableTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact1723 : TopologicalSpace.SeparableSpace (WithTopology (ℕ) ⊤) :=
  propLogic5 _ _ fact1722 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℕ) ⊤)))
theorem fact1724 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.separableSpace
theorem fact1725 : TopologicalSpace.SeparableSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic81 _ _ _ fact1723 fact1724 («conditional_rule.sum-separable» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1726 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
theorem fact1727 : ¬(SeqCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic49 _ _ _ fact1726 («conditional_rule.sum-sequentially-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1728 : ¬(T0Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic46 _ _ _ fact1679 («conditional_rule.sum-t0» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1729 : ¬(T1Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic46 _ _ _ fact1681 («conditional_rule.sum-t1» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1730 : ¬(T2Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic46 _ _ _ fact1685 («conditional_rule.sum-t2» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1731 : ¬(TotallyDisconnectedSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic46 _ _ _ fact1690 («conditional_rule.sum-totally-disconnected» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1732 : ¬(TotallySeparatedSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic46 _ _ _ fact1692 («conditional_rule.sum-totally-separated» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1733 : ¬(T25Space ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ))) :=
  propLogic46 _ _ _ fact1694 («conditional_rule.sum-urysohn» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1734 : WeaklyLocallyCompactSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic81 _ _ _ fact1699 fact1719 («conditional_rule.sum-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1735 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
theorem fact1736 : TotallySeparatedSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ _ fact1735 fact1711 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Ultrafilter ℕ)))
theorem fact1737 : TotallyDisconnectedSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ fact1736 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Ultrafilter ℕ)))
theorem fact1738 : ZeroDimensionalSpace (Ultrafilter ℕ) :=
  propLogic78 _ _ _ _ fact1711 fact1737 fact1719 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (Ultrafilter ℕ)))
theorem fact1739 : ZeroDimensionalSpace ((WithTopology (ℕ) ⊤) ⊕ (Ultrafilter ℕ)) :=
  propLogic81 _ _ _ fact1647 fact1738 («conditional_rule.sum-zero-dimensional» (X := (WithTopology (ℕ) ⊤)) (Y := (Ultrafilter ℕ)))
theorem fact1740 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact356 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1741 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h3170 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3170
  (by
    let X := ℕ
    let h_infinite := h3170
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1742 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact1741 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact1743 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h3174 : Countable ℕ := inferInstance
  let : Countable ℕ := h3174
  have h3175 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3175
  (by
    let X := ℕ
    let h_countable := h3174
    let h_infinite := h3175
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1744 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic9 _ _ fact1743 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1745 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic14 _ _ _ fact1742 fact1744 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact1746 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1745 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact1747 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic18 _ _ fact1746 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1748 : ¬(CompletelyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic75 _ _ _ fact1747 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1749 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact368 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1750 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic32 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1751 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact974 fact1750 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1752 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic32 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1753 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact1597 fact1752 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1754 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h3195 : Countable ℕ := inferInstance
  let : Countable ℕ := h3195
  (by
    let X := ℕ
    let h_countable := h3195
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact1755 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact1754 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1756 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic19 _ _ fact1755 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1757 : FirstCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact979 fact1756 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1758 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact354 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1759 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1760 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic19 _ _ fact1759 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1761 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact386 fact1760 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1762 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h3210 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3210
  (by
    let X := ℕ
    let h_infinite := h3210
    exact (inferInstance))
theorem fact1763 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic15 _ _ _ fact1762 fact1743 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1764 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic18 _ _ fact1763 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1765 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic75 _ _ _ fact1764 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1766 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact396 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1767 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic32 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1768 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact400 fact1767 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1769 : ¬(PerfectlyNormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact408 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1770 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact367 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1771 : ¬(SecondCountableTopology ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact413 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1772 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1773 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic19 _ _ fact1772 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1774 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact416 fact1773 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1775 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic32 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1776 : SeqCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact371 fact1775 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1777 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact355 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1778 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1779 : T0Space (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact1778 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1780 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic19 _ _ fact1779 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1781 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact364 fact1780 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1782 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact365 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1783 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact395 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1784 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic74 _ _ _ fact435 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1785 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic32 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1786 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic73 _ _ _ fact1017 fact1785 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1787 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact1788 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact1789 : T2Space TopologyByExample.Appert :=
  propLogic0 _ _ fact1788 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact1790 : T1Space TopologyByExample.Appert :=
  propLogic0 _ _ fact1789 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact1791 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact1792 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact1791 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact1793 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic2 _ _ _ _ fact1787 fact1790 fact1792 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1794 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact1793 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact1795 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic20 _ _ fact1794 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.Appert)))
theorem fact1796 : Countable TopologyByExample.Appert := inferInstance
theorem fact1797 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact1798 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic5 _ _ fact1797 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact1799 : NormalSpace TopologyByExample.Appert :=
  propLogic5 _ _ fact1798 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact1800 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogic104 _ _ _ _ fact1796 fact1790 fact1799 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact1801 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic19 _ _ fact1800 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact1802 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic0 _ _ fact1801 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.Appert))))
theorem fact1803 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic5 _ _ fact1796 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact1804 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact1788 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact1805 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic127 _ _ _ _ _ fact1799 fact1789 fact1803 fact1804 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact1806 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact1805 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact1807 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic82 _ _ fact1806 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact1808 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic32 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.Appert)))
theorem fact1809 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic0 _ _ fact1808 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.Appert))))
theorem fact1810 : LindelofSpace TopologyByExample.Appert :=
  propLogic5 _ _ fact1796 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact1811 : ¬(CountablyCompactSpace TopologyByExample.Appert) :=
  propLogic8 _ _ _ fact1810 fact1794 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Appert)))
theorem fact1812 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic18 _ _ fact1811 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.Appert)))
theorem fact1813 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic32 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.Appert)))
theorem fact1814 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic19 _ _ fact1810 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.Appert)))
theorem fact1815 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic7 _ _ _ fact1804 fact1792 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1816 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic20 _ _ fact1815 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.Appert)))
theorem fact1817 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact1800 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact1818 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic85 _ _ _ fact1799 fact1817 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact1819 : RegularSpace TopologyByExample.Appert :=
  propLogic5 _ _ fact1806 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact1820 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic5 _ _ fact1819 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.Appert)))
theorem fact1821 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic4 _ _ _ fact1790 fact1792 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact1822 : ¬(Finite TopologyByExample.Appert) :=
  propLogic9 _ _ fact1821 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact1823 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic41 _ _ _ fact1787 fact1790 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact1824 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Appert) :=
  propLogic44 _ _ fact1823 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Appert)))
theorem fact1825 : ¬(SeqCompactSpace TopologyByExample.Appert) :=
  propLogic128 _ _ _ fact1822 fact1824 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Appert)) (h2 := h2))
theorem fact1826 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic18 _ _ fact1825 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.Appert)))
theorem fact1827 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic19 _ _ fact1803 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact1828 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic5 _ _ fact1797 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact1829 : T0Space TopologyByExample.Appert :=
  propLogic5 _ _ fact1828 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact1830 : T0Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic82 _ _ fact1829 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.Appert)))
theorem fact1831 : T1Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic82 _ _ fact1790 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.Appert)))
theorem fact1832 : T2Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic5 _ _ fact1789 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.Appert)))
theorem fact1833 : T25Space TopologyByExample.Appert :=
  propLogic5 _ _ fact1788 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Appert)))
theorem fact1834 : T25Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic82 _ _ fact1833 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.Appert)))
theorem fact1835 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic83 _ _ fact1794 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact1836 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic20 _ _ fact1404 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1837 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic20 _ _ fact1407 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1838 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic83 _ _ fact1410 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1839 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic32 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1840 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic0 _ _ fact1839 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))))
theorem fact1841 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic18 _ _ fact1413 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1842 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic18 _ _ fact1420 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1843 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic19 _ _ fact1422 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1844 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic20 _ _ fact1423 («conditional_rule.uniform-cone-locally-connected-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1845 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic20 _ _ fact1424 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1846 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))) :=
  propLogic85 _ _ _ fact1431 fact1416 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1847 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic18 _ _ fact1432 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1848 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic20 _ _ fact1433 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1849 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic20 _ _ fact1436 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1850 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic18 _ _ fact1439 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1851 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic18 _ _ fact1440 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1852 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic18 _ _ fact1441 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1853 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski)))) :=
  propLogic83 _ _ fact1404 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.SineInsertionConstruction.Space) × (TopologyByExample.FortissimoSierpinski))))
theorem fact1854 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1855 : Nonempty TopologyByExample.LongRay := by
  have h3381 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h3381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1856 : Nonempty TopologyByExample.ContinuumCube := by
  have h3383 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h3383
theorem fact1857 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3382 : Nonempty TopologyByExample.LongRay := condition1855
  have _h3384 : Nonempty TopologyByExample.ContinuumCube := condition1856
  propLogic84 _ _ _ fact1854 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1858 : ¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact1857 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1859 : ¬(CompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1858 («conditional_rule.uniform-cone-compact-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1860 : ¬(CompletelyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1746 («conditional_rule.sum-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1861 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1860 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1862 : Countable (CofiniteTopology ℕ) :=
  have h3396 : Countable ℕ := inferInstance
  let : Countable ℕ := h3396
  (by
    let X := ℕ
    let h_countable := h3396
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact1863 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1864 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h3400 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3400
  (by
    let X := ℕ
    let h_infinite := h3400
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1865 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1866 : Nonempty (CofiniteTopology ℕ) := by
  have h3402 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3402
  have h3401 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3402
    exact (inferInstance))
  exact h3401
theorem fact1867 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h3403 : Nonempty (CofiniteTopology ℕ) := condition1866
  propLogic42 _ _ _ _ _ _ fact1863 fact1754 fact1778 fact1864 fact1865 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1868 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic17 _ _ _ fact1862 fact1867 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1869 : ¬(CompletelyRegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1868 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1870 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic83 _ _ fact1869 («conditional_rule.uniform-cone-completely-regular» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1871 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic5 _ _ fact1863 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1872 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact1873 : CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1871 fact1872 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1874 : CountablyCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic19 _ _ fact1873 («conditional_rule.uniform-cone-countably-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1875 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact1876 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact1877 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1876 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact1878 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact1879 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic44 _ _ fact1878 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact1880 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic45 _ _ _ _ fact1875 fact1877 fact1879 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact1881 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3423 : Nonempty TopologyByExample.LongRay := condition1855
  propLogic20 _ _ fact1880 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1882 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact1881 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1883 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic18 _ _ fact1882 («conditional_rule.uniform-cone-first-countable» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1884 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable
theorem fact1885 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact1884 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1886 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3432 : Nonempty TopologyByExample.ContinuumCube := condition1856
  propLogic20 _ _ fact1885 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1887 : ¬(LindelofSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact1886 («conditional_rule.sum-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1888 : ¬(LindelofSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic18 _ _ fact1887 («conditional_rule.uniform-cone-lindelof» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1889 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1890 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic5 _ _ fact1889 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1891 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact1890 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1892 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact1893 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact1892 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1894 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1893 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact1895 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact1891 fact1894 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1896 : LocallyConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1759 fact1895 («conditional_rule.sum-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1897 : LocallyConnectedSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic5 _ _ fact1896 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1898 : ¬(LocallyPathConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1763 («conditional_rule.sum-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1899 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1898 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1900 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h3458 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3458
  (by
    let X := ℕ
    let h_infinite := h3458
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1901 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1900 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1902 : ¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1901 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1903 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1902 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1904 : ¬(NormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1745 («conditional_rule.sum-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1905 : ¬(NormalSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1904 («conditional_rule.uniform-cone-normal-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1906 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic9 _ _ fact1746 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1907 : ¬(PerfectlyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1906 («conditional_rule.sum-perfectly-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1908 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic18 _ _ fact1907 («conditional_rule.uniform-cone-perfectly-normal» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1909 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic9 _ _ fact1900 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1910 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic17 _ _ _ fact1779 fact1909 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1911 : ¬(RegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1910 («conditional_rule.sum-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1912 : ¬(RegularSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1911 («conditional_rule.uniform-cone-regular-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1913 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact1914 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic9 _ _ fact1913 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact1915 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact1914 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1916 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3487 : Nonempty TopologyByExample.ContinuumCube := condition1856
  propLogic20 _ _ fact1915 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1917 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact1916 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1918 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1917 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1919 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3494 : Nonempty TopologyByExample.ContinuumCube := condition1856
  propLogic20 _ _ fact1914 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1920 : ¬(TopologicalSpace.SeparableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact1919 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1921 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic18 _ _ fact1920 («conditional_rule.uniform-cone-separable» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1922 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact1923 : ¬(SeqCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact1922 («conditional_rule.sum-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1924 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic18 _ _ fact1923 («conditional_rule.uniform-cone-sequentially-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1925 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic9 _ _ fact1885 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1926 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3507 : Nonempty TopologyByExample.LongRay := condition1855
  have _h3508 : Nonempty TopologyByExample.ContinuumCube := condition1856
  propLogic84 _ _ _ fact1925 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1927 : ¬(SigmaCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact1926 («conditional_rule.sum-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1928 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic18 _ _ fact1927 («conditional_rule.uniform-cone-sigma-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1929 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1930 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h3518 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h3517 : T2Space TopologyByExample.LongRay := propLogic5 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact1929 h3518
    exact h3517
theorem fact1931 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact1930 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact1932 : T0Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact1931 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact1933 : T0Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1877 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact1934 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact1932 fact1933 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1935 : T0Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1779 fact1934 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1936 : T0Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic82 _ _ fact1935 («conditional_rule.uniform-cone-t0» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1937 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic11 _ _ _ fact1931 fact1877 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1938 : T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic73 _ _ _ fact1778 fact1937 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1939 : T1Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic82 _ _ fact1938 («conditional_rule.uniform-cone-t1» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1940 : ¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1900 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1941 : ¬(T2Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic20 _ _ fact1940 («conditional_rule.uniform-cone-t2-reflection» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1942 : ¬(T25Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic74 _ _ _ fact1909 («conditional_rule.sum-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1943 : ¬(T25Space (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic83 _ _ fact1942 («conditional_rule.uniform-cone-urysohn» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1944 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic83 _ _ fact1858 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1945 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1946 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ _ fact1945 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1947 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic20 _ _ fact1946 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1948 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact1949 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact1948 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1950 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic20 _ _ fact1949 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1951 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic41 _ _ _ fact1875 fact1876 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1952 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact1951 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1953 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1954 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3559 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h3558 : T2Space TopologyByExample.LongLine := propLogic5 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1953 h3559
    exact h3558
theorem fact1955 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1956 : RegularSpace TopologyByExample.LongLine :=
  propLogic23 _ _ _ fact1954 fact1955 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1957 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic23 _ _ _ fact1956 fact1955 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1958 : CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1952 fact1957 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1959 : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic82 _ _ fact1958 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1960 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact1875 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1961 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1962 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1961 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1963 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1960 fact1962 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1964 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic19 _ _ fact1963 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1965 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact1880 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1966 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic18 _ _ fact1965 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1967 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongLine) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded (fun hs ↦ (TopologyByExample.LongLine.bddAbove_bddBelow_of_countable hs).1)
theorem fact1968 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact1967 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1969 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ _ fact1968 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1970 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic18 _ _ fact1969 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1971 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1972 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic5 _ _ fact1971 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1973 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic0 _ _ fact1972 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1974 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1894 fact1973 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1975 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic5 _ _ fact1974 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1976 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1893 fact1972 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1977 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic28 _ _ fact1976 («conditional_rule.uniform-cone-locally-path-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1978 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ fact1948 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1979 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact1978 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact1980 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact1979 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1981 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic20 _ _ fact1980 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1982 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic41 _ _ _ fact1875 fact1876 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1983 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3608 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h3607 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic0 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1953 h3608
    exact h3607
theorem fact1984 : NormalSpace TopologyByExample.LongLine :=
  propLogic5 _ _ fact1983 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1985 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1982 fact1984 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1986 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact1960 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1987 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic5 _ _ fact1962 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1988 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1986 fact1987 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1989 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic85 _ _ _ fact1985 fact1988 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1990 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact1978 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1991 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic18 _ _ fact1990 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1992 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact1875 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact1993 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic23 _ _ _ fact1876 fact1992 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact1994 : RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1993 fact1956 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1995 : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic5 _ _ fact1994 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1996 : ¬(TopologyByExample.CountableSpread TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_countableSpread
theorem fact1997 : ¬(HereditarilyLindelofSpace TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ fact1996 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-spread» (X := (TopologyByExample.ContinuumCube)))
theorem fact1998 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ fact1997 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact1999 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact1998 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2000 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic20 _ _ fact1999 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2001 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact2002 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic9 _ _ fact2001 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact2003 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ _ fact2002 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2004 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic18 _ _ fact2003 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2005 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact2006 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic74 _ _ _ fact2005 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2007 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic18 _ _ fact2006 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2008 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic9 _ _ fact1968 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact2009 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic75 _ _ _ fact2008 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2010 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic18 _ _ fact2009 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2011 : T1Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact1954 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact2012 : T0Space TopologyByExample.LongLine :=
  propLogic0 _ _ fact2011 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact2013 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1933 fact2012 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2014 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic82 _ _ fact2013 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2015 : T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1877 fact2011 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2016 : T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic82 _ _ fact2015 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2017 : T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact1876 fact1954 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2018 : T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic5 _ _ fact2017 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2019 : T25Space TopologyByExample.ContinuumCube :=
  propLogic11 _ _ _ fact1933 fact1993 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact2020 : T25Space TopologyByExample.LongLine :=
  propLogic11 _ _ _ fact2012 fact1956 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact2021 : T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic73 _ _ _ fact2019 fact2020 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact2022 : T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic82 _ _ fact2021 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2023 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic83 _ _ fact1946 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact2024 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact2025 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2026 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h3681 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h3680 : CompletelyNormalSpace unitInterval := propLogic0 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact2025 h3681
    exact h3680
theorem fact2027 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact2028 : RegularSpace unitInterval :=
  propLogic5 _ _ fact2027 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact2029 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic5 _ _ fact2024 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact2030 : CompletelyRegularSpace unitInterval :=
  propLogic23 _ _ _ fact2028 fact2029 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
theorem fact2031 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact2032 : CountablyCompactSpace unitInterval :=
  propLogic5 _ _ fact2024 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact2033 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact2034 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact2035 : FirstCountableTopology unitInterval :=
  propLogic0 _ _ fact2027 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
theorem fact2036 : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic5 _ _ fact2027 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)))
theorem fact2037 : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogic0 _ _ fact2036 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)))
theorem fact2038 : SecondCountableTopology unitInterval :=
  propLogic5 _ _ fact2034 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact2039 : LindelofSpace unitInterval :=
  propLogic0 _ _ fact2038 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (unitInterval)))
theorem fact2040 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact2041 : LocallyConnectedSpace unitInterval :=
  propLogic5 _ _ fact2033 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact2042 : LocallyPathConnectedSpace unitInterval :=
  propLogic5 _ _ fact2040 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact2043 : NormalSpace unitInterval :=
  propLogic5 _ _ fact2026 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
theorem fact2044 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact2045 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic38 _ _ fact2031 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2046 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h3709 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h3708 : SeqCompactSpace unitInterval := propLogic11 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) fact2025 fact2032 h3709
    exact h3708
theorem fact2047 : SigmaCompactSpace unitInterval :=
  propLogic5 _ _ fact2024 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact2048 : T2Space unitInterval :=
  propLogic5 _ _ fact2027 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact2049 : T1Space unitInterval :=
  propLogic0 _ _ fact2048 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact2050 : T0Space unitInterval :=
  propLogic0 _ _ fact2049 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact2051 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic9 _ _ fact2044 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact2052 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic9 _ _ fact2051 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact2053 : T25Space unitInterval :=
  propLogic5 _ _ fact2037 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (unitInterval)))
theorem fact2054 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic16 _ _ _ fact2050 fact2052 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact2055 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact921 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2056 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h3730 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition903
  propLogic0 _ _ fact2055 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2057 : T1Space TopologyByExample.CountableBouquet := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition2058 : Nonempty TopologyByExample.CountableBouquet := by
  have h3733 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h3733
theorem fact2059 : TopologyByExample.HasClosedPoint TopologyByExample.CountableBouquet :=
  have _h3734 : Nonempty TopologyByExample.CountableBouquet := condition2058
  propLogic0 _ _ fact2057 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact2060 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact923 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2061 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic86 _ _ _ _ _ fact2056 fact2059 fact2060 («conditional_rule.wedge-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2062 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic88 _ _ _ _ _ fact2056 fact2059 fact897 fact899 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2063 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ fact895 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2064 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ fact895 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2065 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic23 _ _ _ fact2063 fact2064 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2066 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact2055 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2067 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic23 _ _ _ fact2065 fact2066 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2068 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic5 _ _ fact899 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact2069 : R0Space TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact2057 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact2070 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic23 _ _ _ fact2068 fact2069 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact2071 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic88 _ _ _ _ _ fact2056 fact2059 fact2067 fact2070 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2072 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact2073 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact2074 : PreconnectedSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact2073 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact2075 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic88 _ _ _ _ _ fact2056 fact2059 fact2072 fact2074 («conditional_rule.wedge-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2076 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact922 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2077 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact2076 fact2060 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2078 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic86 _ _ _ _ _ fact2056 fact2059 fact2077 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2079 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic87 _ _ _ _ _ fact2056 fact2059 fact909 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2080 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact2081 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ fact2080 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact2082 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic89 _ _ _ _ _ fact2056 fact2059 fact2076 fact2081 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2083 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic89 _ _ _ _ _ fact2056 fact2059 fact915 fact917 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2084 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic90 _ _ _ _ _ fact2056 fact2059 fact926 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2085 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic89 _ _ _ _ _ fact2056 fact2059 fact2065 fact2068 («conditional_rule.wedge-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2086 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact2087 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact2086 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2088 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h3786 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition903
  propLogic9 _ _ fact2087 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2089 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic10 _ _ _ fact921 fact2088 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2090 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic90 _ _ _ _ _ fact2056 fact2059 fact2089 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2091 : PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic89 _ _ _ _ _ fact2056 fact2059 fact896 fact898 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2092 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ fact895 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2093 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic5 _ _ fact2070 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact2094 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic89 _ _ _ _ _ fact2056 fact2059 fact2092 fact2093 («conditional_rule.wedge-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2095 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic91 _ _ _ _ _ fact2056 fact2059 fact937 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2096 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet)) :=
  propLogic89 _ _ _ _ _ fact2056 fact2059 fact941 fact942 («conditional_rule.wedge-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2097 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic25 _ _ _ fact895 fact2060 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2098 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic90 _ _ _ _ _ fact2056 fact2059 fact2097 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2099 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic90 _ _ _ _ _ fact2056 fact2059 fact923 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2100 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic31 _ _ _ fact2076 fact923 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2101 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.CountableBouquet))) :=
  propLogic90 _ _ _ _ _ fact2056 fact2059 fact2100 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.CountableBouquet)))
theorem fact2102 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h3814 : Nonempty TopologyByExample.ContinuumCube := condition1856
  propLogic0 _ _ fact1877 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact2103 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic32 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2104 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic32 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2105 : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic129 _ _ _ _ _ fact2102 fact2103 fact1875 fact2104 («conditional_rule.wedge-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2106 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic130 _ _ _ _ _ fact2102 fact2103 fact1948 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2107 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3825 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition903
  propLogic33 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2108 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic131 _ _ _ _ _ fact2102 fact2103 fact2107 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2109 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic32 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2110 : CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic129 _ _ _ _ _ fact2102 fact2103 fact1960 fact2109 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2111 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic130 _ _ _ _ _ fact2102 fact2103 fact1880 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2112 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ fact1875 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact2113 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact2112 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact2114 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic32 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2115 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic132 _ _ _ _ _ fact2102 fact2103 fact2113 fact2114 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2116 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic19 _ _ fact915 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2117 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic132 _ _ _ _ _ fact2102 fact2103 fact1894 fact2116 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2118 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic18 _ _ fact926 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2119 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic133 _ _ _ _ _ fact2102 fact2103 fact2118 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2120 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic134 _ _ _ _ _ fact2102 fact2103 fact1979 («conditional_rule.wedge-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2121 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic32 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2122 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic132 _ _ _ _ _ fact2102 fact2103 fact1982 fact2121 («conditional_rule.wedge-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2123 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic134 _ _ _ _ _ fact2102 fact2103 fact1978 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2124 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3860 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition903
  propLogic33 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2125 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic133 _ _ _ _ _ fact2102 fact2103 fact2124 («conditional_rule.wedge-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2126 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic134 _ _ _ _ _ fact2102 fact2103 fact1998 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2127 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact2128 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic19 _ _ fact941 («conditional_rule.open-extension-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2129 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic132 _ _ _ _ _ fact2102 fact2103 fact2127 fact2128 («conditional_rule.wedge-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2130 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic134 _ _ _ _ _ fact2102 fact2103 fact2005 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2131 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic32 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2132 : SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic132 _ _ _ _ _ fact2102 fact2103 fact2112 fact2131 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2133 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic0 _ _ fact2055 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2134 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic19 _ _ fact2133 («conditional_rule.open-extension-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2135 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic132 _ _ _ _ _ fact2102 fact2103 fact1933 fact2134 («conditional_rule.wedge-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2136 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3883 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition903
  propLogic33 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2137 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic133 _ _ _ _ _ fact2102 fact2103 fact2136 («conditional_rule.wedge-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2138 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3888 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition903
  propLogic33 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2139 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic133 _ _ _ _ _ fact2102 fact2103 fact2138 («conditional_rule.wedge-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2140 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h3893 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition903
  propLogic33 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2141 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)))) :=
  propLogic133 _ _ _ _ _ fact2102 fact2103 fact2140 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem fact2142 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic32 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2143 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.ContinuumCube) (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic132 _ _ _ _ _ fact2102 fact2103 fact1992 fact2142 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared01
