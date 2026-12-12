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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BasicSeparation
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DeletedOrdinalFunctions
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FiniteSupportSequences
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OrdinalSupportHomeo
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TopologistsSineCurveChain
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDimensionObstructions
import TopologyByExample.Theorems.CountableDispersionSet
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
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.ErdosInfinityFixed
public import TopologyByExample.Theorems.EverywhereDoubledArcs
public import TopologyByExample.Theorems.EverywhereDoubledMetacompact
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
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
public import TopologyByExample.Theorems.OrdinalRayArcs
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic3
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
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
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
theorem fact0 : Finite Bool :=
  have h5 : Finite Bool := inferInstance
  let : Finite Bool := h5
  (by
    let X := Bool
    let h_finite := h5
    exact (inferInstance))
theorem fact1 : CompactSpace Bool :=
  propLogic4 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact2 : CompactSpace (ℕ → Bool) :=
  propLogic8 _ _ fact1 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact3 : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic22 _ _ fact2 («conditional_rule.alexandroff-duplicate-compact» (X := (ℕ → Bool)))
theorem fact4 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact5 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h11 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h10 : CompletelyNormalSpace (ℕ → Bool) := propLogic4 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact4 h11
    exact h10
theorem fact6 : CompletelyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic22 _ _ fact5 («conditional_rule.alexandroff-duplicate-completely-normal» (X := (ℕ → Bool)))
theorem fact7 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact8 : CompletelyRegularSpace Bool :=
  propLogic3 _ _ fact7 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact9 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic8 _ _ fact8 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact10 : CompletelyRegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic22 _ _ fact9 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition11 : Nonempty (ℕ → Bool) := by
  have h20 : Nonempty (ℕ → Bool) := inferInstance
  exact h20
theorem fact12 : ¬(PreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  have _h21 : Nonempty (ℕ → Bool) := condition11
  propLogic24 _ («conditional_rule.alexandroff-duplicate-connected» (X := (ℕ → Bool)))
theorem fact13 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
theorem fact14 : CountablyCompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (ℕ → Bool)))
theorem fact15 : CountablyCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic22 _ _ fact14 («conditional_rule.alexandroff-duplicate-countably-compact» (X := (ℕ → Bool)))
theorem fact16 : FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.firstCountableTopology
theorem fact17 : ¬(HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact18 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact19 : SecondCountableTopology Bool :=
  propLogic3 _ _ fact18 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact20 : SecondCountableTopology (ℕ → Bool) :=
  propLogic8 _ _ fact19 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact21 : LindelofSpace (ℕ → Bool) :=
  propLogic4 _ _ fact20 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
theorem fact22 : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic22 _ _ fact21 («conditional_rule.alexandroff-duplicate-lindelof» (X := (ℕ → Bool)))
theorem fact23 : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
theorem fact24 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic5 _ _ _ fact22 fact17 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact25 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic19 _ _ _ fact23 fact24 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact26 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact27 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact28 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic45 _ _ _ fact22 fact27 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact29 : NormalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact5 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem fact30 : NormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic22 _ _ fact29 («conditional_rule.alexandroff-duplicate-normal» (X := (ℕ → Bool)))
theorem fact31 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact32 : RegularSpace Bool :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact33 : RegularSpace (ℕ → Bool) :=
  propLogic8 _ _ fact32 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact34 : RegularSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic22 _ _ fact33 («conditional_rule.alexandroff-duplicate-regular» (X := (ℕ → Bool)))
theorem fact35 : ¬(SecondCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact36 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact37 : TopologyByExample.ScatteredSpace Bool :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact38 : SeqCompactSpace Bool :=
  propLogic50 _ _ _ fact1 fact37 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem fact39 : SeqCompactSpace (ℕ → Bool) :=
  propLogic8 _ _ fact38 («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem fact40 : SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic22 _ _ fact39 («conditional_rule.alexandroff-duplicate-sequentially-compact» (X := (ℕ → Bool)))
theorem fact41 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic124 _ _ fact1 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact42 : SigmaCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic22 _ _ fact41 («conditional_rule.alexandroff-duplicate-sigma-compact» (X := (ℕ → Bool)))
theorem fact43 : T0Space Bool :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact44 : T0Space (ℕ → Bool) :=
  propLogic8 _ _ fact43 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact45 : T0Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic22 _ _ fact44 («conditional_rule.alexandroff-duplicate-t0» (X := (ℕ → Bool)))
theorem fact46 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact47 : T2Space Bool :=
  propLogic3 _ _ fact46 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact48 : T1Space Bool :=
  propLogic4 _ _ fact47 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact49 : T1Space (ℕ → Bool) :=
  propLogic8 _ _ fact48 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact50 : T1Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic22 _ _ fact49 («conditional_rule.alexandroff-duplicate-t1» (X := (ℕ → Bool)))
theorem fact51 : T2Space (ℕ → Bool) :=
  propLogic8 _ _ fact47 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact52 : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic22 _ _ fact51 («conditional_rule.alexandroff-duplicate-t2» (X := (ℕ → Bool)))
theorem fact53 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact54 : ¬(Subsingleton Bool) :=
  have h102 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h102
  (by
    let X := Bool
    let h_nontrivial := h102
    exact (not_subsingleton X))
theorem fact55 : ¬(PreconnectedSpace Bool) :=
  propLogic6 _ _ _ fact36 fact54 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact56 : TotallySeparatedSpace Bool :=
  propLogic60 _ _ _ fact53 fact55 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact57 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic8 _ _ fact56 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact58 : TotallySeparatedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic22 _ _ fact57 («conditional_rule.alexandroff-duplicate-totally-separated» (X := (ℕ → Bool)))
theorem fact59 : TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic4 _ _ fact58 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact60 : T25Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic3 _ _ fact58 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact61 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic124 _ _ fact1 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact62 : WeaklyLocallyCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic22 _ _ fact61 («conditional_rule.alexandroff-duplicate-weakly-locally-compact» (X := (ℕ → Bool)))
theorem fact63 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact64 : T2Space TopologyByExample.Appert :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact65 : T1Space TopologyByExample.Appert :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact66 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact67 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact66 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact68 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic19 _ _ _ fact65 fact67 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact69 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact70 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact71 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic46 _ _ _ _ fact70 fact65 fact67 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact72 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact73 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact74 : NormalSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact73 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact75 : Countable TopologyByExample.Appert := inferInstance
theorem fact76 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact75 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact77 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact63 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact78 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic125 _ _ _ _ _ fact74 fact64 fact76 fact77 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact79 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact80 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic19 _ _ _ fact77 fact67 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact81 : LindelofSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact75 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
theorem fact82 : ¬(CountablyCompactSpace TopologyByExample.Appert) :=
  propLogic9 _ _ _ fact81 fact72 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Appert)))
theorem fact83 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogic126 _ _ _ _ fact75 fact65 fact74 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact84 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Appert :=
  propLogic4 _ _ fact83 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact85 : ¬(Finite TopologyByExample.Appert) :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact86 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic44 _ _ _ fact70 fact65 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact87 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic9 _ _ _ fact86 fact67 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact88 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic1 _ _ fact87 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition89 : Nonempty TopologyByExample.Appert := by
  have h157 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h157
theorem fact90 : TopologyByExample.HasClosedPoint TopologyByExample.Appert :=
  have _h158 : Nonempty TopologyByExample.Appert := condition89
  propLogic4 _ _ fact65 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Appert)))
theorem fact91 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic51 _ _ _ fact77 fact67 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact92 : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact93 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact94 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Appert) :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Appert)))
theorem fact95 : RegularSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact79 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact96 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact97 : ¬(SecondCountableTopology TopologyByExample.Appert) :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact98 : TopologicalSpace.SeparableSpace TopologyByExample.Appert :=
  propLogic3 _ _ fact75 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.Appert)))
theorem fact99 : ¬(SeqCompactSpace TopologyByExample.Appert) :=
  propLogic20 _ _ _ fact70 fact85 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact100 : T0Space TopologyByExample.Appert :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact101 : T25Space TopologyByExample.Appert :=
  propLogic3 _ _ fact63 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Appert)))
theorem fact102 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
theorem fact103 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact104 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact105 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact106 : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact105 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact107 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact108 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact109 : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic15 _ _ _ fact107 fact108 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact110 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact111 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact112 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact113 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic1 _ _ fact112 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact114 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact115 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact116 : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact115 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact117 : FrechetUrysohnSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact118 : TopologyByExample.SubmetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact119 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact118 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact120 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact121 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition122 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h207 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h207
theorem fact123 : TopologyByExample.HasClosedPoint TopologyByExample.SineInsertionConstruction.Space :=
  have _h208 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition122
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact124 : LindelofSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact115 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact125 : ¬(LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact126 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact127 : NormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic44 _ _ _ fact103 fact126 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact128 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact129 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic29 _ _ _ fact120 fact128 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact130 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact115 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact131 : SequentialSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact117 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact132 : SeqCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic18 _ _ _ fact131 fact111 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact133 : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact134 : T0Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ fact121 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact135 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic20 _ _ _ fact110 fact113 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact136 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact137 : T25Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact138 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic127 _ _ _ _ fact115 fact121 fact114 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact139 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasDispersionPoint
theorem fact140 : TopologyByExample.BiconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact139 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact141 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
theorem fact142 : ¬(CompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact143 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.completelyNormalSpace
theorem fact144 : T0Space TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.t0Space
theorem fact145 : ¬(T1Space TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_t1Space
theorem fact146 : ¬(R0Space TopologyByExample.AttachedDispersionFan) :=
  propLogic32 _ _ _ fact144 fact145 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact147 : ¬(RegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact148 : ¬(CompletelyRegularSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact149 : PreconnectedSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact140 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact150 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.AttachedDispersionFan.not_limitPointCompact
theorem fact151 : ¬(CountablyCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact152 : ParacompactSpace TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.paracompactSpace
theorem fact153 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact152 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact154 : SecondCountableTopology TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.secondCountableTopology
theorem fact155 : FirstCountableTopology TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact156 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan := TopologyByExample.AttachedDispersionFan.hasClosedPoint
theorem fact157 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
theorem fact158 : ¬(LocallyPathConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact159 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact158 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact160 : LindelofSpace TopologyByExample.AttachedDispersionFan :=
  propLogic4 _ _ fact154 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact161 : ¬(T2Space TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact162 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact163 : NormalSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact143 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact164 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
theorem fact165 : ¬(PerfectlyNormalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic1 _ _ fact146 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact166 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionFan :=
  propLogic3 _ _ fact154 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact167 : ¬(SeqCompactSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact168 : ¬(TotallyDisconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact169 : ¬(TotallySeparatedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact170 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact171 : ¬(T25Space TopologyByExample.AttachedDispersionFan) :=
  propLogic0 _ _ fact161 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact172 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) := TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
theorem fact173 : ¬(ZeroDimensionalSpace TopologyByExample.AttachedDispersionFan) :=
  propLogic2 _ _ _ fact144 fact169 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AttachedDispersionFan)))
theorem fact174 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact55 («conditional_rule.countable-power-connected» (X := (Bool)))
theorem fact175 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic8 _ _ fact46 («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem fact176 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact175 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem fact177 : TopologyByExample.CountablyParacompactSpace (ℕ → Bool) :=
  propLogic4 _ _ fact176 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℕ → Bool)))
theorem fact178 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic11 _ _ fact54 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact179 : FirstCountableTopology Bool :=
  propLogic4 _ _ fact19 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact180 : FirstCountableTopology (ℕ → Bool) :=
  propLogic8 _ _ fact179 («conditional_rule.countable-power-first-countable» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition181 : Nonempty Bool := by
  have h303 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h303
  have h302 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h303
    exact (inferInstance))
  exact h302
theorem fact182 : TopologyByExample.HasClosedPoint Bool :=
  have _h304 : Nonempty Bool := condition181
  propLogic44 _ _ _ fact1 fact43 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Bool)))
theorem fact183 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic12 _ _ fact182 («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem fact184 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic13 _ _ _ fact55 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact185 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact186 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic14 _ _ _ fact185 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact187 : ParacompactSpace (ℕ → Bool) :=
  propLogic3 _ _ fact175 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem fact188 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogic7 _ _ fact185 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem fact189 : TopologicalSpace.SeparableSpace Bool :=
  propLogic3 _ _ fact19 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact190 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic8 _ _ fact189 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact191 : TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool) :=
  propLogic3 _ _ fact20 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℕ → Bool)))
theorem fact192 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic4 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact193 : TotallyDisconnectedSpace Bool :=
  propLogic59 _ _ _ _ fact1 fact18 fact192 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact194 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic8 _ _ fact193 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact195 : T25Space Bool :=
  propLogic3 _ _ fact56 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact196 : T25Space (ℕ → Bool) :=
  propLogic8 _ _ fact195 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact197 : ZeroDimensionalSpace Bool :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact198 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic8 _ _ fact197 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact199 : CompactSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.compactSpace
theorem fact200 : T1Space TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.t1Space
theorem fact201 : R0Space TopologyByExample.CircleDoubledSequence :=
  propLogic4 _ _ fact200 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact202 : T0Space TopologyByExample.CircleDoubledSequence :=
  propLogic4 _ _ fact200 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact203 : SigmaCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact204 : LindelofSpace TopologyByExample.CircleDoubledSequence :=
  propLogic4 _ _ fact203 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact205 : LocallyPathConnectedSpace TopologyByExample.CircleDoubledSequence := TopologyByExample.CircleDoubledSequence.locallyPathConnectedSpace
theorem fact206 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleDoubledSequence) := TopologyByExample.CircleDoubledSequence.not_locallyArcConnectedSpace
theorem fact207 : ¬(T2Space TopologyByExample.CircleDoubledSequence) :=
  propLogic21 _ _ _ fact205 fact206 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact208 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact207 (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact209 : ¬(CompletelyRegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic113 _ _ _ _ fact202 fact204 fact208 (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact210 : ¬(NormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic51 _ _ _ fact201 fact209 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact211 : ¬(CompletelyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact210 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact212 : CountablyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact213 : ¬(DiscreteTopology TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact206 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact214 : LocallyConnectedSpace TopologyByExample.CircleDoubledSequence :=
  propLogic4 _ _ fact205 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact215 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic1 _ _ fact207 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact216 : ¬(PerfectlyNormalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact217 : ¬(T25Space TopologyByExample.CircleDoubledSequence) :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact218 : ¬(RegularSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic6 _ _ _ fact202 fact217 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact219 : ¬(TotallyDisconnectedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic5 _ _ _ fact214 fact213 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact220 : ¬(TotallySeparatedSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact221 : WeaklyLocallyCompactSpace TopologyByExample.CircleDoubledSequence :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact222 : ¬(ZeroDimensionalSpace TopologyByExample.CircleDoubledSequence) :=
  propLogic2 _ _ _ fact202 fact220 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CircleDoubledSequence)))
theorem fact223 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact224 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact225 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic7 _ _ fact224 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.Butterfly)))
theorem fact226 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic25 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact227 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact228 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact229 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact228 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact230 : ¬(PreirreducibleSpace TopologyByExample.Butterfly) :=
  propLogic19 _ _ _ fact227 fact229 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact231 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact230 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (TopologyByExample.Butterfly)))
theorem fact232 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic7 _ _ fact231 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.Butterfly)))
theorem fact233 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic29 _ _ _ fact226 fact232 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition234 : Nonempty TopologyByExample.Butterfly := by
  have h395 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h395
theorem fact235 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h396 : Nonempty TopologyByExample.Butterfly := condition234
  propLogic24 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.Butterfly)))
theorem fact236 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact235 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact237 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic25 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact238 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact239 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact240 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact239 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact241 : ¬(CountablyCompactSpace TopologyByExample.Butterfly) :=
  propLogic9 _ _ _ fact240 fact224 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Butterfly)))
theorem fact242 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic7 _ _ fact241 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact243 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem fact244 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic8 _ _ fact243 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.Butterfly)))
theorem fact245 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact246 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact247 : T25Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact246 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact248 : T2Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact249 : T1Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact248 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
theorem fact250 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h421 : Nonempty TopologyByExample.Butterfly := condition234
  propLogic4 _ _ fact249 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact251 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic3 _ _ fact250 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact252 : LindelofSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic8 _ _ fact240 («conditional_rule.closed-extension-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact253 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic25 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact254 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact255 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h432 : Nonempty TopologyByExample.Butterfly := condition234
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.Butterfly)))
theorem fact256 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact257 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact258 : R0Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact259 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic21 _ _ _ fact258 fact229 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact260 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic7 _ _ fact259 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact261 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic32 _ _ _ fact257 fact260 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact262 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h446 : Nonempty TopologyByExample.Butterfly := condition234
  propLogic24 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact263 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic7 _ _ fact228 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact264 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic25 _ («conditional_rule.closed-extension-separable» (X := (TopologyByExample.Butterfly)))
theorem fact265 : ¬(SeqCompactSpace TopologyByExample.Butterfly) :=
  propLogic0 _ _ fact241 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.Butterfly)))
theorem fact266 : ¬(SeqCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic7 _ _ fact265 («conditional_rule.closed-extension-sequentially-compact» (X := (TopologyByExample.Butterfly)))
theorem fact267 : SigmaCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic8 _ _ fact239 («conditional_rule.closed-extension-sigma-compact» (X := (TopologyByExample.Butterfly)))
theorem fact268 : T0Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact249 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact269 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly)) :=
  propLogic8 _ _ fact268 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.Butterfly)))
