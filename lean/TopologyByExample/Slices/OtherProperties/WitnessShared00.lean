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
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.ClosedHalfPlane
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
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
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLexicographicProduct
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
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
public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CozeroMore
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
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomotopyMore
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
theorem fact90 : ∃ s : Set TopologyByExample.BingExampleG.Space, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.BingExampleG.closed_discrete_continuum
theorem fact91 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_weaklyLocallyCompactSpace
theorem fact92 : ¬(CompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact93 : CompletelyNormalSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact94 : ZeroDimensionalSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact95 : CompletelyRegularSpace TopologyByExample.BingExampleG.Space :=
  propLogic1 _ _ fact94 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact96 : ¬(PerfectlyNormalSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_perfectlyNormalSpace
theorem fact97 : ¬(IndiscreteTopology TopologyByExample.BingExampleG.Space) :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact98 : ¬(PreconnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic20 _ _ _ fact94 fact97 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact99 : ¬(∀ S : Set (Set TopologyByExample.BingExampleG.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BingExampleG.not_countableChainCondition
theorem fact100 : ¬(∀ s : Set TopologyByExample.BingExampleG.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic21 _ _ fact90 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.BingExampleG.Space)) (h1 := h1))
theorem fact101 : ¬(∀ s : Set TopologyByExample.BingExampleG.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic4 _ _ fact100 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.BingExampleG.Space)) (h1 := h1))
theorem fact102 : ¬(CountablyCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact103 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact104 : ¬(FirstCountableTopology TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_firstCountableTopology
theorem fact105 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingExampleG.Space) := TopologyByExample.BingExampleG.not_metacompactSpace
theorem fact106 : ¬(ParacompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact105 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact107 : ¬(LindelofSpace TopologyByExample.BingExampleG.Space) :=
  propLogic22 _ _ _ fact103 fact106 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact108 : ¬(LocallyConnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic20 _ _ _ fact94 fact96 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact109 : ¬(LocallyPathConnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact108 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact110 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingExampleG.Space) :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact111 : NormalSpace TopologyByExample.BingExampleG.Space :=
  propLogic2 _ _ fact93 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact112 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact113 : RegularSpace TopologyByExample.BingExampleG.Space :=
  propLogic2 _ _ fact95 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact114 : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleG.Space := inferInstance
theorem fact115 : ¬(SecondCountableTopology TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact104 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact116 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact117 : ¬(SeqCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact118 : ¬(SigmaCompactSpace TopologyByExample.BingExampleG.Space) :=
  propLogic4 _ _ fact107 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact119 : T0Space TopologyByExample.BingExampleG.Space :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact120 : TotallySeparatedSpace TopologyByExample.BingExampleG.Space :=
  propLogic19 _ _ _ fact94 fact119 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact121 : T2Space TopologyByExample.BingExampleG.Space :=
  propLogic1 _ _ fact120 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact122 : T1Space TopologyByExample.BingExampleG.Space :=
  propLogic1 _ _ fact121 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact123 : TotallyDisconnectedSpace TopologyByExample.BingExampleG.Space :=
  propLogic1 _ _ fact120 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact124 : T25Space TopologyByExample.BingExampleG.Space :=
  propLogic2 _ _ fact120 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.BingExampleG.Space)))
theorem fact125 : CompactSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.compactSpace
theorem fact126 : T1Space TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.t1Space
theorem fact127 : R0Space TopologyByExample.CircleDoubledSequence :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact128 : T0Space TopologyByExample.CircleDoubledSequence :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact129 : SigmaCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact130 : LindelofSpace TopologyByExample.CircleDoubledSequence :=
  propLogic1 _ _ fact129 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact131 : LocallyPathConnectedSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.locallyPathConnectedSpace
theorem fact132 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleDoubledSequence) := TopologyByExample.CircleDoubledSequence.not_locallyArcConnectedSpace
theorem fact133 : ¬(T2Space TopologyByExample.CircleDoubledSequence) :=
  propLogic23 _ _ _ fact131 fact132 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact134 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic3 _ _ fact133 (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact135 : ¬(CompletelyRegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic24 _ _ _ _ fact128 fact130 fact134 (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact136 : ¬(NormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic25 _ _ _ fact127 fact135 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact137 : ¬(CompletelyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic3 _ _ fact136 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact138 : CountablyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact139 : ¬(DiscreteTopology TopologyByExample.CircleDoubledSequence) :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact140 : LocallyConnectedSpace TopologyByExample.CircleDoubledSequence :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact141 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic3 _ _ fact133 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact142 : ¬(PerfectlyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic4 _ _ fact137 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact143 : ¬(T25Space TopologyByExample.CircleDoubledSequence) :=
  propLogic4 _ _ fact133 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact144 : ¬(RegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic8 _ _ _ fact128 fact143 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact145 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic17 _ _ _ fact140 fact139 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact146 : ¬(TotallySeparatedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic4 _ _ fact133 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact147 : WeaklyLocallyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact148 : ¬(ZeroDimensionalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic26 _ _ _ fact128 fact146 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact149 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact150 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic3 _ _ fact149 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact151 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic9 _ _ fact150 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.Butterfly)))
theorem fact152 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic27 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact153 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact154 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact155 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic3 _ _ fact154 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact156 : ¬(PreirreducibleSpace TopologyByExample.Butterfly) :=
  propLogic20 _ _ _ fact153 fact155 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact157 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact158 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic9 _ _ fact157 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.Butterfly)))
theorem fact159 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic28 _ _ _ fact152 fact158 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition160 : Nonempty TopologyByExample.Butterfly := by
  have h269 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h269
theorem fact161 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h270 : Nonempty TopologyByExample.Butterfly := condition160
  propLogic29 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.Butterfly)))
theorem fact162 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact163 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic27 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact164 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic1 _ _ fact163 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact165 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact166 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact167 : ¬(CountablyCompactSpace TopologyByExample.Butterfly) :=
  propLogic11 _ _ _ fact166 fact150 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Butterfly)))
theorem fact168 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic9 _ _ fact167 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact169 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact170 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic10 _ _ fact169 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.Butterfly)))
theorem fact171 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact172 : IsGδ (Set.diagonal TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.Butterfly)))
theorem fact173 : ∀ x : TopologyByExample.Butterfly, IsGδ ({x} : Set TopologyByExample.Butterfly) :=
  propLogic2 _ _ fact172 (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.Butterfly)) (h1 := h1))
theorem fact174 : T1Space TopologyByExample.Butterfly :=
  propLogic2 _ _ fact173 (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.Butterfly)) (h1 := h1))
theorem fact175 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h293 : Nonempty TopologyByExample.Butterfly := condition160
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact176 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact177 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic10 _ _ fact166 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact178 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic27 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact179 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic1 _ _ fact178 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact180 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h304 : Nonempty TopologyByExample.Butterfly := condition160
  propLogic29 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.Butterfly)))
theorem fact181 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic3 _ _ fact180 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact182 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic2 _ _ fact152 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact183 : R0Space TopologyByExample.Butterfly :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact184 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic23 _ _ _ fact183 fact155 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact185 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic9 _ _ fact184 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact186 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic30 _ _ _ fact182 fact185 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact187 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h318 : Nonempty TopologyByExample.Butterfly := condition160
  propLogic29 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact188 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic9 _ _ fact154 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact189 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic27 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.Butterfly)))
theorem fact190 : ¬(SeqCompactSpace TopologyByExample.Butterfly) :=
  propLogic4 _ _ fact167 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact191 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic9 _ _ fact190 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.Butterfly)))
theorem fact192 : SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic10 _ _ fact165 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.Butterfly)))
theorem fact193 : T0Space TopologyByExample.Butterfly :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact194 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic10 _ _ fact193 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.Butterfly)))
theorem fact195 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h335 : Nonempty TopologyByExample.Butterfly := condition160
  propLogic29 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.Butterfly)))
theorem fact196 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h338 : Nonempty TopologyByExample.Butterfly := condition160
  propLogic29 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact197 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h341 : Nonempty TopologyByExample.Butterfly := condition160
  propLogic29 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.Butterfly)))
theorem fact198 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic4 _ _ fact180 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact199 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic9 _ _ fact149 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact200 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h348 : Nonempty TopologyByExample.Butterfly := condition160
  propLogic29 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.Butterfly)))
theorem fact201 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition202 : Nonempty ℝ := by
  have h351 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition203 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h353 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h353
