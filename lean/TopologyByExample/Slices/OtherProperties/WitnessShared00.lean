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
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.AttachedDispersionFan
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
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.EllentuckAlmostDisjoint
public import TopologyByExample.Spaces.EllentuckBaire
public import TopologyByExample.Spaces.EllentuckCompactness
public import TopologyByExample.Spaces.EllentuckNormality
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IntervalTwoPoints
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLexicographicProduct
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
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
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.CountableDimensionObstructions
import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtentEmbeddings
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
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
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.EndomorphismMore
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.EverywhereDoubledArcs
public import TopologyByExample.Theorems.EverywhereDoubledMetacompact
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FixedMore
import TopologyByExample.Theorems.FixedPointProperty
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomotopyMoreLong
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocalSeparation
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
public import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalRayArcs
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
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
public import TopologyByExample.Theorems.SquareConeArcs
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
import TopologyByExample.Theorems.UpperMetacompactness
public import TopologyByExample.Theorems.WeaklyLindelof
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
theorem fact34 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact35 : ¬(Finite ℕ) :=
  have h57 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h57
  (by
    let X := ℕ
    let h_infinite := h57
    exact (Infinite.not_finite))
theorem fact36 : ¬(CompactSpace ℕ) :=
  propLogic8 _ _ _ fact34 fact35 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact37 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic9 _ _ fact36 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact38 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact39 : CompletelyRegularSpace ℕ :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact40 : CompletelyRegularSpace (ℕ → ℕ) :=
  propLogic10 _ _ fact39 («conditional_rule.countable-power-completely-regular» (X := (ℕ)))
theorem fact41 : ¬(Subsingleton ℕ) :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact42 : ¬(PreconnectedSpace ℕ) :=
  propLogic8 _ _ _ fact34 fact41 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact43 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic9 _ _ fact42 («conditional_rule.countable-power-connected» (X := (ℕ)))
theorem fact44 : Countable ℕ :=
  have h74 : Countable ℕ := inferInstance
  let : Countable ℕ := h74
  (by
    let X := ℕ
    let h_countable := h74
    exact (inferInstance))
theorem fact45 : LindelofSpace ℕ :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact46 : ¬(CountablyCompactSpace ℕ) :=
  propLogic11 _ _ _ fact45 fact36 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact47 : ¬(CountablyCompactSpace (ℕ → ℕ)) :=
  propLogic12 _ _ fact46 («conditional_rule.countable-power-countably-compact» (X := (ℕ)))
theorem fact48 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic13 _ _ fact41 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact49 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact50 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact49 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact51 : FirstCountableTopology ℕ :=
  propLogic1 _ _ fact50 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact52 : FirstCountableTopology (ℕ → ℕ) :=
  propLogic10 _ _ fact51 («conditional_rule.countable-power-first-countable» (X := (ℕ)))
theorem fact53 : TopologyByExample.DoorSpace ℕ :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition54 : Nonempty ℕ := by
  have h91 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h91
  have h90 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h91
    exact (inferInstance))
  exact h90
theorem fact55 : TopologyByExample.HasClosedPoint ℕ :=
  have _h92 : Nonempty ℕ := condition54
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (ℕ)))
theorem fact56 : TopologyByExample.HasClosedPoint (ℕ → ℕ) :=
  propLogic14 _ _ fact55 («conditional_rule.countable-power-has-closed-point» (X := (ℕ)))
theorem fact57 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic10 _ _ fact50 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact58 : LindelofSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → ℕ)))
theorem fact59 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic15 _ _ _ fact42 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact60 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic4 _ _ fact42 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact61 : ¬(LocallyPathConnectedSpace (ℕ → ℕ)) :=
  propLogic16 _ _ _ fact60 («conditional_rule.countable-power-locally-path-connected» (X := (ℕ)))
theorem fact62 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact63 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic10 _ _ fact62 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact64 : ParacompactSpace (ℕ → ℕ) :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → ℕ)))
theorem fact65 : T2Space ℕ :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact66 : T2Space (ℕ → ℕ) :=
  propLogic10 _ _ fact65 («conditional_rule.countable-power-t2» (X := (ℕ)))
theorem fact67 : NormalSpace (ℕ → ℕ) :=
  propLogic5 _ _ _ fact64 fact66 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℕ → ℕ)))
theorem fact68 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → ℕ)) :=
  propLogic9 _ _ fact60 («conditional_rule.countable-power-path-connected» (X := (ℕ)))
theorem fact69 : RegularSpace ℕ :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact70 : RegularSpace (ℕ → ℕ) :=
  propLogic10 _ _ fact69 («conditional_rule.countable-power-regular» (X := (ℕ)))
theorem fact71 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact72 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic10 _ _ fact71 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact73 : ¬(SeqCompactSpace ℕ) :=
  propLogic17 _ _ _ fact62 fact36 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact74 : ¬(SeqCompactSpace (ℕ → ℕ)) :=
  propLogic9 _ _ fact73 («conditional_rule.countable-power-sequentially-compact» (X := (ℕ)))
theorem fact75 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic18 _ _ fact36 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
theorem fact76 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact77 : T0Space ℕ :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact78 : T0Space (ℕ → ℕ) :=
  propLogic10 _ _ fact77 («conditional_rule.countable-power-t0» (X := (ℕ)))
theorem fact79 : T1Space ℕ :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact80 : T1Space (ℕ → ℕ) :=
  propLogic10 _ _ fact79 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact81 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact82 : TotallySeparatedSpace ℕ :=
  propLogic19 _ _ _ fact81 fact77 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact83 : TotallyDisconnectedSpace ℕ :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact84 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic10 _ _ fact83 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact85 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic10 _ _ fact82 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
theorem fact86 : T25Space ℕ :=
  propLogic7 _ _ _ fact77 fact69 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem fact87 : T25Space (ℕ → ℕ) :=
  propLogic10 _ _ fact86 («conditional_rule.countable-power-urysohn» (X := (ℕ)))
theorem fact88 : ¬(WeaklyLocallyCompactSpace (ℕ → ℕ)) :=
  propLogic18 _ _ fact36 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℕ)))
theorem fact89 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic10 _ _ fact81 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact90 : CompactSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.compactSpace
theorem fact91 : T1Space TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.t1Space
theorem fact92 : R0Space TopologyByExample.CircleDoubledSequence :=
  propLogic1 _ _ fact91 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact93 : T0Space TopologyByExample.CircleDoubledSequence :=
  propLogic1 _ _ fact91 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact94 : SigmaCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact95 : LindelofSpace TopologyByExample.CircleDoubledSequence :=
  propLogic1 _ _ fact94 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact96 : LocallyPathConnectedSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.locallyPathConnectedSpace