theorem fact270 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h463 : Nonempty TopologyByExample.Butterfly := condition234
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.Butterfly)))
theorem fact271 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h466 : Nonempty TopologyByExample.Butterfly := condition234
  propLogic24 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact272 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h469 : Nonempty TopologyByExample.Butterfly := condition234
  propLogic24 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.Butterfly)))
theorem fact273 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic0 _ _ fact255 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))))
theorem fact274 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  propLogic7 _ _ fact223 («conditional_rule.closed-extension-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact275 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Butterfly))) :=
  have _h476 : Nonempty TopologyByExample.Butterfly := condition234
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.Butterfly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition276 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h480 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h481 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h480
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h481
  have h479 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h480
    let h_nonempty := h481
    exact (inferInstance))
  exact h479
theorem fact277 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h482 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition276
  propLogic24 _ («conditional_rule.closed-extension-not-arc-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact278 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h486 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h486
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact279 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic8 _ _ fact278 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact280 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact281 : TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic8 _ _ fact280 («conditional_rule.closed-extension-hereditarily-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact282 : CompletelyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact283 : ¬(RegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h495 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition276
  propLogic24 _ («conditional_rule.closed-extension-not-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact284 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact283 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact285 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic25 _ («conditional_rule.closed-extension-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact286 : PreconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact285 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact287 : CountablyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact278 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact288 : CountablyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic8 _ _ fact287 («conditional_rule.closed-extension-countably-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact289 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact290 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact289 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact291 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic8 _ _ fact290 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact292 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact293 : TopologyByExample.HasClosedPoint (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have _h514 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition276
  propLogic44 _ _ _ fact278 fact292 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact294 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact293 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact295 : SigmaCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact278 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact296 : LindelofSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact297 : LindelofSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic8 _ _ fact296 («conditional_rule.closed-extension-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact298 : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic25 _ («conditional_rule.closed-extension-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact299 : LocallyConnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact298 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact300 : ¬(T2Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h529 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition276
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact301 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic1 _ _ fact300 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact302 : TopologyByExample.UltraconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact280 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact303 : TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic8 _ _ fact302 («conditional_rule.closed-extension-ultraconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact304 : NormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact303 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact305 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h539 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition276
  propLogic24 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact306 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h544 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h544
  have h545 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h544
    let h_countable_bounded := h545
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact307 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact306 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact308 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic7 _ _ fact307 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact309 : TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic25 _ («conditional_rule.closed-extension-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact310 : SeqCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic44 _ _ _ fact278 fact302 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact311 : SeqCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic8 _ _ fact310 («conditional_rule.closed-extension-sequentially-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact312 : SigmaCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic8 _ _ fact295 («conditional_rule.closed-extension-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact313 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic8 _ _ fact292 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact314 : ¬(T1Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h559 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition276
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact315 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h562 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition276
  propLogic24 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact316 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h565 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition276
  propLogic24 _ («conditional_rule.closed-extension-not-totally-separated» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact317 : ¬(T25Space (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))))
theorem fact318 : WeaklyLocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact278 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact319 : WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic8 _ _ fact318 («conditional_rule.closed-extension-weakly-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact320 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (Topology.WithUpperSet TopologyByExample.OmegaOne))) :=
  have _h574 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition276
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact321 : ¬(TopologyByExample.ArcConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.OrdinalRayArcs.closedRay.1
theorem fact322 : CompletelyNormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact280 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact323 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact280 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact324 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact323 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact325 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact307 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact326 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic29 _ _ _ fact324 fact325 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact327 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact302 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact328 : PreconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact327 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact329 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact287 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact330 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact331 : LocallyPathConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact289 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact332 : LocallyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact331 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact333 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact330 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact334 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact335 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact334 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact336 : NormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact322 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact337 : ¬(R0Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ _ fact292 fact333 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact338 : ¬(PerfectlyNormalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact337 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact339 : ¬(RegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact337 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact340 : ¬(TotallyDisconnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact341 : ¬(TotallySeparatedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact334 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact342 : ¬(T25Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact334 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact343 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic128 _ _ _ _ fact332 fact296 fact307 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-lindelof-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact344 : TopologyByExample.HasDispersionPoint TopologyByExample.CollapsedErdosInfinity := inferInstance
theorem fact345 : TopologyByExample.BiconnectedSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogic4 _ _ fact344 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact346 : ¬(SigmaCompactSpace TopologyByExample.CollapsedErdosInfinity) := TopologyByExample.CollapsedErdosInfinity.not_sigmaCompactSpace
theorem fact347 : ¬(CompactSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic1 _ _ fact346 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact348 : PerfectlyNormalSpace TopologyByExample.CollapsedErdosInfinity := inferInstance
theorem fact349 : CompletelyNormalSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogic4 _ _ fact348 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact350 : NormalSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogic3 _ _ fact349 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact351 : T1Space TopologyByExample.CollapsedErdosInfinity := inferInstance
theorem fact352 : R0Space TopologyByExample.CollapsedErdosInfinity :=
  propLogic4 _ _ fact351 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact353 : CompletelyRegularSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogic15 _ _ _ fact350 fact352 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact354 : TopologyByExample.FixedPointProperty TopologyByExample.CollapsedErdosInfinity := TopologyByExample.CompleteErdosInfinity.collapsed_fixedPointProperty
theorem fact355 : PreconnectedSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogic4 _ _ fact354 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact356 : ¬(FirstCountableTopology TopologyByExample.CollapsedErdosInfinity) := TopologyByExample.CollapsedErdosInfinity.not_firstCountableTopology
theorem fact357 : ¬(CountablyCompactSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic19 _ _ _ fact348 fact356 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact358 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogic4 _ _ fact348 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact359 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic0 _ _ fact356 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact360 : ¬(DiscreteTopology TopologyByExample.CollapsedErdosInfinity) :=
  propLogic1 _ _ fact359 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact361 : T0Space TopologyByExample.CollapsedErdosInfinity :=
  propLogic4 _ _ fact351 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact362 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogic44 _ _ _ fact353 fact361 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact363 : ¬(PreirreducibleSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic5 _ _ _ fact358 fact357 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact364 : ¬(SecondCountableTopology TopologyByExample.CollapsedErdosInfinity) :=
  propLogic0 _ _ fact356 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact365 : ¬(IndiscreteTopology TopologyByExample.CollapsedErdosInfinity) :=
  propLogic1 _ _ fact364 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact366 : TopologicalSpace.SeparableSpace TopologyByExample.CollapsedErdosInfinity := inferInstance
theorem fact367 : ParacompactSpace TopologyByExample.CollapsedErdosInfinity := inferInstance
theorem fact368 : TopologyByExample.MetacompactSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogic4 _ _ fact367 (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact369 : LindelofSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogic53 _ _ _ fact366 fact368 (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact370 : ¬(LocallyConnectedSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic129 _ _ _ _ fact351 fact345 fact363 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact371 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogic18 _ _ _ fact351 fact344 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact372 : ¬(LocallyPathConnectedSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic9 _ _ _ fact371 fact360 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact373 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic21 _ _ _ fact344 fact347 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact374 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic130 _ _ _ _ fact344 fact363 fact373 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CollapsedErdosInfinity)) (h3 := h3))
theorem fact375 : TopologyByExample.RealcompactSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogic126 _ _ _ _ fact353 fact361 fact369 (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact376 : RegularSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogic3 _ _ fact353 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact377 : ¬(SeqCompactSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic0 _ _ fact357 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact378 : T2Space TopologyByExample.CollapsedErdosInfinity :=
  propLogic3 _ _ fact375 (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact379 : ¬(TotallyDisconnectedSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic20 _ _ _ fact355 fact360 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact380 : ¬(TotallySeparatedSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic0 _ _ fact379 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact381 : T25Space TopologyByExample.CollapsedErdosInfinity :=
  propLogic3 _ _ fact362 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact382 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic21 _ _ _ fact348 fact356 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact383 : ¬(ZeroDimensionalSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic20 _ _ _ fact355 fact365 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact384 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact385 : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact386 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic26 _ _ fact385 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem fact387 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact388 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact389 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact390 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic44 _ _ _ fact387 fact389 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact391 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact390 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact392 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact384 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact393 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact392 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact394 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact395 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact394 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact396 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact397 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic38 _ _ _ fact387 fact396 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact398 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact397 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact399 : T1Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact389 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact400 : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic27 _ _ _ _ fact387 fact399 fact386 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition401 : Nonempty TopologyByExample.ContinuumCube := by
  have h705 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h705
theorem fact402 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h706 : Nonempty TopologyByExample.ContinuumCube := condition401
  propLogic4 _ _ fact399 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact403 : SigmaCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact404 : LindelofSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact403 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.ContinuumCube)))
theorem fact405 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact406 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact405 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact407 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact406 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact408 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact388 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact409 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact408 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact410 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic44 _ _ _ fact387 fact389 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact411 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact412 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic15 _ _ _ fact389 fact411 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact413 : ¬(SecondCountableTopology TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact400 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ContinuumCube)))
theorem fact414 : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem fact415 : T0Space TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact399 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact416 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic20 _ _ _ fact393 fact398 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact417 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact416 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact418 : T25Space TopologyByExample.ContinuumCube :=
  propLogic18 _ _ _ fact415 fact412 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact419 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic20 _ _ _ fact407 fact408 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact420 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact421 : ¬(Finite ℕ) :=
  have h742 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h742
  (by
    let X := ℕ
    let h_infinite := h742
    exact (Infinite.not_finite))
theorem fact422 : ¬(CompactSpace ℕ) :=
  propLogic6 _ _ _ fact420 fact421 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition423 : Nonempty ℕ := by
  have h745 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h745
  have h744 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h745
    exact (inferInstance))
  exact h744
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition424 : Nonempty Prop := by
  have h747 : Nonempty Prop := inferInstance
  exact h747
theorem fact425 : ¬(CompactSpace (ℕ × Prop)) :=
  have _h746 : Nonempty ℕ := condition423
  have _h748 : Nonempty Prop := condition424
  propLogic55 _ _ _ fact422 («conditional_rule.product-compact» (X := (ℕ)) (Y := (Prop)))
theorem fact426 : CompletelyNormalSpace Prop := inferInstance
theorem fact427 : CompletelyNormalSpace (ℕ × Prop) :=
  have _h751 : Nonempty ℕ := condition423
  propLogic71 _ _ _ fact420 fact426 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (Prop)))
theorem fact428 : T0Space Prop := inferInstance
theorem fact429 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact430 : ¬(R0Space Prop) :=
  propLogic32 _ _ _ fact428 fact429 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact431 : ¬(RegularSpace Prop) :=
  propLogic0 _ _ fact430 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact432 : ¬(CompletelyRegularSpace Prop) :=
  propLogic1 _ _ fact431 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact433 : ¬(CompletelyRegularSpace (ℕ × Prop)) :=
  have _h760 : Nonempty ℕ := condition423
  have _h761 : Nonempty Prop := condition424
  propLogic69 _ _ _ fact432 («conditional_rule.product-completely-regular» (X := (ℕ)) (Y := (Prop)))
theorem fact434 : ¬(Subsingleton ℕ) :=
  propLogic0 _ _ fact421 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact435 : ¬(PreconnectedSpace ℕ) :=
  propLogic6 _ _ _ fact420 fact434 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact436 : ¬(PreconnectedSpace (ℕ × Prop)) :=
  have _h768 : Nonempty ℕ := condition423
  have _h769 : Nonempty Prop := condition424
  propLogic55 _ _ _ fact435 («conditional_rule.product-connected» (X := (ℕ)) (Y := (Prop)))
theorem fact437 : Countable ℕ :=
  have h775 : Countable ℕ := inferInstance
  let : Countable ℕ := h775
  (by
    let X := ℕ
    let h_countable := h775
    exact (inferInstance))
theorem fact438 : LindelofSpace ℕ :=
  propLogic3 _ _ fact437 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact439 : ¬(CountablyCompactSpace ℕ) :=
  propLogic9 _ _ _ fact438 fact422 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact440 : ¬(CountablyCompactSpace (ℕ × Prop)) :=
  have _h778 : Nonempty Prop := condition424
  propLogic10 _ _ fact439 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact441 : Finite Prop := inferInstance
theorem fact442 : CompactSpace Prop :=
  propLogic4 _ _ fact441 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact443 : LindelofSpace (ℕ × Prop) :=
  propLogic131 _ _ _ _ _ fact438 fact442 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact444 : LocallyConnectedSpace ℕ :=
  propLogic3 _ _ fact420 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact445 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact446 : LocallyConnectedSpace Prop :=
  propLogic4 _ _ fact445 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact447 : LocallyConnectedSpace (ℕ × Prop) :=
  propLogic18 _ _ _ fact444 fact446 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact448 : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic3 _ _ fact420 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact449 : LocallyPathConnectedSpace ℕ :=
  propLogic3 _ _ fact448 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem fact450 : LocallyPathConnectedSpace (ℕ × Prop) :=
  propLogic18 _ _ _ fact449 fact445 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact451 : ¬(T2Space Prop) :=
  propLogic0 _ _ fact429 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact452 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic1 _ _ fact451 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact453 : ¬(TopologicalSpace.MetrizableSpace (ℕ × Prop)) :=
  have _h801 : Nonempty ℕ := condition423
  have _h802 : Nonempty Prop := condition424
  propLogic69 _ _ _ fact452 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (Prop)))
theorem fact454 : NormalSpace Prop :=
  propLogic3 _ _ fact426 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact455 : NormalSpace (ℕ × Prop) :=
  have _h807 : Nonempty ℕ := condition423
  propLogic73 _ _ _ fact420 fact454 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (Prop)))
theorem fact456 : TopologyByExample.PSpace ℕ :=
  propLogic3 _ _ fact420 (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (ℕ)))
theorem fact457 : AlexandrovDiscrete Prop :=
  propLogic4 _ _ fact441 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
theorem fact458 : TopologyByExample.PSpace Prop :=
  propLogic3 _ _ fact457 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (Prop)))
theorem fact459 : TopologyByExample.PSpace (ℕ × Prop) :=
  propLogic18 _ _ _ fact456 fact458 (fun _ _ ↦ «conditional_rule.product-p-space» (X := (ℕ)) (Y := (Prop)))
theorem fact460 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic0 _ _ fact435 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact461 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × Prop)) :=
  have _h820 : Nonempty ℕ := condition423
  have _h821 : Nonempty Prop := condition424
  propLogic55 _ _ _ fact460 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (Prop)))
theorem fact462 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic1 _ _ fact430 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact463 : ¬(PerfectlyNormalSpace (ℕ × Prop)) :=
  have _h826 : Nonempty ℕ := condition423
  propLogic10 _ _ fact462 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ)) (Y := (Prop)))
theorem fact464 : ¬(RegularSpace (ℕ × Prop)) :=
  have _h829 : Nonempty ℕ := condition423
  have _h830 : Nonempty Prop := condition424
  propLogic69 _ _ _ fact431 («conditional_rule.product-regular» (X := (ℕ)) (Y := (Prop)))
theorem fact465 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic3 _ _ fact437 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact466 : SecondCountableTopology Prop :=
  propLogic3 _ _ fact441 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact467 : TopologicalSpace.SeparableSpace Prop :=
  propLogic3 _ _ fact466 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Prop)))
theorem fact468 : TopologicalSpace.SeparableSpace (ℕ × Prop) :=
  propLogic18 _ _ _ fact465 fact467 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ)) (Y := (Prop)))
theorem fact469 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic3 _ _ fact420 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact470 : ¬(SeqCompactSpace ℕ) :=
  propLogic5 _ _ _ fact469 fact422 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
theorem fact471 : ¬(SeqCompactSpace (ℕ × Prop)) :=
  have _h845 : Nonempty ℕ := condition423
  have _h846 : Nonempty Prop := condition424
  propLogic132 _ _ _ fact470 («conditional_rule.product-sequentially-compact-reflection» (X := (ℕ)) (Y := (Prop)))
theorem fact472 : SigmaCompactSpace ℕ :=
  propLogic3 _ _ fact437 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact473 : SigmaCompactSpace Prop :=
  propLogic3 _ _ fact442 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Prop)))
theorem fact474 : SigmaCompactSpace (ℕ × Prop) :=
  propLogic18 _ _ _ fact472 fact473 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact475 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic3 _ _ fact420 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact476 : T0Space ℕ :=
  propLogic3 _ _ fact475 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact477 : T0Space (ℕ × Prop) :=
  propLogic18 _ _ _ fact476 fact428 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact478 : ¬(T1Space (ℕ × Prop)) :=
  have _h861 : Nonempty ℕ := condition423
  have _h862 : Nonempty Prop := condition424
  propLogic69 _ _ _ fact429 («conditional_rule.product-t1» (X := (ℕ)) (Y := (Prop)))
theorem fact479 : ¬(T2Space (ℕ × Prop)) :=
  have _h865 : Nonempty ℕ := condition423
  have _h866 : Nonempty Prop := condition424
  propLogic69 _ _ _ fact451 («conditional_rule.product-t2» (X := (ℕ)) (Y := (Prop)))