theorem fact204 : ¬(CompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h352 : Nonempty ℝ := condition202
  have _h354 : Nonempty (Set.Ico (0 : ℝ) 1) := condition203
  propLogic31 _ _ _ fact201 («conditional_rule.product-compact» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact205 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact206 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact205 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact207 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact208 : TopologicalSpace.MetrizableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact206 fact207 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact209 : PerfectlyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact208 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact210 : CompletelyNormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact209 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact211 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact212 : CompletelyRegularSpace ℝ :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact213 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact214 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact215 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact214 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact216 : CompletelyRegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ _ fact213 fact215 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact217 : CompletelyRegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact212 fact216 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact218 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact219 : PreconnectedSpace ℝ :=
  propLogic1 _ _ fact218 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact220 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact221 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact222 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact223 : PreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact219 fact222 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact224 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact225 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact226 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic11 _ _ _ fact224 fact225 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact227 : ¬(CountablyCompactSpace ℝ) :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact228 : ¬(CountablyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h387 : Nonempty (Set.Ico (0 : ℝ) 1) := condition203
  propLogic12 _ _ fact227 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact229 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact230 : ¬(Subsingleton ℝ) :=
  have _h392 : Nonempty ℝ := condition202
  propLogic4 _ _ fact229 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact231 : ¬(DiscreteTopology ℝ) :=
  propLogic22 _ _ _ fact219 fact230 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact232 : ¬(DiscreteTopology (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h395 : Nonempty (Set.Ico (0 : ℝ) 1) := condition203
  propLogic12 _ _ fact231 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact233 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact234 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact235 : FirstCountableTopology ℝ :=
  propLogic1 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact236 : FirstCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact207 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact237 : FirstCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact235 fact236 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact238 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact239 : T2Space ℝ :=
  propLogic2 _ _ fact238 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact240 : T1Space ℝ :=
  propLogic1 _ _ fact239 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact241 : TopologyByExample.HasClosedPoint ℝ :=
  have _h411 : Nonempty ℝ := condition202
  propLogic1 _ _ fact240 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact242 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact243 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact242 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact244 : TopologyByExample.HasClosedPoint (Set.Ico (0 : ℝ) 1) :=
  have _h418 : Nonempty (Set.Ico (0 : ℝ) 1) := condition203
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact245 : TopologyByExample.HasClosedPoint (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact241 fact244 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact246 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact247 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact246 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact248 : SecondCountableTopology (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact234 fact247 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact249 : LindelofSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact250 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact251 : LocallyConnectedSpace ℝ :=
  propLogic1 _ _ fact250 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact252 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
theorem fact253 : LocallyConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact252 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact254 : LocallyConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact251 fact253 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact255 : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
theorem fact256 : LocallyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact255 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact257 : LocallyPathConnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact250 fact256 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact258 : RegularSpace ℝ :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact259 : RegularSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact258 fact213 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact260 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic2 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact261 : TopologyByExample.SigmaLocallyFiniteBase (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact262 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact260 fact261 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact263 : NormalSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic5 _ _ _ fact259 fact262 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact264 : ParacompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact208 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact265 : TopologyByExample.PathPreconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact218 fact221 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact266 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic2 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact267 : TopologicalSpace.SeparableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact247 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact268 : TopologicalSpace.SeparableSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact266 fact267 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact269 : ¬(SeqCompactSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact228 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℝ × Set.Ico (0 : ℝ) 1)))
theorem fact270 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact271 : SigmaCompactSpace ℝ :=
  propLogic1 _ _ fact270 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact272 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact214 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact273 : SigmaCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact271 fact272 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact274 : T0Space ℝ :=
  propLogic1 _ _ fact240 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact275 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact276 : T0Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact274 fact275 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact277 : T1Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact240 fact243 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact278 : T2Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact239 fact242 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact279 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
theorem fact280 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h481 : Nonempty (Set.Ico (0 : ℝ) 1) := condition203
  propLogic4 _ _ fact279 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact281 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic26 _ _ _ fact221 fact280 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact282 : ¬(TotallyDisconnectedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic3 _ _ fact281 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact283 : ¬(TotallyDisconnectedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h485 : Nonempty ℝ := condition202
  have _h486 : Nonempty (Set.Ico (0 : ℝ) 1) := condition203
  propLogic31 _ _ _ fact282 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact284 : ¬(TotallySeparatedSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact282 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact285 : ¬(TotallySeparatedSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h491 : Nonempty ℝ := condition202
  have _h492 : Nonempty (Set.Ico (0 : ℝ) 1) := condition203
  propLogic31 _ _ _ fact284 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact286 : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic2 _ _ fact206 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact287 : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogic1 _ _ fact286 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem fact288 : T25Space ℝ :=
  propLogic2 _ _ fact287 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem fact289 : TopologyByExample.SubmetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact290 : TopologyByExample.FunctionallyHausdorffSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic1 _ _ fact289 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact291 : T25Space (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ fact290 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact292 : T25Space (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact288 fact291 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact293 : WeaklyLocallyCompactSpace ℝ :=
  propLogic2 _ _ fact270 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact294 : WeaklyLocallyCompactSpace (ℝ × Set.Ico (0 : ℝ) 1) :=
  propLogic7 _ _ _ fact293 fact215 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact295 : ¬(IndiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic4 _ _ fact201 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact296 : ¬(ZeroDimensionalSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic6 _ _ _ fact222 fact295 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact297 : ¬(ZeroDimensionalSpace (ℝ × Set.Ico (0 : ℝ) 1)) :=
  have _h517 : Nonempty ℝ := condition202
  have _h518 : Nonempty (Set.Ico (0 : ℝ) 1) := condition203
  propLogic31 _ _ _ fact296 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (Set.Ico (0 : ℝ) 1)))
theorem fact298 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
theorem fact299 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
theorem fact300 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
theorem fact301 : RegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact302 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact299 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact303 : CompletelyRegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic5 _ _ _ fact301 fact302 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact304 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
theorem fact305 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact304 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact306 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact299 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact307 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
theorem fact308 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic3 _ _ fact307 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact309 : TopologyByExample.EuclideanEmbeddable TopologyByExample.ClosedInfiniteBroom := TopologyByExample.EuclideanEmbeddable.planar
theorem fact310 : FirstCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact300 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact311 : FrechetUrysohnSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact310 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact312 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact313 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact312 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition314 : Nonempty TopologyByExample.ClosedInfiniteBroom := by
  have h541 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  exact h541
theorem fact315 : TopologyByExample.HasClosedPoint TopologyByExample.ClosedInfiniteBroom :=
  have _h542 : Nonempty TopologyByExample.ClosedInfiniteBroom := condition314
  propLogic1 _ _ fact313 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact316 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact307 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact317 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic3 _ _ fact316 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact318 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact298 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact319 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact309 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact320 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact319 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact321 : SequentialSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact311 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact322 : SeqCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic7 _ _ _ fact321 fact306 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact323 : SigmaCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact299 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact324 : T0Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ fact313 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact325 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ _ fact305 fact308 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact326 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4 _ _ fact325 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact327 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ _ fact305 fact317 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact328 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact329 : BaireSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
theorem fact330 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h570 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h570
  (by
    let X := ℝ
    let h_uncountable := h570
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact331 : ¬(TopologyByExample.ClosedRetracts (TopologyByExample.CocountableTopology ℝ)) :=
  have h572 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h572
  (by
    let X := ℝ
    let h_uncountable := h572
    exact (TopologyByExample.CocountableTopology.not_closedRetracts))
theorem fact332 : ¬(TopologyByExample.CoverGames.SigmaRelative (TopologyByExample.CocountableTopology ℝ)) :=
  have h576 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h576
  (by
    let X := ℝ
    let h_uncountable := h576
    exact (TopologyByExample.CoverGames.not_sigma_cocountable))
theorem fact333 : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact332 (fun _ ↦ «conditional_rule.sigma-compact-implies-sigma-relatively-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact334 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact333 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact335 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact336 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h583 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h583
  (by
    let X := ℝ
    let h_uncountable := h583
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact337 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact336 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact338 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition339 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h589 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h589
  have h588 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h589
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h588
theorem fact340 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have _h590 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition339
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact341 : TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact342 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
theorem fact343 : ¬(TopologyByExample.FixedPointProperty (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact342 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact344 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic32 _ _ _ _ fact340 fact341 fact343 (fun _ _ _ ↦ «conditional_rule.ultraconnected-closed-point-d-space-implies-fixed-point-property» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact345 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic30 _ _ _ fact337 fact344 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact346 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact345 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact347 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact348 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact330 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact349 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic8 _ _ _ fact337 fact348 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact350 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic20 _ _ _ fact347 fact349 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact351 : TopologyByExample.RadialMore.SigmaConnected (TopologyByExample.CocountableTopology ℝ) :=
  have h609 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h609
  (by
    let X := ℝ
    let h_uncountable := h609
    exact (TopologyByExample.RadialMore.cocountable))
theorem fact352 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact351 (fun _ ↦ «conditional_rule.sigma-connected-implies-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact353 : ¬(TopologyByExample.CountableDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h612 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h612
  (by
    let X := ℝ
    let h_uncountable := h612
    exact (TopologyByExample.CocountableTopology.not_countableDimensional))
theorem fact354 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact355 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic11 _ _ _ fact354 fact334 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact356 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact335 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact357 : ExtremallyDisconnected (TopologyByExample.CocountableTopology ℝ) :=
  propLogic1 _ _ fact336 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact358 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic0 _ _ _ fact328 fact338 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact359 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic11 _ _ _ fact358 fact356 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact360 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact359 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact361 : ¬(∀ x : (TopologyByExample.CocountableTopology ℝ), IsGδ ({x} : Set (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic33 _ _ _ _ fact329 fact336 fact348 (fun _ _ h3 ↦ «conditional_rule.baire-hyperconnected-gdelta-points-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)) (h3 := h3))
theorem fact362 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact336 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact363 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact358 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact364 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic11 _ _ _ fact363 fact356 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact365 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h636 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h636
  (by
    let X := ℝ
    let h_uncountable := h636
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact366 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic22 _ _ _ fact354 fact365 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact367 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic28 _ _ _ fact363 fact348 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact368 : ¬(PerfectlyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic25 _ _ _ fact338 fact361 (fun _ _ ↦ «conditional_rule.perfectly-normal-t1-implies-gdelta-points» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact369 : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact353 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact370 : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic34 _ _ _ fact357 fact369 (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact371 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact370 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact372 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact365 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact373 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact331 (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact374 : ¬(TotallyDisconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact352 fact356 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact375 : ¬(TotallySeparatedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact373 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact376 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact373 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact377 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact354 fact333 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact378 : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.arcConnectedSpace
theorem fact379 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact380 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact381 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact382 : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ _ fact379 fact381 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact383 : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact382 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact384 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact378 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact385 : PreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact384 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact386 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact379 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact387 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact388 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact389 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact388 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact390 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition391 : Nonempty TopologyByExample.ConeLexicographicSquare := by
  have h677 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  exact h677
theorem fact392 : TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare :=
  have _h678 : Nonempty TopologyByExample.ConeLexicographicSquare := condition391
  propLogic1 _ _ fact390 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact393 : SigmaCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact379 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact394 : LindelofSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact393 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact395 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact396 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact397 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact380 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact398 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact397 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact399 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic0 _ _ _ fact379 fact381 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact400 : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact379 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact401 : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic5 _ _ _ fact381 fact400 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact402 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact403 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic3 _ _ fact402 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact404 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact405 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ _ fact404 fact386 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact406 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic1 _ _ fact390 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact407 : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic6 _ _ _ fact395 fact396 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact408 : ¬(TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic35 _ _ _ _ fact381 fact400 fact407 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact409 : ¬(TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic4 _ _ fact408 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact410 : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogic7 _ _ _ fact406 fact401 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact411 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact412 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact413 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic36 _ _ fact412 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact414 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact415 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact416 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact417 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ _ fact414 fact416 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact418 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact417 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact419 : TopologyByExample.FixedPointProperty TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.fixedPointProperty
theorem fact420 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact419 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact421 : ¬(TopologyByExample.CountableSpread TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_countableSpread
theorem fact422 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact414 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact423 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact422 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact424 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact425 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic34 _ _ _ fact414 fact424 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact426 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact425 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact427 : T1Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact416 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact428 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic37 _ _ _ _ fact414 fact427 fact413 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition429 : Nonempty TopologyByExample.ContinuumCube := by
  have h731 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h731
theorem fact430 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h732 : Nonempty TopologyByExample.ContinuumCube := condition429
  propLogic1 _ _ fact427 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact431 : ¬(HereditarilyLindelofSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact421 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-spread» (X := (TopologyByExample.ContinuumCube)))
theorem fact432 : ¬(IndiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact424 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact433 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact414 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact434 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact433 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact435 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact436 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact435 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact437 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact436 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact438 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact415 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact439 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic3 _ _ fact438 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact440 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ _ fact414 fact416 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact441 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact411 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact442 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact414 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact443 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic5 _ _ _ fact416 fact442 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact444 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact431 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact445 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact446 : T0Space TopologyByExample.ContinuumCube :=
  propLogic1 _ _ fact427 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact447 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic6 _ _ _ fact420 fact426 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact448 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic4 _ _ fact447 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact449 : T25Space TopologyByExample.ContinuumCube :=
  propLogic7 _ _ _ fact446 fact443 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact450 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic6 _ _ _ fact420 fact432 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact451 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_abelianFundamentalGroupSpace
theorem fact452 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact453 : ¬(AlexandrovDiscrete TopologyByExample.CountableBouquet) :=
  propLogic3 _ _ fact452 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact454 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact455 : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_finitelyGeneratedHomologySpace
theorem fact456 : ¬(CompactSpace TopologyByExample.CountableBouquet) :=
  propLogic8 _ _ _ fact454 fact455 (fun _ _ ↦ «conditional_rule.cw-compact-implies-finitely-generated-homology» (X := (TopologyByExample.CountableBouquet)))
theorem fact457 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact458 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact457 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact459 : NormalSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact458 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact460 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact461 : R0Space TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CountableBouquet)))
theorem fact462 : CompletelyRegularSpace TopologyByExample.CountableBouquet :=
  propLogic5 _ _ _ fact459 fact461 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact463 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact464 : PreconnectedSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact463 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact465 : ¬(CountablyCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic20 _ _ _ fact457 fact452 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact466 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact457 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CountableBouquet)))
theorem fact467 : T0Space TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableBouquet)))
theorem fact468 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CountableBouquet :=
  propLogic0 _ _ _ fact462 fact467 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CountableBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition469 : Nonempty TopologyByExample.CountableBouquet := by
  have h793 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h793
theorem fact470 : TopologyByExample.HasClosedPoint TopologyByExample.CountableBouquet :=
  have _h794 : Nonempty TopologyByExample.CountableBouquet := condition469
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact471 : SigmaCompactSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact472 : LindelofSpace TopologyByExample.CountableBouquet :=
  propLogic1 _ _ fact471 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact473 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.locallyArcConnectedSpace
theorem fact474 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact454 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact475 : LocallyPathConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact473 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact476 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact477 : RegularSpace TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact462 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact478 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact479 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact480 : ¬(SeqCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact465 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact481 : T2Space TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact454 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (TopologyByExample.CountableBouquet)))
theorem fact482 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact451 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-abelian-fundamental-group» (X := (TopologyByExample.CountableBouquet)))
theorem fact483 : ¬(TotallyDisconnectedSpace TopologyByExample.CountableBouquet) :=
  propLogic3 _ _ fact482 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CountableBouquet)))
theorem fact484 : ¬(TotallySeparatedSpace TopologyByExample.CountableBouquet) :=
  propLogic4 _ _ fact483 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CountableBouquet)))
theorem fact485 : T25Space TopologyByExample.CountableBouquet :=
  propLogic2 _ _ fact468 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.CountableBouquet)))
theorem fact486 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableBouquet) :=
  propLogic23 _ _ _ fact457 fact452 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact487 : ¬(ZeroDimensionalSpace TopologyByExample.CountableBouquet) :=
  propLogic17 _ _ _ fact474 fact453 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.CountableBouquet)))
theorem fact488 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_weaklyLocallyCompactSpace
theorem fact489 : ¬(CompactSpace TopologyByExample.Ellentuck) :=
  propLogic3 _ _ fact488 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact490 : ¬(NormalSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_normalSpace
theorem fact491 : ¬(CompletelyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic3 _ _ fact490 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact492 : ZeroDimensionalSpace TopologyByExample.Ellentuck := inferInstance
theorem fact493 : CompletelyRegularSpace TopologyByExample.Ellentuck :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact494 : ¬(∀ S : Set (Set TopologyByExample.Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.Ellentuck.not_countableChainCondition
theorem fact495 : ¬(∀ s : Set TopologyByExample.Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.Ellentuck.not_countableExtent
theorem fact496 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Ellentuck) := TopologyByExample.Ellentuck.not_countablyParacompactSpace
theorem fact497 : ¬(CountablyCompactSpace TopologyByExample.Ellentuck) :=
  propLogic3 _ _ fact496 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact498 : FirstCountableTopology TopologyByExample.Ellentuck := inferInstance
theorem fact499 : ¬(LindelofSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact495 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Ellentuck)))
theorem fact500 : ¬(PerfectlyNormalSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact496 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Ellentuck)))
theorem fact501 : ¬(LocallyConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic20 _ _ _ fact492 fact500 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact502 : ¬(LocallyPathConnectedSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact501 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact503 : RegularSpace TopologyByExample.Ellentuck :=
  propLogic2 _ _ fact493 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact504 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact494 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Ellentuck)))
theorem fact505 : ¬(SecondCountableTopology TopologyByExample.Ellentuck) :=
  propLogic3 _ _ fact504 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact506 : ¬(SigmaCompactSpace TopologyByExample.Ellentuck) :=
  propLogic4 _ _ fact499 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact507 : T1Space TopologyByExample.Ellentuck := inferInstance
theorem fact508 : T0Space TopologyByExample.Ellentuck :=
  propLogic1 _ _ fact507 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact509 : TotallySeparatedSpace TopologyByExample.Ellentuck :=
  propLogic19 _ _ _ fact492 fact508 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Ellentuck)))
theorem fact510 : T2Space TopologyByExample.Ellentuck :=
  propLogic1 _ _ fact509 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact511 : T25Space TopologyByExample.Ellentuck :=
  propLogic2 _ _ fact509 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact512 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_arcConnectedSpace
theorem fact513 : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
theorem fact514 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
theorem fact515 : ¬(CompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact514 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact516 : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.separableSpace
theorem fact517 : ¬(NormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic38 _ _ _ fact516 fact513 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.EverywhereDoubledLine)) (h2 := h2))
theorem fact518 : ¬(CompletelyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact517 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact519 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
theorem fact520 : ¬(RegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact519 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact521 : ¬(CompletelyRegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact520 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact522 : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
theorem fact523 : PreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic1 _ _ fact522 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact524 : ¬(∀ s : Set TopologyByExample.EverywhereDoubledLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic21 _ _ fact513 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)) (h1 := h1))
theorem fact525 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
theorem fact526 : ¬(CountablyCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact525 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact527 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
theorem fact528 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact527 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact529 : FirstCountableTopology TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.firstCountableTopology
theorem fact530 : T1Space TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition531 : Nonempty TopologyByExample.EverywhereDoubledLine := by
  have h875 : Nonempty TopologyByExample.EverywhereDoubledLine := inferInstance
  exact h875
theorem fact532 : TopologyByExample.HasClosedPoint TopologyByExample.EverywhereDoubledLine :=
  have _h876 : Nonempty TopologyByExample.EverywhereDoubledLine := condition531
  propLogic1 _ _ fact530 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact533 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyArcConnectedSpace
theorem fact534 : ¬(IndiscreteTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic25 _ _ _ fact533 fact512 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact535 : ¬(LindelofSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact524 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact536 : LocallyCompactSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyCompactSpace
theorem fact537 : LocallyPathConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic2 _ _ fact533 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact538 : LocallyConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic1 _ _ fact537 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact539 : ¬(T2Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic23 _ _ _ fact522 fact512 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact540 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact539 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact541 : ¬(PerfectlyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact528 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact542 : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_sigmaLocallyFiniteKNetwork
theorem fact543 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact542 (fun _ ↦ «conditional_rule.sigma-locally-finite-base-implies-sigma-locally-finite-k-network» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact544 : ¬(SecondCountableTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic3 _ _ fact543 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact545 : ¬(SeqCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact526 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact546 : ¬(SigmaCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact535 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact547 : ¬(Subsingleton TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact512 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact548 : T0Space TopologyByExample.EverywhereDoubledLine :=
  propLogic1 _ _ fact530 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact549 : ¬(TotallyDisconnectedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic6 _ _ _ fact523 fact547 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact550 : ¬(TotallySeparatedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact539 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact551 : ¬(T25Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic4 _ _ fact539 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact552 : WeaklyLocallyCompactSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic2 _ _ fact536 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact553 : ¬(ZeroDimensionalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic6 _ _ _ fact523 fact534 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact554 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact555 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h916 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h916
  have h917 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h916
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h917
  have h918 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h916
    let h_nontrivial := h917
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h918
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h916
    let h_nontrivial := h917
    let h_nonempty := h918
    exact (inferInstance))
theorem fact556 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact557 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact558 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact557 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact559 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact560 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact559 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact561 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic28 _ _ _ fact558 fact560 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact562 : TopologyByExample.FixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.OpenExtension.fixedPointProperty))
theorem fact563 : PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact562 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact564 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h931 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h931
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h931
    exact (not_countable))
theorem fact565 : ¬(∀ S : Set (Set (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6 _ _ _ fact555 fact564 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (h2 := h2))
theorem fact566 : CountablyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact556 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact567 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact568 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic21 _ _ fact555 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact569 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact554 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact570 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact567 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition571 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h943 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h943
theorem fact572 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have _h944 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition571
  propLogic0 _ _ _ fact556 fact570 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact573 : SigmaCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact556 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact574 : LindelofSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact575 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact554 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact576 : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact575 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact577 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact555 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact578 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic39 _ _ _ _ _ fact556 fact577 fact569 fact564 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact579 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact578 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact580 : NormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact557 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact581 : ¬(R0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact557 fact560 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact582 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact581 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact583 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact556 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact584 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic25 _ _ _ fact583 fact561 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact585 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ fact577 fact564 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact586 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact565 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact587 : SeqCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ _ fact556 fact557 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact588 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact554 fact568 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact589 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact563 fact568 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact590 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact578 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact591 : ¬(T25Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact578 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact592 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact563 fact560 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact593 : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h987 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h987
  have h988 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h987
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h988
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h987
    let h_infinite := h988
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem fact594 : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact593 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact595 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h994 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h994
  have h995 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h994
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h995
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h994
    let h_infinite := h995
    exact (TopologyByExample.FortSpaces.not_finite))
theorem fact596 : ¬(Subsingleton (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact595 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact597 : ¬(TopologyByExample.ArcConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic30 _ _ _ fact594 fact596 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact598 : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact599 : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact593 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact600 : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem fact601 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact600 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact602 : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem fact603 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact602 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact604 : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic40 _ _ _ fact594 fact603 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact605 : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic21 _ _ fact593 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact606 : ¬(PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ _ fact604 fact605 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact607 : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.PointGames.fort))
theorem fact608 : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact598 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact609 : ¬(TopologyByExample.CozeroComplementedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1017 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1017
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1017
    exact (TopologyByExample.CozeroMore.fort))
theorem fact610 : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1019 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1019
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1019
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition611 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := by
  have h1021 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1021
theorem fact612 : TopologyByExample.HasClosedPoint (OnePoint (WithDiscreteTopology ℝ)) :=
  have _h1022 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition611
  propLogic1 _ _ fact603 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact613 : SigmaCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact598 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact614 : LindelofSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact613 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact615 : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact609 (fun _ ↦ «conditional_rule.perfectly-normal-implies-cozero-complemented» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact616 : ¬(LocallyConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ _ fact600 fact615 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact617 : ¬(LocallyPathConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact616 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact618 : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact610 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact619 : NormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ _ fact598 fact602 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact620 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic11 _ _ _ fact602 fact597 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact621 : TopologyByExample.ProximalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact607 (fun _ ↦ «conditional_rule.corson-compact-implies-proximal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact622 : RegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact601 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact623 : ¬(SecondCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic4 _ _ fact610 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact624 : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic6 _ _ _ fact621 fact623 (fun _ _ ↦ «conditional_rule.proximal-separable-implies-second-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact625 : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
theorem fact626 : T0Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact603 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact627 : TotallySeparatedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact600 fact626 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact628 : T25Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ _ fact626 fact622 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact629 : WeaklyLocallyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact598 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact630 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
theorem fact631 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
theorem fact632 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic20 _ _ _ fact630 fact631 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact633 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic3 _ _ fact631 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact634 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
theorem fact635 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact634 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact636 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
theorem fact637 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact636 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact638 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
theorem fact639 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
theorem fact640 : RegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic5 _ _ _ fact630 fact639 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact641 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic28 _ _ _ fact640 fact631 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact642 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic11 _ _ _ fact639 fact638 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact643 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic20 _ _ _ fact634 fact642 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact644 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact643 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact645 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact638 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact646 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
theorem fact647 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact638 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact648 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
theorem fact649 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic4 _ _ fact641 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact650 : T0Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ fact646 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact651 : T1Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic1 _ _ fact630 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact652 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic40 _ _ _ fact646 fact651 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact653 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic19 _ _ _ fact634 fact650 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact654 : T25Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic7 _ _ _ fact650 fact640 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact655 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact656 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic41 _ _ _ fact655 («conditional_rule.sum-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact657 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact658 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact659 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic38 _ _ _ fact657 fact658 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact660 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic42 _ _ fact659 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact661 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic31 _ _ _ fact660 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact662 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact663 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact664 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ _ fact662 fact663 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact665 : CompletelyRegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic5 _ _ _ fact664 fact663 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact666 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact667 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact668 : CompletelyRegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic43 _ _ _ _ fact666 fact667 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact669 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact665 fact668 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact670 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact671 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact670 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact672 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact673 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic1 _ _ fact672 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact674 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact671 fact673 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact675 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact671 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact676 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2 _ _ fact673 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact677 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact675 fact676 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact678 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact679 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact678 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact680 : ¬(DiscreteTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact679 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact681 : ¬(DiscreteTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic41 _ _ _ fact680 («conditional_rule.sum-discrete» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact682 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
theorem fact683 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic31 _ _ _ fact682 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact684 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic23 _ _ _ fact671 fact655 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact685 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic41 _ _ _ fact684 («conditional_rule.sum-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact686 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem fact687 : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact686 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact688 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogic45 _ _ _ _ fact662 fact687 fact663 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact689 : ¬(LocallyConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic20 _ _ _ fact688 fact678 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact690 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic41 _ _ _ fact689 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact691 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact687 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact692 : ¬(LocallyPathConnectedSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic11 _ _ _ fact691 fact680 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact693 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic41 _ _ _ fact692 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact694 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic41 _ _ _ fact679 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact695 : NormalSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instNormalSpace
theorem fact696 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic43 _ _ _ _ fact666 fact667 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact697 : NormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact695 fact696 («conditional_rule.sum-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact698 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic41 _ _ _ fact678 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact699 : RegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic43 _ _ _ _ fact666 fact667 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact700 : RegularSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact664 fact699 («conditional_rule.sum-regular» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact701 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact702 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact703 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic46 _ _ fact702 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem fact704 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact701 fact703 («conditional_rule.sum-scattered» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact705 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem fact706 : ¬(SecondCountableTopology TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact705 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact707 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic41 _ _ _ fact706 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact708 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact709 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic46 _ _ fact657 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
theorem fact710 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact708 fact709 («conditional_rule.sum-separable» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact711 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact670 fact672 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact712 : ¬(SigmaCompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact684 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact713 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence)) :=
  propLogic41 _ _ _ fact712 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact714 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact701 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact715 : T0Space TopologyByExample.RationalSequence :=
  propLogic2 _ _ fact702 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact716 : T0Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic46 _ _ fact715 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact717 : T0Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact714 fact716 («conditional_rule.sum-t0» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact718 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact662 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact719 : T1Space TopologyByExample.RationalSequence :=
  propLogic1 _ _ fact666 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact720 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic46 _ _ fact719 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact721 : T1Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact718 fact720 («conditional_rule.sum-t1» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact722 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic47 _ _ _ fact666 fact667 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
theorem fact723 : T2Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact662 fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact724 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic40 _ _ _ fact703 fact720 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact725 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact687 fact724 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact726 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact727 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic1 _ _ fact726 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact728 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic45 _ _ _ _ fact666 fact727 fact667 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact729 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic48 _ _ _ fact728 fact667 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact730 : TotallySeparatedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic19 _ _ _ fact729 fact716 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact731 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact686 fact730 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact732 : T25Space TopologyByExample.FranklinRajagopalan :=
  propLogic2 _ _ fact686 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact733 : T25Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic49 _ _ _ fact666 fact667 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.RationalSequence)))
theorem fact734 : T25Space (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact732 fact733 («conditional_rule.sum-urysohn» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact735 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic27 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact736 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2 _ _ fact735 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact737 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact663 fact736 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact738 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence) :=
  propLogic44 _ _ _ fact688 fact729 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)) (Y := (OnePoint TopologyByExample.RationalSequence)))
theorem fact739 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact740 : TopologyByExample.BiconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.biconnectedSpace
theorem fact741 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact742 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact741 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact743 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact744 : ¬(TopologyByExample.CountableEndomorphisms (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.MoreEndomorphisms.ultrafilter (Filter.hyperfilter ℕ)
theorem fact745 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact744 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact746 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic26 _ _ _ fact740 fact745 (fun _ _ ↦ «conditional_rule.hereditarily-connected-biconnected-implies-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact747 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic28 _ _ _ fact743 fact746 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact748 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact749 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact748 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact750 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic11 _ _ _ fact749 fact742 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact751 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact741 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact752 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact753 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ _ fact739 fact752 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact754 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic11 _ _ _ fact753 fact751 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact755 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact754 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact756 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact743 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact757 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic40 _ _ _ fact748 fact752 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact758 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic11 _ _ _ fact757 fact751 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact759 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ _ fact748 fact752 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact760 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact743 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact761 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic23 _ _ _ fact759 fact742 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact762 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic30 _ _ _ fact760 fact761 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact763 : ¬(PerfectlyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact747 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact764 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic4 _ _ fact755 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact765 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact748 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact766 : SigmaCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact748 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact767 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact752 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact768 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
theorem fact769 : ¬(ContractibleSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_contractibleSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition770 : Nonempty TopologyByExample.Gao.Space := by
  have h1268 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h1268
theorem fact771 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  have _h1269 : Nonempty TopologyByExample.Gao.Space := condition770
  propLogic20 _ _ _ fact768 fact769 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.Gao.Space)))
theorem fact772 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
theorem fact773 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
theorem fact774 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact773 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact775 : ¬(CompletelyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic28 _ _ _ fact772 fact774 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact776 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact772 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact777 : ¬(IndiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact773 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact778 : ¬(CompletelyRegularSpace TopologyByExample.Gao.Space) :=
  propLogic28 _ _ _ fact776 fact777 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Gao.Space)))
theorem fact779 : SimplyConnectedSpace TopologyByExample.Gao.Space := TopologyByExample.HomotopyMore.gaoSimple
theorem fact780 : PreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact779 (fun _ ↦ «conditional_rule.simply-connected-implies-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact781 : Countable TopologyByExample.Gao.Space := inferInstance
theorem fact782 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
theorem fact783 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic4 _ _ fact782 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact784 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact783 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact785 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_fullyT4Space
theorem fact786 : ¬(DiscreteTopology TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact785 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Gao.Space)))
theorem fact787 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
theorem fact788 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact787 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
theorem fact789 : LindelofSpace TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact787 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Gao.Space)))
theorem fact790 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
theorem fact791 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact772 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact792 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic4 _ _ fact782 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact793 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact781 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact794 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic17 _ _ _ fact793 fact792 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact795 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact794 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact796 : NormalSpace TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact768 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.Gao.Space)))
theorem fact797 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact768 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact798 : ¬(PerfectlyNormalSpace TopologyByExample.Gao.Space) :=
  propLogic4 _ _ fact783 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact799 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact787 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Gao.Space)))
theorem fact800 : ¬(RegularSpace TopologyByExample.Gao.Space) :=
  propLogic25 _ _ _ fact799 fact783 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact801 : TopologicalSpace.SeparableSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact787 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.Gao.Space)))
theorem fact802 : T0Space TopologyByExample.Gao.Space := inferInstance
theorem fact803 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic6 _ _ _ fact781 fact792 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact804 : ¬(TotallyDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ _ fact780 fact786 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Gao.Space)))
theorem fact805 : ¬(TotallySeparatedSpace TopologyByExample.Gao.Space) :=
  propLogic4 _ _ fact794 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact806 : ¬(T25Space TopologyByExample.Gao.Space) :=
  propLogic4 _ _ fact794 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact807 : WeaklyLocallyCompactSpace TopologyByExample.Gao.Space :=
  propLogic2 _ _ fact790 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Gao.Space)))
theorem fact808 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic6 _ _ _ fact791 fact773 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact809 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact810 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact811 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact810 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact812 : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact811 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact813 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact814 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic19 _ _ _ fact153 fact813 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact815 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact814 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact816 : CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic50 _ _ _ fact812 fact815 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact817 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic10 _ _ fact816 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact818 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic51 _ _ _ fact809 fact817 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition819 : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h1346 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h1346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition820 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := by
  have h1347 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition819
  let : Nonempty TopologyByExample.BernsteinPlane.carrier := h1347
  have h1345 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := inferInstance
  exact h1345
theorem fact821 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h1348 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition820
  propLogic29 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact822 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic52 _ _ _ fact809 fact821 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact823 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact824 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact823 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact825 : FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic50 _ _ _ fact824 fact169 («conditional_rule.sum-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact826 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic10 _ _ fact825 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact827 : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic51 _ _ _ fact809 fact826 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact828 : LindelofSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact829 : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic53 _ _ _ fact809 fact828 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact830 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact831 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact832 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic2 _ _ fact831 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact833 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic1 _ _ fact832 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact834 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic50 _ _ _ fact830 fact833 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact835 : LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic10 _ _ fact834 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact836 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic53 _ _ _ fact809 fact835 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact837 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact838 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact839 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic8 _ _ _ fact823 fact838 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact840 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact839 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact841 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ _ fact837 fact840 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact842 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic54 _ _ _ fact841 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact843 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic9 _ _ fact842 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact844 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic55 _ _ _ fact809 fact843 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact845 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h1388 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition820
  propLogic29 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact846 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic55 _ _ _ fact809 fact845 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact847 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic3 _ _ fact846 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact848 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact849 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic53 _ _ _ fact809 fact848 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact850 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  have _h1398 : Nonempty ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) := condition820
  propLogic29 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact851 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic55 _ _ _ fact809 fact850 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact852 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic56 _ _ _ fact154 («conditional_rule.sum-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact853 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic9 _ _ fact852 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact854 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic55 _ _ _ fact809 fact853 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact855 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact823 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact856 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact857 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)) :=
  propLogic50 _ _ _ fact855 fact856 («conditional_rule.sum-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.Butterfly)))
theorem fact858 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic10 _ _ fact857 («conditional_rule.open-extension-separable» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact859 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic53 _ _ _ fact809 fact858 («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact860 : SigmaCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic27 _ («conditional_rule.open-extension-sigma-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact861 : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic53 _ _ _ fact809 fact860 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact862 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic57 _ _ fact809 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact863 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic4 _ _ fact862 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact864 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))
theorem fact865 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))) :=
  propLogic53 _ _ _ fact809 fact864 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly)))))
theorem fact866 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic25 _ _ _ fact865 fact846 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact867 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))) :=
  propLogic4 _ _ fact866 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.OpenExtension ((TopologyByExample.BernsteinPlane.carrier) ⊕ (TopologyByExample.Butterfly))))))