theorem fact97 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleDoubledSequence) := TopologyByExample.CircleDoubledSequence.not_locallyArcConnectedSpace
theorem fact98 : ¬(T2Space TopologyByExample.CircleDoubledSequence) :=
  propLogic20 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact99 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact100 : ¬(CompletelyRegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic21 _ _ _ _ fact93 fact95 fact99 (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact101 : ¬(NormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic22 _ _ _ fact92 fact100 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact102 : ¬(CompletelyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact103 : CountablyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact104 : ¬(DiscreteTopology TopologyByExample.CircleDoubledSequence) :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact105 : LocallyConnectedSpace TopologyByExample.CircleDoubledSequence :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact106 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic3 _ _ fact98 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact107 : ¬(PerfectlyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact108 : ¬(T25Space TopologyByExample.CircleDoubledSequence) :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact109 : ¬(RegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic8 _ _ _ fact93 fact108 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact110 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic17 _ _ _ fact105 fact104 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact111 : ¬(TotallySeparatedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact112 : WeaklyLocallyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic2 _ _ fact90 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact113 : ¬(ZeroDimensionalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic23 _ _ _ fact93 fact111 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact114 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition115 : Nonempty TopologyByExample.LongRay := by
  have h203 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition116 : Nonempty TopologyByExample.ContinuumCube := by
  have h205 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h205
theorem fact117 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h204 : Nonempty TopologyByExample.LongRay := condition115
  have _h206 : Nonempty TopologyByExample.ContinuumCube := condition116
  propLogic24 _ _ _ fact114 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact118 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact117 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact119 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic26 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact120 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact121 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic3 _ _ fact120 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact122 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact123 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact122 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact124 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic27 _ _ _ fact119 fact123 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition125 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := by
  have h221 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := inferInstance
  exact h221
theorem fact126 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h222 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition125
  propLogic28 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact127 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact128 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact129 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact130 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact131 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ _ fact130 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact132 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact133 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact134 : T1Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact135 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact136 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic30 _ _ fact135 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact137 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic31 _ _ _ _ fact132 fact134 fact136 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact138 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h239 : Nonempty TopologyByExample.LongRay := condition115
  propLogic12 _ _ fact137 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact139 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact138 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact140 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact141 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h247 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h246 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact140 h247
    exact h246
theorem fact142 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact143 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h249 : Nonempty TopologyByExample.LongRay := condition115
  propLogic1 _ _ fact142 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact144 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h252 : Nonempty TopologyByExample.ContinuumCube := condition116
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact145 : TopologyByExample.HasClosedPoint (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact143 fact144 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact146 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact145 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact147 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable
theorem fact148 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact147 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact149 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h260 : Nonempty TopologyByExample.ContinuumCube := condition116
  propLogic12 _ _ fact148 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact150 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact149 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact151 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact152 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact153 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h269 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition125
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact154 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact155 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact156 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact157 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact156 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact158 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic32 _ _ _ fact155 fact157 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact159 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h281 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition125
  propLogic28 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact160 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact161 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact160 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact162 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact163 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h289 : Nonempty TopologyByExample.ContinuumCube := condition116
  propLogic12 _ _ fact162 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact164 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact163 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact165 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic26 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact166 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact167 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact166 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact168 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact148 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact169 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h300 : Nonempty TopologyByExample.LongRay := condition115
  have _h301 : Nonempty TopologyByExample.ContinuumCube := condition116
  propLogic24 _ _ _ fact168 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact170 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic25 _ _ fact169 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact171 : T0Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact142 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact172 : T0Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact173 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact171 fact172 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact174 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ _ fact173 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact175 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h313 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition125
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact176 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h316 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition125
  propLogic28 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact177 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h319 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition125
  propLogic28 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact178 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic4 _ _ fact153 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact179 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact180 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact181 : WeaklyLocallyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact179 fact180 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact182 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic29 _ _ fact181 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact183 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  have _h330 : Nonempty (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := condition125
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact184 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition185 : Nonempty ℝ := by
  have h333 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition186 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h335 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h335
theorem fact187 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h334 : Nonempty ℝ := condition185
  have _h336 : Nonempty (Set.Ico (0 : ℝ) 1) := condition186
  propLogic33 _ _ _ fact184 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact188 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact189 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact188 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact190 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact191 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact189 fact190 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact192 : PerfectlyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact193 : CompletelyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact192 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact194 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact195 : CompletelyRegularSpace ℝ :=
  propLogic2 _ _ fact194 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact196 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact197 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact198 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact197 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact199 : CompletelyRegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ _ fact196 fact198 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact200 : CompletelyRegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact195 fact199 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact201 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact202 : PreconnectedSpace ℝ :=
  propLogic1 _ _ fact201 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact203 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact204 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact203 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact205 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact206 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact202 fact205 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact207 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact208 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact209 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic11 _ _ _ fact207 fact208 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact210 : ¬(CountablyCompactSpace ℝ) :=
  propLogic3 _ _ fact209 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact211 : ¬(CountablyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h369 : Nonempty (Set.Ico (0 : ℝ) 1) := condition186
  propLogic12 _ _ fact210 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact212 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact213 : ¬(Subsingleton ℝ) :=
  have _h374 : Nonempty ℝ := condition185
  propLogic4 _ _ fact212 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact214 : ¬(DiscreteTopology ℝ) :=
  propLogic34 _ _ _ fact202 fact213 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact215 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h377 : Nonempty (Set.Ico (0 : ℝ) 1) := condition186
  propLogic12 _ _ fact214 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact216 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact217 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact216 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact218 : FirstCountableTopology ℝ :=
  propLogic1 _ _ fact217 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact219 : FirstCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact220 : FirstCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact218 fact219 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact221 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact222 : T2Space ℝ :=
  propLogic2 _ _ fact221 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact223 : T1Space ℝ :=
  propLogic1 _ _ fact222 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact224 : TopologyByExample.HasClosedPoint ℝ :=
  have _h393 : Nonempty ℝ := condition185
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact225 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact226 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact227 : TopologyByExample.HasClosedPoint (Set.Ico (0 : ℝ) 1) :=
  have _h400 : Nonempty (Set.Ico (0 : ℝ) 1) := condition186
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact228 : TopologyByExample.HasClosedPoint (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact224 fact227 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact229 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact230 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact229 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact231 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact217 fact230 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact232 : LindelofSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact231 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact233 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact234 : LocallyConnectedSpace ℝ :=
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact235 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact236 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact235 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact237 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact234 fact236 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact238 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact239 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact238 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact240 : LocallyPathConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact233 fact239 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact241 : RegularSpace ℝ :=
  propLogic2 _ _ fact195 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact242 : RegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact241 fact196 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact243 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic2 _ _ fact217 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact244 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact245 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact243 fact244 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact246 : NormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ _ fact242 fact245 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact247 : ParacompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact248 : TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact201 fact204 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact249 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic2 _ _ fact217 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact250 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact230 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact251 : TopologicalSpace.SeparableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact249 fact250 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact252 : ¬(SeqCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact211 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact253 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact254 : SigmaCompactSpace ℝ :=
  propLogic1 _ _ fact253 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact255 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact197 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact256 : SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact254 fact255 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact257 : T0Space ℝ :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact258 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact259 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact257 fact258 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact260 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact223 fact226 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact261 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact222 fact225 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact262 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact263 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h463 : Nonempty (Set.Ico (0 : ℝ) 1) := condition186
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact264 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic23 _ _ _ fact204 fact263 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact265 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ fact264 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact266 : ¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h467 : Nonempty ℝ := condition185
  have _h468 : Nonempty (Set.Ico (0 : ℝ) 1) := condition186
  propLogic33 _ _ _ fact265 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact267 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact265 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact268 : ¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h473 : Nonempty ℝ := condition185
  have _h474 : Nonempty (Set.Ico (0 : ℝ) 1) := condition186
  propLogic33 _ _ _ fact267 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact269 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic2 _ _ fact189 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact270 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic1 _ _ fact269 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact271 : T25Space ℝ :=
  propLogic2 _ _ fact270 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact272 : TopologyByExample.SubmetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact273 : TopologyByExample.FunctionallyHausdorffSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact272 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact274 : T25Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact275 : T25Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact271 fact274 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact276 : WeaklyLocallyCompactSpace ℝ :=
  propLogic2 _ _ fact253 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact277 : WeaklyLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact276 fact198 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact278 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact184 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact279 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ _ fact205 fact278 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact280 : ¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h499 : Nonempty ℝ := condition185
  have _h500 : Nonempty (Set.Ico (0 : ℝ) 1) := condition186
  propLogic33 _ _ _ fact279 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact281 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
theorem fact282 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
theorem fact283 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
theorem fact284 : RegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact285 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact286 : CompletelyRegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic5 _ _ _ fact284 fact285 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact287 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
theorem fact288 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact287 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact289 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact290 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
theorem fact291 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic3 _ _ fact290 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact292 : TopologyByExample.EuclideanEmbeddable TopologyByExample.ClosedInfiniteBroom := TopologyByExample.EuclideanEmbeddable.planar
theorem fact293 : FirstCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact283 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact294 : FrechetUrysohnSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact295 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact283 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact296 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact295 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition297 : Nonempty TopologyByExample.ClosedInfiniteBroom := by
  have h523 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  exact h523
theorem fact298 : TopologyByExample.HasClosedPoint TopologyByExample.ClosedInfiniteBroom :=
  have _h524 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition297
  propLogic1 _ _ fact296 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact299 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact290 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact300 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic3 _ _ fact299 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact301 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact302 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact292 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact303 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact302 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact304 : SequentialSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact294 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact305 : SeqCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic7 _ _ _ fact304 fact289 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact306 : SigmaCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact307 : T0Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact296 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact308 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ _ fact288 fact291 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact309 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact308 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact310 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ _ fact288 fact300 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact311 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact312 : Finite Bool :=
  have h553 : Finite Bool := inferInstance
  let : Finite Bool := h553
  (by
    let X := Bool
    let h_finite := h553
    exact (inferInstance))
theorem fact313 : CompactSpace Bool :=
  propLogic1 _ _ fact312 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact314 : CompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact311 fact313 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact315 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact316 : RegularSpace unitInterval :=
  propLogic2 _ _ fact315 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact317 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact318 : CompletelyRegularSpace unitInterval :=
  propLogic5 _ _ _ fact316 fact317 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
theorem fact319 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact320 : CompletelyRegularSpace Bool :=
  propLogic2 _ _ fact319 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact321 : CompletelyRegularSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact318 fact320 («conditional_rule.sum-completely-regular» (X := (unitInterval)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition322 : Nonempty unitInterval := by
  have h567 : Nonempty unitInterval := inferInstance
  exact h567
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition323 : Nonempty Bool := by
  have h570 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h570
  have h569 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h570
    exact (inferInstance))
  exact h569
theorem fact324 : ¬(PreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h568 : Nonempty unitInterval := condition322
  have _h571 : Nonempty Bool := condition323
  propLogic28 _ («conditional_rule.sum-not-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact325 : CountablyCompactSpace unitInterval :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact326 : CountablyCompactSpace Bool :=
  propLogic2 _ _ fact313 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact327 : CountablyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact325 fact326 («conditional_rule.sum-countably-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact328 : FirstCountableTopology unitInterval :=
  propLogic1 _ _ fact315 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
theorem fact329 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact330 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact329 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact331 : FirstCountableTopology Bool :=
  propLogic1 _ _ fact330 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact332 : FirstCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact328 fact331 («conditional_rule.sum-first-countable» (X := (unitInterval)) (Y := (Bool)))
theorem fact333 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact334 : TopologyByExample.DoorSpace Bool :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (Bool)))
theorem fact335 : TopologyByExample.HasClosedPoint Bool :=
  have _h592 : Nonempty Bool := condition323
  propLogic2 _ _ fact334 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (Bool)))
theorem fact336 : TopologyByExample.HasClosedPoint TopologyByExample.IntervalTwoPoints.Space :=
  propLogic36 _ _ _ fact335 («conditional_rule.sum-has-closed-point» (X := (unitInterval)) (Y := (Bool)))
theorem fact337 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact338 : SecondCountableTopology unitInterval :=
  propLogic2 _ _ fact337 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact339 : LindelofSpace unitInterval :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (unitInterval)))
theorem fact340 : LindelofSpace Bool :=
  propLogic1 _ _ fact330 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (Bool)))
theorem fact341 : LindelofSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact339 fact340 («conditional_rule.sum-lindelof» (X := (unitInterval)) (Y := (Bool)))
theorem fact342 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact343 : LocallyConnectedSpace unitInterval :=
  propLogic2 _ _ fact342 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact344 : LocallyConnectedSpace Bool :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact345 : LocallyConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact343 fact344 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact346 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact347 : LocallyPathConnectedSpace unitInterval :=
  propLogic2 _ _ fact346 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact348 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact349 : LocallyPathConnectedSpace Bool :=
  propLogic2 _ _ fact348 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact350 : LocallyPathConnectedSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact347 fact349 («conditional_rule.sum-locally-path-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact351 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact352 : TopologicalSpace.MetrizableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact315 fact351 («conditional_rule.sum-metrizable» (X := (unitInterval)) (Y := (Bool)))
theorem fact353 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact354 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h624 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h623 : CompletelyNormalSpace unitInterval := propLogic1 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact353 h624
    exact h623
theorem fact355 : NormalSpace unitInterval :=
  propLogic2 _ _ fact354 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
theorem fact356 : TopologyByExample.FullyT4Space Bool :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact357 : NormalSpace Bool :=
  propLogic2 _ _ fact356 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact358 : NormalSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact355 fact357 («conditional_rule.sum-normal» (X := (unitInterval)) (Y := (Bool)))
theorem fact359 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  have _h632 : Nonempty unitInterval := condition322
  have _h633 : Nonempty Bool := condition323
  propLogic28 _ («conditional_rule.sum-not-path-connected» (X := (unitInterval)) (Y := (Bool)))
theorem fact360 : RegularSpace Bool :=
  propLogic2 _ _ fact320 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact361 : RegularSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact316 fact360 («conditional_rule.sum-regular» (X := (unitInterval)) (Y := (Bool)))
theorem fact362 : SecondCountableTopology TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact338 fact330 («conditional_rule.sum-second-countable» (X := (unitInterval)) (Y := (Bool)))
theorem fact363 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact364 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic37 _ _ fact363 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact365 : TopologicalSpace.SeparableSpace Bool :=
  propLogic2 _ _ fact330 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact366 : TopologicalSpace.SeparableSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact364 fact365 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact367 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h649 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h648 : SeqCompactSpace unitInterval := propLogic7 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) fact353 fact325 h649
    exact h648
theorem fact368 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact369 : SeqCompactSpace Bool :=
  propLogic38 _ _ _ fact313 fact368 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact370 : SeqCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact367 fact369 («conditional_rule.sum-sequentially-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact371 : SigmaCompactSpace unitInterval :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact372 : SigmaCompactSpace Bool :=
  propLogic2 _ _ fact313 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact373 : SigmaCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact371 fact372 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact374 : T2Space unitInterval :=
  propLogic2 _ _ fact315 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact375 : T1Space unitInterval :=
  propLogic1 _ _ fact374 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact376 : T0Space unitInterval :=
  propLogic1 _ _ fact375 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact377 : T0Space Bool :=
  propLogic2 _ _ fact368 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact378 : T0Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact376 fact377 («conditional_rule.sum-t0» (X := (unitInterval)) (Y := (Bool)))
theorem fact379 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogic38 _ _ _ fact333 fact312 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem fact380 : T1Space Bool :=
  propLogic2 _ _ fact379 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact381 : T1Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact375 fact380 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (Bool)))
theorem fact382 : T2Space Bool :=
  propLogic2 _ _ fact351 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact383 : T2Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact374 fact382 («conditional_rule.sum-t2» (X := (unitInterval)) (Y := (Bool)))
theorem fact384 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact385 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic4 _ _ fact384 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact386 : ¬(TotallyDisconnectedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic39 _ _ _ fact385 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (Bool)))
theorem fact387 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic4 _ _ fact385 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact388 : ¬(TotallySeparatedSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic39 _ _ _ fact387 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (Bool)))
theorem fact389 : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic2 _ _ fact315 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)))
theorem fact390 : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogic1 _ _ fact389 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)))
theorem fact391 : T25Space unitInterval :=
  propLogic2 _ _ fact390 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (unitInterval)))
theorem fact392 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact393 : ¬(Subsingleton Bool) :=
  have h702 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h702
  (by
    let X := Bool
    let h_nontrivial := h702
    exact (not_subsingleton X))
theorem fact394 : ¬(PreconnectedSpace Bool) :=
  propLogic8 _ _ _ fact333 fact393 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact395 : TotallySeparatedSpace Bool :=
  propLogic40 _ _ _ fact392 fact394 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact396 : T25Space Bool :=
  propLogic2 _ _ fact395 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact397 : T25Space TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact391 fact396 («conditional_rule.sum-urysohn» (X := (unitInterval)) (Y := (Bool)))
theorem fact398 : WeaklyLocallyCompactSpace Bool :=
  propLogic2 _ _ fact333 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (Bool)))
theorem fact399 : WeaklyLocallyCompactSpace TopologyByExample.IntervalTwoPoints.Space :=
  propLogic35 _ _ _ fact317 fact398 («conditional_rule.sum-weakly-locally-compact» (X := (unitInterval)) (Y := (Bool)))
theorem fact400 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic23 _ _ _ fact376 fact387 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact401 : ¬(ZeroDimensionalSpace TopologyByExample.IntervalTwoPoints.Space) :=
  propLogic39 _ _ _ fact400 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (Bool)))