theorem fact480 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic0 _ _ fact429 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact481 : ¬(TotallyDisconnectedSpace (ℕ × Prop)) :=
  have _h871 : Nonempty ℕ := condition423
  have _h872 : Nonempty Prop := condition424
  propLogic69 _ _ _ fact480 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (Prop)))
theorem fact482 : ¬(TotallySeparatedSpace Prop) :=
  propLogic0 _ _ fact451 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact483 : ¬(TotallySeparatedSpace (ℕ × Prop)) :=
  have _h877 : Nonempty ℕ := condition423
  have _h878 : Nonempty Prop := condition424
  propLogic69 _ _ _ fact482 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (Prop)))
theorem fact484 : ¬(T25Space Prop) :=
  propLogic0 _ _ fact451 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact485 : ¬(T25Space (ℕ × Prop)) :=
  have _h883 : Nonempty ℕ := condition423
  have _h884 : Nonempty Prop := condition424
  propLogic69 _ _ _ fact484 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (Prop)))
theorem fact486 : WeaklyLocallyCompactSpace ℕ :=
  propLogic3 _ _ fact420 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact487 : WeaklyLocallyCompactSpace Prop :=
  propLogic3 _ _ fact442 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Prop)))
theorem fact488 : WeaklyLocallyCompactSpace (ℕ × Prop) :=
  propLogic18 _ _ _ fact486 fact487 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℕ)) (Y := (Prop)))
theorem fact489 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic2 _ _ _ fact428 fact482 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact490 : ¬(ZeroDimensionalSpace (ℕ × Prop)) :=
  have _h895 : Nonempty ℕ := condition423
  have _h896 : Nonempty Prop := condition424
  propLogic69 _ _ _ fact489 («conditional_rule.product-zero-dimensional» (X := (ℕ)) (Y := (Prop)))