theorem fact868 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact869 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h1433 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h1433
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h1433
    exact (not_subsingleton X))
theorem fact870 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic8 _ _ _ fact868 fact869 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact871 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact872 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact873 : PerfectlyNormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact872 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact874 : CompletelyNormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact873 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact875 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact872 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact876 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact875 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact877 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact872 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact878 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact871 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact879 : ¬(Finite (WithTopology (ℕ) ⊤)) := TopologyByExample.IndiscreteCardinality.nat_not_finite
theorem fact880 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic22 _ _ _ fact871 fact879 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithTopology (ℕ) ⊤)))
theorem fact881 : PreirreducibleSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact872 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact882 : ExtremallyDisconnected (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact881 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact883 : SecondCountableTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact884 : FirstCountableTopology (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact883 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℕ) ⊤)))
theorem fact885 : LindelofSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact883 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (WithTopology (ℕ) ⊤)))
theorem fact886 : LocallyPathConnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact872 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact887 : LocallyConnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact886 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact888 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact872 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact889 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic23 _ _ _ fact888 fact870 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact890 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℕ) ⊤)) :=
  propLogic3 _ _ fact889 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact891 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact872 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact892 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic1 _ _ fact891 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact893 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact876 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact894 : TopologicalSpace.SeparableSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact883 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℕ) ⊤)))