theorem fact402 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact403 : BaireSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
theorem fact404 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h717 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h717
  (by
    let X := ℝ
    let h_uncountable := h717
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact405 : ¬(TopologyByExample.ClosedRetracts (TopologyByExample.CocountableTopology ℝ)) :=
  have h719 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h719
  (by
    let X := ℝ
    let h_uncountable := h719
    exact (TopologyByExample.CocountableTopology.not_closedRetracts))
theorem fact406 : ¬(TopologyByExample.CoverGames.SigmaRelative (TopologyByExample.CocountableTopology ℝ)) :=
  have h723 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h723
  (by
    let X := ℝ
    let h_uncountable := h723
    exact (TopologyByExample.CoverGames.not_sigma_cocountable))
theorem fact407 : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact406 (fun _ ↦ «conditional_rule.sigma-compact-implies-sigma-relatively-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact408 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact407 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact409 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact410 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h730 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h730
  (by
    let X := ℝ
    let h_uncountable := h730
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact411 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact410 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact412 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition413 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h736 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h736
  have h735 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h736
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h735
theorem fact414 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have _h737 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition413
  propLogic1 _ _ fact412 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact415 : TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact412 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact416 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
theorem fact417 : ¬(TopologyByExample.FixedPointProperty (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact416 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact418 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic41 _ _ _ _ fact414 fact415 fact417 (fun _ _ _ ↦ «conditional_rule.ultraconnected-closed-point-d-space-implies-fixed-point-property» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact419 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic32 _ _ _ fact411 fact418 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact420 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact419 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact421 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact412 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact422 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact404 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact423 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic8 _ _ _ fact411 fact422 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact424 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic42 _ _ _ fact421 fact423 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact425 : TopologyByExample.RadialMore.SigmaConnected (TopologyByExample.CocountableTopology ℝ) :=
  have h756 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h756
  (by
    let X := ℝ
    let h_uncountable := h756
    exact (TopologyByExample.RadialMore.cocountable))
theorem fact426 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact425 (fun _ ↦ «conditional_rule.sigma-connected-implies-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact427 : ¬(TopologyByExample.CountableDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h759 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h759
  (by
    let X := ℝ
    let h_uncountable := h759
    exact (TopologyByExample.CocountableTopology.not_countableDimensional))
theorem fact428 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact429 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic11 _ _ _ fact428 fact408 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact430 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact409 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact431 : ExtremallyDisconnected (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact410 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact432 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ _ fact402 fact412 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact433 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic11 _ _ _ fact432 fact430 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact434 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact433 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact435 : ¬(∀ x : (TopologyByExample.CocountableTopology ℝ), IsGδ ({x} : Set (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic43 _ _ _ _ fact403 fact410 fact422 (fun _ _ h3 ↦ «conditional_rule.baire-hyperconnected-gdelta-points-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)) (h3 := h3))
theorem fact436 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact410 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact437 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact432 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact438 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic11 _ _ _ fact437 fact430 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact439 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h783 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h783
  (by
    let X := ℝ
    let h_uncountable := h783
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact440 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic34 _ _ _ fact428 fact439 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact441 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic27 _ _ _ fact437 fact422 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact442 : ¬(PerfectlyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic22 _ _ _ fact412 fact435 (fun _ _ ↦ «conditional_rule.perfectly-normal-t1-implies-gdelta-points» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact443 : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact427 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact444 : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic44 _ _ _ fact431 fact443 (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact445 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact444 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact446 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact439 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact447 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact405 (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact448 : ¬(TotallyDisconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact426 fact430 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact449 : ¬(TotallySeparatedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact447 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact450 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact447 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact451 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact428 fact407 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact452 : Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne = Cardinal.aleph 1 := TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
theorem fact453 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
theorem fact454 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact453 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact455 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact456 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_semiregularSpace
theorem fact457 : ¬(RegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact456 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact458 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic27 _ _ _ fact455 fact457 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact459 : ¬(NormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact458 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact460 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact459 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact461 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact457 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact462 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
theorem fact463 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic38 _ _ _ fact462 fact455 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact464 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
theorem fact465 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact464 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact466 : ¬(PreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic42 _ _ _ fact463 fact465 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact467 : ¬(Countable TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic45 _ _ fact452 (fun h1 ↦ «conditional_rule.cardinality-aleph-one-implies-uncountable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)) (h1 := h1))
theorem fact468 : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
theorem fact469 : CountablyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic1 _ _ fact468 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact470 : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact471 : ¬(LindelofSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic20 _ _ _ fact469 fact454 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact472 : ¬(LocallyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic22 _ _ _ fact463 fact465 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact473 : ¬(TopologyByExample.LocallyHausdorffSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.LocallyHausdorffSpace.left
theorem fact474 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact472 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact475 : ¬(T2Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact473 (fun _ ↦ «conditional_rule.t2-implies-locally-hausdorff» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact476 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic3 _ _ fact475 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact477 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact466 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact478 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact460 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact479 : ¬(SecondCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic20 _ _ _ fact462 fact467 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact480 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
theorem fact481 : ¬(SigmaCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact471 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact482 : T0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic1 _ _ fact455 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact483 : ¬(TotallySeparatedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact475 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact484 : ¬(T25Space TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact475 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact485 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.weaklyLocallyCompactSpace
theorem fact486 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic4 _ _ fact461 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact487 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact488 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact489 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ _ fact132 fact133 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact490 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact489 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact491 : TopologyByExample.FixedPointProperty TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.fixedPointProperty
theorem fact492 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact491 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact493 : ¬(TopologyByExample.CountableSpread TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_countableSpread
theorem fact494 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact495 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact494 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact496 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact497 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic44 _ _ _ fact132 fact496 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact498 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact497 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact499 : ¬(HereditarilyLindelofSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact493 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-spread» (X := (TopologyByExample.ContinuumCube)))
theorem fact500 : ¬(IndiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact496 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact501 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact502 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact501 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact503 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact504 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact503 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact505 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact504 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact506 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact488 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact507 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact506 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact508 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ _ fact132 fact133 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact509 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact487 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact510 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ _ fact133 fact180 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact511 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact499 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact512 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact513 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic6 _ _ _ fact492 fact498 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact514 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact513 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact515 : T25Space TopologyByExample.ContinuumCube :=
  propLogic7 _ _ _ fact172 fact510 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact516 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic6 _ _ _ fact492 fact500 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact517 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_countablyParacompactSpace
theorem fact518 : ¬(CountablyCompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact517 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact519 : ¬(CompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact518 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact520 : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.submetrizableSpace
theorem fact521 : IsGδ (Set.diagonal TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic1 _ _ fact520 (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact522 : ∀ x : TopologyByExample.DeletedSequenceOfIntervals, IsGδ ({x} : Set TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic2 _ _ fact521 (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.DeletedSequenceOfIntervals)) (h1 := h1))
theorem fact523 : T1Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic2 _ _ fact522 (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.DeletedSequenceOfIntervals)) (h1 := h1))
theorem fact524 : SecondCountableTopology TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.instSecondCountableTopology
theorem fact525 : LindelofSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact524 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact526 : ¬(ParacompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic4 _ _ fact517 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact527 : ¬(RegularSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic23 _ _ _ fact525 fact526 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact528 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic27 _ _ _ fact523 fact527 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact529 : ¬(NormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact528 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact530 : ¬(CompletelyNormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact529 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact531 : ¬(CompletelyRegularSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact527 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact532 : PreconnectedSpace TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.preconnectedSpace
theorem fact533 : FirstCountableTopology TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact524 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact534 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact520 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition535 : Nonempty TopologyByExample.DeletedSequenceOfIntervals := by
  have h930 : Nonempty TopologyByExample.DeletedSequenceOfIntervals := inferInstance
  exact h930
theorem fact536 : TopologyByExample.HasClosedPoint TopologyByExample.DeletedSequenceOfIntervals :=
  have _h931 : Nonempty TopologyByExample.DeletedSequenceOfIntervals := condition535
  propLogic1 _ _ fact523 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact537 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_pathPreconnectedSpace
theorem fact538 : ¬(IndiscreteTopology TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact537 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact539 : ¬(LocallyConnectedSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_locallyConnectedSpace
theorem fact540 : ¬(LocallyPathConnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic4 _ _ fact539 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact541 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic4 _ _ fact517 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact542 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact541 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact543 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact544 : ¬(SeqCompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic4 _ _ fact518 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact545 : SigmaCompactSpace TopologyByExample.DeletedSequenceOfIntervals := TopologyByExample.DeletedSequenceOfIntervals.instSigmaCompactSpace
theorem fact546 : T0Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact523 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact547 : T25Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic2 _ _ fact534 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact548 : T2Space TopologyByExample.DeletedSequenceOfIntervals :=
  propLogic1 _ _ fact547 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact549 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) := TopologyByExample.DeletedSequenceOfIntervals.not_totallyPathDisconnectedSpace
theorem fact550 : ¬(TotallyDisconnectedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic3 _ _ fact549 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact551 : ¬(TotallySeparatedSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic4 _ _ fact550 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact552 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic17 _ _ _ fact548 fact527 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact553 : ¬(ZeroDimensionalSpace TopologyByExample.DeletedSequenceOfIntervals) :=
  propLogic6 _ _ _ fact532 fact538 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DeletedSequenceOfIntervals)))
theorem fact554 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact555 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h960 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h959 : CompactSpace TopologyByExample.DoubleArrow := propLogic1 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact554 h960
    exact h959
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact556 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h963 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h962 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic2 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact554 h963
    exact h962
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact557 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h964 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h961 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic1 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact556 h964
    exact h961
theorem fact558 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact559 : T2Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact558 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact560 : TopologyByExample.RealcompactSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ _ fact555 fact559 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.DoubleArrow)))
theorem fact561 : CompletelyRegularSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact560 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact562 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact563 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact562 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem fact564 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact555 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact565 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact566 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic42 _ _ _ fact562 fact565 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact567 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ fact566 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact568 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact569 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact570 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h980 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h979 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic46 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact555 fact556 fact568 h980
    exact h979
theorem fact571 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact569 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact572 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact558 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact573 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic22 _ _ _ fact572 fact567 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact574 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact572 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact575 : ¬(LocallyPathConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic11 _ _ _ fact574 fact567 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact576 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ _ fact555 fact559 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact577 : T1Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact559 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact578 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic47 _ _ _ _ _ fact570 fact563 fact576 fact577 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact579 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact555 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact580 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic5 _ _ _ fact559 fact579 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact581 : SeqCompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1002 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.DoubleArrow) → (SeqCompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.DoubleArrow)
    have h1001 : SeqCompactSpace TopologyByExample.DoubleArrow := propLogic7 (CountablyCompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (SeqCompactSpace TopologyByExample.DoubleArrow) fact556 fact564 h1002
    exact h1001
theorem fact582 : SigmaCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact555 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact583 : T0Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact577 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact584 : T25Space TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact558 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem fact585 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic48 _ _ _ _ fact559 fact572 fact579 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem fact586 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_weaklyLocallyCompactSpace
theorem fact587 : ¬(CompactSpace TopologyByExample.Ellentuck) :=
  propLogic3 _ _ fact586 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact588 : ¬(NormalSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_normalSpace
theorem fact589 : ¬(CompletelyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic3 _ _ fact588 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact590 : ZeroDimensionalSpace TopologyByExample.Ellentuck := inferInstance
theorem fact591 : CompletelyRegularSpace TopologyByExample.Ellentuck :=
  propLogic1 _ _ fact590 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact592 : ¬(∀ S : Set (Set TopologyByExample.Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.Ellentuck.not_countableChainCondition
theorem fact593 : ¬(∀ s : Set TopologyByExample.Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.Ellentuck.not_countableExtent
theorem fact594 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_countablyParacompactSpace
theorem fact595 : ¬(CountablyCompactSpace TopologyByExample.Ellentuck) :=
  propLogic3 _ _ fact594 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact596 : FirstCountableTopology TopologyByExample.Ellentuck := inferInstance
theorem fact597 : ¬(LindelofSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact593 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Ellentuck)))
theorem fact598 : ¬(PerfectlyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact594 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact599 : ¬(LocallyConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic42 _ _ _ fact590 fact598 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact600 : ¬(LocallyPathConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact599 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact601 : RegularSpace TopologyByExample.Ellentuck :=
  propLogic2 _ _ fact591 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact602 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact592 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ellentuck)))
theorem fact603 : ¬(SecondCountableTopology TopologyByExample.Ellentuck) :=
  propLogic3 _ _ fact602 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact604 : ¬(SigmaCompactSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact597 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact605 : T1Space TopologyByExample.Ellentuck := inferInstance
theorem fact606 : T0Space TopologyByExample.Ellentuck :=
  propLogic1 _ _ fact605 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact607 : TotallySeparatedSpace TopologyByExample.Ellentuck :=
  propLogic19 _ _ _ fact590 fact606 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Ellentuck)))
theorem fact608 : T2Space TopologyByExample.Ellentuck :=
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact609 : T25Space TopologyByExample.Ellentuck :=
  propLogic2 _ _ fact607 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact610 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_arcConnectedSpace
theorem fact611 : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
theorem fact612 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
theorem fact613 : ¬(CompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact612 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact614 : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.separableSpace
theorem fact615 : ¬(NormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic49 _ _ _ fact614 fact611 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.EverywhereDoubledLine)) (h2 := h2))
theorem fact616 : ¬(CompletelyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact615 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact617 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
theorem fact618 : ¬(RegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact617 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact619 : ¬(CompletelyRegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact618 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact620 : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
theorem fact621 : PreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic1 _ _ fact620 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact622 : ¬(∀ s : Set TopologyByExample.EverywhereDoubledLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic45 _ _ fact611 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)) (h1 := h1))
theorem fact623 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
theorem fact624 : ¬(CountablyCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact623 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact625 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
theorem fact626 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact625 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact627 : FirstCountableTopology TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.firstCountableTopology
theorem fact628 : T1Space TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition629 : Nonempty TopologyByExample.EverywhereDoubledLine := by
  have h1062 : Nonempty TopologyByExample.EverywhereDoubledLine := inferInstance
  exact h1062
theorem fact630 : TopologyByExample.HasClosedPoint TopologyByExample.EverywhereDoubledLine :=
  have _h1063 : Nonempty TopologyByExample.EverywhereDoubledLine := condition629
  propLogic1 _ _ fact628 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact631 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyArcConnectedSpace
theorem fact632 : ¬(IndiscreteTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic22 _ _ _ fact631 fact610 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact633 : ¬(LindelofSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact622 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact634 : LocallyCompactSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyCompactSpace
theorem fact635 : LocallyPathConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic2 _ _ fact631 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact636 : LocallyConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic1 _ _ fact635 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact637 : ¬(T2Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic20 _ _ _ fact620 fact610 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact638 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact637 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact639 : ¬(PerfectlyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact626 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact640 : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_sigmaLocallyFiniteKNetwork
theorem fact641 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact640 (fun _ ↦ «conditional_rule.sigma-locally-finite-base-implies-sigma-locally-finite-k-network» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact642 : ¬(SecondCountableTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact641 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact643 : ¬(SeqCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact624 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact644 : ¬(SigmaCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact633 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact645 : ¬(Subsingleton TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact610 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact646 : T0Space TopologyByExample.EverywhereDoubledLine :=
  propLogic1 _ _ fact628 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact647 : ¬(TotallyDisconnectedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic6 _ _ _ fact621 fact645 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact648 : ¬(TotallySeparatedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact637 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact649 : ¬(T25Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact637 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact650 : WeaklyLocallyCompactSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic2 _ _ fact634 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact651 : ¬(ZeroDimensionalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic6 _ _ _ fact621 fact632 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact652 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact653 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h1103 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1103
  have h1104 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1103
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1104
  have h1105 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1103
    let h_nontrivial := h1104
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1105
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1103
    let h_nontrivial := h1104
    let h_nonempty := h1105
    exact (inferInstance))
theorem fact654 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact655 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact656 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact655 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact657 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact658 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact657 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact659 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic27 _ _ _ fact656 fact658 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact660 : TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.OpenExtension.fixedPointProperty))
theorem fact661 : PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact660 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact662 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1118 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1118
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1118
    exact (not_countable))
theorem fact663 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6 _ _ _ fact653 fact662 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact664 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact654 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact665 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact666 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic45 _ _ fact653 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact667 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact652 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact668 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact665 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition669 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1130 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1130
theorem fact670 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have _h1131 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition669
  propLogic0 _ _ _ fact654 fact668 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact671 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact654 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact672 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact671 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact673 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact652 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact674 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact673 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact675 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact653 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact676 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic50 _ _ _ _ _ fact654 fact675 fact667 fact662 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact677 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact676 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact678 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact655 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact679 : ¬(R0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact655 fact658 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact680 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact679 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact681 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact654 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact682 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic22 _ _ _ fact681 fact659 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact683 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ _ fact675 fact662 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact684 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact663 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact685 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ _ fact654 fact655 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact686 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact652 fact666 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact687 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact661 fact666 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact688 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact676 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact689 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact676 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact690 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact661 fact658 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact691 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.almostDiscreteSpace
theorem fact692 : TopologyByExample.AnticompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.anticompactSpace
theorem fact693 : ¬(Countable TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_countable
theorem fact694 : ¬(SigmaCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic6 _ _ _ fact692 fact693 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact695 : ¬(CompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact694 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact696 : CompletelyNormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact691 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact697 : ¬(R0Space TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_r0Space
theorem fact698 : ¬(RegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact697 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact699 : ¬(CompletelyRegularSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact698 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact700 : ¬(PreconnectedSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_preconnectedSpace
theorem fact701 : ¬(∀ S : Set (Set TopologyByExample.FortissimoSierpinski), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6 _ _ _ fact691 fact693 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortissimoSierpinski)) (h2 := h2))
theorem fact702 : ¬(∀ s : Set TopologyByExample.FortissimoSierpinski, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.FortissimoSierpinski.not_limitPointCompact
theorem fact703 : ¬(CountablyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact702 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact704 : ParacompactSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.paracompactSpace
theorem fact705 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FortissimoSierpinski :=
  propLogic1 _ _ fact704 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact706 : ¬(SequentialSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_sequentialSpace
theorem fact707 : ¬(FrechetUrysohnSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact706 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact708 : ¬(FirstCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact707 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact709 : LindelofSpace TopologyByExample.FortissimoSierpinski := TopologyByExample.FortissimoSierpinski.lindelofSpace
theorem fact710 : ¬(LocallyConnectedSpace TopologyByExample.FortissimoSierpinski) := TopologyByExample.FortissimoSierpinski.not_locallyConnectedSpace
theorem fact711 : ¬(LocallyPathConnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact710 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact712 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact698 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact713 : NormalSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact696 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact714 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact700 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact715 : ¬(PerfectlyNormalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic3 _ _ fact697 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact716 : TopologyByExample.ScatteredSpace TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact691 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact717 : ¬(SecondCountableTopology TopologyByExample.FortissimoSierpinski) :=
  propLogic34 _ _ _ fact716 fact694 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact718 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact701 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact719 : T0Space TopologyByExample.FortissimoSierpinski :=
  propLogic2 _ _ fact716 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact720 : ¬(T1Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact697 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact721 : ¬(T2Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact720 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact722 : ¬(TotallyDisconnectedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact720 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact723 : ¬(TotallySeparatedSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact721 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact724 : ¬(T25Space TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact721 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact725 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic6 _ _ _ fact709 fact694 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact726 : ¬(ZeroDimensionalSpace TopologyByExample.FortissimoSierpinski) :=
  propLogic4 _ _ fact699 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FortissimoSierpinski)))
theorem fact727 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
theorem fact728 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
theorem fact729 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic42 _ _ _ fact727 fact728 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact730 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic3 _ _ fact728 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact731 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
theorem fact732 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact731 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact733 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
theorem fact734 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact733 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact735 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
theorem fact736 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
theorem fact737 : RegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic5 _ _ _ fact727 fact736 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact738 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic27 _ _ _ fact737 fact728 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact739 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic11 _ _ _ fact736 fact735 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact740 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic42 _ _ _ fact731 fact739 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact741 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact740 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact742 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact735 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact743 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
theorem fact744 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact735 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact745 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
theorem fact746 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact738 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact747 : T0Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ fact743 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact748 : T1Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact727 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact749 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic38 _ _ _ fact743 fact748 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact750 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic19 _ _ _ fact731 fact747 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact751 : T25Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic7 _ _ _ fact747 fact737 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact752 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact753 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact752 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact754 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact755 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact756 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic49 _ _ _ fact754 fact755 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact757 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic51 _ _ fact756 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact758 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic33 _ _ _ fact757 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact759 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact760 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact761 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ _ fact759 fact760 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact762 : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ _ fact761 fact760 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact763 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact764 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact765 : CompletelyRegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic52 _ _ _ _ fact763 fact764 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact766 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact762 fact765 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact767 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact768 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact767 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact769 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact770 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic1 _ _ fact769 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact771 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact768 fact770 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact772 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact768 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact773 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2 _ _ fact770 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact774 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact772 fact773 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact775 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact776 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact775 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact777 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact776 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact778 : ¬(DiscreteTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact777 («conditional_rule.sum-discrete» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact779 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
theorem fact780 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic33 _ _ _ fact779 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact781 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic20 _ _ _ fact768 fact752 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact782 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact781 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact783 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact784 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact783 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact785 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic48 _ _ _ _ fact759 fact784 fact760 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact786 : ¬(LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic42 _ _ _ fact785 fact775 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact787 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact786 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact788 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact784 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact789 : ¬(LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic11 _ _ _ fact788 fact777 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact790 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact789 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact791 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact776 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact792 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact793 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic52 _ _ _ _ fact763 fact764 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact794 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact792 fact793 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact795 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact775 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact796 : RegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic52 _ _ _ _ fact763 fact764 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact797 : RegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact761 fact796 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact798 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact799 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact800 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic29 _ _ fact799 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem fact801 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact798 fact800 («conditional_rule.sum-scattered» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact802 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact803 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact802 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact804 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact803 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact805 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact806 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic29 _ _ fact754 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
theorem fact807 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact805 fact806 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact808 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact767 fact769 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact809 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact781 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact810 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic24 _ _ _ fact809 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact811 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact798 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact812 : T0Space TopologyByExample.RationalSequence :=
  propLogic2 _ _ fact799 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact813 : T0Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic29 _ _ fact812 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact814 : T0Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact811 fact813 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact815 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact759 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact816 : T1Space TopologyByExample.RationalSequence :=
  propLogic1 _ _ fact763 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact817 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic29 _ _ fact816 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact818 : T1Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact815 fact817 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact819 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic54 _ _ _ fact763 fact764 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
theorem fact820 : T2Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact759 fact819 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact821 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic38 _ _ _ fact800 fact817 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact822 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact784 fact821 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact823 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact824 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic1 _ _ fact823 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact825 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic48 _ _ _ _ fact763 fact824 fact764 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact826 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic55 _ _ _ fact825 fact764 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact827 : TotallySeparatedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic19 _ _ _ fact826 fact813 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact828 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact783 fact827 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact829 : T25Space TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact783 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact830 : T25Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic56 _ _ _ fact763 fact764 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.RationalSequence)))
theorem fact831 : T25Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact829 fact830 («conditional_rule.sum-urysohn» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact832 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic26 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact833 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2 _ _ fact832 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact834 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact760 fact833 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact835 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic53 _ _ _ fact785 fact826 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact836 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact837 : TopologyByExample.BiconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.biconnectedSpace
theorem fact838 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact839 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact838 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact840 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact841 : ¬(TopologyByExample.CountableEndomorphisms (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.MoreEndomorphisms.ultrafilter (Filter.hyperfilter ℕ)
theorem fact842 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact841 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact843 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic23 _ _ _ fact837 fact842 (fun _ _ ↦ «conditional_rule.hereditarily-connected-biconnected-implies-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact844 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic27 _ _ _ fact840 fact843 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact845 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact846 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact845 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact847 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic11 _ _ _ fact846 fact839 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact848 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact838 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact849 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact850 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ _ fact836 fact849 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact851 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic11 _ _ _ fact850 fact848 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact852 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact851 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact853 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact840 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact854 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic38 _ _ _ fact845 fact849 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact855 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic11 _ _ _ fact854 fact848 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact856 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ _ fact845 fact849 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact857 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact840 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact858 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic20 _ _ _ fact856 fact839 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact859 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic32 _ _ _ fact857 fact858 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact860 : ¬(PerfectlyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact844 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact861 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact852 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact862 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact845 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact863 : SigmaCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact845 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact864 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact849 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact865 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
theorem fact866 : ¬(ContractibleSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_contractibleSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition867 : Nonempty TopologyByExample.Gao.Space := by
  have h1436 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h1436
theorem fact868 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  have _h1437 : Nonempty TopologyByExample.Gao.Space := condition867
  propLogic42 _ _ _ fact865 fact866 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.Gao.Space)))
theorem fact869 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
theorem fact870 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
theorem fact871 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact870 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact872 : ¬(CompletelyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic27 _ _ _ fact869 fact871 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact873 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact869 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact874 : ¬(IndiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact870 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact875 : ¬(CompletelyRegularSpace TopologyByExample.Gao.Space) :=
  propLogic27 _ _ _ fact873 fact874 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Gao.Space)))
theorem fact876 : SimplyConnectedSpace TopologyByExample.Gao.Space := TopologyByExample.HomotopyMore.gaoSimple
theorem fact877 : PreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact876 (fun _ ↦ «conditional_rule.simply-connected-implies-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact878 : Countable TopologyByExample.Gao.Space := inferInstance
theorem fact879 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
theorem fact880 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic4 _ _ fact879 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact881 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact880 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact882 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_fullyT4Space
theorem fact883 : ¬(DiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact882 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Gao.Space)))
theorem fact884 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
theorem fact885 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact884 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
theorem fact886 : LindelofSpace TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact884 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Gao.Space)))
theorem fact887 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
theorem fact888 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact869 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact889 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic4 _ _ fact879 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact890 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact878 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact891 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic17 _ _ _ fact890 fact889 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact892 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact891 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact893 : NormalSpace TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact865 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.Gao.Space)))
theorem fact894 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact865 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact895 : ¬(PerfectlyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic4 _ _ fact880 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact896 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact884 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Gao.Space)))
theorem fact897 : ¬(RegularSpace TopologyByExample.Gao.Space) :=
  propLogic22 _ _ _ fact896 fact880 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact898 : TopologicalSpace.SeparableSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact884 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Gao.Space)))
theorem fact899 : T0Space TopologyByExample.Gao.Space := inferInstance
theorem fact900 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic6 _ _ _ fact878 fact889 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact901 : ¬(TotallyDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ _ fact877 fact883 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Gao.Space)))
theorem fact902 : ¬(TotallySeparatedSpace TopologyByExample.Gao.Space) :=
  propLogic4 _ _ fact891 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact903 : ¬(T25Space TopologyByExample.Gao.Space) :=
  propLogic4 _ _ fact891 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact904 : WeaklyLocallyCompactSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact887 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact905 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ _ fact888 fact870 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact906 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact907 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact908 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact907 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact909 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact908 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact910 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact911 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact912 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic19 _ _ _ fact910 fact911 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact913 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact912 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact914 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic57 _ _ _ fact909 fact913 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact915 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic10 _ _ fact914 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact916 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic58 _ _ _ fact906 fact915 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition917 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h1514 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h1514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition918 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := by
  have h1515 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition917
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h1515
  have h1513 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  exact h1513
theorem fact919 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h1516 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition918
  propLogic28 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact920 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic59 _ _ _ fact906 fact919 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact921 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact922 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact921 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact923 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact924 : FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic57 _ _ _ fact922 fact923 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact925 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic10 _ _ fact924 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact926 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic58 _ _ _ fact906 fact925 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact927 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic26 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact928 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic60 _ _ _ fact906 fact927 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact929 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact930 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact931 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic2 _ _ fact930 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact932 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact931 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact933 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic57 _ _ _ fact929 fact932 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact934 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic10 _ _ fact933 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact935 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic60 _ _ _ fact906 fact934 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact936 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact937 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact938 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact921 fact937 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact939 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact938 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact940 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ _ fact936 fact939 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact941 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic61 _ _ _ fact940 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact942 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic9 _ _ fact941 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact943 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic62 _ _ _ fact906 fact942 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact944 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h1556 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition918
  propLogic28 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact945 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic62 _ _ _ fact906 fact944 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact946 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic3 _ _ fact945 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact947 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact948 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic60 _ _ _ fact906 fact947 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact949 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h1566 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition918
  propLogic28 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact950 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic62 _ _ _ fact906 fact949 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact951 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact952 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic63 _ _ _ fact951 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact953 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic9 _ _ fact952 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact954 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic62 _ _ _ fact906 fact953 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact955 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact921 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact956 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact957 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic57 _ _ _ fact955 fact956 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact958 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic10 _ _ fact957 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact959 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic60 _ _ _ fact906 fact958 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact960 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic26 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact961 : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic60 _ _ _ fact906 fact960 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact962 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic64 _ _ fact906 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact963 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic4 _ _ fact962 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact964 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic26 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact965 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic60 _ _ _ fact906 fact964 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact966 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic22 _ _ _ fact965 fact945 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact967 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic4 _ _ fact966 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact968 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact969 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h1601 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h1601
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h1601
    exact (not_subsingleton X))
theorem fact970 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic8 _ _ _ fact968 fact969 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact971 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact972 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact973 : PerfectlyNormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact972 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact974 : CompletelyNormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact973 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact975 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact972 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact976 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact975 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact977 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact972 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact978 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact971 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact979 : ¬(Finite (WithTopology (ℕ) ⊤)) := TopologyByExample.IndiscreteCardinality.nat_not_finite
theorem fact980 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic34 _ _ _ fact971 fact979 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithTopology (ℕ) ⊤)))
theorem fact981 : PreirreducibleSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact972 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact982 : ExtremallyDisconnected (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact981 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact983 : SecondCountableTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact984 : FirstCountableTopology (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact983 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℕ) ⊤)))
theorem fact985 : LindelofSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact983 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (WithTopology (ℕ) ⊤)))
theorem fact986 : LocallyPathConnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact972 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact987 : LocallyConnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact986 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact988 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact972 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact989 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic20 _ _ _ fact988 fact970 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact990 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℕ) ⊤)) :=
  propLogic3 _ _ fact989 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact991 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact972 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact992 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact991 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact993 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact976 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact994 : TopologicalSpace.SeparableSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact983 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℕ) ⊤)))
theorem fact995 : SeqCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic38 _ _ _ fact971 fact968 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact996 : SigmaCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact971 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact997 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact972 fact969 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact998 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact997 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact999 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact977 fact980 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact1000 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact989 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1001 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact989 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact1002 : WeaklyLocallyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact971 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact1003 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact1004 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1664 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1664
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1664
    exact (not_subsingleton X))
theorem fact1005 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact1003 fact1004 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1006 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1007 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1008 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1007 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact1009 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact1008 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact1010 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1007 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact1011 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact1010 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact1012 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact1007 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact1013 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1006 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact1014 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact1008 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact1015 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic32 _ _ _ fact1007 fact1004 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1016 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact1007 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact1017 : ExtremallyDisconnected (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact1016 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact1018 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact1019 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact1018 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact1020 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1007 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1021 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact1020 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact1022 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1007 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact1023 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact1022 fact1005 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact1024 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact1023 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1025 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1007 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact1026 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact1025 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact1027 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1011 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact1028 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1018 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
theorem fact1029 : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic38 _ _ _ fact1006 fact1003 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact1030 : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1006 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact1031 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact1007 fact1004 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact1032 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact1031 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact1033 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact1012 fact1015 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact1034 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact1023 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1035 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact1023 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact1036 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact1006 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact1037 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.LeftRay) := TopologyByExample.OrdinalRayArcs.left.1
theorem fact1038 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact1039 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1038 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1040 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1039 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1041 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact1042 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact1043 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact1044 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic32 _ _ _ fact1042 fact1043 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1045 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1044 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1046 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1045 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact1047 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instPathPreconnectedSpace
theorem fact1048 : PreconnectedSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1047 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1049 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact1050 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1049 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1051 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact1050 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1052 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1051 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LeftRay)))
theorem fact1053 : PreirreducibleSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.preirreducibleSpace
theorem fact1054 : ExtremallyDisconnected TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1053 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.LeftRay)))
theorem fact1055 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact1056 : TopologyByExample.ScatteredSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.scatteredSpace
theorem fact1057 : ¬(Subsingleton TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1037 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1058 : TopologyByExample.HasIsolatedPoint TopologyByExample.LeftRay :=
  propLogic65 _ _ _ fact1056 fact1057 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.LeftRay)) (h2 := h2))
theorem fact1059 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact1060 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1059 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1061 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1043 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1062 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1061 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1063 : NormalSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact1041 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact1064 : ¬(PerfectlyNormalSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1044 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1065 : ¬(SecondCountableTopology TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1038 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1066 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact1067 : TopologyByExample.StronglyConnectedSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact1053 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1068 : ¬(TotallyDisconnectedSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1043 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1069 : ¬(TotallySeparatedSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1061 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1070 : TopologyByExample.UltraconnectedSpace TopologyByExample.LeftRay :=
  propLogic38 _ _ _ fact1063 fact1067 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LeftRay)))
theorem fact1071 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1061 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1072 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact1073 : ¬(ZeroDimensionalSpace TopologyByExample.LeftRay) :=
  propLogic23 _ _ _ fact1042 fact1069 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.LeftRay)))
theorem fact1074 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_biconnectedSpace
theorem fact1075 : CompletelyRegularSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1076 : RegularSpace TopologyByExample.LongLexicographicProduct :=
  propLogic2 _ _ fact1075 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1077 : ¬(NormalSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_normalSpace
theorem fact1078 : ¬(ParacompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic22 _ _ _ fact1076 fact1077 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1079 : ¬(CompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic3 _ _ fact1078 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1080 : ¬(CompletelyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic3 _ _ fact1077 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1081 : PreconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1082 : ¬(∀ S : Set (Set TopologyByExample.LongLexicographicProduct), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLexicographicProduct.not_countableChainCondition
theorem fact1083 : SeqCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instSeqCompactSpace
theorem fact1084 : CountablyCompactSpace TopologyByExample.LongLexicographicProduct :=
  propLogic1 _ _ fact1083 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1085 : ¬(FirstCountableTopology TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_firstCountableTopology
theorem fact1086 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1087 : T1Space TopologyByExample.LongLexicographicProduct :=
  propLogic1 _ _ fact1086 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LongLexicographicProduct)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1088 : Nonempty TopologyByExample.LongLexicographicProduct := by
  have h1786 : Nonempty TopologyByExample.LongLexicographicProduct := inferInstance
  exact h1786
theorem fact1089 : TopologyByExample.HasClosedPoint TopologyByExample.LongLexicographicProduct :=
  have _h1787 : Nonempty TopologyByExample.LongLexicographicProduct := condition1088
  propLogic1 _ _ fact1087 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1090 : ¬(LindelofSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic27 _ _ _ fact1076 fact1077 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1091 : LocallyConnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact1092 : ¬(Subsingleton TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact1074 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1093 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic27 _ _ _ fact1086 fact1092 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1094 : ¬(LocallyPathConnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic44 _ _ _ fact1081 fact1093 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1095 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact1085 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1096 : WeaklyLocallyCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instWeaklyLocallyCompactSpace
theorem fact1097 : ¬(PerfectlyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic11 _ _ _ fact1096 fact1085 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1098 : R1Space TopologyByExample.LongLexicographicProduct :=
  propLogic1 _ _ fact1076 (fun _ ↦ «conditional_rule.regular-implies-r1» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1099 : ¬(SecondCountableTopology TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact1085 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1100 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact1082 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1101 : ¬(SigmaCompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact1090 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1102 : T0Space TopologyByExample.LongLexicographicProduct :=
  propLogic1 _ _ fact1087 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1103 : T2Space TopologyByExample.LongLexicographicProduct :=
  propLogic38 _ _ _ fact1098 fact1102 (fun _ _ ↦ «conditional_rule.r1-t0-implies-t2» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1104 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic6 _ _ _ fact1081 fact1092 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1105 : ¬(TotallySeparatedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact1104 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1106 : T25Space TopologyByExample.LongLexicographicProduct :=
  propLogic7 _ _ _ fact1102 fact1076 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1107 : ¬(ZeroDimensionalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic6 _ _ _ fact1091 fact1097 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1108 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MichaelLine) := TopologyByExample.MichaelLine.not_weaklyLocallyCompactSpace
theorem fact1109 : ¬(CompactSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact1108 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
theorem fact1110 : CompletelyNormalSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instCompletelyNormalSpace
theorem fact1111 : ZeroDimensionalSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instZeroDimensionalSpace
theorem fact1112 : CompletelyRegularSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1111 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MichaelLine)))
theorem fact1113 : TotallySeparatedSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instTotallySeparatedSpace
theorem fact1114 : TotallyDisconnectedSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1113 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.MichaelLine)))
theorem fact1115 : ¬(DiscreteTopology TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact1108 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
theorem fact1116 : ¬(PreconnectedSpace TopologyByExample.MichaelLine) :=
  propLogic42 _ _ _ fact1114 fact1115 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.MichaelLine)))
theorem fact1117 : ¬(∀ s : Set TopologyByExample.MichaelLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.MichaelLine.not_countableExtent
theorem fact1118 : ¬(∀ s : Set TopologyByExample.MichaelLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ fact1117 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.MichaelLine)) (h1 := h1))
theorem fact1119 : ¬(CountablyCompactSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact1118 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.MichaelLine)))
theorem fact1120 : FirstCountableTopology TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instFirstCountableTopology
theorem fact1121 : ¬(LindelofSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact1117 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.MichaelLine)))
theorem fact1122 : ¬(PerfectlyNormalSpace TopologyByExample.MichaelLine) := TopologyByExample.MichaelLine.not_perfectlyNormalSpace
theorem fact1123 : ¬(LocallyConnectedSpace TopologyByExample.MichaelLine) :=
  propLogic42 _ _ _ fact1111 fact1122 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MichaelLine)))
theorem fact1124 : ¬(LocallyPathConnectedSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact1123 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MichaelLine)))
theorem fact1125 : ParacompactSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instParacompactSpace
theorem fact1126 : TopologyByExample.MetacompactSpace TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1125 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.MichaelLine)))
theorem fact1127 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MichaelLine) :=
  propLogic3 _ _ fact1122 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MichaelLine)))
theorem fact1128 : NormalSpace TopologyByExample.MichaelLine :=
  propLogic2 _ _ fact1110 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MichaelLine)))
theorem fact1129 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact1116 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MichaelLine)))
theorem fact1130 : RegularSpace TopologyByExample.MichaelLine :=
  propLogic2 _ _ fact1112 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.MichaelLine)))
theorem fact1131 : ¬(SecondCountableTopology TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact1121 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
theorem fact1132 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MichaelLine) :=
  propLogic20 _ _ _ fact1126 fact1121 (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
theorem fact1133 : ¬(SeqCompactSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact1119 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.MichaelLine)))
theorem fact1134 : ¬(SigmaCompactSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact1121 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
theorem fact1135 : T2Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1113 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MichaelLine)))
theorem fact1136 : T1Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1135 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MichaelLine)))
theorem fact1137 : T0Space TopologyByExample.MichaelLine :=
  propLogic1 _ _ fact1136 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.MichaelLine)))