theorem fact491 : T2Space TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact492 : ¬(NormalSpace TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_normalSpace
theorem fact493 : ¬(CompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic19 _ _ _ fact491 fact492 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact494 : ¬(CompletelyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact495 : TopologyByExample.ScatteredSpace TopologyByExample.DeletedOrdinalSquare := TopologyByExample.DeletedOrdinalSquare.scatteredSpace
theorem fact496 : T1Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic4 _ _ fact491 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact497 : TotallyDisconnectedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic50 _ _ _ fact495 fact496 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact498 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_finiteRank
theorem fact499 : ¬(DiscreteTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic1 _ _ fact498 (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact500 : ¬(PreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic19 _ _ _ fact497 fact499 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact501 : ¬(∀ S : Set (Set TopologyByExample.DeletedOrdinalSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.DeletedOrdinalSquare.not_countableChainCondition
theorem fact502 : ¬(FirstCountableTopology TopologyByExample.DeletedOrdinalSquare) := TopologyByExample.DeletedOrdinalSquare.not_firstCountableTopology
theorem fact503 : WeaklyLocallyCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact504 : RegularSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic15 _ _ _ fact491 fact503 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact505 : ¬(LindelofSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic29 _ _ _ fact504 fact492 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact506 : ZeroDimensionalSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact507 : ¬(PerfectlyNormalSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic9 _ _ _ fact503 fact502 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact508 : ¬(LocallyConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic19 _ _ _ fact506 fact507 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact509 : ¬(LocallyPathConnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact508 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact510 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact502 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact511 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact500 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact512 : ¬(SecondCountableTopology TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact502 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact513 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact501 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact514 : SeqCompactSpace TopologyByExample.DeletedOrdinalSquare := inferInstance
theorem fact515 : ¬(SigmaCompactSpace TopologyByExample.DeletedOrdinalSquare) :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact516 : T0Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic3 _ _ fact495 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact517 : TotallySeparatedSpace TopologyByExample.DeletedOrdinalSquare :=
  propLogic17 _ _ _ fact506 fact516 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact518 : T25Space TopologyByExample.DeletedOrdinalSquare :=
  propLogic18 _ _ _ fact516 fact504 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DeletedOrdinalSquare)))
theorem fact519 : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    exact (inferInstance))
theorem fact520 : ¬(Finite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h939 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h939
  have h940 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h939
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h940
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h939
    let h_infinite := h940
    exact (Infinite.not_finite))
theorem fact521 : ¬(CompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic6 _ _ _ fact519 fact520 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact522 : ZeroDimensionalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact519 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact523 : CompletelyRegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact522 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact524 : ¬(Subsingleton TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact520 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact525 : ¬(PreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic6 _ _ _ fact519 fact524 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact526 : ¬(Countable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  have h951 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h951
  (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h951
    exact (not_countable))
theorem fact527 : ¬(∀ S : Set (Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic51 _ _ _ fact519 fact526 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h1 := h1))
theorem fact528 : ¬(∀ s : Set TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic9 _ _ _ fact519 fact526 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (h2 := h2))
theorem fact529 : TopologyByExample.FullyT4Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact519 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact530 : ¬(CountablyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic51 _ _ _ fact529 fact521 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact531 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact519 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact532 : FirstCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact531 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact533 : T2Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact531 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact534 : T1Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact533 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition535 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h970 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h970
  have h971 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h970
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h971
  have h969 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h970
    let h_infinite := h971
    exact (inferInstance))
  exact h969
theorem fact536 : TopologyByExample.HasClosedPoint TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  have _h972 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition535
  propLogic4 _ _ fact534 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact537 : ¬(LindelofSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact528 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact538 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact519 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact539 : LocallyConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact519 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact540 : LocallyPathConnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact538 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact541 : NormalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact529 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact542 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact525 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact543 : RegularSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact531 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact544 : TopologyByExample.ScatteredSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact519 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact545 : ¬(SecondCountableTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic21 _ _ _ fact544 fact526 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact546 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact527 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact547 : ¬(SeqCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic5 _ _ _ fact531 fact521 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact548 : ¬(SigmaCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) :=
  propLogic0 _ _ fact537 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact549 : T0Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact544 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact550 : TotallySeparatedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic17 _ _ _ fact522 fact549 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact551 : TotallyDisconnectedSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic4 _ _ fact550 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact552 : T25Space TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic18 _ _ _ fact549 fact543 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact553 : WeaklyLocallyCompactSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
  propLogic3 _ _ fact519 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
theorem fact554 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact555 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact556 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1011 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1011
  have h1012 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1011
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1012
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1011
    let h_infinite := h1012
    exact (Infinite.not_finite))
theorem fact557 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact555 fact556 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact558 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact554 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact559 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact556 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact560 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact555 fact559 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact561 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1021 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1021
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1021
    exact (not_countable))
theorem fact562 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic51 _ _ _ fact555 fact561 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact563 : ¬(∀ s : Set (WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic9 _ _ _ fact555 fact561 (fun _ h2 ↦ «conditional_rule.discrete-countable-extent-implies-countable» (X := (WithDiscreteTopology ℝ)) (h2 := h2))
theorem fact564 : TopologyByExample.FullyT4Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact555 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (WithDiscreteTopology ℝ)))
theorem fact565 : ¬(CountablyCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic51 _ _ _ fact564 fact557 (fun _ _ ↦ «conditional_rule.countably-compact-fully-t4-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact566 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact555 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact567 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact566 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact568 : ¬(∀ s : Set (WithDiscreteTopology ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic0 _ _ fact563 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact569 : ¬(LindelofSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact563 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (WithDiscreteTopology ℝ)))
theorem fact570 : TopologyByExample.LocallyArcConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact555 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact571 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact555 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact572 : LocallyPathConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact570 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact573 : ParacompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact566 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (WithDiscreteTopology ℝ)))
theorem fact574 : ¬(TopologyByExample.PathPreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact560 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact575 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact558 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact576 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact555 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact577 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic21 _ _ _ fact576 fact561 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact578 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact562 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact579 : ¬(SeqCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact566 fact557 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact580 : ¬(SigmaCompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (WithDiscreteTopology ℝ)))
theorem fact581 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact576 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact582 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact566 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact583 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact582 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact584 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact555 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact585 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic17 _ _ _ fact584 fact581 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact586 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact585 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact587 : ¬(TopologyByExample.UltraconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact568 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact588 : T25Space (WithDiscreteTopology ℝ) :=
  propLogic18 _ _ _ fact581 fact575 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (WithDiscreteTopology ℝ)))
theorem fact589 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact555 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact590 : PreirreducibleSpace (TopologyByExample.CocountableTopology ℝ) :=
  have h1083 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1083
  (by
    let X := ℝ
    let h_uncountable := h1083
    exact (TopologyByExample.CocountableTopology.preirreducibleSpace))
theorem fact591 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact590 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact592 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition593 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h1089 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1089
  have h1088 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h1089
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h1088
theorem fact594 : TopologyByExample.HasClosedPoint (TopologyByExample.CocountableTopology ℝ) :=
  have _h1090 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition593
  propLogic4 _ _ fact592 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact595 : TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact592 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact596 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_hfpp
theorem fact597 : ¬(TopologyByExample.FixedPointProperty (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact596 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact598 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic42 _ _ _ _ fact594 fact595 fact597 (fun _ _ _ ↦ «conditional_rule.ultraconnected-closed-point-d-space-implies-fixed-point-property» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact599 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic32 _ _ _ fact591 fact598 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact600 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact599 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition601 : Nonempty (WithTopology Bool ⊤) := by
  have h1100 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1100
  have h1099 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1100
    exact (inferInstance))
  exact h1099
theorem fact602 : ¬(CompletelyNormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1101 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic10 _ _ fact600 («conditional_rule.product-completely-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact603 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact592 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact604 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h1110 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1110
  (by
    let X := ℝ
    let h_uncountable := h1110
    exact (TopologyByExample.CocountableTopology.not_biconnected))
theorem fact605 : ¬(Subsingleton (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact604 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact606 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic6 _ _ _ fact591 fact605 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact607 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic19 _ _ _ fact603 fact606 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact608 : ¬(CompletelyRegularSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1114 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition593
  have _h1115 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic70 _ _ _ fact607 («conditional_rule.product-completely-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact609 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact591 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact610 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact611 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact610 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact612 : PreconnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic44 _ _ _ fact609 fact611 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact613 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact614 : TopologyByExample.CoherentSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact613 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact615 : BaireSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
theorem fact616 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact617 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact616 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact618 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic43 _ _ _ _ _ fact592 fact614 fact615 fact617 (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact619 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1132 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic10 _ _ fact618 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact620 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact590 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact621 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact610 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact622 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact621 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact623 : LocallyConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤) :=
  propLogic44 _ _ _ fact620 fact622 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact624 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic44 _ _ _ fact613 fact592 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact625 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic3 _ _ fact624 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact626 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact627 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact626 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact628 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ _ fact625 fact627 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact629 : ¬(LocallyPathConnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1151 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition593
  have _h1152 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic70 _ _ _ fact628 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact630 : ¬(NormalSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1155 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic10 _ _ fact599 («conditional_rule.product-normal-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact631 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic29 _ _ _ fact625 fact605 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact632 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1160 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition593
  have _h1161 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic70 _ _ _ fact631 («conditional_rule.product-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact633 : ExtremallyDisconnected (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact590 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact634 : ¬(TopologyByExample.CountableDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h1170 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1170
  (by
    let X := ℝ
    let h_uncountable := h1170
    exact (TopologyByExample.CocountableTopology.not_countableDimensional))
theorem fact635 : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact634 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact636 : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic38 _ _ _ fact633 fact635 (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact637 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact636 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact638 : ¬(RegularSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1174 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition593
  have _h1175 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic70 _ _ _ fact637 («conditional_rule.product-regular» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact639 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h1179 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1179
  (by
    let X := ℝ
    let h_uncountable := h1179
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact640 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1180 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic10 _ _ fact639 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact641 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1185 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1185
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1185
    exact (not_subsingleton X))
theorem fact642 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact610 fact641 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact643 : ¬(T0Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1187 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition593
  have _h1188 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic72 _ _ _ fact642 («conditional_rule.product-t0» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact644 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact642 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact645 : ¬(T1Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1193 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition593
  have _h1194 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic72 _ _ _ fact644 («conditional_rule.product-t1» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact646 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1197 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition593
  have _h1198 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic70 _ _ _ fact617 («conditional_rule.product-t2» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact647 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact617 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact648 : ¬(T25Space (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1203 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition593
  have _h1204 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic70 _ _ _ fact647 («conditional_rule.product-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact649 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic46 _ _ _ _ fact613 fact592 fact627 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact650 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ × WithTopology Bool ⊤)) :=
  have _h1209 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition593
  have _h1210 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic70 _ _ _ fact649 («conditional_rule.product-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact651 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition652 : Nonempty ℝ := by
  have h1213 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1213
theorem fact653 : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1214 : Nonempty ℝ := condition652
  have _h1215 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic55 _ _ _ fact651 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact654 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact655 : PreconnectedSpace ℝ :=
  propLogic4 _ _ fact654 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact656 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic18 _ _ _ fact655 fact611 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact657 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact658 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic9 _ _ _ fact657 fact651 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact659 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact658 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact660 : ¬(CountablyCompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1226 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic10 _ _ fact659 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact661 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact662 : SecondCountableTopology ℝ :=
  propLogic3 _ _ fact661 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact663 : LindelofSpace ℝ :=
  propLogic4 _ _ fact662 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℝ)))
theorem fact664 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact665 : LindelofSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic131 _ _ _ _ _ fact663 fact664 («conditional_rule.product-lindelof-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact666 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact610 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact667 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact668 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact667 fact641 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact669 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic21 _ _ _ fact666 fact668 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact670 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact669 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact671 : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1244 : Nonempty ℝ := condition652
  have _h1245 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic69 _ _ _ fact670 («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact672 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic3 _ _ fact662 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact673 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact674 : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact673 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
theorem fact675 : TopologicalSpace.SeparableSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic18 _ _ _ fact672 fact674 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact676 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact677 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic3 _ _ fact676 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact678 : ¬(SeqCompactSpace ℝ) :=
  propLogic5 _ _ _ fact677 fact651 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℝ)))
theorem fact679 : ¬(SeqCompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1259 : Nonempty ℝ := condition652
  have _h1260 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic132 _ _ _ fact678 («conditional_rule.product-sequentially-compact-reflection» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact680 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact681 : SigmaCompactSpace ℝ :=
  propLogic4 _ _ fact680 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact682 : SigmaCompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact664 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology Bool ⊤)))
theorem fact683 : SigmaCompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic18 _ _ _ fact681 fact682 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact684 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1269 : Nonempty ℝ := condition652
  have _h1270 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic69 _ _ _ fact642 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact685 : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1273 : Nonempty ℝ := condition652
  have _h1274 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic69 _ _ _ fact644 («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact686 : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1277 : Nonempty ℝ := condition652
  have _h1278 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic69 _ _ _ fact669 («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact687 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic32 _ _ _ fact610 fact641 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact688 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact611 fact687 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact689 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1285 : Nonempty ℝ := condition652
  have _h1286 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic69 _ _ _ fact688 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact690 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact669 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact691 : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1291 : Nonempty ℝ := condition652
  have _h1292 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic69 _ _ _ fact690 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact692 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact669 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact693 : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1297 : Nonempty ℝ := condition652
  have _h1298 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic69 _ _ _ fact692 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact694 : WeaklyLocallyCompactSpace ℝ :=
  propLogic3 _ _ fact680 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact695 : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact664 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact696 : WeaklyLocallyCompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic18 _ _ _ fact694 fact695 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact697 : ¬(IndiscreteTopology ℝ) :=
  propLogic0 _ _ fact651 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact698 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic20 _ _ _ fact655 fact697 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact699 : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1311 : Nonempty ℝ := condition652
  have _h1312 : Nonempty (WithTopology Bool ⊤) := condition601
  propLogic55 _ _ _ fact698 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact700 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_arcConnectedSpace
theorem fact701 : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
theorem fact702 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
theorem fact703 : ¬(CompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact702 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact704 : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.separableSpace
theorem fact705 : ¬(NormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic133 _ _ _ fact704 fact701 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.EverywhereDoubledLine)) (h2 := h2))
theorem fact706 : ¬(CompletelyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact705 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact707 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
theorem fact708 : ¬(RegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact707 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact709 : ¬(CompletelyRegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact708 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact710 : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
theorem fact711 : PreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic4 _ _ fact710 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact712 : ¬(∀ s : Set TopologyByExample.EverywhereDoubledLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic58 _ _ fact701 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)) (h1 := h1))
theorem fact713 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
theorem fact714 : ¬(CountablyCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact713 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact715 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
theorem fact716 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact715 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact717 : FirstCountableTopology TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.firstCountableTopology
theorem fact718 : T1Space TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition719 : Nonempty TopologyByExample.EverywhereDoubledLine := by
  have h1333 : Nonempty TopologyByExample.EverywhereDoubledLine := inferInstance
  exact h1333
theorem fact720 : TopologyByExample.HasClosedPoint TopologyByExample.EverywhereDoubledLine :=
  have _h1334 : Nonempty TopologyByExample.EverywhereDoubledLine := condition719
  propLogic4 _ _ fact718 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact721 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyArcConnectedSpace
theorem fact722 : ¬(IndiscreteTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic51 _ _ _ fact721 fact700 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact723 : ¬(LindelofSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact712 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact724 : LocallyCompactSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyCompactSpace
theorem fact725 : LocallyPathConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic3 _ _ fact721 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact726 : LocallyConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic4 _ _ fact725 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact727 : ¬(T2Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic21 _ _ _ fact710 fact700 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact728 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic1 _ _ fact727 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact729 : ¬(PerfectlyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact716 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact730 : ¬(SecondCountableTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact723 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact731 : ¬(SeqCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact714 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact732 : ¬(SigmaCompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact723 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact733 : ¬(Subsingleton TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact700 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact734 : T0Space TopologyByExample.EverywhereDoubledLine :=
  propLogic4 _ _ fact718 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact735 : ¬(TotallyDisconnectedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic20 _ _ _ fact711 fact733 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact736 : ¬(TotallySeparatedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact727 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact737 : ¬(T25Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic0 _ _ fact727 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact738 : WeaklyLocallyCompactSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic3 _ _ fact724 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact739 : ¬(ZeroDimensionalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic20 _ _ _ fact711 fact722 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact740 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition741 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := by
  have h1371 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  exact h1371
theorem fact742 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h1372 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := condition741
  propLogic1 _ _ fact740 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact743 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact744 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
theorem fact745 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic19 _ _ _ fact743 fact744 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact746 : ¬(CompletelyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_completelyNormalSpace
theorem fact747 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact748 : CompletelyRegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact747 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact749 : ¬(PerfectlyNormalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact746 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact750 : ¬(IndiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact749 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact751 : ¬(PreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic19 _ _ _ fact747 fact750 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact752 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
theorem fact753 : SigmaCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
theorem fact754 : LindelofSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact753 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact755 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic9 _ _ _ fact754 fact745 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact756 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
theorem fact757 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact756 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact758 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact757 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact759 : ¬(LocallyConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic19 _ _ _ fact747 fact749 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact760 : ¬(LocallyPathConnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact759 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact761 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_submetrizableSpace
theorem fact762 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact761 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact763 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact751 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact764 : RegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact748 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact765 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact752 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact766 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact765 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact767 : ¬(SeqCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact755 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact768 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact743 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact769 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact768 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact770 : TotallySeparatedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic17 _ _ _ fact747 fact769 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact771 : TotallyDisconnectedSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact770 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact772 : T25Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic18 _ _ _ fact769 fact764 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact773 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic5 _ _ _ fact764 fact742 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
theorem fact774 : TopologyByExample.ArcConnectedSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.arcConnectedSpace
theorem fact775 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportSequences)) := TopologyByExample.FiniteSupportSequences.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition776 : Nonempty TopologyByExample.FiniteSupportSequences := by
  have h1421 : Nonempty TopologyByExample.FiniteSupportSequences := inferInstance
  exact h1421
theorem fact777 : ¬(BaireSpace TopologyByExample.FiniteSupportSequences) :=
  have _h1422 : Nonempty TopologyByExample.FiniteSupportSequences := condition776
  propLogic1 _ _ fact775 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact778 : TopologicalSpace.MetrizableSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.metrizableSpace
theorem fact779 : RegularSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact778 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact780 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic51 _ _ _ fact779 fact777 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact781 : ¬(CompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic1 _ _ fact780 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact782 : PerfectlyNormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact778 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact783 : CompletelyNormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact782 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact784 : TopologyByExample.PathPreconnectedSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact774 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact785 : PreconnectedSpace TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact784 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact786 : FirstCountableTopology TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact778 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact787 : T2Space TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact778 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact788 : T1Space TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact787 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact789 : TopologyByExample.HasClosedPoint TopologyByExample.FiniteSupportSequences :=
  have _h1445 : Nonempty TopologyByExample.FiniteSupportSequences := condition776
  propLogic4 _ _ fact788 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact790 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.FiniteSupportSequences) :=
  propLogic1 _ _ fact775 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact791 : SigmaCompactSpace TopologyByExample.FiniteSupportSequences := TopologyByExample.FiniteSupportSequences.sigmaCompactSpace
theorem fact792 : LindelofSpace TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact791 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact793 : ParacompactSpace TopologyByExample.FiniteSupportSequences :=
  propLogic3 _ _ fact778 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact794 : NormalSpace TopologyByExample.FiniteSupportSequences :=
  propLogic15 _ _ _ fact793 fact787 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact795 : TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportSequences :=
  propLogic18 _ _ _ fact778 fact792 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact796 : SecondCountableTopology TopologyByExample.FiniteSupportSequences :=
  propLogic44 _ _ _ fact778 fact795 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact797 : ¬(SeqCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic0 _ _ fact780 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact798 : ¬(Subsingleton TopologyByExample.FiniteSupportSequences) :=
  have _h1462 : Nonempty TopologyByExample.FiniteSupportSequences := condition776
  propLogic0 _ _ fact790 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact799 : T0Space TopologyByExample.FiniteSupportSequences :=
  propLogic4 _ _ fact788 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact800 : ¬(TotallyDisconnectedSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic20 _ _ _ fact785 fact798 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact801 : ¬(TotallySeparatedSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic0 _ _ fact800 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact802 : ¬(WeaklyLocallyCompactSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic5 _ _ _ fact779 fact777 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact803 : ¬(ZeroDimensionalSpace TopologyByExample.FiniteSupportSequences) :=
  propLogic2 _ _ _ fact799 fact801 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FiniteSupportSequences)))
theorem fact804 : T2Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.t2Space_prod_onePoint
theorem fact805 : ¬(NormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint
theorem fact806 : ¬(CompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic19 _ _ _ fact804 fact805 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact807 : ¬(CompletelyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic1 _ _ fact805 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact808 : ZeroDimensionalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := inferInstance
theorem fact809 : CompletelyRegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact808 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact810 : SeqCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.seqCompactSpace_prod_onePoint
theorem fact811 : CountablyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact810 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact812 : ¬(FirstCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) := TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_prod_onePoint
theorem fact813 : WeaklyLocallyCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.weaklyLocallyCompactSpace_prod_onePoint
theorem fact814 : RegularSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic15 _ _ _ fact804 fact813 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact815 : ¬(LindelofSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic29 _ _ _ fact814 fact805 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact816 : ¬(PerfectlyNormalSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic9 _ _ _ fact813 fact812 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact817 : ¬(LocallyConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic19 _ _ _ fact808 fact816 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact818 : ¬(LocallyPathConnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact817 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact819 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact812 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact820 : TopologyByExample.ScatteredSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.scatteredSpace_prod_onePoint
theorem fact821 : ¬(SecondCountableTopology (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact812 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact822 : TopologicalSpace.SeparableSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.separableSpace_prod_onePoint
theorem fact823 : ¬(SigmaCompactSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)) :=
  propLogic0 _ _ fact815 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact824 : T0Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic3 _ _ fact820 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact825 : T1Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic4 _ _ fact804 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact826 : TotallyDisconnectedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic50 _ _ _ fact820 fact825 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact827 : TotallySeparatedSpace (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic17 _ _ _ fact808 fact824 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact828 : T25Space (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan) :=
  propLogic18 _ _ _ fact824 fact814 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.FranklinRajagopalan × OnePoint TopologyByExample.FranklinRajagopalan)))
theorem fact829 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact830 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact831 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic4 _ _ fact830 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact832 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact833 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact832 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact834 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic21 _ _ _ fact831 fact833 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact835 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic32 _ _ _ fact829 fact834 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact836 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact835 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact837 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic29 _ _ _ fact829 fact833 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact838 : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
theorem fact839 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic6 _ _ _ fact829 fact838 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact840 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact841 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic4 _ _ fact840 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition842 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h1525 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h1525
theorem fact843 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h1526 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := condition842
  propLogic4 _ _ fact841 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact844 : ¬(LindelofSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic29 _ _ _ fact830 fact835 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact845 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact846 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic0 _ _ fact839 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact847 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact846 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact848 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact849 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic0 _ _ fact836 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact850 : ¬(SecondCountableTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic134 _ _ _ _ fact830 fact840 fact847 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact851 : T0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic4 _ _ fact841 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact852 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ _ fact848 fact838 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact853 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic1 _ _ fact852 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact854 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic0 _ _ fact839 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact855 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic5 _ _ _ fact830 fact837 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact856 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic20 _ _ _ fact845 fact832 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact857 : TopologyByExample.HasClosedPoint ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic119 _ _ _ fact402 («conditional_rule.sum-has-closed-point» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact858 : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem fact859 : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact858 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem fact860 : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact859 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem fact861 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact860 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact862 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic120 _ _ _ fact857 fact861 («conditional_rule.indiscrete-loop-blowup-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact863 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact388 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact864 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic120 _ _ _ fact857 fact863 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact865 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem fact866 : ¬(T1Space TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_t1Space
theorem fact867 : ¬(R0Space TopologyByExample.LeftRay) :=
  propLogic32 _ _ _ fact865 fact866 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact868 : ¬(RegularSpace TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact867 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.LeftRay)))
theorem fact869 : ¬(CompletelyRegularSpace TopologyByExample.LeftRay) :=
  propLogic1 _ _ fact868 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LeftRay)))
theorem fact870 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact869 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact871 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic120 _ _ _ fact857 fact870 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact872 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem fact873 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact872 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem fact874 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic86 _ _ _ fact394 fact873 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact875 : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic71 _ _ _ fact857 fact874 («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact876 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact400 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact877 : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic120 _ _ _ fact857 fact876 («conditional_rule.indiscrete-loop-blowup-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact878 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact858 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact879 : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic121 _ _ _ fact857 fact878 («conditional_rule.indiscrete-loop-blowup-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact880 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact868 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact881 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic121 _ _ _ fact857 fact880 («conditional_rule.indiscrete-loop-blowup-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact882 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic1 _ _ fact881 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact883 : CompletelyNormalSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instCompletelyNormalSpace
theorem fact884 : NormalSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact883 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LeftRay)))
theorem fact885 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic86 _ _ _ fact410 fact884 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact886 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact857 fact885 («conditional_rule.indiscrete-loop-blowup-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact887 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact408 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact888 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic121 _ _ _ fact857 fact887 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact889 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact413 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact890 : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic121 _ _ _ fact857 fact889 («conditional_rule.indiscrete-loop-blowup-second-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact891 : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact892 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic86 _ _ _ fact414 fact891 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact893 : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact857 fact892 («conditional_rule.indiscrete-loop-blowup-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact894 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact396 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact895 : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic121 _ _ _ fact857 fact894 («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact896 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact859 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact897 : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic121 _ _ _ fact857 fact896 («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact898 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic66 _ _ fact857 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact899 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic0 _ _ fact898 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact900 : WeaklyLocallyCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace
theorem fact901 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic86 _ _ _ fact411 fact900 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact902 : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic73 _ _ _ fact857 fact901 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact903 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic51 _ _ _ fact902 fact881 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact904 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic0 _ _ fact903 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))))
theorem fact905 : Countable (WithTopology (ℕ) ⊤) := TopologyByExample.IndiscreteCardinality.countable (ℕ)
theorem fact906 : ¬(Subsingleton (WithTopology (ℕ) ⊤)) :=
  have h1634 : Nontrivial (WithTopology (ℕ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℕ) ⊤) := h1634
  (by
    let X := WithTopology (ℕ) ⊤
    let h_nontrivial := h1634
    exact (not_subsingleton X))
theorem fact907 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic6 _ _ _ fact905 fact906 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact908 : CompactSpace (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact909 : IndiscreteTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact910 : PerfectlyNormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact909 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact911 : CompletelyNormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact910 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact912 : ZeroDimensionalSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact909 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℕ) ⊤)))
theorem fact913 : CompletelyRegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact912 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact914 : PreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact909 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact915 : CountablyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact908 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact916 : ¬(Finite (WithTopology (ℕ) ⊤)) := TopologyByExample.BasicSeparation.indiscreteNat_not_finite
theorem fact917 : ¬(DiscreteTopology (WithTopology (ℕ) ⊤)) :=
  propLogic45 _ _ _ fact908 fact916 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithTopology (ℕ) ⊤)))
theorem fact918 : PreirreducibleSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact909 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact919 : ExtremallyDisconnected (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact918 (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact920 : SecondCountableTopology (WithTopology (ℕ) ⊤) :=
  (by
    let X := WithTopology (ℕ) ⊤
    exact (inferInstance))
theorem fact921 : FirstCountableTopology (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact920 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℕ) ⊤)))
theorem fact922 : LindelofSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact920 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (WithTopology (ℕ) ⊤)))
theorem fact923 : LocallyPathConnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact909 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact924 : LocallyConnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact923 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact925 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact909 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact926 : ¬(T2Space (WithTopology (ℕ) ⊤)) :=
  propLogic21 _ _ _ fact925 fact907 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology (ℕ) ⊤)))
theorem fact927 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℕ) ⊤)) :=
  propLogic1 _ _ fact926 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact928 : TopologyByExample.UltraconnectedSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact909 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℕ) ⊤)))
theorem fact929 : NormalSpace (WithTopology (ℕ) ⊤) :=
  propLogic4 _ _ fact928 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℕ) ⊤)))
theorem fact930 : RegularSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact913 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℕ) ⊤)))
theorem fact931 : TopologicalSpace.SeparableSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact920 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℕ) ⊤)))
theorem fact932 : SeqCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic50 _ _ _ fact908 fact905 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact933 : SigmaCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact908 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact934 : ¬(T0Space (WithTopology (ℕ) ⊤)) :=
  propLogic20 _ _ _ fact909 fact906 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℕ) ⊤)))
theorem fact935 : ¬(T1Space (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact934 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℕ) ⊤)))
theorem fact936 : ¬(TotallyDisconnectedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic20 _ _ _ fact914 fact917 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℕ) ⊤)))
theorem fact937 : ¬(TotallySeparatedSpace (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact926 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact938 : ¬(T25Space (WithTopology (ℕ) ⊤)) :=
  propLogic0 _ _ fact926 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℕ) ⊤)))
theorem fact939 : WeaklyLocallyCompactSpace (WithTopology (ℕ) ⊤) :=
  propLogic3 _ _ fact908 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℕ) ⊤)))
theorem fact940 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact941 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact940 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact942 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact941 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact943 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact944 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact943 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact945 : AlexandrovDiscrete (WithTopology (ℝ) ⊤) :=
  propLogic15 _ _ _ fact942 fact944 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithTopology (ℝ) ⊤)))
theorem fact946 : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact947 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact943 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact948 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact947 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact949 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact944 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact950 : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact943 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact951 : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact947 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem fact952 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h1717 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1717
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1717
    exact (not_subsingleton X))
theorem fact953 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic32 _ _ _ fact943 fact952 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact954 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact955 : FirstCountableTopology (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact954 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology (ℝ) ⊤)))
theorem fact956 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact943 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact957 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic20 _ _ _ fact956 fact952 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact958 : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogic1 _ _ fact957 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact959 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact943 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact960 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact959 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact961 : TopologyByExample.PSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact945 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (WithTopology (ℝ) ⊤)))
theorem fact962 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact949 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact963 : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact954 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem fact964 : SigmaCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact946 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact965 : TopologyByExample.SigmaLocallyFiniteBase (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact954 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (WithTopology (ℝ) ⊤)))
theorem fact966 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic20 _ _ _ fact943 fact952 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact967 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact966 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact968 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic20 _ _ _ fact950 fact953 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact969 : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact957 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact970 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact957 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact971 : WeaklyLocallyCompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact946 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology (ℝ) ⊤)))
theorem fact972 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact973 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact974 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact975 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic50 _ _ _ fact973 fact974 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact976 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact977 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact976 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact978 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic32 _ _ _ fact975 fact977 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact979 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact978 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact980 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact981 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact980 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact982 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact972 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact983 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ _ fact975 fact982 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact984 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic19 _ _ _ fact981 fact983 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KhalimskyLine)))
theorem fact985 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact977 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact986 : LindelofSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact974 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KhalimskyLine)))
theorem fact987 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact988 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact979 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact989 : ¬(RegularSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ _ fact986 fact978 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact990 : TopologicalSpace.SeparableSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact974 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact991 : SigmaCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact974 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact992 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic20 _ _ _ fact973 fact982 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact993 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic38 _ _ _ fact980 fact992 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact994 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ _ fact987 fact978 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact995 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact992 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact996 : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact994 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact997 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic20 _ _ _ fact973 fact985 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact998 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact999 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1000 : Nonempty TopologyByExample.KirchSpace := by
  have h1796 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h1796
theorem fact1001 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1797 : Nonempty TopologyByExample.KirchSpace := condition1000
  propLogic0 _ _ fact999 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact1002 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ _ fact998 fact1001 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact1003 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
theorem fact1004 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact1005 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact1006 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact1005 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact1007 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic135 _ _ _ _ fact1003 fact1004 fact1006 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1008 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact1007 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact1009 : T1Space TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact1004 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact1010 : R0Space TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact1009 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact1011 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact1006 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1012 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic51 _ _ _ fact1010 fact1011 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1013 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact1012 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact1014 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact1015 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic45 _ _ _ fact1014 fact1001 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact1016 : LindelofSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact998 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KirchSpace)))
theorem fact1017 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact1018 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic50 _ _ _ fact998 fact1009 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact1019 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ _ fact1018 fact1015 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact1020 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact1006 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1021 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ _ fact1004 fact1002 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact1022 : ¬(PerfectlyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact1013 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact1023 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic50 _ _ _ fact998 fact1003 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
theorem fact1024 : TopologicalSpace.SeparableSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact998 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.KirchSpace)))
theorem fact1025 : ¬(SeqCompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact1007 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact1026 : SigmaCompactSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact998 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact1027 : T0Space TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact1009 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact1028 : ¬(TotallyDisconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic20 _ _ _ fact1014 fact1001 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact1029 : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem fact1030 : ¬(TotallySeparatedSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact1029 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact1031 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic5 _ _ _ fact1004 fact1006 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1032 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact1011 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact1033 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact1034 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := TopologyByExample.omegaOne_not_finitelyManyOrbits
theorem fact1035 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1034 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OmegaOne)))
theorem fact1036 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic32 _ _ _ fact1033 fact1035 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact1037 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact1038 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1039 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1853 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1852 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic4 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact1038 h1853
    exact h1852
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1040 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1857 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1856 : T2Space TopologyByExample.OmegaOne := propLogic3 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact1038 h1857
    exact h1856