theorem fact895 : SeqCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic40 _ _ _ fact871 fact868 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact896 : SigmaCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact871 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact897 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact872 fact869 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact898 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact897 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact899 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact877 fact880 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact900 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact889 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact901 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic4 _ _ fact889 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact902 : WeaklyLocallyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic2 _ _ fact871 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact903 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact904 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1496 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1496
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1496
    exact (not_subsingleton X))
theorem fact905 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact903 fact904 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact906 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact907 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact908 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact907 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact909 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact908 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact910 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact907 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact911 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact910 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact912 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact907 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact913 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact906 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact914 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact908 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact915 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic30 _ _ _ fact907 fact904 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact916 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact907 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact917 : ExtremallyDisconnected (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact916 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology Bool ⊤)))
theorem fact918 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact919 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact918 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact920 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact907 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact921 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact920 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact922 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact907 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact923 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic23 _ _ _ fact922 fact905 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact924 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact923 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact925 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact907 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact926 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic1 _ _ fact925 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact927 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact911 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact928 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact918 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
theorem fact929 : SeqCompactSpace (WithTopology Bool ⊤) :=
  propLogic40 _ _ _ fact906 fact903 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology Bool ⊤)))
theorem fact930 : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact906 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact931 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact907 fact904 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact932 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact931 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact933 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact912 fact915 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact934 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact923 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact935 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact923 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact936 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact906 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact937 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact938 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact939 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact940 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact939 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact941 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact940 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact942 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact943 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact944 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic40 _ _ _ fact942 fact943 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact945 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact939 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact946 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic30 _ _ _ fact944 fact945 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact947 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact946 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact948 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact949 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact948 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact950 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact938 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact951 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ _ fact944 fact950 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact952 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic20 _ _ _ fact949 fact951 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KhalimskyLine)))
theorem fact953 : ContractibleSpace TopologyByExample.KhalimskyLine := TopologyByExample.HomotopyMore.khalimsky
theorem fact954 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact937 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact955 : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.hasClosedPoint
theorem fact956 : TopologyByExample.HasIsolatedPoint TopologyByExample.KhalimskyLine :=
  propLogic58 _ _ _ fact948 fact953 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-contractible» (X := (TopologyByExample.KhalimskyLine)) (h2 := h2))