theorem fact1138 : T25Space TopologyByExample.MichaelLine :=
  propLogic2 _ _ fact1113 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MichaelLine)))
theorem fact1139 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1140 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact1139 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1141 : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePower.not_completelyNormalSpace
theorem fact1142 : TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne := TopologyByExample.PointGames.omegaOne.2
theorem fact1143 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1142 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1144 : CompletelyRegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1143 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1145 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1146 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1876 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1875 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic1 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact1145 h1876
    exact h1875
theorem fact1147 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1148 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1149 : ¬(IndiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1148 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1150 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic23 _ _ _ fact1143 fact1149 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOne)))
theorem fact1151 : ¬(PreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic66 _ _ _ _ fact1146 fact1147 fact1150 (fun _ _ _ ↦ «conditional_rule.completely-normal-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1152 : ¬(PreconnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact1151 («conditional_rule.countable-power-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1153 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1154 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1153 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1155 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1888 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h1885 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic7 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact1145 fact1154 h1888
    exact h1885
theorem fact1156 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1155 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1157 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1156 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1158 : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact1157 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1159 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact1160 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1159 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1161 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1899 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1898 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1145 h1899
    exact h1898
theorem fact1162 : T1Space TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1161 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1163 : Nonempty TopologyByExample.OmegaOne := by
  have h1901 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1901
theorem fact1164 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h1902 : Nonempty TopologyByExample.OmegaOne := condition1163
  propLogic1 _ _ fact1162 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1165 : TopologyByExample.HasClosedPoint (ℕ → TopologyByExample.OmegaOne) :=
  propLogic14 _ _ fact1164 («conditional_rule.countable-power-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1166 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OmegaOne.bddAbove_of_countable
theorem fact1167 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1166 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1168 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic12 _ _ fact1167 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1169 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ _ fact1151 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1170 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := TopologyByExample.omegaOne_not_finitelyManyOrbits
theorem fact1171 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1170 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OmegaOne)))
theorem fact1172 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic32 _ _ _ fact1147 fact1171 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact1173 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact1161 fact1172 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1174 : ¬(LocallyPathConnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic16 _ _ _ fact1173 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1175 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1148 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1176 : ¬(TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact1175 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact1177 : NormalSpace (ℕ → TopologyByExample.OmegaOne) := TopologyByExample.OmegaOnePower.instNormalSpace
theorem fact1178 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact1173 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1179 : ¬(PerfectlyNormalSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact1141 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1180 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1143 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1181 : RegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1180 («conditional_rule.countable-power-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1182 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact1183 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1182 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact1184 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1183 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1185 : ¬(SecondCountableTopology (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact1184 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact1186 : ¬(TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact1183 («conditional_rule.countable-power-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1187 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact1139 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1188 : T0Space TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1147 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1189 : T0Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1188 («conditional_rule.countable-power-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1190 : T1Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1162 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1191 : T2Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1161 («conditional_rule.countable-power-t2» (X := (TopologyByExample.OmegaOne)))
theorem fact1192 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic38 _ _ _ fact1147 fact1162 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1193 : TotallyDisconnectedSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1192 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1194 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1195 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic48 _ _ _ _ fact1161 fact1192 fact1194 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1196 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic19 _ _ _ fact1195 fact1188 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1197 : TotallySeparatedSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1196 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1198 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ _ fact1143 fact1188 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact1199 : T25Space TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1198 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1200 : T25Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1199 («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1201 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact1139 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1202 : ZeroDimensionalSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1195 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1203 : ¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic25 _ _ fact1140 («conditional_rule.closed-extension-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1204 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := by
  have h1973 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h1973
theorem fact1205 : ¬(NormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1974 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := condition1204
  propLogic67 _ _ fact1190 («conditional_rule.closed-extension-not-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1206 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic3 _ _ fact1205 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1207 : Nonempty (ℕ → TopologyByExample.OmegaOne) := by
  have h1979 : Nonempty (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h1979
theorem fact1208 : ¬(RegularSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1980 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1207
  propLogic28 _ («conditional_rule.closed-extension-not-regular» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1209 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic3 _ _ fact1208 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1210 : CountablyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic29 _ _ fact1157 («conditional_rule.closed-extension-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1211 : PreirreducibleSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic26 _ («conditional_rule.closed-extension-hyperconnected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1212 : ExtremallyDisconnected (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1211 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1213 : FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic29 _ _ fact1160 («conditional_rule.closed-extension-first-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1214 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic25 _ _ fact1168 («conditional_rule.closed-extension-lindelof» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1215 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1216 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1215 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1217 : ¬(T2Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1999 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1207
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1218 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic3 _ _ fact1217 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1219 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2003 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1207
  propLogic28 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1220 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic25 _ _ fact1185 («conditional_rule.closed-extension-second-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1221 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic26 _ («conditional_rule.closed-extension-separable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1222 : SeqCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic29 _ _ fact1156 («conditional_rule.closed-extension-sequentially-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1223 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic25 _ _ fact1187 («conditional_rule.closed-extension-sigma-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1224 : T0Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic29 _ _ fact1189 («conditional_rule.closed-extension-t0» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1225 : ¬(T1Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2016 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1207
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1226 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2019 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1207
  propLogic28 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1227 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2022 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1207
  propLogic28 _ («conditional_rule.closed-extension-not-totally-separated» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1228 : ¬(T25Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic4 _ _ fact1217 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1229 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic25 _ _ fact1201 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1230 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h2029 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1207
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1231 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact1232 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact1233 : CompactSpace Unit :=
  propLogic68 _ _ _ fact1231 fact1232 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact1234 : Subsingleton Unit := inferInstance
theorem fact1235 : IndiscreteTopology Unit :=
  propLogic1 _ _ fact1234 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact1236 : PerfectlyNormalSpace Unit :=
  propLogic2 _ _ fact1235 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact1237 : CompletelyNormalSpace Unit :=
  propLogic1 _ _ fact1236 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact1238 : CountablyCompactSpace Unit :=
  propLogic2 _ _ fact1233 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact1239 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact1240 : DiscreteTopology Unit :=
  propLogic1 _ _ fact1234 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact1241 : ExtremallyDisconnected Unit :=
  propLogic2 _ _ fact1240 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact1242 : SecondCountableTopology Unit :=
  propLogic2 _ _ fact1232 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact1243 : FirstCountableTopology Unit :=
  propLogic1 _ _ fact1242 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact1244 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact1245 : T0Space Unit :=
  propLogic2 _ _ fact1244 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1246 : Nonempty Unit := by
  have h2052 : Nonempty Unit := inferInstance
  exact h2052
theorem fact1247 : TopologyByExample.HasClosedPoint Unit :=
  have _h2053 : Nonempty Unit := condition1246
  propLogic0 _ _ _ fact1233 fact1245 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact1248 : LocallyConnectedSpace Unit :=
  propLogic2 _ _ fact1239 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact1249 : LocallyPathConnectedSpace Unit :=
  propLogic2 _ _ fact1239 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-path-connected» (X := (Unit)))
theorem fact1250 : T2Space Unit :=
  propLogic2 _ _ fact1239 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact1251 : NormalSpace Unit :=
  propLogic0 _ _ _ fact1233 fact1250 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact1252 : SeqCompactSpace Unit :=
  propLogic2 _ _ fact1235 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact1253 : WeaklyLocallyCompactSpace Unit :=
  propLogic2 _ _ fact1233 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact1254 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1255 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic9 _ _ fact1254 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1256 : Nonempty TopologyByExample.ConeLexicographicSquare := by
  have h2070 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  exact h2070
theorem fact1257 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2071 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1256
  propLogic28 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1258 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1259 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1260 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic10 _ _ fact1259 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1261 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1262 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic26 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1263 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1264 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic10 _ _ fact1263 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1265 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1266 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic9 _ _ fact1265 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1267 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2086 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1256
  propLogic28 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1268 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1269 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic26 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1270 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2093 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1256
  propLogic28 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1271 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2096 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1256
  propLogic28 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1272 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1273 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact1272 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1274 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic9 _ _ fact1273 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1275 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic9 _ _ fact1272 («conditional_rule.open-extension-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1276 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic26 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1277 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1278 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact1277 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1279 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact1278 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1280 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic10 _ _ fact1279 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1281 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2113 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1256
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1282 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2116 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1256
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1283 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2119 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1256
  propLogic28 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1284 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1285 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1286 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact1285 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1287 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic10 _ _ fact1286 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CountableBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1288 : Nonempty TopologyByExample.CountableBouquet := by
  have h2128 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h2128
theorem fact1289 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2129 : Nonempty TopologyByExample.CountableBouquet := condition1288
  propLogic28 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1290 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic26 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1291 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1292 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact1293 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic9 _ _ fact1292 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1294 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic26 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact1295 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic26 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1296 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact1297 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact1296 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1298 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic10 _ _ fact1297 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1299 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.locallyArcConnectedSpace
theorem fact1300 : LocallyPathConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact1299 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1301 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic10 _ _ fact1300 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1302 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2150 : Nonempty TopologyByExample.CountableBouquet := condition1288
  propLogic28 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1303 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1304 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic26 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1305 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2157 : Nonempty TopologyByExample.CountableBouquet := condition1288
  propLogic28 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1306 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2160 : Nonempty TopologyByExample.CountableBouquet := condition1288
  propLogic28 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1307 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact1292 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1308 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic9 _ _ fact1307 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1309 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1310 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic10 _ _ fact1309 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1311 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic26 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1312 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic26 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1313 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact1314 : T0Space TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact1313 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1315 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic10 _ _ fact1314 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1316 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2177 : Nonempty TopologyByExample.CountableBouquet := condition1288
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CountableBouquet)))
theorem fact1317 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2180 : Nonempty TopologyByExample.CountableBouquet := condition1288
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CountableBouquet)))
theorem fact1318 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2183 : Nonempty TopologyByExample.CountableBouquet := condition1288
  propLogic28 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1319 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2186 : Nonempty TopologyByExample.CountableBouquet := condition1288
  propLogic28 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.CountableBouquet)))
theorem fact1320 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2189 : Nonempty TopologyByExample.CountableBouquet := condition1288
  propLogic28 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.CountableBouquet)))
theorem fact1321 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic26 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1322 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2194 : Nonempty TopologyByExample.CountableBouquet := condition1288
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CountableBouquet)))
theorem fact1323 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact1324 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact1323 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1325 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1326 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2199 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h2198 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic1 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact1325 h2199
    exact h2198
theorem fact1327 : TopologyByExample.EmbedsInWGroup TopologyByExample.OpenLongRay := TopologyByExample.PointGames.openLongRay.2
theorem fact1328 : CompletelyRegularSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact1327 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1329 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact1330 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact1329 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1331 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
theorem fact1332 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
theorem fact1333 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact1334 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact1333 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact1335 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1336 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2209 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h2208 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact1325 h2209
    exact h2208
theorem fact1337 : T1Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact1336 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1338 : Nonempty TopologyByExample.OpenLongRay := by
  have h2211 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h2211
theorem fact1339 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h2212 : Nonempty TopologyByExample.OpenLongRay := condition1338
  propLogic1 _ _ fact1337 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact1340 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact1341 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact1340 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1342 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact1343 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic34 _ _ _ fact1332 fact1342 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1344 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact1345 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact1344 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1346 : LocallyConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact1345 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1347 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact1340 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1348 : NormalSpace TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact1326 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact1349 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic2 _ _ fact1328 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1350 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact1331 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
theorem fact1351 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact1350 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
theorem fact1352 : ¬(SeqCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact1323 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1353 : ¬(SigmaCompactSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact1343 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenLongRay)))
theorem fact1354 : T0Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact1337 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1355 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ _ fact1330 fact1334 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1356 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact1355 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact1357 : T25Space TopologyByExample.OpenLongRay :=
  propLogic7 _ _ _ fact1354 fact1349 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact1358 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact1359 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ _ fact1330 fact1341 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact1360 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact937 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1361 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2250 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2250
theorem fact1362 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2249 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition917
  have _h2251 : Nonempty TopologyByExample.RealsContinuumPower := condition1361
  propLogic61 _ _ _ fact1360 («conditional_rule.product-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1363 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1364 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact1363 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1365 : ¬(CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2256 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition917
  propLogic51 _ _ fact1364 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1366 : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact907 (fun _ ↦ «conditional_rule.metrizable-implies-pseudometrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1367 : TopologyByExample.EmbedsInWGroup TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1366 (fun _ ↦ «conditional_rule.pseudometrizable-implies-embeds-in-w-group» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1368 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1367 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1369 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1370 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic5 _ _ _ fact1368 fact1369 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1371 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1372 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1373 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ fact1372 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1374 : PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic5 _ _ _ fact1371 fact1373 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1375 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact921 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1376 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ _ fact1375 fact1360 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1377 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2275 : Nonempty TopologyByExample.RealsContinuumPower := condition1361
  propLogic51 _ _ fact1376 («conditional_rule.product-countably-compact-first-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1378 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1379 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2278 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition917
  propLogic51 _ _ fact1378 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1380 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic2 _ _ fact1369 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1381 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic27 _ _ _ fact1380 fact1363 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1382 : ¬(LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2285 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition917
  propLogic51 _ _ fact1381 («conditional_rule.product-lindelof-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1383 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1384 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ fact1383 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1385 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic5 _ _ _ fact929 fact1384 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1386 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2292 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition917
  have _h2293 : Nonempty TopologyByExample.RealsContinuumPower := condition1361
  propLogic61 _ _ _ fact940 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1387 : ¬(NormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2296 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition917
  propLogic51 _ _ fact1363 («conditional_rule.product-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1388 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact1389 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact1388 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1390 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h2303 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition917
  propLogic4 _ _ fact1389 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1391 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic27 _ _ _ fact936 fact1390 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1392 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2306 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition917
  have _h2307 : Nonempty TopologyByExample.RealsContinuumPower := condition1361
  propLogic61 _ _ _ fact1391 («conditional_rule.product-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1393 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1364 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1394 : ¬(PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2312 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition917
  propLogic51 _ _ fact1393 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1395 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact907 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1396 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic5 _ _ _ fact1395 fact1380 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1397 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1378 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1398 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2321 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition917
  propLogic51 _ _ fact1397 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1399 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1400 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic5 _ _ _ fact955 fact1399 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1401 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  propLogic4 _ _ fact1377 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))))
theorem fact1402 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2328 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition917
  have _h2329 : Nonempty TopologyByExample.RealsContinuumPower := condition1361
  propLogic61 _ _ _ fact937 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1403 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact1375 fact937 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1404 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2334 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition917
  have _h2335 : Nonempty TopologyByExample.RealsContinuumPower := condition1361
  propLogic61 _ _ _ fact1403 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1405 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic69 _ _ fact208 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1406 : CompletelyRegularSpace (ℝ ⊕ ℝ) :=
  propLogic70 _ _ fact195 fact195 («conditional_rule.sum-completely-regular» (X := (ℝ)) (Y := (ℝ)))
theorem fact1407 : ¬(CountablyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic69 _ _ fact210 («conditional_rule.sum-countably-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1408 : FirstCountableTopology (ℝ ⊕ ℝ) :=
  propLogic70 _ _ fact218 fact218 («conditional_rule.sum-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact1409 : LindelofSpace ℝ :=
  propLogic1 _ _ fact217 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact1410 : LindelofSpace (ℝ ⊕ ℝ) :=
  propLogic70 _ _ fact1409 fact1409 («conditional_rule.sum-lindelof» (X := (ℝ)) (Y := (ℝ)))
theorem fact1411 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic70 _ _ fact234 fact234 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
theorem fact1412 : RegularSpace (ℝ ⊕ ℝ) :=
  propLogic70 _ _ fact241 fact241 («conditional_rule.sum-regular» (X := (ℝ)) (Y := (ℝ)))
theorem fact1413 : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogic70 _ _ fact254 fact254 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1414 : T0Space (ℝ ⊕ ℝ) :=
  propLogic70 _ _ fact257 fact257 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℝ)))
theorem fact1415 : T1Space (ℝ ⊕ ℝ) :=
  propLogic70 _ _ fact223 fact223 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
theorem fact1416 : T2Space (ℝ ⊕ ℝ) :=
  propLogic70 _ _ fact222 fact222 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℝ)))
theorem fact1417 : T25Space (ℝ ⊕ ℝ) :=
  propLogic70 _ _ fact271 fact271 («conditional_rule.sum-urysohn» (X := (ℝ)) (Y := (ℝ)))
theorem fact1418 : WeaklyLocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic70 _ _ fact276 fact276 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1419 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic49 _ _ _ fact754 fact755 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1420 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact1419 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
theorem fact1421 : ¬(LocallyConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic42 _ _ _ fact825 fact1420 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1422 : ¬(LocallyPathConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact1421 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1423 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2375 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2375
  have h2376 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2375
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2376
  have h2377 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2377
  have h2378 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2378
  have h2379 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2375
    let h_nonempty := h2376
    let h_no_bot := h2377
    let h_countable := h2378
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2375
    let h_nonempty := h2376
    let h_no_bot := h2377
    let h_countable := h2378
    let h_countable_coinitial := h2379
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact1424 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic3 _ _ fact1423 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1425 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1426 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact1425 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1427 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1425 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1428 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact1429 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h2391 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2391
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2391
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1430 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic42 _ _ _ fact1428 fact1429 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1431 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ _ fact1427 fact1430 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1432 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic3 _ _ fact1431 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1433 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h2396 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2396
  (by
    let X := ℕᵒᵈ
    let h_countable := h2396
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1434 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2398 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2398
  have h2399 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2398
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2399
  have h2400 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2400
  have h2401 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2401
  have h2402 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2398
    let h_nonempty := h2399
    let h_no_bot := h2400
    let h_countable := h2401
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2398
    let h_nonempty := h2399
    let h_no_bot := h2400
    let h_countable := h2401
    let h_countable_coinitial := h2402
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1435 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact1434 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1436 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h2406 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2406
  have h2407 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h2406
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h2406
    let h_countable_cofinal_below := h2407
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
theorem fact1437 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1425 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1438 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact1437 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1439 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1426 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1440 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact1435 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1441 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic38 _ _ _ fact1433 fact1436 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1442 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1425 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1443 : WeaklyLocallyCompactSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem fact1444 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ _ fact1438 fact1440 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1445 : ¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact117 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1446 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h2430 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2430
  (by
    let X := ℕ
    let h_infinite := h2430
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1447 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1446 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact1448 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h2434 : Countable ℕ := inferInstance
  let : Countable ℕ := h2434
  have h2435 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2435
  (by
    let X := ℕ
    let h_countable := h2434
    let h_infinite := h2435
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1449 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1448 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1450 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic32 _ _ _ fact1447 fact1449 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact1451 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1450 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact1452 : ¬(CompletelyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1451 («conditional_rule.sum-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1453 : Countable (CofiniteTopology ℕ) :=
  have h2443 : Countable ℕ := inferInstance
  let : Countable ℕ := h2443
  (by
    let X := ℕ
    let h_countable := h2443
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact1454 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1455 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h2447 : Countable ℕ := inferInstance
  let : Countable ℕ := h2447
  (by
    let X := ℕ
    let h_countable := h2447
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact1456 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1457 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h2450 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2450
  (by
    let X := ℕ
    let h_infinite := h2450
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1458 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1459 : Nonempty (CofiniteTopology ℕ) := by
  have h2452 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2452
  have h2451 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2452
    exact (inferInstance))
  exact h2451
theorem fact1460 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h2453 : Nonempty (CofiniteTopology ℕ) := condition1459
  propLogic71 _ _ _ _ _ _ fact1454 fact1455 fact1456 fact1457 fact1458 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1461 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic8 _ _ _ fact1453 fact1460 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1462 : ¬(CompletelyRegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1461 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1463 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1454 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1464 : CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact1463 fact130 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1465 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact138 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1466 : ¬(LindelofSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact149 («conditional_rule.sum-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1467 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1468 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1469 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact1468 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1470 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1469 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1471 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1470 fact505 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1472 : LocallyConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact1467 fact1471 («conditional_rule.sum-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1473 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h2477 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2477
  (by
    let X := ℕ
    let h_infinite := h2477
    exact (inferInstance))
theorem fact1474 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic44 _ _ _ fact1473 fact1448 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1475 : ¬(LocallyPathConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1474 («conditional_rule.sum-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1476 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h2483 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2483
  (by
    let X := ℕ
    let h_infinite := h2483
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1477 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1476 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1478 : ¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1477 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1479 : ¬(NormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1450 («conditional_rule.sum-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1480 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1451 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1481 : ¬(PerfectlyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1480 («conditional_rule.sum-perfectly-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1482 : T0Space (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact1456 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1483 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1476 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1484 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic8 _ _ _ fact1482 fact1483 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1485 : ¬(RegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1484 («conditional_rule.sum-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1486 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact163 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1487 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2504 : Nonempty TopologyByExample.ContinuumCube := condition116
  propLogic12 _ _ fact161 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1488 : ¬(TopologicalSpace.SeparableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact1487 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1489 : ¬(SeqCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact166 («conditional_rule.sum-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1490 : ¬(SigmaCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact169 («conditional_rule.sum-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1491 : T0Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact1482 fact173 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1492 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact142 fact134 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1493 : T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact1456 fact1492 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1494 : ¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1476 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1495 : ¬(T25Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1483 («conditional_rule.sum-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1496 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1497 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic63 _ _ _ fact1496 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1498 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact1254 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1499 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1500 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ _ fact1499 fact1277 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1501 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact1500 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1502 : TopologyByExample.EmbedsInWGroup TopologyByExample.LongLine := TopologyByExample.PointGames.longLine.2
theorem fact1503 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1502 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1504 : CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1501 fact1503 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1505 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1499 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1506 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1507 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1506 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1508 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1505 fact1507 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1509 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1505 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1510 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1507 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1511 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1509 fact1510 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1512 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact1513 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1259 fact1512 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1514 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongLine) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded (fun hs ↦ (TopologyByExample.LongLine.bddAbove_bddBelow_of_countable hs).1)
theorem fact1515 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic3 _ _ fact1514 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1516 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic63 _ _ _ fact1515 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1517 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1518 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1517 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1519 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1518 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1520 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1263 fact1519 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1521 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact1265 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1522 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact1254 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1523 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact1522 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1524 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact1523 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1525 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ _ fact1499 fact1277 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1526 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1527 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2570 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2569 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic1 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1526 h2570
    exact h2569
theorem fact1528 : NormalSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1527 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1529 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1525 fact1528 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1530 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact1522 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1531 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1499 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1532 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ _ fact1277 fact1531 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1533 : RegularSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1503 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1534 : RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1532 fact1533 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1535 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact1273 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1536 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic61 _ _ _ fact1272 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1537 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1259 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1538 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact1537 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1539 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ _ fact1538 fact1505 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1540 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1539 fact1506 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1541 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact1515 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1542 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic63 _ _ _ fact1541 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1543 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2603 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h2602 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1526 h2603
    exact h2602
theorem fact1544 : T1Space TopologyByExample.LongLine :=
  propLogic1 _ _ fact1543 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1545 : T0Space TopologyByExample.LongLine :=
  propLogic1 _ _ fact1544 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1546 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1279 fact1545 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1547 : T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1278 fact1544 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1548 : T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1277 fact1543 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1549 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ _ fact1279 fact1532 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1550 : T25Space TopologyByExample.LongLine :=
  propLogic7 _ _ _ fact1545 fact1533 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1551 : T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic57 _ _ _ fact1549 fact1550 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1552 : ¬(CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact1040 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1553 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact1554 : ¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1553 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1555 : ¬(CompletelyRegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact1046 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1556 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1557 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1556 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1558 : CountablyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1557 fact1050 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1559 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact1560 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1559 fact1055 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1561 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact1562 : T1Space TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact1561 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1563 : Nonempty TopologyByExample.Helly.Space := by
  have h2633 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h2633
theorem fact1564 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h2634 : Nonempty TopologyByExample.Helly.Space := condition1563
  propLogic1 _ _ fact1562 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact1565 : TopologyByExample.HasClosedPoint ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic72 _ _ _ fact1564 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1566 : ¬(LindelofSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact1038 («conditional_rule.sum-lindelof» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1567 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact1568 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1567 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1569 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact1568 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1570 : LocallyConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1569 fact1060 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1571 : LocallyPathConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1568 fact1059 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1572 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ _ fact1556 fact1561 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1573 : NormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1572 fact1063 («conditional_rule.sum-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1574 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact1553 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1575 : ¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1574 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1576 : ¬(RegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact1045 («conditional_rule.sum-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1577 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact1578 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact1577 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1579 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1578 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1580 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1581 : TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1580 fact1066 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1582 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1559 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact1583 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1582 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact1584 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic7 _ _ _ fact1583 fact1557 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1585 : SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1584 fact1049 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1586 : ¬(SigmaCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact1039 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1587 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1556 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1588 : WeaklyLocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1587 fact1072 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1589 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic12 _ _ fact1360 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1590 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact908 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1591 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic1 _ _ fact1590 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1592 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic73 _ _ fact1368 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1593 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1594 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic1 _ _ fact1593 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1595 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic9 _ _ fact1376 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1596 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact922 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1597 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic26 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1598 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact1375 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1599 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic2 _ _ fact929 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1600 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic12 _ _ fact940 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1601 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic2 _ _ fact1395 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1602 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact907 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1603 : T2Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic2 _ _ fact1602 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1604 : SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic2 _ _ fact921 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1605 : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic74 _ _ _ _ fact1601 fact1603 fact1604 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1606 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact907 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1607 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ _ fact1606 fact1602 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1608 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact908 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1609 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic75 _ _ _ fact1607 fact1608 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1610 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact955 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1611 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic17 _ _ _ fact907 fact1360 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1612 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic9 _ _ fact1611 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1613 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic9 _ _ fact937 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1614 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact936 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1615 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1614 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1616 : T0Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic73 _ _ fact1615 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1617 : T1Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic73 _ _ fact1614 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1618 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact907 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1619 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1618 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1620 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact1619 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1621 : T25Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic73 _ _ fact1620 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1622 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic76 _ _ fact1360 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1623 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic12 _ _ fact408 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1624 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic12 _ _ fact420 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1625 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic26 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1626 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1625 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))))
theorem fact1627 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic9 _ _ fact429 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1628 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic9 _ _ fact434 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1629 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic10 _ _ fact428 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1630 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ fact436 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1631 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic12 _ _ fact438 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1632 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic12 _ _ fact419 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1633 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic9 _ _ fact442 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1634 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic12 _ _ fact446 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1635 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic9 _ _ fact439 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1636 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic9 _ _ fact407 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1637 : T0Space (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic73 _ _ fact421 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1638 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic76 _ _ fact408 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1639 : CompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  have _h2778 : Nonempty (CofiniteTopology ℕ) := condition1459
  propLogic2 _ _ fact1454 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (CofiniteTopology ℕ)))
theorem fact1640 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact1451 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1641 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic76 _ _ fact1461 («conditional_rule.uniform-cone-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact1642 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.uniform-cone-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1643 : PreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1642 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (CofiniteTopology ℕ))))
theorem fact1644 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact1455 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1645 : FirstCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1644 («conditional_rule.uniform-cone-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1646 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.uniform-cone-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact1647 : LindelofSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact1455 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1648 : LindelofSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1647 («conditional_rule.uniform-cone-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1649 : LocallyConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact1467 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1650 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact1474 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1651 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact1477 («conditional_rule.uniform-cone-metrizable-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1652 : ¬(NormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact1450 («conditional_rule.uniform-cone-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1653 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic9 _ _ fact1480 («conditional_rule.uniform-cone-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem fact1654 : ¬(RegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact1484 («conditional_rule.uniform-cone-regular-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1655 : SecondCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact1455 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact1656 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1657 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1656 («conditional_rule.uniform-cone-separable» (X := (CofiniteTopology ℕ)))
theorem fact1658 : SeqCompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact1659 : SeqCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1658 («conditional_rule.uniform-cone-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1660 : SigmaCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1454 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1661 : SigmaCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1660 («conditional_rule.uniform-cone-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1662 : T0Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic73 _ _ fact1482 («conditional_rule.uniform-cone-t0» (X := (CofiniteTopology ℕ)))
theorem fact1663 : T1Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic73 _ _ fact1456 («conditional_rule.uniform-cone-t1» (X := (CofiniteTopology ℕ)))
theorem fact1664 : ¬(T2Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact1476 («conditional_rule.uniform-cone-t2-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1665 : ¬(T25Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic76 _ _ fact1483 («conditional_rule.uniform-cone-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1666 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic73 _ _ fact1454 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1667 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic26 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
theorem fact1668 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact1667 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact1669 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic10 _ _ fact568 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1670 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic26 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.DoubleArrow)))
theorem fact1671 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic10 _ _ fact571 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact1672 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic12 _ _ fact573 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1673 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic12 _ _ fact575 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1674 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic12 _ _ fact565 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1675 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic10 _ _ fact562 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1676 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic10 _ _ fact582 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1677 : T0Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic73 _ _ fact583 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact1678 : T1Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic73 _ _ fact577 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact1679 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic73 _ _ fact555 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1680 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic12 _ _ fact587 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1681 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic12 _ _ fact589 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1682 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic73 _ _ fact591 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact1683 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic26 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact1684 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic1 _ _ fact1683 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))))
theorem fact1685 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic9 _ _ fact595 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1686 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic10 _ _ fact596 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.Ellentuck)))
theorem fact1687 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic26 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.Ellentuck)))
theorem fact1688 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic9 _ _ fact597 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact1689 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic12 _ _ fact599 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1690 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic12 _ _ fact600 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1691 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic12 _ _ fact588 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1692 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic9 _ _ fact598 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact1693 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic2 _ _ fact601 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact1694 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic12 _ _ fact603 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1695 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic9 _ _ fact602 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact1696 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic9 _ _ fact604 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1697 : T0Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic73 _ _ fact606 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact1698 : T1Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic73 _ _ fact605 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.Ellentuck)))
theorem fact1699 : T2Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic2 _ _ fact608 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact1700 : T25Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic73 _ _ fact609 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact1701 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic76 _ _ fact587 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1702 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact1703 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1702 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1704 : ¬(CompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1703 («conditional_rule.sum-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1705 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1704 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1706 : ¬(CompletelyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact488 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1707 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1706 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1708 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact1709 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact1710 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic32 _ _ _ fact1708 fact1709 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1711 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact1710 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1712 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1711 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1713 : ¬(CompletelyRegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1712 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1714 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic76 _ _ fact1713 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1715 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic26 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1716 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact1715 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))))
theorem fact1717 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact1718 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1717 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1719 : ¬(CountablyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1718 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1720 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1719 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1721 : ¬(FirstCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact137 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1722 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1721 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1723 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact1724 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact1723 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1725 : LindelofSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact1724 fact502 («conditional_rule.sum-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1726 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic10 _ _ fact1725 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1727 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact1728 : ¬(LocallyConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1727 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1729 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1728 («conditional_rule.uniform-cone-locally-connected-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1730 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact1727 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1731 : ¬(LocallyPathConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1730 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1732 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1731 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1733 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact1734 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact1733 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1735 : NormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact1734 fact508 («conditional_rule.sum-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1736 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact1737 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact1736 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1738 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact1737 fact495 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1739 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic75 _ _ _ fact1735 fact1738 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1740 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1710 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1741 : ¬(PerfectlyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1740 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1742 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1741 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1743 : ¬(RegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1711 («conditional_rule.sum-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1744 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1743 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1745 : ¬(SecondCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic63 _ _ _ fact511 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1746 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1745 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1747 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact1723 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1748 : TopologicalSpace.SeparableSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic57 _ _ _ fact1747 fact512 («conditional_rule.sum-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1749 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic10 _ _ fact1748 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1750 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact1718 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1751 : ¬(SeqCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1750 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1752 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1751 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1753 : ¬(SigmaCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic61 _ _ _ fact1702 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1754 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1753 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1755 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic76 _ _ fact1704 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1756 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact1040 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1757 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1756 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1758 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1254 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1759 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1758 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1760 : ¬(CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact1046 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1761 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic76 _ _ fact1760 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1762 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1505 fact1050 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1763 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic10 _ _ fact1762 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1764 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1259 fact1055 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1765 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic10 _ _ fact1764 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1766 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact1038 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1767 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1766 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1768 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1263 fact1060 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1769 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic2 _ _ fact1768 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1770 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1265 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1771 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1770 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1772 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1523 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1773 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1772 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1774 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1525 fact1063 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1775 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1509 fact1051 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1776 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic75 _ _ _ fact1774 fact1775 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1777 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1522 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1778 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1777 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1779 : ¬(RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact1045 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1780 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1779 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1781 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1273 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1782 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1781 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1783 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic61 _ _ _ fact1272 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1784 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1783 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1785 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1539 fact1049 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1786 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic10 _ _ fact1785 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1787 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact1039 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1788 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1787 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1789 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic57 _ _ _ fact1279 fact1042 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1790 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ fact1789 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1791 : ¬(T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact1043 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1792 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic76 _ _ fact1791 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1793 : ¬(T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1794 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1793 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1795 : ¬(T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic63 _ _ _ fact1071 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1796 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic76 _ _ fact1795 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1797 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic76 _ _ fact1756 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1798 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact1040 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1799 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ _ fact1798 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1800 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic12 _ _ fact1799 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1801 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic78 _ _ _ fact488 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1802 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic12 _ _ fact1801 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1803 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact1046 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1804 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ _ fact1803 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1805 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic76 _ _ fact1804 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1806 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1807 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact1050 fact1806 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1808 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact494 fact1807 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1809 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic10 _ _ fact1808 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1810 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic78 _ _ _ fact137 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1811 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic9 _ _ fact1810 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1812 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact1038 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1813 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ _ fact1812 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1814 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic9 _ _ fact1813 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1815 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1467 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1816 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact1060 fact1815 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1817 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact505 fact1816 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1818 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic2 _ _ fact1817 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1819 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic9 _ _ fact1474 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1820 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic63 _ _ _ fact1819 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1821 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ _ fact1820 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1822 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic12 _ _ fact1821 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1823 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic78 _ _ _ fact507 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1824 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic12 _ _ fact1823 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1825 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1826 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact1063 fact1825 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1827 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact508 fact1826 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1828 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic26 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1829 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact1051 fact1828 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1830 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact495 fact1829 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1831 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic75 _ _ _ fact1827 fact1830 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1832 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic78 _ _ _ fact506 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1833 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic9 _ _ fact1832 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1834 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact1045 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1835 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ _ fact1834 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1836 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic12 _ _ fact1835 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1837 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic78 _ _ _ fact511 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1838 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic12 _ _ fact1837 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1839 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1656 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1840 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact1066 fact1839 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1841 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact512 fact1840 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1842 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic10 _ _ fact1841 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1843 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic78 _ _ _ fact496 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1844 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic9 _ _ fact1843 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1845 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact1039 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1846 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ _ fact1845 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1847 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic9 _ _ fact1846 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1848 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1482 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1849 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic57 _ _ _ fact1042 fact1848 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1850 : T0Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact172 fact1849 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1851 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic73 _ _ fact1850 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1852 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact1043 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1853 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ _ fact1852 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1854 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic76 _ _ fact1853 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1855 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1856 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ _ fact1855 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1857 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic12 _ _ fact1856 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1858 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic61 _ _ _ fact1071 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1859 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic77 _ _ _ fact1858 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1860 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic76 _ _ fact1859 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1861 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic76 _ _ fact1799 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1862 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact1863 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1864 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1865 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1866 : CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1863 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1867 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem fact1868 : ¬(PerfectlyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic6 _ _ _ fact1866 fact1867 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1869 : ¬(NormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic80 _ _ _ _ fact1864 fact1865 fact1868 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1870 : ¬(CompletelyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic3 _ _ fact1869 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1871 : T0Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic1 _ _ fact1865 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1872 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1873 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1872 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1874 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic4 _ _ fact1862 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1875 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic8 _ _ _ fact1873 fact1874 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1876 : ¬(CompletelyRegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic42 _ _ _ fact1871 fact1875 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1877 : PreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic1 _ _ fact1873 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1878 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := by
  have h3227 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
  exact h3227
theorem fact1879 : TopologyByExample.HasClosedPoint (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  have _h3228 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := condition1878
  propLogic1 _ _ fact1865 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1880 : HereditarilyLindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1864 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1881 : LindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1864 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1882 : LocallyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1872 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1883 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic38 _ _ _ fact1864 fact1865 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1884 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic27 _ _ _ fact1883 fact1874 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1885 : ¬(LocallyPathConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic44 _ _ _ fact1877 fact1884 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1886 : ¬(RegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic23 _ _ _ fact1880 fact1868 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1887 : ¬(SecondCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic4 _ _ fact1867 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1888 : TopologicalSpace.SeparableSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1864 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1889 : SeqCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic38 _ _ _ fact1863 fact1864 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1890 : SigmaCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1863 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1891 : WeaklyLocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1863 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1892 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h3256 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition917
  propLogic1 _ _ fact1614 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1893 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic81 _ _ _ _ _ fact1892 fact1294 fact1360 («conditional_rule.wedge-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1894 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic82 _ _ _ _ _ fact1892 fact1294 fact909 fact1287 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1895 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic83 _ _ _ _ _ fact1892 fact1294 fact1289 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1896 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic82 _ _ _ _ _ fact1892 fact1294 fact1371 fact1290 («conditional_rule.wedge-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1897 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic81 _ _ _ _ _ fact1892 fact1294 fact1376 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1898 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic83 _ _ _ _ _ fact1892 fact1294 fact1293 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1899 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic84 _ _ _ _ _ fact1892 fact1294 fact1375 fact1295 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1900 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic84 _ _ _ _ _ fact1892 fact1294 fact929 fact1298 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1901 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic85 _ _ _ _ _ fact1892 fact1294 fact940 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1902 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic84 _ _ _ _ _ fact1892 fact1294 fact1607 fact1303 («conditional_rule.wedge-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1903 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic85 _ _ _ _ _ fact1892 fact1294 fact1391 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1904 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic86 _ _ _ _ _ fact1892 fact1294 fact1305 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1905 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic86 _ _ _ _ _ fact1892 fact1294 fact1306 («conditional_rule.wedge-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1906 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic86 _ _ _ _ _ fact1892 fact1294 fact1308 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1907 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic84 _ _ _ _ _ fact1892 fact1294 fact955 fact1310 («conditional_rule.wedge-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1908 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic85 _ _ _ _ _ fact1892 fact1294 fact1611 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1909 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic85 _ _ _ _ _ fact1892 fact1294 fact937 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1910 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic85 _ _ _ _ _ fact1892 fact1294 fact1403 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared00