theorem fact1041 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact1042 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic15 _ _ _ fact1040 fact1041 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1043 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic15 _ _ _ fact1042 fact1041 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact1044 : T1Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact1040 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1045 : Nonempty TopologyByExample.OmegaOne := by
  have h1865 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1865
theorem fact1046 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OmegaOne) :=
  have _h1866 : Nonempty TopologyByExample.OmegaOne := condition1045
  propLogic26 _ _ fact1041 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1047 : TopologyByExample.HasIsolatedPoint TopologyByExample.OmegaOne :=
  propLogic112 _ _ _ fact1033 fact1046 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact1048 : ¬(PreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic113 _ _ _ _ fact1044 fact1047 fact1035 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact1049 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem fact1050 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact1051 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact1050 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact1052 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact1051 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact1053 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_finiteRank
theorem fact1054 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1053 (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.OmegaOne)))
theorem fact1055 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact1056 : TopologyByExample.HasClosedPoint TopologyByExample.OmegaOne :=
  have _h1877 : Nonempty TopologyByExample.OmegaOne := condition1045
  propLogic4 _ _ fact1044 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOne)))
theorem fact1057 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic21 _ _ _ fact1051 fact1037 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact1058 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic51 _ _ _ fact1033 fact1054 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact1059 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic50 _ _ _ fact1033 fact1044 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact1060 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic51 _ _ _ fact1059 fact1054 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact1061 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic9 _ _ _ fact1040 fact1058 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1062 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact1063 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1062 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1064 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact1039 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact1065 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic9 _ _ _ fact1040 fact1036 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact1066 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1049 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact1067 : ¬(SecondCountableTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact1066 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1068 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1900 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h1899 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic18 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact1038 fact1051 h1900
    exact h1899
theorem fact1069 : ¬(SigmaCompactSpace TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact1057 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem fact1070 : T0Space TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact1033 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact1071 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic80 _ _ _ _ fact1040 fact1059 fact1041 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact1072 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic17 _ _ _ fact1071 fact1070 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact1073 : T25Space TopologyByExample.OmegaOne :=
  propLogic18 _ _ _ fact1070 fact1042 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact1074 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1075 : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact1076 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic8 _ _ fact1075 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1077 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1078 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1079 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
theorem fact1080 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
theorem fact1081 : TotallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic50 _ _ _ fact1079 fact1080 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1082 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
theorem fact1083 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact1082 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1084 : ¬(LocallyConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic51 _ _ _ fact1081 fact1083 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1085 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic7 _ _ fact1084 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1086 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact1084 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1087 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic7 _ _ fact1086 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1088 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1089 : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
theorem fact1090 : CountablyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic4 _ _ fact1089 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1091 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) := TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
theorem fact1092 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic1 _ _ fact1091 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1093 : ¬(LindelofSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic21 _ _ _ fact1090 fact1092 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1094 : ¬(SecondCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne) :=
  propLogic0 _ _ fact1093 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1095 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne))) :=
  propLogic7 _ _ fact1094 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1096 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne := TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
theorem fact1097 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic8 _ _ fact1096 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1098 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1099 : T0Space TopologyByExample.CofiniteLeftRayOmegaOne :=
  propLogic4 _ _ fact1080 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1100 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic8 _ _ fact1099 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1101 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CofiniteLeftRayOmegaOne)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CofiniteLeftRayOmegaOne)))
theorem fact1102 : CompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (CofiniteTopology ℝ)))
theorem fact1103 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact1104 : TopologyByExample.HereditarilyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact1103 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact1105 : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1106 : ∀ S : Set (Set (CofiniteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact1105 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (CofiniteTopology ℝ)))
theorem fact1107 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1108 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1109 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact1108 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact1110 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h1969 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1970 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1969
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1970
  (by
    let X := ℝ
    let h_continuum := h1969
    let h_uncountable := h1970
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact1111 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic20 _ _ _ fact1109 fact1110 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1112 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic47 _ _ _ _ _ fact1104 fact1106 fact1107 fact1111 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (CofiniteTopology ℝ)) (h2 := h2))
theorem fact1113 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact1112 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact1114 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic7 _ _ fact1113 («conditional_rule.open-extension-completely-normal» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1115 : Nonempty (CofiniteTopology ℝ) := by
  have h1977 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1978 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1977
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1978
  have h1979 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1977
    let h_uncountable := h1978
    exact (inferInstance))
  let : Infinite ℝ := h1979
  have h1976 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1977
    let h_uncountable := h1978
    let h_infinite := h1979
    exact (inferInstance))
  exact h1976
theorem fact1116 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1980 : Nonempty (CofiniteTopology ℝ) := condition1115
  propLogic24 _ («conditional_rule.open-extension-not-completely-regular» (X := (CofiniteTopology ℝ)))
theorem fact1117 : PreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (CofiniteTopology ℝ)))
theorem fact1118 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact1119 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h1988 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1989 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1988
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1989
  have h1990 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1988
    let h_uncountable := h1989
    exact (inferInstance))
  let : Infinite ℝ := h1990
  (by
    let X := ℝ
    let h_continuum := h1988
    let h_uncountable := h1989
    let h_infinite := h1990
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact1120 : ExtremallyDisconnected (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic136 _ _ fact1119 («conditional_rule.open-extension-extremally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1121 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic7 _ _ fact1110 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1122 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact1123 : LindelofSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := (CofiniteTopology ℝ)))
theorem fact1124 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1125 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic8 _ _ fact1124 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℝ)))
theorem fact1126 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h2004 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h2004
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact1127 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact1126 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1128 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic8 _ _ fact1127 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1129 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2008 : Nonempty (CofiniteTopology ℝ) := condition1115
  propLogic24 _ («conditional_rule.open-extension-not-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact1130 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℝ)))
theorem fact1131 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact1132 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2015 : Nonempty (CofiniteTopology ℝ) := condition1115
  propLogic24 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (CofiniteTopology ℝ)))
theorem fact1133 : ¬(RegularSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2018 : Nonempty (CofiniteTopology ℝ) := condition1115
  propLogic24 _ («conditional_rule.open-extension-not-regular» (X := (CofiniteTopology ℝ)))
theorem fact1134 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact1110 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1135 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic7 _ _ fact1134 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact1136 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic8 _ _ fact1105 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℝ)))
theorem fact1137 : SeqCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := (CofiniteTopology ℝ)))
theorem fact1138 : SigmaCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := (CofiniteTopology ℝ)))
theorem fact1139 : T0Space (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact1107 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact1140 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic8 _ _ fact1139 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact1141 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2035 : Nonempty (CofiniteTopology ℝ) := condition1115
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact1142 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2038 : Nonempty (CofiniteTopology ℝ) := condition1115
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact1143 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2041 : Nonempty (CofiniteTopology ℝ) := condition1115
  propLogic24 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (CofiniteTopology ℝ)))
theorem fact1144 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2044 : Nonempty (CofiniteTopology ℝ) := condition1115
  propLogic24 _ («conditional_rule.open-extension-not-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact1145 : ¬(T25Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2047 : Nonempty (CofiniteTopology ℝ) := condition1115
  propLogic24 _ («conditional_rule.open-extension-not-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact1146 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact1147 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h2052 : Nonempty (CofiniteTopology ℝ) := condition1115
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact1148 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem fact1149 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic7 _ _ fact1148 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1150 : Nonempty TopologyByExample.ConeLexicographicSquare := by
  have h2057 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  exact h2057
theorem fact1151 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2058 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1150
  propLogic24 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1152 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1153 : FirstCountableTopology TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology
theorem fact1154 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic8 _ _ fact1153 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1155 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1156 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1157 : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem fact1158 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic8 _ _ fact1157 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1159 : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact1160 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic7 _ _ fact1159 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1161 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2073 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1150
  propLogic24 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1162 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1163 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1164 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2080 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1150
  propLogic24 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1165 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2083 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1150
  propLogic24 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1166 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_separableSpace
theorem fact1167 : ¬(SecondCountableTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1166 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1168 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic7 _ _ fact1167 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1169 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  propLogic7 _ _ fact1166 («conditional_rule.open-extension-separable» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1170 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1171 : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem fact1172 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1171 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1173 : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogic4 _ _ fact1172 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1174 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic8 _ _ fact1173 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1175 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2100 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1150
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1176 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2103 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1150
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1177 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h2106 : Nonempty TopologyByExample.ConeLexicographicSquare := condition1150
  propLogic24 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1178 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1179 : PerfectlyNormalSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1180 : CompletelyNormalSpace TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1179 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1181 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic8 _ _ fact1180 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.CountableBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1182 : Nonempty TopologyByExample.CountableBouquet := by
  have h2115 : Nonempty TopologyByExample.CountableBouquet := inferInstance
  exact h2115
theorem fact1183 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2116 : Nonempty TopologyByExample.CountableBouquet := condition1182
  propLogic24 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1184 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1185 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1186 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) := TopologyByExample.CountableBouquet.not_firstCountableTopology
theorem fact1187 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic7 _ _ fact1186 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1188 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.CountableBouquet)))
theorem fact1189 : LindelofSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-lindelof» (X := (TopologyByExample.CountableBouquet)))
theorem fact1190 : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.cwComplexSpace
theorem fact1191 : LocallyConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1190 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1192 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic8 _ _ fact1191 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1193 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet := TopologyByExample.CountableBouquet.locallyArcConnectedSpace
theorem fact1194 : LocallyPathConnectedSpace TopologyByExample.CountableBouquet :=
  propLogic3 _ _ fact1193 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1195 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic8 _ _ fact1194 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1196 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2137 : Nonempty TopologyByExample.CountableBouquet := condition1182
  propLogic24 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1197 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1198 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1199 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2144 : Nonempty TopologyByExample.CountableBouquet := condition1182
  propLogic24 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.CountableBouquet)))
theorem fact1200 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2147 : Nonempty TopologyByExample.CountableBouquet := condition1182
  propLogic24 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.CountableBouquet)))
theorem fact1201 : ¬(SecondCountableTopology TopologyByExample.CountableBouquet) :=
  propLogic0 _ _ fact1186 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1202 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  propLogic7 _ _ fact1201 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1203 : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet := inferInstance
theorem fact1204 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic8 _ _ fact1203 («conditional_rule.open-extension-separable» (X := (TopologyByExample.CountableBouquet)))
theorem fact1205 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1206 : SigmaCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-sigma-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1207 : T1Space TopologyByExample.CountableBouquet := inferInstance
theorem fact1208 : T0Space TopologyByExample.CountableBouquet :=
  propLogic4 _ _ fact1207 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1209 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic8 _ _ fact1208 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CountableBouquet)))
theorem fact1210 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2164 : Nonempty TopologyByExample.CountableBouquet := condition1182
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CountableBouquet)))
theorem fact1211 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2167 : Nonempty TopologyByExample.CountableBouquet := condition1182
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CountableBouquet)))
theorem fact1212 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2170 : Nonempty TopologyByExample.CountableBouquet := condition1182
  propLogic24 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.CountableBouquet)))
theorem fact1213 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2173 : Nonempty TopologyByExample.CountableBouquet := condition1182
  propLogic24 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.CountableBouquet)))
theorem fact1214 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2176 : Nonempty TopologyByExample.CountableBouquet := condition1182
  propLogic24 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.CountableBouquet)))
theorem fact1215 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.CountableBouquet)))
theorem fact1216 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CountableBouquet))) :=
  have _h2181 : Nonempty TopologyByExample.CountableBouquet := condition1182
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CountableBouquet)))
theorem fact1217 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1218 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1219 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact1220 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact1221 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic44 _ _ _ fact1219 fact1220 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1222 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact1223 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1222 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1224 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ _ fact1221 fact1223 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1225 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1224 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1226 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic28 _ _ fact1225 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1227 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1228 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact1229 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact1228 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1230 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic22 _ _ fact1229 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1231 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact1232 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic50 _ _ _ fact1231 fact1220 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1233 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic9 _ _ _ fact1232 fact1223 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1234 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic28 _ _ fact1233 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1235 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1236 : TopologicalSpace.SeparableSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic3 _ _ fact1231 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1237 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic22 _ _ fact1236 («conditional_rule.open-extension-separable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1238 : SeqCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-sequentially-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1239 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact1220 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1240 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic22 _ _ fact1239 («conditional_rule.open-extension-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1241 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1242 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1243 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact1244 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact1245 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1244 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1246 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic32 _ _ _ fact1243 fact1245 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1247 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact1248 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1249 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1250 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact1251 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1250 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1252 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1249 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1253 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ _ fact1251 fact1252 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1254 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact1253 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1255 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1256 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1255 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1257 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1256 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1258 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1248 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1259 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1258 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1260 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact1261 : ¬(DiscreteTopology TopologyByExample.PosetTwoZeros) :=
  propLogic45 _ _ _ fact1248 fact1260 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1262 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1242 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1263 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1243 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1264 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2250 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2250
theorem fact1265 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h2251 : Nonempty TopologyByExample.PosetTwoZeros := condition1264
  propLogic44 _ _ _ fact1248 fact1263 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1266 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1247 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1267 : LindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1250 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1268 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1255 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1269 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1242 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1270 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact1252 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1271 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1272 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic50 _ _ _ fact1271 fact1256 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1273 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact1272 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1274 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic50 _ _ _ fact1250 fact1262 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1275 : TopologicalSpace.SeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1250 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1276 : SeqCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic50 _ _ _ fact1248 fact1243 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1277 : SigmaCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1248 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1278 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic90 _ _ _ _ fact1250 fact1271 fact1252 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1279 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1266 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1280 : ¬(TotallyDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ _ fact1268 fact1261 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1281 : ¬(TotallySeparatedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1279 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1282 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1279 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1283 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact1248 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1284 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic20 _ _ _ fact1268 fact1252 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1285 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1286 : Nonempty Circle := by
  have h2290 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h2290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1287 : Nonempty TopologyByExample.LongLine := by
  have h2292 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h2292
theorem fact1288 : ¬(CompactSpace ((Circle) × (TopologyByExample.LongLine))) :=
  have _h2291 : Nonempty Circle := condition1286
  have _h2293 : Nonempty TopologyByExample.LongLine := condition1287
  propLogic77 _ _ _ fact1285 («conditional_rule.product-compact» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1289 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact1290 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact1291 : T2Space Circle :=
  propLogic3 _ _ fact1290 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact1292 : T1Space Circle :=
  propLogic4 _ _ fact1291 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact1293 : FirstCountableTopology Circle :=
  propLogic4 _ _ fact1290 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact1294 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact1295 : ¬(DiscreteTopology Circle) :=
  propLogic1 _ _ fact1294 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact1296 : ¬(CompletelyNormalSpace ((Circle) × (TopologyByExample.LongLine))) :=
  propLogic137 _ _ _ _ _ _ _ _ _ fact1289 fact1292 fact1293 fact1295 («conditional_rule.product-first-countable-not-completely-normal» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1297 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact1298 : CompletelyRegularSpace Circle :=
  propLogic3 _ _ fact1297 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Circle)))
theorem fact1299 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1300 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2311 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h2310 : T2Space TopologyByExample.LongLine := propLogic3 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact1299 h2311
    exact h2310
theorem fact1301 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact1302 : RegularSpace TopologyByExample.LongLine :=
  propLogic15 _ _ _ fact1300 fact1301 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact1303 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic15 _ _ _ fact1302 fact1301 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact1304 : CompletelyRegularSpace ((Circle) × (TopologyByExample.LongLine)) :=
  propLogic15 _ _ _ fact1298 fact1303 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1305 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1306 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact1307 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1306 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact1308 : CountablyCompactSpace ((Circle) × (TopologyByExample.LongLine)) :=
  propLogic75 _ _ _ _ _ fact1305 fact1307 («conditional_rule.product-countably-compact-compact-factor» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1309 : TopologyByExample.CountablyParacompactSpace ((Circle) × (TopologyByExample.LongLine)) :=
  propLogic3 _ _ fact1308 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1310 : FirstCountableTopology TopologyByExample.LongLine := TopologyByExample.LongLine.instFirstCountableTopology
theorem fact1311 : FirstCountableTopology ((Circle) × (TopologyByExample.LongLine)) :=
  propLogic15 _ _ _ fact1293 fact1310 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1312 : ¬(LindelofSpace TopologyByExample.LongLine) :=
  propLogic21 _ _ _ fact1307 fact1285 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact1313 : ¬(LindelofSpace ((Circle) × (TopologyByExample.LongLine))) :=
  have _h2326 : Nonempty Circle := condition1286
  propLogic39 _ _ fact1312 («conditional_rule.product-lindelof-second-factor» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1314 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact1315 : LocallyConnectedSpace Circle :=
  propLogic3 _ _ fact1314 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact1316 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact1317 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1316 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact1318 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact1317 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact1319 : LocallyConnectedSpace ((Circle) × (TopologyByExample.LongLine)) :=
  propLogic15 _ _ _ fact1315 fact1318 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1320 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact1321 : LocallyPathConnectedSpace Circle :=
  propLogic3 _ _ fact1320 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact1322 : LocallyPathConnectedSpace ((Circle) × (TopologyByExample.LongLine)) :=
  propLogic15 _ _ _ fact1321 fact1317 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1323 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact1289 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact1324 : ¬(TopologicalSpace.MetrizableSpace ((Circle) × (TopologyByExample.LongLine))) :=
  have _h2343 : Nonempty Circle := condition1286
  have _h2344 : Nonempty TopologyByExample.LongLine := condition1287
  propLogic77 _ _ _ fact1323 («conditional_rule.product-metrizable» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1325 : RegularSpace Circle :=
  propLogic3 _ _ fact1290 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact1326 : TopologicalSpace.SeparableSpace Circle :=
  propLogic18 _ _ _ fact1314 fact1305 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact1327 : SecondCountableTopology Circle :=
  propLogic44 _ _ _ fact1290 fact1326 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1328 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2355 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2354 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic4 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact1299 h2355
    exact h2354
theorem fact1329 : NormalSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1328 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact1330 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact1307 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact1331 : NormalSpace ((Circle) × (TopologyByExample.LongLine)) :=
  propLogic78 _ _ _ _ _ _ _ _ _ _ _ fact1305 fact1325 fact1327 fact1329 fact1330 («conditional_rule.product-normal-compact-regular-second-countable» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1332 : ¬(PerfectlyNormalSpace ((Circle) × (TopologyByExample.LongLine))) :=
  have _h2361 : Nonempty Circle := condition1286
  propLogic39 _ _ fact1289 («conditional_rule.product-perfectly-normal-second-factor» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1333 : RegularSpace ((Circle) × (TopologyByExample.LongLine)) :=
  propLogic15 _ _ _ fact1325 fact1302 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1334 : ¬(∀ S : Set (Set TopologyByExample.LongLine), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongLine.not_countableChainCondition
theorem fact1335 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongLine) :=
  propLogic0 _ _ fact1334 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongLine)))
theorem fact1336 : ¬(SecondCountableTopology TopologyByExample.LongLine) :=
  propLogic1 _ _ fact1335 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongLine)))
theorem fact1337 : ¬(SecondCountableTopology ((Circle) × (TopologyByExample.LongLine))) :=
  have _h2370 : Nonempty Circle := condition1286
  propLogic39 _ _ fact1336 («conditional_rule.product-second-countable-second-factor» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1338 : ¬(TopologicalSpace.SeparableSpace ((Circle) × (TopologyByExample.LongLine))) :=
  have _h2373 : Nonempty Circle := condition1286
  propLogic39 _ _ fact1335 («conditional_rule.product-separable-second-factor» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1339 : SequentialSpace Circle :=
  propLogic3 _ _ fact1314 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Circle)))
theorem fact1340 : CountablyCompactSpace Circle :=
  propLogic3 _ _ fact1305 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact1341 : SeqCompactSpace Circle :=
  propLogic18 _ _ _ fact1339 fact1340 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)))