theorem fact957 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact945 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact958 : LindelofSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact943 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KhalimskyLine)))
theorem fact959 : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.locallyRelativelyCompactSpace
theorem fact960 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic59 _ _ _ _ fact942 fact956 fact950 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact961 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact960 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KhalimskyLine)))
theorem fact962 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact961 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact963 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact953 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact964 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact947 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact965 : ¬(RegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic26 _ _ _ fact958 fact946 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact966 : TopologicalSpace.SeparableSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact943 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact967 : ¬(SeqCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact940 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact968 : SigmaCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact943 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact969 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ _ fact942 fact950 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact970 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact969 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact971 : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact961 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact972 : WeaklyLocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact959 (fun _ ↦ «conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact973 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ _ fact942 fact957 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact974 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_biconnectedSpace
theorem fact975 : CompletelyRegularSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact976 : RegularSpace TopologyByExample.LongLexicographicProduct :=
  propLogic2 _ _ fact975 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact977 : ¬(NormalSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_normalSpace
theorem fact978 : ¬(ParacompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic25 _ _ _ fact976 fact977 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact979 : ¬(CompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic3 _ _ fact978 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact980 : ¬(CompletelyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic3 _ _ fact977 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact981 : PreconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact982 : ¬(∀ S : Set (Set TopologyByExample.LongLexicographicProduct), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLexicographicProduct.not_countableChainCondition
theorem fact983 : SeqCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instSeqCompactSpace
theorem fact984 : CountablyCompactSpace TopologyByExample.LongLexicographicProduct :=
  propLogic1 _ _ fact983 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact985 : ¬(FirstCountableTopology TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_firstCountableTopology
theorem fact986 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact987 : T1Space TopologyByExample.LongLexicographicProduct :=
  propLogic1 _ _ fact986 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LongLexicographicProduct)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition988 : Nonempty TopologyByExample.LongLexicographicProduct := by
  have h1626 : Nonempty TopologyByExample.LongLexicographicProduct := inferInstance
  exact h1626
theorem fact989 : TopologyByExample.HasClosedPoint TopologyByExample.LongLexicographicProduct :=
  have _h1627 : Nonempty TopologyByExample.LongLexicographicProduct := condition988
  propLogic1 _ _ fact987 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact990 : ¬(LindelofSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic28 _ _ _ fact976 fact977 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact991 : LocallyConnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact992 : ¬(Subsingleton TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact974 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact993 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic28 _ _ _ fact986 fact992 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact994 : ¬(LocallyPathConnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic34 _ _ _ fact981 fact993 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact995 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact985 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact996 : WeaklyLocallyCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instWeaklyLocallyCompactSpace
theorem fact997 : ¬(PerfectlyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic11 _ _ _ fact996 fact985 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact998 : R1Space TopologyByExample.LongLexicographicProduct :=
  propLogic1 _ _ fact976 (fun _ ↦ «conditional_rule.regular-implies-r1» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact999 : ¬(SecondCountableTopology TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact985 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1000 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact982 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1001 : ¬(SigmaCompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact990 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1002 : T0Space TopologyByExample.LongLexicographicProduct :=
  propLogic1 _ _ fact987 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1003 : T2Space TopologyByExample.LongLexicographicProduct :=
  propLogic40 _ _ _ fact998 fact1002 (fun _ _ ↦ «conditional_rule.r1-t0-implies-t2» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1004 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic6 _ _ _ fact981 fact992 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1005 : ¬(TotallySeparatedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic4 _ _ fact1004 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1006 : T25Space TopologyByExample.LongLexicographicProduct :=
  propLogic7 _ _ _ fact1002 fact976 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1007 : ¬(ZeroDimensionalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic6 _ _ _ fact991 fact997 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact1008 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact1009 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1010 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h1662 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h1661 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic1 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1009 h1662
    exact h1661
theorem fact1011 : TopologyByExample.EmbedsInWGroup TopologyByExample.LongLine := TopologyByExample.PointGames.longLine.2
theorem fact1012 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1011 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1013 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact1014 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1013 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact1015 : ¬(ContractibleSpace TopologyByExample.LongLine) := TopologyByExample.HomotopyMore.longLine
theorem fact1016 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact1017 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1018 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1017 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1019 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1018 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1020 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1021 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h1674 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h1673 : T2Space TopologyByExample.LongLine := propLogic2 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1009 h1674
    exact h1673
theorem fact1022 : T1Space TopologyByExample.LongLine :=
  propLogic1 _ _ fact1021 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1023 : Nonempty TopologyByExample.LongLine := by
  have h1676 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h1676
theorem fact1024 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h1677 : Nonempty TopologyByExample.LongLine := condition1023
  propLogic1 _ _ fact1022 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact1025 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact1026 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic3 _ _ fact1025 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact1027 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongLine) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded (fun hs ↦ (TopologyByExample.LongLine.bddAbove_bddBelow_of_countable hs).1)
theorem fact1028 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic3 _ _ fact1027 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1029 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1030 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1029 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1031 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic1 _ _ fact1030 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1032 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic3 _ _ fact1025 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact1033 : NormalSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1010 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1034 : RegularSpace TopologyByExample.LongLine :=
  propLogic2 _ _ fact1012 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1035 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact1016 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact1036 : ¬(SecondCountableTopology TopologyByExample.LongLine) :=
  propLogic3 _ _ fact1035 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongLine)))
theorem fact1037 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact1028 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1038 : ¬(Subsingleton TopologyByExample.LongLine) :=
  have _h1700 : Nonempty TopologyByExample.LongLine := condition1023
  propLogic4 _ _ fact1015 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.LongLine)))
theorem fact1039 : T0Space TopologyByExample.LongLine :=
  propLogic1 _ _ fact1022 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1040 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic6 _ _ _ fact1014 fact1038 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LongLine)))
theorem fact1041 : ¬(TotallySeparatedSpace TopologyByExample.LongLine) :=
  propLogic4 _ _ fact1040 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact1042 : T25Space TopologyByExample.LongLine :=
  propLogic7 _ _ _ fact1039 fact1034 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1043 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1044 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic6 _ _ _ fact1014 fact1026 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact1045 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact1046 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1047 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1713 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h1712 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic1 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact1046 h1713
    exact h1712
theorem fact1048 : TopologyByExample.EmbedsInWGroup TopologyByExample.LongRay := TopologyByExample.PointGames.longRay.2
theorem fact1049 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1048 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact1050 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact1051 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1050 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact1052 : ¬(ContractibleSpace TopologyByExample.LongRay) := TopologyByExample.HomotopyMore.longRay
theorem fact1053 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact1054 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1055 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1721 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h1720 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact1046 h1721
    exact h1720
theorem fact1056 : T1Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact1055 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1057 : Nonempty TopologyByExample.LongRay := by
  have h1723 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1723
theorem fact1058 : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h1724 : Nonempty TopologyByExample.LongRay := condition1057
  propLogic1 _ _ fact1056 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact1059 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact1060 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact1059 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact1061 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.LongRay) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.LongRay.bddAbove_of_countable
theorem fact1062 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic3 _ _ fact1061 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1063 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1064 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact1063 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1065 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic1 _ _ fact1064 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1066 : RegularSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact1049 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact1067 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact1053 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact1068 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic3 _ _ fact1067 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1069 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact1062 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1070 : ¬(Subsingleton TopologyByExample.LongRay) :=
  have _h1743 : Nonempty TopologyByExample.LongRay := condition1057
  propLogic4 _ _ fact1052 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.LongRay)))
theorem fact1071 : T0Space TopologyByExample.LongRay :=
  propLogic1 _ _ fact1056 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact1072 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic6 _ _ _ fact1051 fact1070 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
theorem fact1073 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact1072 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact1074 : T25Space TopologyByExample.LongRay :=
  propLogic7 _ _ _ fact1071 fact1066 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1075 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact1076 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic6 _ _ _ fact1051 fact1060 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact1077 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1078 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact1077 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1079 : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePower.not_completelyNormalSpace
theorem fact1080 : TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne := TopologyByExample.PointGames.omegaOne.2
theorem fact1081 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1080 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1082 : CompletelyRegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1081 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1083 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1084 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1764 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1763 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic1 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact1083 h1764
    exact h1763
theorem fact1085 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1086 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1087 : ¬(IndiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1086 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1088 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic26 _ _ _ fact1081 fact1087 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOne)))
theorem fact1089 : ¬(PreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic35 _ _ _ _ fact1084 fact1085 fact1088 (fun _ _ _ ↦ «conditional_rule.completely-normal-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1090 : ¬(PreconnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact1089 («conditional_rule.countable-power-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1091 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1092 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1091 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1093 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1776 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h1773 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic7 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact1083 fact1092 h1776
    exact h1773
theorem fact1094 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1093 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1095 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1094 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1096 : TopologyByExample.CountablyParacompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact1095 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1097 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact1098 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1097 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1099 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1787 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1786 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1083 h1787
    exact h1786
theorem fact1100 : T1Space TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact1099 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1101 : Nonempty TopologyByExample.OmegaOne := by
  have h1789 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1789
theorem fact1102 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h1790 : Nonempty TopologyByExample.OmegaOne := condition1101
  propLogic1 _ _ fact1100 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1103 : TopologyByExample.HasClosedPoint (ℕ → TopologyByExample.OmegaOne) :=
  propLogic14 _ _ fact1102 («conditional_rule.countable-power-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1104 : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OmegaOne.bddAbove_of_countable
theorem fact1105 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1104 (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1106 : ¬(LindelofSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic12 _ _ fact1105 («conditional_rule.countable-power-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1107 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ _ fact1089 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1108 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := TopologyByExample.omegaOne_not_finitelyManyOrbits
theorem fact1109 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1108 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OmegaOne)))
theorem fact1110 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic30 _ _ _ fact1085 fact1109 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact1111 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic11 _ _ _ fact1099 fact1110 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1112 : ¬(LocallyPathConnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic16 _ _ _ fact1111 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1113 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1086 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1114 : ¬(TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact1113 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact1115 : NormalSpace (ℕ → TopologyByExample.OmegaOne) := TopologyByExample.OmegaOnePower.instNormalSpace
theorem fact1116 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact1111 («conditional_rule.countable-power-path-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1117 : ¬(PerfectlyNormalSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact1079 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1118 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1081 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1119 : RegularSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1118 («conditional_rule.countable-power-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1120 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact1121 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1120 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact1122 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact1121 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1123 : ¬(SecondCountableTopology (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact1122 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact1124 : ¬(TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ fact1121 («conditional_rule.countable-power-separable» (X := (TopologyByExample.OmegaOne)))
theorem fact1125 : ¬(SigmaCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact1077 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1126 : T0Space TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1085 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1127 : T0Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1126 («conditional_rule.countable-power-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1128 : T1Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1100 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact1129 : T2Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1099 («conditional_rule.countable-power-t2» (X := (TopologyByExample.OmegaOne)))
theorem fact1130 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic40 _ _ _ fact1085 fact1100 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1131 : TotallyDisconnectedSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1130 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1132 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1133 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic45 _ _ _ _ fact1099 fact1130 fact1132 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1134 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic19 _ _ _ fact1133 fact1126 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1135 : TotallySeparatedSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1134 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1136 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ _ fact1081 fact1126 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact1137 : T25Space TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact1136 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1138 : T25Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1137 («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1139 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact1077 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1140 : ZeroDimensionalSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1133 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1141 : ¬(CompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic60 _ _ fact1078 («conditional_rule.closed-extension-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1142 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := by
  have h1861 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h1861
theorem fact1143 : ¬(NormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1862 : Nontrivial (ℕ → TopologyByExample.OmegaOne) := condition1142
  propLogic61 _ _ fact1128 («conditional_rule.closed-extension-not-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1144 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic3 _ _ fact1143 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1145 : Nonempty (ℕ → TopologyByExample.OmegaOne) := by
  have h1867 : Nonempty (ℕ → TopologyByExample.OmegaOne) := inferInstance
  exact h1867
theorem fact1146 : ¬(RegularSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1868 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1145
  propLogic29 _ («conditional_rule.closed-extension-not-regular» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1147 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic3 _ _ fact1146 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1148 : CountablyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ fact1095 («conditional_rule.closed-extension-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1149 : PreirreducibleSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic27 _ («conditional_rule.closed-extension-hyperconnected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1150 : ExtremallyDisconnected (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1149 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1151 : FirstCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ fact1098 («conditional_rule.closed-extension-first-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1152 : ¬(LindelofSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic60 _ _ fact1106 («conditional_rule.closed-extension-lindelof» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1153 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic27 _ («conditional_rule.closed-extension-locally-path-connected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1154 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1153 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1155 : ¬(T2Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1887 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1145
  propLogic29 _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1156 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic3 _ _ fact1155 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1157 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1891 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1145
  propLogic29 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1158 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic60 _ _ fact1123 («conditional_rule.closed-extension-second-countable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1159 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic27 _ («conditional_rule.closed-extension-separable» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1160 : SeqCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ fact1094 («conditional_rule.closed-extension-sequentially-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1161 : ¬(SigmaCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic60 _ _ fact1125 («conditional_rule.closed-extension-sigma-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1162 : T0Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ fact1127 («conditional_rule.closed-extension-t0» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1163 : ¬(T1Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1904 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1145
  propLogic29 _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1164 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1907 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1145
  propLogic29 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1165 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1910 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1145
  propLogic29 _ («conditional_rule.closed-extension-not-totally-separated» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1166 : ¬(T25Space (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic4 _ _ fact1155 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))))
theorem fact1167 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  propLogic60 _ _ fact1139 («conditional_rule.closed-extension-weakly-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1168 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℕ → TopologyByExample.OmegaOne))) :=
  have _h1917 : Nonempty (ℕ → TopologyByExample.OmegaOne) := condition1145
  propLogic29 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact1169 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact1170 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact1171 : CompactSpace Unit :=
  propLogic62 _ _ _ fact1169 fact1170 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact1172 : Subsingleton Unit := inferInstance
theorem fact1173 : IndiscreteTopology Unit :=
  propLogic1 _ _ fact1172 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact1174 : PerfectlyNormalSpace Unit :=
  propLogic2 _ _ fact1173 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact1175 : CompletelyNormalSpace Unit :=
  propLogic1 _ _ fact1174 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact1176 : CountablyCompactSpace Unit :=
  propLogic2 _ _ fact1171 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Unit)))
theorem fact1177 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact1178 : DiscreteTopology Unit :=
  propLogic1 _ _ fact1172 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact1179 : ExtremallyDisconnected Unit :=
  propLogic2 _ _ fact1178 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Unit)))
theorem fact1180 : SecondCountableTopology Unit :=
  propLogic2 _ _ fact1170 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact1181 : FirstCountableTopology Unit :=
  propLogic1 _ _ fact1180 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Unit)))
theorem fact1182 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact1183 : T0Space Unit :=
  propLogic2 _ _ fact1182 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1184 : Nonempty Unit := by
  have h1940 : Nonempty Unit := inferInstance
  exact h1940
theorem fact1185 : TopologyByExample.HasClosedPoint Unit :=
  have _h1941 : Nonempty Unit := condition1184
  propLogic0 _ _ _ fact1171 fact1183 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Unit)))
theorem fact1186 : LocallyConnectedSpace Unit :=
  propLogic2 _ _ fact1177 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact1187 : LocallyPathConnectedSpace Unit :=
  propLogic2 _ _ fact1177 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-path-connected» (X := (Unit)))
theorem fact1188 : T2Space Unit :=
  propLogic2 _ _ fact1177 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact1189 : NormalSpace Unit :=
  propLogic0 _ _ _ fact1171 fact1188 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact1190 : SeqCompactSpace Unit :=
  propLogic2 _ _ fact1173 (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (Unit)))
theorem fact1191 : WeaklyLocallyCompactSpace Unit :=
  propLogic2 _ _ fact1171 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Unit)))
theorem fact1192 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic9 _ _ fact380 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1193 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1958 : Nonempty TopologyByExample.ConeLexicographicSquare := condition391
  propLogic29 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1194 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1195 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic10 _ _ fact388 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1196 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1197 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1198 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic10 _ _ fact395 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1199 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic9 _ _ fact396 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1200 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1973 : Nonempty TopologyByExample.ConeLexicographicSquare := condition391
  propLogic29 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1201 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1202 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1203 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1980 : Nonempty TopologyByExample.ConeLexicographicSquare := condition391
  propLogic29 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1204 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1983 : Nonempty TopologyByExample.ConeLexicographicSquare := condition391
  propLogic29 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1205 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic9 _ _ fact403 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1206 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic9 _ _ fact402 («conditional_rule.open-extension-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1207 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic27 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1208 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic10 _ _ fact406 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1209 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1994 : Nonempty TopologyByExample.ConeLexicographicSquare := condition391
  propLogic29 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1210 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h1997 : Nonempty TopologyByExample.ConeLexicographicSquare := condition391
  propLogic29 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1211 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2000 : Nonempty TopologyByExample.ConeLexicographicSquare := condition391
  propLogic29 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1212 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1213 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic10 _ _ fact458 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1214 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2007 : Nonempty TopologyByExample.CountableBouquet := condition469
  propLogic29 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1215 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1216 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1217 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic9 _ _ fact452 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1218 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact1219 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1220 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic10 _ _ fact474 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1221 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic10 _ _ fact475 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1222 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2024 : Nonempty TopologyByExample.CountableBouquet := condition469
  propLogic29 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1223 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1224 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1225 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2031 : Nonempty TopologyByExample.CountableBouquet := condition469
  propLogic29 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1226 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2034 : Nonempty TopologyByExample.CountableBouquet := condition469
  propLogic29 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1227 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic9 _ _ fact478 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1228 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic10 _ _ fact479 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1229 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1230 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1231 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic10 _ _ fact467 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1232 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2047 : Nonempty TopologyByExample.CountableBouquet := condition469
  propLogic29 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CountableBouquet)))
theorem fact1233 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2050 : Nonempty TopologyByExample.CountableBouquet := condition469
  propLogic29 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CountableBouquet)))
theorem fact1234 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2053 : Nonempty TopologyByExample.CountableBouquet := condition469
  propLogic29 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1235 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2056 : Nonempty TopologyByExample.CountableBouquet := condition469
  propLogic29 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.CountableBouquet)))
theorem fact1236 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2059 : Nonempty TopologyByExample.CountableBouquet := condition469
  propLogic29 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.CountableBouquet)))
theorem fact1237 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic27 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1238 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2064 : Nonempty TopologyByExample.CountableBouquet := condition469
  propLogic29 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CountableBouquet)))
theorem fact1239 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact838 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1240 : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2070 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2070
theorem fact1241 : ¬(CompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2069 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition819
  have _h2071 : Nonempty TopologyByExample.RealsContinuumPower := condition1240
  propLogic54 _ _ _ fact1239 («conditional_rule.product-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1242 : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact1243 : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic3 _ _ fact1242 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1244 : ¬(CompletelyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2076 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition819
  propLogic42 _ _ fact1243 («conditional_rule.product-completely-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1245 : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact810 (fun _ ↦ «conditional_rule.metrizable-implies-pseudometrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1246 : TopologyByExample.EmbedsInWGroup TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1245 (fun _ ↦ «conditional_rule.pseudometrizable-implies-embeds-in-w-group» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1247 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1246 (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1248 : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1249 : CompletelyRegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic5 _ _ _ fact1247 fact1248 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1250 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1251 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1252 : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ fact1251 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1253 : PreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic5 _ _ _ fact1250 fact1252 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1254 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact823 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1255 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic11 _ _ _ fact1254 fact1239 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1256 : ¬(CountablyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2095 : Nonempty TopologyByExample.RealsContinuumPower := condition1240
  propLogic42 _ _ fact1255 («conditional_rule.product-countably-compact-first-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1257 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem fact1258 : ¬(FirstCountableTopology ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2098 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition819
  propLogic42 _ _ fact1257 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1259 : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic2 _ _ fact1248 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1260 : ¬(LindelofSpace TopologyByExample.RealsContinuumPower) :=
  propLogic28 _ _ _ fact1259 fact1242 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1261 : ¬(LindelofSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2105 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition819
  propLogic42 _ _ fact1260 («conditional_rule.product-lindelof-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1262 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem fact1263 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogic1 _ _ fact1262 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1264 : LocallyConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic5 _ _ _ fact830 fact1263 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1265 : ¬(LocallyPathConnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2112 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition819
  have _h2113 : Nonempty TopologyByExample.RealsContinuumPower := condition1240
  propLogic54 _ _ _ fact841 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1266 : ¬(NormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2116 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition819
  propLogic42 _ _ fact1242 («conditional_rule.product-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1267 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem fact1268 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogic3 _ _ fact1267 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1269 : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h2123 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition819
  propLogic4 _ _ fact1268 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1270 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic28 _ _ _ fact837 fact1269 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1271 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2126 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition819
  have _h2127 : Nonempty TopologyByExample.RealsContinuumPower := condition1240
  propLogic54 _ _ _ fact1270 («conditional_rule.product-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1272 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1243 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1273 : ¬(PerfectlyNormalSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2132 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition819
  propLogic42 _ _ fact1272 («conditional_rule.product-perfectly-normal-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1274 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact810 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1275 : RegularSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic5 _ _ _ fact1274 fact1259 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1276 : ¬(SecondCountableTopology TopologyByExample.RealsContinuumPower) :=
  propLogic4 _ _ fact1257 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact1277 : ¬(SecondCountableTopology ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2141 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition819
  propLogic42 _ _ fact1276 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1278 : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.separableSpace
theorem fact1279 : TopologicalSpace.SeparableSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower)) :=
  propLogic5 _ _ _ fact855 fact1278 (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1280 : ¬(SeqCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  propLogic4 _ _ fact1256 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))))
theorem fact1281 : ¬(SigmaCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2148 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition819
  have _h2149 : Nonempty TopologyByExample.RealsContinuumPower := condition1240
  propLogic54 _ _ _ fact838 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1282 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact1254 fact838 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1283 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.BernsteinPlane.carrier) × (TopologyByExample.RealsContinuumPower))) :=
  have _h2154 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition819
  have _h2155 : Nonempty TopologyByExample.RealsContinuumPower := condition1240
  propLogic54 _ _ _ fact1282 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.RealsContinuumPower)))
theorem fact1284 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogic63 _ _ fact225 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1285 : CompletelyRegularSpace (ℝ ⊕ ℝ) :=
  propLogic64 _ _ fact212 fact212 («conditional_rule.sum-completely-regular» (X := (ℝ)) (Y := (ℝ)))
theorem fact1286 : ¬(CountablyCompactSpace (ℝ ⊕ ℝ)) :=
  propLogic63 _ _ fact227 («conditional_rule.sum-countably-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1287 : FirstCountableTopology (ℝ ⊕ ℝ) :=
  propLogic64 _ _ fact235 fact235 («conditional_rule.sum-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact1288 : LindelofSpace ℝ :=
  propLogic1 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact1289 : LindelofSpace (ℝ ⊕ ℝ) :=
  propLogic64 _ _ fact1288 fact1288 («conditional_rule.sum-lindelof» (X := (ℝ)) (Y := (ℝ)))
theorem fact1290 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogic64 _ _ fact251 fact251 («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
theorem fact1291 : RegularSpace (ℝ ⊕ ℝ) :=
  propLogic64 _ _ fact258 fact258 («conditional_rule.sum-regular» (X := (ℝ)) (Y := (ℝ)))
theorem fact1292 : SigmaCompactSpace (ℝ ⊕ ℝ) :=
  propLogic64 _ _ fact271 fact271 («conditional_rule.sum-sigma-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1293 : T0Space (ℝ ⊕ ℝ) :=
  propLogic64 _ _ fact274 fact274 («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℝ)))
theorem fact1294 : T1Space (ℝ ⊕ ℝ) :=
  propLogic64 _ _ fact240 fact240 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
theorem fact1295 : T2Space (ℝ ⊕ ℝ) :=
  propLogic64 _ _ fact239 fact239 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℝ)))
theorem fact1296 : T25Space (ℝ ⊕ ℝ) :=
  propLogic64 _ _ fact288 fact288 («conditional_rule.sum-urysohn» (X := (ℝ)) (Y := (ℝ)))
theorem fact1297 : WeaklyLocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogic64 _ _ fact293 fact293 («conditional_rule.sum-weakly-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact1298 : SigmaCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2 _ _ fact735 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1299 : LindelofSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic1 _ _ fact1298 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1300 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic38 _ _ _ fact657 fact658 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1301 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact1300 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
theorem fact1302 : ¬(LocallyConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic20 _ _ _ fact728 fact1301 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1303 : ¬(LocallyConnectedSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic42 _ _ fact1302 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1304 : ¬(LocallyPathConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact1302 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1305 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic42 _ _ fact1304 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1306 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic4 _ _ fact682 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1307 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic42 _ _ fact1301 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1308 : ¬(SecondCountableTopology (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic4 _ _ fact682 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1309 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2209 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2209
  have h2210 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2209
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2210
  have h2211 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2211
  have h2212 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2212
  have h2213 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2209
    let h_nonempty := h2210
    let h_no_bot := h2211
    let h_countable := h2212
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2209
    let h_nonempty := h2210
    let h_no_bot := h2211
    let h_countable := h2212
    let h_countable_coinitial := h2213
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact1310 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic3 _ _ fact1309 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1311 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1312 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact1311 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1313 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1311 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1314 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact1315 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h2225 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2225
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2225
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1316 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic20 _ _ _ fact1314 fact1315 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1317 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ _ fact1313 fact1316 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1318 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic3 _ _ fact1317 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1319 : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h2230 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2230
  (by
    let X := ℕᵒᵈ
    let h_countable := h2230
    exact (TopologyByExample.RightOrderTopologies.countable))
theorem fact1320 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h2232 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h2232
  have h2233 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2232
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h2233
  have h2234 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h2234
  have h2235 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2235
  have h2236 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2232
    let h_nonempty := h2233
    let h_no_bot := h2234
    let h_countable := h2235
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h2232
    let h_nonempty := h2233
    let h_no_bot := h2234
    let h_countable := h2235
    let h_countable_coinitial := h2236
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1321 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact1320 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1322 : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h2240 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h2240
  have h2241 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h2240
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h2240
    let h_countable_cofinal_below := h2241
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
theorem fact1323 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1311 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1324 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic1 _ _ fact1323 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1325 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1312 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1326 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic4 _ _ fact1321 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1327 : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogic40 _ _ _ fact1319 fact1322 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1328 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1311 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1329 : WeaklyLocallyCompactSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem fact1330 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ _ fact1324 fact1326 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1331 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2259 : Nonempty TopologyByExample.LongRay := condition1057
  have _h2260 : Nonempty TopologyByExample.ContinuumCube := condition429
  propLogic41 _ _ _ fact1045 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1332 : ¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1331 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1333 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h2268 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2268
  (by
    let X := ℕ
    let h_infinite := h2268
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1334 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1333 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact1335 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h2272 : Countable ℕ := inferInstance
  let : Countable ℕ := h2272
  have h2273 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2273
  (by
    let X := ℕ
    let h_countable := h2272
    let h_infinite := h2273
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1336 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1335 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1337 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic30 _ _ _ fact1334 fact1336 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact1338 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1337 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact1339 : ¬(CompletelyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1338 («conditional_rule.sum-completely-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1340 : Countable (CofiniteTopology ℕ) :=
  have h2281 : Countable ℕ := inferInstance
  let : Countable ℕ := h2281
  (by
    let X := ℕ
    let h_countable := h2281
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact1341 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1342 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h2285 : Countable ℕ := inferInstance
  let : Countable ℕ := h2285
  (by
    let X := ℕ
    let h_countable := h2285
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact1343 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1344 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h2288 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2288
  (by
    let X := ℕ
    let h_infinite := h2288
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1345 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1346 : Nonempty (CofiniteTopology ℕ) := by
  have h2290 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2290
  have h2289 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2290
    exact (inferInstance))
  exact h2289
theorem fact1347 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h2291 : Nonempty (CofiniteTopology ℕ) := condition1346
  propLogic65 _ _ _ _ _ _ fact1341 fact1342 fact1343 fact1344 fact1345 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1348 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic8 _ _ _ fact1340 fact1347 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact1349 : ¬(CompletelyRegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1348 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1350 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1341 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1351 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact1352 : CountablyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact1350 fact1351 («conditional_rule.sum-countably-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1353 : ¬(FirstCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2301 : Nonempty TopologyByExample.LongRay := condition1057
  propLogic12 _ _ fact428 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1354 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1353 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1355 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2306 : Nonempty TopologyByExample.ContinuumCube := condition429
  propLogic12 _ _ fact1062 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1356 : ¬(LindelofSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1355 («conditional_rule.sum-lindelof» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1357 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1358 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1065 fact437 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1359 : LocallyConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact1357 fact1358 («conditional_rule.sum-locally-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1360 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h2317 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2317
  (by
    let X := ℕ
    let h_infinite := h2317
    exact (inferInstance))
theorem fact1361 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic34 _ _ _ fact1360 fact1335 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1362 : ¬(LocallyPathConnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1361 («conditional_rule.sum-locally-path-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1363 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h2323 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2323
  (by
    let X := ℕ
    let h_infinite := h2323
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1364 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1363 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1365 : ¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1364 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1366 : ¬(NormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1337 («conditional_rule.sum-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1367 : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1338 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem fact1368 : ¬(PerfectlyNormalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1367 («conditional_rule.sum-perfectly-normal» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1369 : T0Space (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact1343 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1370 : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1363 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1371 : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogic8 _ _ _ fact1369 fact1370 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1372 : ¬(RegularSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1371 («conditional_rule.sum-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1373 : ¬(SecondCountableTopology (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2342 : Nonempty TopologyByExample.ContinuumCube := condition429
  propLogic12 _ _ fact1068 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1374 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1373 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1375 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2347 : Nonempty TopologyByExample.ContinuumCube := condition429
  propLogic12 _ _ fact1067 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1376 : ¬(TopologicalSpace.SeparableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1375 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1377 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact1378 : ¬(SeqCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1377 («conditional_rule.sum-sequentially-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1379 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h2354 : Nonempty TopologyByExample.LongRay := condition1057
  have _h2355 : Nonempty TopologyByExample.ContinuumCube := condition429
  propLogic41 _ _ _ fact1069 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1380 : ¬(SigmaCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact1379 («conditional_rule.sum-sigma-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1381 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1071 fact446 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1382 : T0Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact1369 fact1381 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1383 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact1056 fact427 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1384 : T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact1343 fact1383 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1385 : ¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1363 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1386 : ¬(T25Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1370 («conditional_rule.sum-urysohn» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1387 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic56 _ _ _ fact1008 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1388 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic54 _ _ _ fact380 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1389 : CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact383 fact1012 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1390 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact386 fact1018 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1391 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact387 fact1019 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1392 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact388 fact1020 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1393 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic56 _ _ _ fact1028 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1394 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact395 fact1031 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1395 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic54 _ _ _ fact396 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1396 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic54 _ _ _ fact398 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1397 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact399 fact1033 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1398 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic54 _ _ _ fact397 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1399 : RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact401 fact1034 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1400 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic54 _ _ _ fact403 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1401 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic54 _ _ _ fact402 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1402 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact405 fact1017 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1403 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine))) :=
  propLogic56 _ _ _ fact1037 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1404 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact406 fact1039 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1405 : T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact390 fact1022 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1406 : T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact381 fact1021 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1407 : T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LongLine)) :=
  propLogic50 _ _ _ fact410 fact1042 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LongLine)))
theorem fact1408 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact1409 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1408 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact1410 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1409 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1411 : ¬(CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1410 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1412 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact1413 : ¬(CompletelyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1412 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1414 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact1415 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact1416 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic30 _ _ _ fact1414 fact1415 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1417 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1416 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact1418 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic3 _ _ fact1417 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact1419 : ¬(CompletelyRegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1418 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1420 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1421 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1420 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1422 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact1423 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1422 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact1424 : CountablyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1421 fact1423 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1425 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact1426 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact1427 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1425 fact1426 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1428 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact1429 : T1Space TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact1428 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1430 : Nonempty TopologyByExample.Helly.Space := by
  have h2440 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h2440
theorem fact1431 : TopologyByExample.HasClosedPoint TopologyByExample.Helly.Space :=
  have _h2441 : Nonempty TopologyByExample.Helly.Space := condition1430
  propLogic1 _ _ fact1429 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Helly.Space)))
theorem fact1432 : TopologyByExample.HasClosedPoint ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic66 _ _ _ fact1431 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1433 : ¬(LindelofSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1408 («conditional_rule.sum-lindelof» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1434 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact1435 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1434 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1436 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic1 _ _ fact1435 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact1437 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact1438 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic1 _ _ fact1437 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1439 : LocallyConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1436 fact1438 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1440 : LocallyPathConnectedSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1435 fact1437 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1441 : NormalSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ _ fact1420 fact1428 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1442 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact1443 : NormalSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact1442 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact1444 : NormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1441 fact1443 («conditional_rule.sum-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1445 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact1412 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact1446 : ¬(PerfectlyNormalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1445 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1447 : ¬(RegularSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1417 («conditional_rule.sum-regular» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1448 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact1449 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact1448 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1450 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact1449 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1451 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1452 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact1453 : TopologicalSpace.SeparableSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1451 fact1452 («conditional_rule.sum-separable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1454 : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1425 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem fact1455 : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1454 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem fact1456 : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogic7 _ _ _ fact1455 fact1421 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1457 : SeqCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1456 fact1422 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1458 : ¬(SigmaCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1409 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1459 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1420 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1460 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact1461 : WeaklyLocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact1459 fact1460 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.LeftRay)))
theorem fact1462 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic12 _ _ fact1239 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1463 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact811 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1464 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic1 _ _ fact1463 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1465 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic67 _ _ fact1247 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1466 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1467 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic1 _ _ fact1466 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1468 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic9 _ _ fact1255 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1469 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact824 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1470 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic27 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1471 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact1254 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1472 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic2 _ _ fact830 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1473 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic12 _ _ fact841 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1474 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic2 _ _ fact1274 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1475 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact810 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1476 : T2Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic2 _ _ fact1475 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1477 : SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic2 _ _ fact823 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1478 : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic68 _ _ _ _ fact1474 fact1476 fact1477 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1479 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact810 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1480 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic5 _ _ _ fact1479 fact1475 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1481 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact811 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1482 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic69 _ _ _ fact1480 fact1481 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1483 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic10 _ _ fact855 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1484 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic17 _ _ _ fact810 fact1239 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1485 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic9 _ _ fact1484 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1486 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic9 _ _ fact838 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1487 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact837 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1488 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1487 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1489 : T0Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic67 _ _ fact1488 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1490 : T1Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic67 _ _ fact1487 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1491 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact810 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1492 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic1 _ _ fact1491 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1493 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2 _ _ fact1492 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1494 : T25Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic67 _ _ fact1493 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1495 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic70 _ _ fact1239 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1496 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic12 _ _ fact334 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1497 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic12 _ _ fact346 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1498 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1499 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact1498 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))))
theorem fact1500 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic9 _ _ fact355 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1501 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic9 _ _ fact360 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1502 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic10 _ _ fact354 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1503 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic2 _ _ fact362 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1504 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic12 _ _ fact364 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1505 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic12 _ _ fact345 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1506 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic9 _ _ fact368 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1507 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic12 _ _ fact372 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1508 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic9 _ _ fact365 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1509 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic9 _ _ fact333 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1510 : T0Space (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic67 _ _ fact347 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1511 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic70 _ _ fact334 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1512 : CompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  have _h2589 : Nonempty (CofiniteTopology ℕ) := condition1346
  propLogic2 _ _ fact1341 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (CofiniteTopology ℕ)))
theorem fact1513 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact1338 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1514 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic70 _ _ fact1348 («conditional_rule.uniform-cone-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact1515 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1516 : PreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1515 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (CofiniteTopology ℕ))))
theorem fact1517 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact1342 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1518 : FirstCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1517 («conditional_rule.uniform-cone-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1519 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.uniform-cone-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem fact1520 : LindelofSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact1342 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1521 : LindelofSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1520 («conditional_rule.uniform-cone-lindelof» (X := (CofiniteTopology ℕ)))
theorem fact1522 : LocallyConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact1357 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1523 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact1361 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1524 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact1364 («conditional_rule.uniform-cone-metrizable-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1525 : ¬(NormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact1337 («conditional_rule.uniform-cone-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1526 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic9 _ _ fact1367 («conditional_rule.uniform-cone-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem fact1527 : ¬(RegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact1371 («conditional_rule.uniform-cone-regular-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1528 : SecondCountableTopology (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact1342 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact1529 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1530 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1529 («conditional_rule.uniform-cone-separable» (X := (CofiniteTopology ℕ)))
theorem fact1531 : SeqCompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.seqCompactSpace))
theorem fact1532 : SeqCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1531 («conditional_rule.uniform-cone-sequentially-compact» (X := (CofiniteTopology ℕ)))
theorem fact1533 : SigmaCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1341 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1534 : SigmaCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1533 («conditional_rule.uniform-cone-sigma-compact» (X := (CofiniteTopology ℕ)))
theorem fact1535 : T0Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic67 _ _ fact1369 («conditional_rule.uniform-cone-t0» (X := (CofiniteTopology ℕ)))
theorem fact1536 : T1Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic67 _ _ fact1343 («conditional_rule.uniform-cone-t1» (X := (CofiniteTopology ℕ)))
theorem fact1537 : ¬(T2Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact1363 («conditional_rule.uniform-cone-t2-reflection» (X := (CofiniteTopology ℕ)))
theorem fact1538 : ¬(T25Space (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogic70 _ _ fact1370 («conditional_rule.uniform-cone-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact1539 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic67 _ _ fact1341 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1540 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DoubleArrow)))
theorem fact1541 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic1 _ _ fact1540 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))))
theorem fact1542 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact1543 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic10 _ _ fact1542 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1544 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic27 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.DoubleArrow)))
theorem fact1545 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
theorem fact1546 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact1545 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact1547 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic10 _ _ fact1546 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact1548 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact1549 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact1548 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact1550 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact1551 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact1552 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic20 _ _ _ fact1550 fact1551 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1553 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ fact1552 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1554 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic25 _ _ _ fact1549 fact1553 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact1555 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic12 _ _ fact1554 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1556 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact1549 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact1557 : ¬(LocallyPathConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic11 _ _ _ fact1556 fact1553 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact1558 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic12 _ _ fact1557 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1559 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow))) :=
  propLogic12 _ _ fact1551 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.DoubleArrow)))
theorem fact1560 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic10 _ _ fact1550 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1561 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1562 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h2678 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h2677 : CompactSpace TopologyByExample.DoubleArrow := propLogic1 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact1561 h2678
    exact h2677
theorem fact1563 : SigmaCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact1562 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1564 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic10 _ _ fact1563 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1565 : T2Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact1548 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact1566 : T1Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact1565 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact1567 : T0Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact1566 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact1568 : T0Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic67 _ _ fact1567 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.DoubleArrow)))
theorem fact1569 : T1Space (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic67 _ _ fact1566 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact1570 : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.DoubleArrow)) :=
  propLogic67 _ _ fact1562 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1571 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic12 _ _ fact489 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1572 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic12 _ _ fact491 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1573 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic67 _ _ fact493 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact1574 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.Ellentuck)))
theorem fact1575 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic1 _ _ fact1574 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))))
theorem fact1576 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic9 _ _ fact497 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1577 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic10 _ _ fact498 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.Ellentuck)))
theorem fact1578 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic27 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.Ellentuck)))
theorem fact1579 : ¬(LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic9 _ _ fact499 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.Ellentuck)))
theorem fact1580 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic12 _ _ fact501 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1581 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic12 _ _ fact502 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1582 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic12 _ _ fact490 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1583 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic9 _ _ fact500 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.Ellentuck)))
theorem fact1584 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic2 _ _ fact503 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.Ellentuck)))
theorem fact1585 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic12 _ _ fact505 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.Ellentuck)))
theorem fact1586 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic9 _ _ fact504 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.Ellentuck)))
theorem fact1587 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic9 _ _ fact506 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1588 : T0Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic67 _ _ fact508 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.Ellentuck)))
theorem fact1589 : T1Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic67 _ _ fact507 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.Ellentuck)))
theorem fact1590 : T2Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic2 _ _ fact510 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.Ellentuck)))
theorem fact1591 : T25Space (TopologyByExample.UniformCone (TopologyByExample.Ellentuck)) :=
  propLogic67 _ _ fact511 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.Ellentuck)))