theorem fact1342 : SeqCompactSpace ((Circle) × (TopologyByExample.LongLine)) :=
  propLogic15 _ _ _ fact1341 fact1306 (fun _ _ ↦ «conditional_rule.product-sequentially-compact» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1343 : ¬(SigmaCompactSpace TopologyByExample.LongLine) :=
  propLogic0 _ _ fact1312 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongLine)))
theorem fact1344 : ¬(SigmaCompactSpace ((Circle) × (TopologyByExample.LongLine))) :=
  have _h2386 : Nonempty Circle := condition1286
  have _h2387 : Nonempty TopologyByExample.LongLine := condition1287
  propLogic77 _ _ _ fact1343 («conditional_rule.product-sigma-compact» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1345 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact1346 : T0Space Circle :=
  propLogic18 _ _ _ fact1326 fact1345 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact1347 : T1Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1300 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact1348 : T0Space TopologyByExample.LongLine :=
  propLogic4 _ _ fact1347 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact1349 : T0Space ((Circle) × (TopologyByExample.LongLine)) :=
  propLogic15 _ _ _ fact1346 fact1348 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1350 : T1Space ((Circle) × (TopologyByExample.LongLine)) :=
  propLogic15 _ _ _ fact1292 fact1347 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1351 : T2Space ((Circle) × (TopologyByExample.LongLine)) :=
  propLogic15 _ _ _ fact1291 fact1300 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1352 : TopologyByExample.SubmetrizableSpace Circle :=
  propLogic3 _ _ fact1290 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Circle)))
theorem fact1353 : TopologyByExample.FunctionallyHausdorffSpace Circle :=
  propLogic4 _ _ fact1352 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Circle)))
theorem fact1354 : T25Space Circle :=
  propLogic3 _ _ fact1353 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Circle)))
theorem fact1355 : T25Space TopologyByExample.LongLine :=
  propLogic18 _ _ _ fact1348 fact1302 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact1356 : T25Space ((Circle) × (TopologyByExample.LongLine)) :=
  propLogic15 _ _ _ fact1354 fact1355 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (Circle)) (Y := (TopologyByExample.LongLine)))
theorem fact1357 : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic25 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact1358 : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem fact1359 : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem fact1360 : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogic133 _ _ _ fact1358 fact1359 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1361 : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic39 _ _ fact1360 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1362 : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem fact1363 : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem fact1364 : CompletelyRegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic34 _ _ _ _ fact1362 fact1363 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact1365 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem fact1366 : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact1365 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1367 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact1366 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1368 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
theorem fact1369 : SigmaCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact1357 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1370 : LindelofSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4 _ _ fact1369 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1371 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem fact1372 : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic4 _ _ fact1371 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem fact1373 : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogic80 _ _ _ _ fact1362 fact1372 fact1363 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact1374 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogic133 _ _ _ fact1358 fact1359 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem fact1375 : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact1374 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
theorem fact1376 : ¬(LocallyConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic19 _ _ _ fact1373 fact1375 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1377 : ¬(LocallyConnectedSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic39 _ _ fact1376 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1378 : ¬(LocallyPathConnectedSpace TopologyByExample.RationalSequence) :=
  propLogic0 _ _ fact1376 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1379 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic39 _ _ fact1378 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.RationalSequence)))
theorem fact1380 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic0 _ _ fact1368 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1381 : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic34 _ _ _ _ fact1362 fact1363 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1382 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic39 _ _ fact1375 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem fact1383 : RegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic34 _ _ _ _ fact1362 fact1363 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact1384 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact1385 : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic22 _ _ fact1384 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem fact1386 : ¬(SecondCountableTopology (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic0 _ _ fact1368 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1387 : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic22 _ _ fact1358 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
theorem fact1388 : T0Space TopologyByExample.RationalSequence :=
  propLogic3 _ _ fact1384 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1389 : T0Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic22 _ _ fact1388 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.RationalSequence)))
theorem fact1390 : T1Space TopologyByExample.RationalSequence :=
  propLogic4 _ _ fact1362 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact1391 : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic22 _ _ fact1390 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
theorem fact1392 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic40 _ _ _ fact1362 fact1363 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
theorem fact1393 : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic50 _ _ _ fact1385 fact1391 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1394 : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic110 _ _ _ fact1373 fact1363 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact1395 : TotallySeparatedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic17 _ _ _ fact1394 fact1389 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1396 : T25Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic41 _ _ _ fact1362 fact1363 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.RationalSequence)))
theorem fact1397 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic3 _ _ fact1357 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact1398 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_less_than_continuum
theorem fact1399 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_continuum
theorem fact1400 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) :=
  propLogic30 _ _ _ fact1398 fact1399 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.StoneCechRemainder)) (h1 := h1) (h2 := h2))
theorem fact1401 : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1402 : ¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_completelyNormalSpace
theorem fact1403 : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1404 : CompletelyRegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1403 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1405 : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem fact1406 : CountablyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1401 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1407 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_scatteredSpace
theorem fact1408 : ¬(DiscreteTopology TopologyByExample.StoneCechRemainder) :=
  propLogic1 _ _ fact1407 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1409 : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1410 : T1Space TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1409 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1411 : ¬(FirstCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic27 _ _ _ _ fact1401 fact1410 fact1400 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1412 : SigmaCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1401 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1413 : LindelofSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1412 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1414 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 _ _ fact1402 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1415 : ¬(LocallyConnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic19 _ _ _ fact1403 fact1414 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1416 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem fact1417 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1416 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1418 : ¬(LocallyPathConnectedSpace TopologyByExample.StoneCechRemainder) :=
  propLogic9 _ _ _ fact1417 fact1408 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1419 : NormalSpace TopologyByExample.StoneCechRemainder :=
  propLogic44 _ _ _ fact1401 fact1409 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1420 : RegularSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1404 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1421 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogic0 _ _ fact1405 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1422 : ¬(SecondCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogic1 _ _ fact1421 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1423 : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem fact1424 : T0Space TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1410 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1425 : TotallySeparatedSpace TopologyByExample.StoneCechRemainder :=
  propLogic17 _ _ _ fact1403 fact1424 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1426 : TotallyDisconnectedSpace TopologyByExample.StoneCechRemainder :=
  propLogic4 _ _ fact1425 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1427 : T25Space TopologyByExample.StoneCechRemainder :=
  propLogic18 _ _ _ fact1424 fact1420 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1428 : WeaklyLocallyCompactSpace TopologyByExample.StoneCechRemainder :=
  propLogic3 _ _ fact1401 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact1429 : CompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.compactSpace
theorem fact1430 : CompactSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic86 _ _ _ fact1429 fact387 («conditional_rule.sum-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1431 : PreirreducibleSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.preirreducible
theorem fact1432 : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact1431 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1433 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.totallyPathDisconnected
theorem fact1434 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_biconnected
theorem fact1435 : ¬(Subsingleton TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact1434 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1436 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic29 _ _ _ fact1433 fact1435 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1437 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic0 _ _ fact1436 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1438 : ¬(NormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic32 _ _ _ fact1432 fact1437 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1439 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact1438 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1440 : ¬(CompletelyNormalSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact1439 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1441 : T1Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact1433 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1442 : T0Space TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact1441 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1443 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic6 _ _ _ fact1432 fact1435 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1444 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic19 _ _ _ fact1442 fact1443 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1445 : ¬(CompletelyRegularSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact1444 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1446 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := by
  have h2546 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := inferInstance
  exact h2546
theorem fact1447 : ¬(PreconnectedSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube))) :=
  have _h2547 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := condition1446
  have _h2548 : Nonempty TopologyByExample.ContinuumCube := condition401
  propLogic24 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1448 : CountablyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact1429 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1449 : CountablyCompactSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic86 _ _ _ fact1448 fact394 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1450 : ¬(SequentialSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
theorem fact1451 : ¬(FrechetUrysohnSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact1450 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1452 : ¬(FirstCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact1451 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1453 : ¬(FirstCountableTopology ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact1452 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1454 : SigmaCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact1429 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1455 : LindelofSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact1454 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1456 : LindelofSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic86 _ _ _ fact1455 fact404 («conditional_rule.sum-lindelof» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1457 : LocallyConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact1431 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1458 : LocallyConnectedSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic86 _ _ _ fact1457 fact407 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1459 : PreconnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic4 _ _ fact1432 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1460 : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic38 _ _ _ fact1459 fact1436 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1461 : ¬(LocallyPathConnectedSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact1460 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1462 : ¬(NormalSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact1438 («conditional_rule.sum-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1463 : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube))) :=
  have _h2579 : Nonempty TopologyByExample.CofiniteRightRayOmegaOnePlusOne := condition1446
  have _h2580 : Nonempty TopologyByExample.ContinuumCube := condition401
  propLogic24 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1464 : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic20 _ _ _ fact1448 fact1452 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1465 : ¬(PerfectlyNormalSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact1464 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1466 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) := TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_separable
theorem fact1467 : ¬(SecondCountableTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact1466 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1468 : ¬(IndiscreteTopology TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic1 _ _ fact1467 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1469 : ¬(RegularSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne) :=
  propLogic20 _ _ _ fact1431 fact1468 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1470 : ¬(RegularSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact1469 («conditional_rule.sum-regular» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1471 : ¬(SecondCountableTopology ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact1467 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1472 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact1466 («conditional_rule.sum-separable» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1473 : ¬(SeqCompactSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube))) :=
  propLogic77 _ _ _ fact396 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1474 : SigmaCompactSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic86 _ _ _ fact1454 fact403 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1475 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteRightRayOmegaOnePlusOne :=
  propLogic3 _ _ fact1429 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)))
theorem fact1476 : WeaklyLocallyCompactSpace ((TopologyByExample.CofiniteRightRayOmegaOnePlusOne) ⊕ (TopologyByExample.ContinuumCube)) :=
  propLogic86 _ _ _ fact1475 fact411 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.CofiniteRightRayOmegaOnePlusOne)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1477 : ¬(CompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact860 («conditional_rule.sum-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1478 : ¬(CompletelyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact1148 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1479 : ¬(CompletelyRegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact869 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1480 : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact1481 : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1480 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1482 : CountablyCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic86 _ _ _ fact1481 fact873 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1483 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1481 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1484 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic3 _ _ fact873 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem fact1485 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic86 _ _ _ fact1483 fact1484 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1486 : FirstCountableTopology TopologyByExample.LeftRay := TopologyByExample.LeftRay.instFirstCountableTopology
theorem fact1487 : FirstCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic86 _ _ _ fact1153 fact1486 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1488 : ¬(LindelofSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact858 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1489 : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem fact1490 : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogic4 _ _ fact1489 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem fact1491 : LocallyConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic86 _ _ _ fact1157 fact1490 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1492 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact1159 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1493 : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic0 _ _ fact1148 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1494 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic1 _ _ fact1493 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1495 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact1494 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1496 : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic44 _ _ _ fact1480 fact1171 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1497 : NormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic86 _ _ _ fact1496 fact884 («conditional_rule.sum-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1498 : ¬(PerfectlyNormalSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact1493 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1499 : ¬(RegularSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact868 («conditional_rule.sum-regular» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1500 : ¬(SecondCountableTopology ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact1167 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1501 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact1166 («conditional_rule.sum-separable» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1502 : FrechetUrysohnSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1153 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1503 : SequentialSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic3 _ _ fact1502 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1504 : SeqCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic18 _ _ _ fact1503 fact1481 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact1505 : SeqCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic86 _ _ _ fact1504 fact872 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1506 : ¬(SigmaCompactSpace ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact859 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1507 : T0Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic86 _ _ _ fact1173 fact865 («conditional_rule.sum-t0» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1508 : ¬(T1Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact866 («conditional_rule.sum-t1» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1509 : ¬(T2Space TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact866 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LeftRay)))
theorem fact1510 : ¬(T2Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact1509 («conditional_rule.sum-t2» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1511 : ¬(T25Space TopologyByExample.LeftRay) :=
  propLogic0 _ _ fact1509 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LeftRay)))
theorem fact1512 : ¬(T25Space ((TopologyByExample.ConeLexicographicSquare) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact1511 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)) (Y := (TopologyByExample.LeftRay)))
theorem fact1513 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic86 _ _ _ fact395 fact1484 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1514 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic86 _ _ _ fact407 fact1490 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1515 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic86 _ _ _ fact406 fact1489 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1516 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic79 _ _ _ fact409 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1517 : T0Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)) :=
  propLogic86 _ _ _ fact415 fact865 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1518 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact866 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1519 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact1509 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1520 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic77 _ _ _ fact1511 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LeftRay)))
theorem fact1521 : ¬(CompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact860 («conditional_rule.sum-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1522 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic87 _ _ _ fact1521 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1523 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic88 _ _ _ fact388 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1524 : ¬(CompletelyRegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact869 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1525 : ¬(CompletelyRegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic87 _ _ _ fact1524 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1526 : CountablyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact1527 : CountablyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic86 _ _ _ fact873 fact1526 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1528 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic89 _ _ _ fact394 fact1527 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1529 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-countably-paracompact» (X := (CofiniteTopology ℕ)))
theorem fact1530 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic86 _ _ _ fact1484 fact1529 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1531 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic89 _ _ _ fact395 fact1530 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1532 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic88 _ _ _ fact400 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1533 : ¬(LindelofSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact858 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1534 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic87 _ _ _ fact1533 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1535 : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact1536 : LocallyConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact1535 («conditional_rule.open-extension-locally-connected» (X := (CofiniteTopology ℕ)))
theorem fact1537 : LocallyConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic86 _ _ _ fact1490 fact1536 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1538 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic89 _ _ _ fact407 fact1537 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1539 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h2728 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2728
  (by
    let X := ℕ
    let h_infinite := h2728
    exact (inferInstance))
theorem fact1540 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h2730 : Countable ℕ := inferInstance
  let : Countable ℕ := h2730
  have h2731 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2731
  (by
    let X := ℕ
    let h_countable := h2730
    let h_infinite := h2731
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1541 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic38 _ _ _ fact1539 fact1540 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1542 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic7 _ _ fact1541 («conditional_rule.open-extension-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1543 : ¬(LocallyPathConnectedSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic77 _ _ _ fact1542 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1544 : ¬(LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic87 _ _ _ fact1543 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1545 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic88 _ _ _ fact409 («conditional_rule.sum-metrizable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1546 : NormalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-normal» (X := (CofiniteTopology ℕ)))
theorem fact1547 : NormalSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic86 _ _ _ fact884 fact1546 («conditional_rule.sum-normal» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1548 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic89 _ _ _ fact410 fact1547 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1549 : ¬(PerfectlyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic88 _ _ _ fact408 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1550 : ¬(RegularSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact868 («conditional_rule.sum-regular» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1551 : ¬(RegularSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic87 _ _ _ fact1550 («conditional_rule.sum-regular» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1552 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic88 _ _ _ fact413 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1553 : TopologicalSpace.SeparableSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem fact1554 : TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact1553 («conditional_rule.open-extension-separable» (X := (CofiniteTopology ℕ)))
theorem fact1555 : TopologicalSpace.SeparableSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic86 _ _ _ fact891 fact1554 («conditional_rule.sum-separable» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1556 : TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic89 _ _ _ fact414 fact1555 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1557 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic88 _ _ _ fact396 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1558 : ¬(SigmaCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact859 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1559 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic87 _ _ _ fact1558 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1560 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1561 : T0Space (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact1560 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1562 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic8 _ _ fact1561 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact1563 : T0Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic86 _ _ _ fact865 fact1562 («conditional_rule.sum-t0» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1564 : T0Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic89 _ _ _ fact415 fact1563 («conditional_rule.sum-t0» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1565 : ¬(T1Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact866 («conditional_rule.sum-t1» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1566 : ¬(T1Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic87 _ _ _ fact1565 («conditional_rule.sum-t1» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1567 : ¬(T2Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact1509 («conditional_rule.sum-t2» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1568 : ¬(T2Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic87 _ _ _ fact1567 («conditional_rule.sum-t2» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1569 : ¬(T25Space ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic79 _ _ _ fact1511 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1570 : ¬(T25Space ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) :=
  propLogic87 _ _ _ fact1569 («conditional_rule.sum-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1571 : WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1572 : WeaklyLocallyCompactSpace ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic86 _ _ _ fact900 fact1571 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.LeftRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
theorem fact1573 : WeaklyLocallyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) :=
  propLogic89 _ _ _ fact411 fact1572 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)) (Y := ((TopologyByExample.LeftRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))))
theorem fact1574 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1575 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h2795 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h2794 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic3 (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact1574 h2795
    exact h2794
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1576 : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h2796 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h2793 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogic4 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact1575 h2796
    exact h2793
theorem fact1577 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact1578 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact1577 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact1579 : CompletelyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic86 _ _ _ fact1576 fact1578 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1580 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h2804 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h2803 : CompactSpace TopologyByExample.DoubleArrow := propLogic4 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact1574 h2804
    exact h2803
theorem fact1581 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact1582 : T2Space TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact1581 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem fact1583 : TopologyByExample.RealcompactSpace TopologyByExample.DoubleArrow :=
  propLogic44 _ _ _ fact1580 fact1582 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1584 : CompletelyRegularSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact1583 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact1585 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact1577 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact1586 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact1587 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic18 _ _ _ fact1585 fact1586 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact1588 : CompletelyRegularSpace TopologyByExample.MetricFan :=
  propLogic4 _ _ fact1587 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MetricFan)))
theorem fact1589 : CompletelyRegularSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic86 _ _ _ fact1584 fact1588 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.MetricFan)))
theorem fact1590 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem fact1591 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic4 _ _ fact1586 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact1592 : FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic86 _ _ _ fact1590 fact1591 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.MetricFan)))
theorem fact1593 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
theorem fact1594 : LindelofSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact1593 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem fact1595 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact1596 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact1595 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
theorem fact1597 : LindelofSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic86 _ _ _ fact1594 fact1596 («conditional_rule.sum-lindelof» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.MetricFan)))
theorem fact1598 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact1581 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact1599 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem fact1600 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem fact1601 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic19 _ _ _ fact1599 fact1600 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1602 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic1 _ _ fact1601 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem fact1603 : ¬(LocallyConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic51 _ _ _ fact1598 fact1602 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact1604 : ¬(LocallyConnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic79 _ _ _ fact1603 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.MetricFan)))
theorem fact1605 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact1598 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem fact1606 : ¬(LocallyPathConnectedSpace TopologyByExample.DoubleArrow) :=
  propLogic9 _ _ _ fact1605 fact1602 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
theorem fact1607 : ¬(LocallyPathConnectedSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic79 _ _ _ fact1606 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.MetricFan)))
theorem fact1608 : NormalSpace TopologyByExample.DoubleArrow :=
  propLogic44 _ _ _ fact1580 fact1582 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem fact1609 : NormalSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact1578 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MetricFan)))
theorem fact1610 : NormalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic86 _ _ _ fact1608 fact1609 («conditional_rule.sum-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1611 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h2851 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h2850 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogic126 (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact1580 fact1575 fact1590 h2851
    exact h2850
theorem fact1612 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic4 _ _ fact1599 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem fact1613 : T1Space TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact1582 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact1614 : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogic138 _ _ _ _ _ fact1611 fact1612 fact1608 fact1613 (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact1615 : PerfectlyNormalSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact1586 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MetricFan)))
theorem fact1616 : PerfectlyNormalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic86 _ _ _ fact1614 fact1615 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.MetricFan)))
theorem fact1617 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact1580 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1618 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic15 _ _ _ fact1582 fact1617 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
theorem fact1619 : RegularSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact1586 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.MetricFan)))
theorem fact1620 : RegularSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic86 _ _ _ fact1618 fact1619 («conditional_rule.sum-regular» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.MetricFan)))
theorem fact1621 : ¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic79 _ _ _ fact1600 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.MetricFan)))
theorem fact1622 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact1595 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact1623 : TopologicalSpace.SeparableSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic86 _ _ _ fact1599 fact1622 («conditional_rule.sum-separable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.MetricFan)))
theorem fact1624 : SigmaCompactSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact1580 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact1625 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact1595 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact1626 : SigmaCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic86 _ _ _ fact1624 fact1625 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.MetricFan)))
theorem fact1627 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact1628 : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic77 _ _ _ fact1627 («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.MetricFan)))
theorem fact1629 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic80 _ _ _ _ fact1582 fact1598 fact1617 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem fact1630 : ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic86 _ _ _ fact1629 fact1587 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.MetricFan)))
theorem fact1631 : ¬(CompactSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space) := TopologyByExample.Spaces.TopologistsSineCurveChain.not_compact
theorem fact1632 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space := inferInstance
theorem fact1633 : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic3 _ _ fact1632 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1634 : PerfectlyNormalSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic3 _ _ fact1633 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1635 : CompletelyNormalSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic4 _ _ fact1634 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1636 : RegularSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic3 _ _ fact1633 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1637 : LocallyCompactSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space := inferInstance
theorem fact1638 : WeaklyLocallyCompactSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic3 _ _ fact1637 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1639 : CompletelyRegularSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic15 _ _ _ fact1636 fact1638 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1640 : TopologyByExample.FixedPointProperty TopologyByExample.Spaces.TopologistsSineCurveChain.Space := TopologyByExample.Spaces.TopologistsSineCurveChain.fixedPoint
theorem fact1641 : PreconnectedSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic4 _ _ fact1640 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1642 : ParacompactSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic3 _ _ fact1633 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1643 : ¬(CountablyCompactSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space) :=
  propLogic9 _ _ _ fact1642 fact1631 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1644 : FirstCountableTopology TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic4 _ _ fact1633 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1645 : TopologyByExample.SubmetrizableSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic3 _ _ fact1633 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1646 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic4 _ _ fact1645 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1647 : T2Space TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic3 _ _ fact1633 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1648 : T1Space TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic4 _ _ fact1647 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1649 : Nonempty TopologyByExample.Spaces.TopologistsSineCurveChain.Space := by
  have h2915 : Nonempty TopologyByExample.Spaces.TopologistsSineCurveChain.Space := by nonempty_of_literal (TopologyByExample.Spaces.TopologistsSineCurveChain.not_compact)
  exact h2915
theorem fact1650 : TopologyByExample.HasClosedPoint TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  have _h2916 : Nonempty TopologyByExample.Spaces.TopologistsSineCurveChain.Space := condition1649
  propLogic4 _ _ fact1648 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1651 : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space := TopologyByExample.Spaces.TopologistsSineCurveChain.separableSpace
theorem fact1652 : SecondCountableTopology TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic44 _ _ _ fact1633 fact1651 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1653 : LindelofSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic4 _ _ fact1652 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1654 : ¬(LocallyConnectedSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space) :=
  propLogic139 _ _ _ _ _ _ fact1632 fact1651 fact1637 fact1631 fact1640 (fun _ _ _ _ h5 ↦ «conditional_rule.polish-locally-compact-locally-connected-noncompact-implies-not-fpp» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)) (h5 := h5))
theorem fact1655 : ¬(LocallyPathConnectedSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space) :=
  propLogic0 _ _ fact1654 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1656 : NormalSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic15 _ _ _ fact1642 fact1647 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1657 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space) := TopologyByExample.Spaces.TopologistsSineCurveChain.not_pathPreconnectedSpace
theorem fact1658 : ¬(SeqCompactSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space) :=
  propLogic5 _ _ _ fact1633 fact1631 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1659 : SigmaCompactSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic80 _ _ _ _ fact1641 fact1637 fact1633 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1660 : T0Space TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic4 _ _ fact1648 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1661 : T25Space TopologyByExample.Spaces.TopologistsSineCurveChain.Space :=
  propLogic3 _ _ fact1646 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Spaces.TopologistsSineCurveChain.Space)))
theorem fact1662 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic10 _ _ fact72 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.Appert)))
theorem fact1663 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic8 _ _ fact83 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem fact1664 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic4 _ _ fact1663 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.Appert))))
theorem fact1665 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic91 _ _ fact79 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact1666 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic25 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.Appert)))
theorem fact1667 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic4 _ _ fact1666 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.Appert))))
theorem fact1668 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic7 _ _ fact82 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.Appert)))
theorem fact1669 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic25 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.Appert)))
theorem fact1670 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic8 _ _ fact81 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.Appert)))
theorem fact1671 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic10 _ _ fact91 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.Appert)))
theorem fact1672 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic93 _ _ _ fact74 fact84 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem fact1673 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic3 _ _ fact95 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.Appert)))
theorem fact1674 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic7 _ _ fact99 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.Appert)))
theorem fact1675 : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic8 _ _ fact76 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact1676 : T0Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic91 _ _ fact100 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.Appert)))
theorem fact1677 : T1Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic91 _ _ fact65 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.Appert)))
theorem fact1678 : T2Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic3 _ _ fact64 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.Appert)))
theorem fact1679 : T25Space (TopologyByExample.UniformCone (TopologyByExample.Appert)) :=
  propLogic91 _ _ fact101 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.Appert)))
theorem fact1680 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.Appert))) :=
  propLogic92 _ _ fact72 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact1681 : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem fact1682 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact1681 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1683 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic10 _ _ fact1682 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1684 : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1685 : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1684 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1686 : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic8 _ _ fact1685 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1687 : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact1686 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1688 : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1684 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1689 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1684 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1690 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic15 _ _ _ fact1688 fact1689 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1691 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact1692 : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1691 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1693 : R0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1692 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1694 : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic15 _ _ _ fact1690 fact1693 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1695 : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic91 _ _ fact1694 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1696 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1697 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4 _ _ fact1696 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1698 : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem fact1699 : LindelofSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1698 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1700 : ¬(CountablyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic9 _ _ _ fact1699 fact1682 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1701 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic7 _ _ fact1700 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1702 : FirstCountableTopology TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1698 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1703 : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic8 _ _ fact1702 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1704 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic25 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1705 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic8 _ _ fact1699 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1706 : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem fact1707 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic3 _ _ fact1706 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1708 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic6 _ _ _ fact1698 fact1681 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1709 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogic1 _ _ fact1708 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1710 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic9 _ _ _ fact1691 fact1709 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1711 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic10 _ _ fact1710 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1712 : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1684 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1713 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic3 _ _ fact1712 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1714 : T2Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic3 _ _ fact1689 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1715 : SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic3 _ _ fact1698 (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1716 : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic140 _ _ _ _ fact1713 fact1714 fact1715 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem fact1717 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1685 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1718 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic93 _ _ _ fact1690 fact1717 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1719 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1698 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1720 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic8 _ _ fact1719 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1721 : ¬(SeqCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic5 _ _ _ fact1684 fact1682 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1722 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic7 _ _ fact1721 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1723 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic7 _ _ fact1681 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1724 : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1692 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1725 : T0Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic91 _ _ fact1724 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1726 : T1Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic91 _ _ fact1692 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1727 : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1684 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1728 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic4 _ _ fact1727 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1729 : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic3 _ _ fact1728 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1730 : T25Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic91 _ _ fact1729 («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1731 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogic92 _ _ fact1682 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact1732 : TopologyByExample.KCSquare (TopologyByExample.CocountableTopology ℝ) :=
  propLogic17 _ _ _ fact592 fact613 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1733 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic32 _ _ _ fact1732 fact617 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1734 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic10 _ _ fact1733 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1735 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic10 _ _ fact600 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1736 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic25 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1737 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic4 _ _ fact1736 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))))
theorem fact1738 : LindelofSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
theorem fact1739 : ¬(CountablyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic9 _ _ _ fact1738 fact1733 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1740 : ¬(CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic7 _ _ fact1739 («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1741 : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic7 _ _ fact618 («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1742 : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic8 _ _ fact1738 («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1743 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic3 _ _ fact620 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1744 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic10 _ _ fact628 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1745 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic10 _ _ fact599 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1746 : ¬(PerfectlyNormalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact600 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1747 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic7 _ _ fact1746 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1748 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact639 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1749 : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic10 _ _ fact1748 («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1750 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic7 _ _ fact639 («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1751 : ¬(Finite (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact626 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1752 : ¬(SeqCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic20 _ _ _ fact613 fact1751 (fun _ _ ↦ «conditional_rule.anticompact-sequentially-compact-implies-finite» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1753 : ¬(SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic7 _ _ fact1752 («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1754 : ¬(Countable (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ fact639 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1755 : ¬(SigmaCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic20 _ _ _ fact613 fact1754 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1756 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic7 _ _ fact1755 («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1757 : T0Space (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic91 _ _ fact603 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1758 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.CocountableTopology ℝ))) :=
  propLogic92 _ _ fact1733 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact1759 : ¬(CompactSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine)))) :=
  propLogic10 _ _ fact1288 («conditional_rule.uniform-cone-compact-reflection» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1760 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine)))) :=
  propLogic10 _ _ fact1296 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1761 : CompletelyRegularSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine))) :=
  propLogic91 _ _ fact1304 («conditional_rule.uniform-cone-completely-regular» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1762 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine))) :=
  propLogic25 _ («conditional_rule.uniform-cone-path-connected» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1763 : PreconnectedSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine))) :=
  propLogic4 _ _ fact1762 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine)))))
theorem fact1764 : CountablyCompactSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine))) :=
  propLogic8 _ _ fact1308 («conditional_rule.uniform-cone-countably-compact» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1765 : FirstCountableTopology (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine))) :=
  propLogic8 _ _ fact1311 («conditional_rule.uniform-cone-first-countable» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1766 : ¬(LindelofSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1313 («conditional_rule.uniform-cone-lindelof» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1767 : LocallyConnectedSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1319 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1768 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine))) :=
  propLogic12 _ _ fact1322 («conditional_rule.uniform-cone-locally-path-connected» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1769 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine)))) :=
  propLogic10 _ _ fact1324 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1770 : NormalSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine))) :=
  propLogic93 _ _ _ fact1331 fact1309 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1771 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1332 («conditional_rule.uniform-cone-perfectly-normal» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1772 : RegularSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1333 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1773 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine)))) :=
  propLogic10 _ _ fact1337 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1774 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1338 («conditional_rule.uniform-cone-separable» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1775 : SeqCompactSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine))) :=
  propLogic8 _ _ fact1342 («conditional_rule.uniform-cone-sequentially-compact» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1776 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine)))) :=
  propLogic7 _ _ fact1344 («conditional_rule.uniform-cone-sigma-compact» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1777 : T0Space (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine))) :=
  propLogic91 _ _ fact1349 («conditional_rule.uniform-cone-t0» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1778 : T1Space (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine))) :=
  propLogic91 _ _ fact1350 («conditional_rule.uniform-cone-t1» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1779 : T2Space (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine))) :=
  propLogic3 _ _ fact1351 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1780 : T25Space (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine))) :=
  propLogic91 _ _ fact1356 («conditional_rule.uniform-cone-urysohn» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1781 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((Circle) × (TopologyByExample.LongLine)))) :=
  propLogic92 _ _ fact1288 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((Circle) × (TopologyByExample.LongLine))))