theorem fact1592 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Ellentuck))) :=
  propLogic70 _ _ fact489 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.Ellentuck)))
theorem fact1593 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact1594 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1593 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1595 : ¬(CompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1594 («conditional_rule.sum-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1596 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1595 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1597 : ¬(CompletelyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact415 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1598 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1597 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1599 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact1600 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact1601 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic30 _ _ _ fact1599 fact1600 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1602 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact1601 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1603 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1602 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1604 : ¬(CompletelyRegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1603 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1605 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic70 _ _ fact1604 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1606 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1607 : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact1606 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))))
theorem fact1608 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact1609 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1608 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1610 : ¬(CountablyCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1609 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1611 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1610 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1612 : ¬(FirstCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact428 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1613 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1612 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1614 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact1615 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact1614 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1616 : LindelofSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact1615 fact434 («conditional_rule.sum-lindelof» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1617 : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic10 _ _ fact1616 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1618 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact1619 : ¬(LocallyConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1618 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1620 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1619 («conditional_rule.uniform-cone-locally-connected-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1621 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact1618 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1622 : ¬(LocallyPathConnectedSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1621 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1623 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1622 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1624 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact1625 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact1624 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1626 : NormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact1625 fact440 («conditional_rule.sum-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1627 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact1628 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic1 _ _ fact1627 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1629 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact1628 fact423 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1630 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic69 _ _ _ fact1626 fact1629 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1631 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic3 _ _ fact1601 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1632 : ¬(PerfectlyNormalSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1631 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1633 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1632 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1634 : ¬(RegularSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1602 («conditional_rule.sum-regular» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1635 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1634 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1636 : ¬(SecondCountableTopology ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic56 _ _ _ fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1637 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic12 _ _ fact1636 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1638 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic2 _ _ fact1614 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1639 : TopologicalSpace.SeparableSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic50 _ _ _ fact1638 fact445 («conditional_rule.sum-separable» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1640 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic10 _ _ fact1639 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1641 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic4 _ _ fact1609 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact1642 : ¬(SeqCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1641 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1643 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1642 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1644 : ¬(SigmaCompactSpace ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic54 _ _ _ fact1593 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1645 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic9 _ _ fact1644 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1646 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube)))) :=
  propLogic70 _ _ fact1595 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.AttachedDispersionFan) ⊕ (TopologyByExample.ContinuumCube))))
theorem fact1647 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1410 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1648 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1647 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1649 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact380 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1650 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1649 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1651 : ¬(CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1418 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1652 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic70 _ _ fact1651 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1653 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact386 fact1423 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1654 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic10 _ _ fact1653 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1655 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact388 fact1426 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1656 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic10 _ _ fact1655 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1657 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1408 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1658 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1657 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1659 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact395 fact1438 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1660 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic2 _ _ fact1659 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1661 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact396 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1662 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1661 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1663 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact398 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1664 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1663 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1665 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact399 fact1443 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1666 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic2 _ _ fact1423 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1667 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact387 fact1666 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1668 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic69 _ _ _ fact1665 fact1667 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1669 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact397 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1670 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1669 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1671 : ¬(RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1417 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1672 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1671 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1673 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact403 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1674 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1673 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1675 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic54 _ _ _ fact402 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1676 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1675 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1677 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact405 fact1422 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1678 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic10 _ _ fact1677 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1679 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1409 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1680 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic9 _ _ fact1679 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1681 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic50 _ _ _ fact406 fact1414 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1682 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic67 _ _ fact1681 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1683 : ¬(T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1415 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1684 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic70 _ _ fact1683 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1685 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1415 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1686 : ¬(T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1685 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1687 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic12 _ _ fact1686 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1688 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic4 _ _ fact1685 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1689 : ¬(T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic56 _ _ _ fact1688 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1690 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic70 _ _ fact1689 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1691 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic70 _ _ fact1647 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))))
theorem fact1692 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1410 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1693 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1692 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1694 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic12 _ _ fact1693 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1695 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact415 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1696 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic12 _ _ fact1695 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1697 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1418 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1698 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1697 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1699 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic70 _ _ fact1698 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1700 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1701 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1423 fact1700 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1702 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact422 fact1701 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1703 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic10 _ _ fact1702 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1704 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact428 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1705 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic9 _ _ fact1704 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1706 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1408 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1707 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1706 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1708 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic9 _ _ fact1707 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1709 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1357 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1710 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1438 fact1709 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1711 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact437 fact1710 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1712 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic2 _ _ fact1711 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1713 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic9 _ _ fact1361 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1714 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic56 _ _ _ fact1713 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1715 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1714 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1716 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic12 _ _ fact1715 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1717 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact439 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1718 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic12 _ _ fact1717 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1719 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1720 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1443 fact1719 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1721 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact440 fact1720 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1722 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1723 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1666 fact1722 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1724 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact423 fact1723 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1725 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic69 _ _ _ fact1721 fact1724 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1726 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact438 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1727 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic9 _ _ fact1726 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1728 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1417 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1729 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1728 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1730 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic12 _ _ fact1729 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1731 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact444 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1732 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic12 _ _ fact1731 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1733 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1529 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1734 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1452 fact1733 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1735 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact445 fact1734 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1736 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic10 _ _ fact1735 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1737 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic72 _ _ _ fact424 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1738 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic9 _ _ fact1737 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1739 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1409 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1740 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1739 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1741 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic9 _ _ fact1740 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1742 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic10 _ _ fact1369 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1743 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic50 _ _ _ fact1414 fact1742 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1744 : T0Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic73 _ _ _ fact446 fact1743 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1745 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic67 _ _ fact1744 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1746 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1415 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1747 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1746 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1748 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic70 _ _ fact1747 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1749 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1685 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1750 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1749 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1751 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic12 _ _ fact1750 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1752 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic54 _ _ _ fact1688 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1753 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic71 _ _ _ fact1752 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1754 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic70 _ _ fact1753 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1755 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))) :=
  propLogic70 _ _ fact1693 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))))
theorem fact1756 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact1757 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1758 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h3048 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h3047 : CompletelyNormalSpace unitInterval := propLogic1 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact1757 h3048
    exact h3047
theorem fact1759 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact1760 : RegularSpace unitInterval :=
  propLogic2 _ _ fact1759 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem fact1761 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2 _ _ fact1756 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact1762 : CompletelyRegularSpace unitInterval :=
  propLogic5 _ _ _ fact1760 fact1761 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
theorem fact1763 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact1764 : CountablyCompactSpace unitInterval :=
  propLogic2 _ _ fact1756 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (unitInterval)))
theorem fact1765 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact1766 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact1767 : FirstCountableTopology unitInterval :=
  propLogic1 _ _ fact1759 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
theorem fact1768 : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic2 _ _ fact1759 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)))
theorem fact1769 : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogic1 _ _ fact1768 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)))
theorem fact1770 : SecondCountableTopology unitInterval :=
  propLogic2 _ _ fact1766 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact1771 : LindelofSpace unitInterval :=
  propLogic1 _ _ fact1770 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (unitInterval)))
theorem fact1772 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact1773 : LocallyConnectedSpace unitInterval :=
  propLogic2 _ _ fact1765 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact1774 : LocallyPathConnectedSpace unitInterval :=
  propLogic2 _ _ fact1772 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact1775 : NormalSpace unitInterval :=
  propLogic2 _ _ fact1758 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