theorem fact1782 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1783 : Nonempty TopologyByExample.LongRay := by
  have h3168 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h3168
theorem fact1784 : ¬(CompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3169 : Nonempty TopologyByExample.LongRay := condition1783
  have _h3170 : Nonempty TopologyByExample.ContinuumCube := condition401
  propLogic55 _ _ _ fact1782 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1785 : ¬(CompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic77 _ _ _ fact1784 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1786 : ¬(CompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic10 _ _ fact1785 («conditional_rule.uniform-cone-compact-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1787 : ¬(NormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_normalSpace_longRay
theorem fact1788 : ¬(CompletelyNormalSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic1 _ _ fact1787 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1789 : ¬(CompletelyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic77 _ _ _ fact1788 («conditional_rule.sum-completely-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1790 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic10 _ _ fact1789 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1791 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1792 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h3184 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h3183 : T2Space TopologyByExample.LongRay := propLogic3 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact1791 h3184
    exact h3183
theorem fact1793 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact1794 : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic34 _ _ _ _ fact1792 fact1793 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact1795 : RegularSpace TopologyByExample.LongRay :=
  propLogic15 _ _ _ fact1792 fact1793 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact1796 : CompletelyRegularSpace TopologyByExample.LongRay :=
  propLogic15 _ _ _ fact1795 fact1793 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongRay)))
theorem fact1797 : CompletelyRegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact1796 fact391 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1798 : CompletelyRegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic86 _ _ _ fact1794 fact1797 («conditional_rule.sum-completely-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1799 : CompletelyRegularSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic91 _ _ fact1798 («conditional_rule.uniform-cone-completely-regular» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1800 : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic25 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem fact1801 : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic3 _ _ fact1800 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1802 : CountablyCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_longRay
theorem fact1803 : CountablyCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic86 _ _ _ fact1801 fact1802 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1804 : CountablyCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic8 _ _ fact1803 («conditional_rule.uniform-cone-countably-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1805 : T1Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact1792 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact1806 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact1807 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact1806 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact1808 : ¬(LindelofSpace TopologyByExample.LongRay) :=
  propLogic21 _ _ _ fact1807 fact1782 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact1809 : ¬(FirstCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic36 _ _ _ fact1805 fact1808 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.LongRay)))
theorem fact1810 : ¬(FirstCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact1809 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1811 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1810 («conditional_rule.uniform-cone-first-countable» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1812 : ¬(LindelofSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3217 : Nonempty TopologyByExample.ContinuumCube := condition401
  propLogic10 _ _ fact1808 («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1813 : ¬(LindelofSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic77 _ _ _ fact1812 («conditional_rule.sum-lindelof» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1814 : ¬(LindelofSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1813 («conditional_rule.uniform-cone-lindelof» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1815 : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
theorem fact1816 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact1817 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact1816 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact1818 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic35 _ _ _ fact1782 fact1817 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1819 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h3228 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h3223 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogic18 (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) fact1815 fact1818 h3228
    exact h3223
theorem fact1820 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact1821 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact1820 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact1822 : LocallyConnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact1821 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongRay)))
theorem fact1823 : LocallyConnectedSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact1822 fact407 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1824 : LocallyConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic86 _ _ _ fact1819 fact1823 («conditional_rule.sum-locally-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1825 : LocallyConnectedSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact1824 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1826 : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem fact1827 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic38 _ _ _ fact1818 fact1826 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1828 : ¬(LocallyPathConnectedSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact1827 («conditional_rule.sum-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1829 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic10 _ _ fact1828 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1830 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact1831 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic39 _ _ fact1830 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact1832 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic1 _ _ fact1831 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact1833 : ¬(TopologicalSpace.MetrizableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact1832 («conditional_rule.sum-metrizable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1834 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic10 _ _ fact1833 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1835 : ¬(NormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic77 _ _ _ fact1787 («conditional_rule.sum-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1836 : ¬(NormalSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic10 _ _ fact1835 («conditional_rule.uniform-cone-normal-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1837 : ¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact1831 («conditional_rule.sum-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1838 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1837 («conditional_rule.uniform-cone-perfectly-normal» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1839 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic34 _ _ _ _ fact1792 fact1793 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem fact1840 : RegularSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact1795 fact412 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1841 : RegularSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic86 _ _ _ fact1839 fact1840 («conditional_rule.sum-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1842 : RegularSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact1841 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1843 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact1844 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact1843 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact1845 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact1844 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1846 : ¬(SecondCountableTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogic39 _ _ fact1845 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.LongRay)))
theorem fact1847 : ¬(SecondCountableTopology ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact1846 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1848 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic10 _ _ fact1847 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1849 : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic28 _ _ fact1844 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.LongRay)))
theorem fact1850 : ¬(TopologicalSpace.SeparableSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic79 _ _ _ fact1849 («conditional_rule.sum-separable» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1851 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1850 («conditional_rule.uniform-cone-separable» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1852 : ¬(SeqCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) := TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.LongRay
theorem fact1853 : ¬(SeqCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic77 _ _ _ fact1852 («conditional_rule.sum-sequentially-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1854 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1853 («conditional_rule.uniform-cone-sequentially-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1855 : ¬(SigmaCompactSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact1808 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LongRay)))
theorem fact1856 : ¬(SigmaCompactSpace (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  have _h3292 : Nonempty TopologyByExample.LongRay := condition1783
  have _h3293 : Nonempty TopologyByExample.ContinuumCube := condition401
  propLogic55 _ _ _ fact1855 («conditional_rule.product-sigma-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1857 : ¬(SigmaCompactSpace ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic77 _ _ _ fact1856 («conditional_rule.sum-sigma-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1858 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic7 _ _ fact1857 («conditional_rule.uniform-cone-sigma-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1859 : T0Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact1805 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact1860 : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogic22 _ _ fact1859 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem fact1861 : T0Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact1859 fact415 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1862 : T0Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic86 _ _ _ fact1860 fact1861 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1863 : T0Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic91 _ _ fact1862 («conditional_rule.uniform-cone-t0» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1864 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogic22 _ _ fact1805 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact1865 : T1Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact1805 fact399 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1866 : T1Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic86 _ _ _ fact1864 fact1865 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1867 : T1Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic91 _ _ fact1866 («conditional_rule.uniform-cone-t1» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1868 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogic40 _ _ _ fact1792 fact1793 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem fact1869 : T2Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact1792 fact389 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1870 : T2Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic86 _ _ _ fact1868 fact1869 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1871 : T2Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic3 _ _ fact1870 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1872 : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic41 _ _ _ fact1792 fact1793 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1873 : T25Space TopologyByExample.LongRay :=
  propLogic18 _ _ _ fact1859 fact1795 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact1874 : T25Space (TopologyByExample.LongRay × TopologyByExample.ContinuumCube) :=
  propLogic18 _ _ _ fact1873 fact418 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.ContinuumCube)))
theorem fact1875 : T25Space ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)) :=
  propLogic86 _ _ _ fact1872 fact1874 («conditional_rule.sum-urysohn» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))
theorem fact1876 : T25Space (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))) :=
  propLogic91 _ _ fact1875 («conditional_rule.uniform-cone-urysohn» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1877 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube)))) :=
  propLogic92 _ _ fact1785 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((OnePoint TopologyByExample.LongRay) ⊕ (TopologyByExample.LongRay × TopologyByExample.ContinuumCube))))
theorem fact1878 : ¬(CompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic77 _ _ _ fact1285 («conditional_rule.sum-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1879 : ¬(CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic87 _ _ _ fact1878 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1880 : ¬(CompactSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic10 _ _ fact1879 («conditional_rule.uniform-cone-compact-reflection» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1881 : ¬(CompletelyNormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic79 _ _ _ fact388 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1882 : ¬(CompletelyNormalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic87 _ _ _ fact1881 («conditional_rule.sum-completely-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1883 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic10 _ _ fact1882 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1884 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact1885 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact1884 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1886 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact1887 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1886 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1888 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ _ fact1885 fact1887 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1889 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1888 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1890 : ¬(CompletelyRegularSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic88 _ _ _ fact1889 («conditional_rule.sum-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1891 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic92 _ _ fact1890 («conditional_rule.uniform-cone-completely-regular» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1892 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic25 _ («conditional_rule.uniform-cone-path-connected» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1893 : PreconnectedSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic4 _ _ fact1892 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))))
theorem fact1894 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h3368 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h3368
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact1895 : CountablyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact1894 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1896 : CountablyCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic86 _ _ _ fact394 fact1307 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1897 : CountablyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic89 _ _ _ fact1895 fact1896 («conditional_rule.sum-countably-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1898 : CountablyCompactSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic8 _ _ fact1897 («conditional_rule.uniform-cone-countably-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1899 : ¬(FirstCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic79 _ _ _ fact400 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1900 : ¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic87 _ _ _ fact1899 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1901 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic7 _ _ fact1900 («conditional_rule.uniform-cone-first-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1902 : ¬(LindelofSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic77 _ _ _ fact1312 («conditional_rule.sum-lindelof» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1903 : ¬(LindelofSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic87 _ _ _ fact1902 («conditional_rule.sum-lindelof» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1904 : ¬(LindelofSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic7 _ _ fact1903 («conditional_rule.uniform-cone-lindelof» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1905 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1906 : LocallyPathConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact1905 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1907 : LocallyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact1906 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1908 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic86 _ _ _ fact407 fact1318 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1909 : LocallyConnectedSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic89 _ _ _ fact1907 fact1908 («conditional_rule.sum-locally-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1910 : LocallyConnectedSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic3 _ _ fact1909 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1911 : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic86 _ _ _ fact406 fact1317 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1912 : LocallyPathConnectedSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic89 _ _ _ fact1906 fact1911 («conditional_rule.sum-locally-path-connected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1913 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic12 _ _ fact1912 («conditional_rule.uniform-cone-locally-path-connected» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1914 : CompletelyNormalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact1884 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1915 : NormalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact1914 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1916 : NormalSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic86 _ _ _ fact410 fact1329 («conditional_rule.sum-normal» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1917 : NormalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic89 _ _ _ fact1915 fact1916 («conditional_rule.sum-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1918 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact1895 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1919 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)) :=
  propLogic86 _ _ _ fact395 fact1330 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1920 : TopologyByExample.CountablyParacompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic89 _ _ _ fact1918 fact1919 («conditional_rule.sum-countably-paracompact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1921 : NormalSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic93 _ _ _ fact1917 fact1920 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1922 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1923 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact1924 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact1923 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1925 : ¬(R0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic32 _ _ _ fact1922 fact1924 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1926 : ¬(PerfectlyNormalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1925 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1927 : ¬(PerfectlyNormalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic88 _ _ _ fact1926 («conditional_rule.sum-perfectly-normal» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1928 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic7 _ _ fact1927 («conditional_rule.uniform-cone-perfectly-normal» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1929 : ¬(RegularSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic88 _ _ _ fact1888 («conditional_rule.sum-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1930 : ¬(RegularSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic10 _ _ fact1929 («conditional_rule.uniform-cone-regular-reflection» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1931 : ¬(SecondCountableTopology ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic79 _ _ _ fact413 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1932 : ¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic87 _ _ _ fact1931 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1933 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic10 _ _ fact1932 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1934 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic77 _ _ _ fact1335 («conditional_rule.sum-separable» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1935 : ¬(TopologicalSpace.SeparableSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic87 _ _ _ fact1934 («conditional_rule.sum-separable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1936 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic7 _ _ fact1935 («conditional_rule.uniform-cone-separable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1937 : ¬(SeqCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic79 _ _ _ fact396 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1938 : ¬(SeqCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic87 _ _ _ fact1937 («conditional_rule.sum-sequentially-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1939 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic7 _ _ fact1938 («conditional_rule.uniform-cone-sequentially-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1940 : ¬(SigmaCompactSpace ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))) :=
  propLogic77 _ _ _ fact1343 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ContinuumCube)) (Y := (TopologyByExample.LongLine)))
theorem fact1941 : ¬(SigmaCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))) :=
  propLogic87 _ _ _ fact1940 («conditional_rule.sum-sigma-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))
theorem fact1942 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic7 _ _ fact1941 («conditional_rule.uniform-cone-sigma-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1943 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine))))) :=
  propLogic92 _ _ fact1879 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LongLine)))))
theorem fact1944 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic10 _ _ fact861 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1945 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic10 _ _ fact863 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1946 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic92 _ _ fact870 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1947 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic8 _ _ fact874 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1948 : ¬(FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic7 _ _ fact876 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1949 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic7 _ _ fact878 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1950 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic3 _ _ fact1514 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1951 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic12 _ _ fact1515 («conditional_rule.uniform-cone-locally-path-connected» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1952 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic10 _ _ fact1516 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1953 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic93 _ _ _ fact885 fact1513 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1954 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic7 _ _ fact887 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1955 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic10 _ _ fact880 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1956 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic10 _ _ fact889 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1957 : TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic8 _ _ fact892 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1958 : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic7 _ _ fact894 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1959 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic7 _ _ fact896 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1960 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))) :=
  propLogic91 _ _ fact1517 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1961 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic92 _ _ fact1518 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1962 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic10 _ _ fact1519 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1963 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic92 _ _ fact1520 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1964 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay)))) :=
  propLogic92 _ _ fact861 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.ContinuumCube) ⊕ (TopologyByExample.LeftRay))))
theorem fact1965 : ¬(CompactSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic79 _ _ _ fact1285 («conditional_rule.sum-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1966 : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)))) :=
  propLogic10 _ _ fact1965 («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1967 : ¬(CompletelyNormalSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic77 _ _ _ fact1249 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1968 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)))) :=
  propLogic10 _ _ fact1967 («conditional_rule.uniform-cone-completely-normal-reflection» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1969 : ¬(CompletelyRegularSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic77 _ _ _ fact1254 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1970 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)))) :=
  propLogic92 _ _ fact1969 («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1971 : CountablyCompactSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic86 _ _ _ fact1307 fact1258 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1972 : CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic8 _ _ fact1971 («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1973 : FirstCountableTopology ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic86 _ _ _ fact1310 fact1262 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1974 : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic8 _ _ fact1973 («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1975 : ¬(LindelofSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic79 _ _ _ fact1312 («conditional_rule.sum-lindelof» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1976 : ¬(LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)))) :=
  propLogic7 _ _ fact1975 («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1977 : LocallyConnectedSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic86 _ _ _ fact1318 fact1268 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1978 : LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic3 _ _ fact1977 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1979 : LocallyPathConnectedSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic86 _ _ _ fact1317 fact1269 («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1980 : LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic12 _ _ fact1979 («conditional_rule.uniform-cone-locally-path-connected» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1981 : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic79 _ _ _ fact1323 («conditional_rule.sum-metrizable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1982 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)))) :=
  propLogic10 _ _ fact1981 («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1983 : NormalSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic86 _ _ _ fact1329 fact1271 («conditional_rule.sum-normal» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1984 : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic86 _ _ _ fact1330 fact1259 («conditional_rule.sum-countably-paracompact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1985 : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic93 _ _ _ fact1983 fact1984 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1986 : ¬(PerfectlyNormalSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic79 _ _ _ fact1289 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1987 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)))) :=
  propLogic7 _ _ fact1986 («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1988 : ¬(RegularSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic77 _ _ _ fact1253 («conditional_rule.sum-regular» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1989 : ¬(RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)))) :=
  propLogic10 _ _ fact1988 («conditional_rule.uniform-cone-regular-reflection» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1990 : ¬(SecondCountableTopology ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic79 _ _ _ fact1336 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1991 : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)))) :=
  propLogic10 _ _ fact1990 («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1992 : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic79 _ _ _ fact1335 («conditional_rule.sum-separable» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1993 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)))) :=
  propLogic7 _ _ fact1992 («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1994 : SeqCompactSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic86 _ _ _ fact1306 fact1276 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1995 : SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic8 _ _ fact1994 («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1996 : ¬(SigmaCompactSpace ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic79 _ _ _ fact1343 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1997 : ¬(SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)))) :=
  propLogic7 _ _ fact1996 («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact1998 : T0Space ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic86 _ _ _ fact1348 fact1263 («conditional_rule.sum-t0» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact1999 : T0Space (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic91 _ _ fact1998 («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact2000 : ¬(T1Space ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic77 _ _ _ fact1278 («conditional_rule.sum-t1» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact2001 : ¬(T1Space (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)))) :=
  propLogic92 _ _ fact2000 («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact2002 : ¬(T2Space ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic77 _ _ _ fact1279 («conditional_rule.sum-t2» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact2003 : ¬(T2Space (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)))) :=
  propLogic10 _ _ fact2002 («conditional_rule.uniform-cone-t2-reflection» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact2004 : ¬(T25Space ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic77 _ _ _ fact1282 («conditional_rule.sum-urysohn» (X := (TopologyByExample.LongLine)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact2005 : ¬(T25Space (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)))) :=
  propLogic92 _ _ fact2004 («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
theorem fact2006 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros)))) :=
  propLogic92 _ _ fact1965 («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.LongLine) ⊕ (TopologyByExample.PosetTwoZeros))))
end TopologyByExample.Slices.OtherProperties.Witnesses.Shared02