theorem fact1776 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact1777 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic74 _ _ fact1763 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1778 : SeqCompactSpace unitInterval := by
  first
  | infer_instance
  |
    have h3076 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CountablyCompactSpace unitInterval) → (SeqCompactSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1 h2
      let : CountablyCompactSpace unitInterval := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace unitInterval)
    have h3075 : SeqCompactSpace unitInterval := propLogic7 (CountablyCompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (SeqCompactSpace unitInterval) fact1757 fact1764 h3076
    exact h3075
theorem fact1779 : SigmaCompactSpace unitInterval :=
  propLogic2 _ _ fact1756 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact1780 : T2Space unitInterval :=
  propLogic2 _ _ fact1759 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact1781 : T1Space unitInterval :=
  propLogic1 _ _ fact1780 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact1782 : T0Space unitInterval :=
  propLogic1 _ _ fact1781 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact1783 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic4 _ _ fact1776 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact1784 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic4 _ _ fact1783 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact1785 : T25Space unitInterval :=
  propLogic2 _ _ fact1769 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (unitInterval)))
theorem fact1786 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic26 _ _ _ fact1782 fact1784 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact1787 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact1788 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1789 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1790 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1791 : CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1788 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1792 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem fact1793 : ¬(PerfectlyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic6 _ _ _ fact1791 fact1792 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1794 : ¬(NormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic75 _ _ _ _ fact1789 fact1790 fact1793 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1795 : ¬(CompletelyNormalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic3 _ _ fact1794 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1796 : T0Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic1 _ _ fact1790 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1797 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1798 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1797 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1799 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic4 _ _ fact1787 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1800 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic8 _ _ _ fact1798 fact1799 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1801 : ¬(CompletelyRegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic20 _ _ _ fact1796 fact1800 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1802 : PreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic1 _ _ fact1798 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1803 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := by
  have h3114 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
  exact h3114
theorem fact1804 : TopologyByExample.HasClosedPoint (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  have _h3115 : Nonempty (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := condition1803
  propLogic1 _ _ fact1790 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1805 : HereditarilyLindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1789 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1806 : LindelofSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1789 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1807 : LocallyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1797 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1808 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic40 _ _ _ fact1789 fact1790 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1809 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic28 _ _ _ fact1808 fact1799 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1810 : ¬(LocallyPathConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic34 _ _ _ fact1802 fact1809 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1811 : ¬(RegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic26 _ _ _ fact1805 fact1793 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1812 : ¬(SecondCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic4 _ _ fact1792 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1813 : TopologicalSpace.SeparableSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1789 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1814 : SeqCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic40 _ _ _ fact1788 fact1789 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1815 : SigmaCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1788 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1816 : WeaklyLocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1788 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1817 : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h3143 : Nonempty TopologyByExample.BernsteinPlane.carrier := condition819
  propLogic1 _ _ fact1487 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1818 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic76 _ _ _ _ _ fact1817 fact1218 fact1239 («conditional_rule.wedge-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1819 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic77 _ _ _ _ _ fact1817 fact1218 fact812 fact1213 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1820 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic78 _ _ _ _ _ fact1817 fact1218 fact1214 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1821 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic77 _ _ _ _ _ fact1817 fact1218 fact1250 fact1215 («conditional_rule.wedge-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1822 : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic76 _ _ _ _ _ fact1817 fact1218 fact1255 («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1823 : ¬(FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic78 _ _ _ _ _ fact1817 fact1218 fact1217 («conditional_rule.wedge-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1824 : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic79 _ _ _ _ _ fact1817 fact1218 fact1254 fact1219 («conditional_rule.wedge-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1825 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic79 _ _ _ _ _ fact1817 fact1218 fact830 fact1220 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1826 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic80 _ _ _ _ _ fact1817 fact1218 fact841 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1827 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic79 _ _ _ _ _ fact1817 fact1218 fact1480 fact1223 («conditional_rule.wedge-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1828 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic80 _ _ _ _ _ fact1817 fact1218 fact1270 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1829 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic81 _ _ _ _ _ fact1817 fact1218 fact1225 («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1830 : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic81 _ _ _ _ _ fact1817 fact1218 fact1226 («conditional_rule.wedge-regular» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1831 : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic81 _ _ _ _ _ fact1817 fact1218 fact1227 («conditional_rule.wedge-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1832 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic79 _ _ _ _ _ fact1817 fact1218 fact855 fact1228 («conditional_rule.wedge-separable» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1833 : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic80 _ _ _ _ _ fact1817 fact1218 fact1484 («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1834 : ¬(SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic80 _ _ _ _ _ fact1817 fact1218 fact838 («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
theorem fact1835 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.BernsteinPlane.carrier) (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)))) :=
  propLogic80 _ _ _ _ _ fact1817 fact1218 fact1282 («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared00
