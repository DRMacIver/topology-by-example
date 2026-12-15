/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BucketHandle
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BetaPairs
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster5MainClosures
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalClosure
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.PairDensity
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared00
open TopologyByExample.Slices.CompactHausdorff.Witnesses.Core
theorem factC3VGYZZPD5HC : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := TopologyByExample.PowerCardinalities.cantor
theorem factZAWA42PZE7XQ : Cardinal.mk (ℕ → Bool) ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factC3VGYZZPD5HC (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (ℕ → Bool)) (h1 := h1))
theorem factQAHRRFPIUSEZ : Cardinal.mk TopologyByExample.AlexandroffDuplicateCantor.Space ≤ Cardinal.continuum :=
  propLogicKYWSBY647C7G _ _ factZAWA42PZE7XQ («conditional_rule.alexandroff-duplicate-cardinality-at-most-c» (X := (ℕ → Bool)))
theorem fact5IWEQYX7BZJ7 : Finite Bool :=
  have h9 : Finite Bool := inferInstance
  let : Finite Bool := h9
  (by
    let X := Bool
    let h_finite := h9
    exact (inferInstance))
theorem factDQORMFDCDOSA : CompactSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem factD66FVHDWD7OV : CompactSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factDQORMFDCDOSA («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact6EQQNG2OQ3DL : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ factD66FVHDWD7OV («conditional_rule.alexandroff-duplicate-compact» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h14 : Nonempty (ℕ → Bool) := inferInstance
  exact h14
theorem factDJKLEBKN56KU : ¬(PreconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  have _h15 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.alexandroff-duplicate-connected» (X := (ℕ → Bool)))
theorem factI4CIH7HY653J : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem factEYBB2HVQASXX : ¬(Countable TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic65OWCPMFE6TS _ _ factI4CIH7HY653J («conditional_rule.alexandroff-duplicate-countable» (X := (ℕ → Bool)))
theorem fact3J6L3TXIJNFU : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
theorem factUALHLJXZ5F6V : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem factXPUREMU64WBM : SecondCountableTopology Bool :=
  propLogic2ONNXVYZFURY _ _ factUALHLJXZ5F6V (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem factBT7MKTLRPNFQ : SecondCountableTopology (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factXPUREMU64WBM («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem factK6MVQF54VKPT : TopologyByExample.HereditarilySeparableSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factBT7MKTLRPNFQ (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℕ → Bool)))
theorem factUUCO5DOJGJFC : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factK6MVQF54VKPT (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ → Bool)))
theorem factIJJXE2CG42CZ : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ factUUCO5DOJGJFC («conditional_rule.alexandroff-duplicate-countable-tightness» (X := (ℕ → Bool)))
theorem factMRAG3HFSXI6Z : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3J6L3TXIJNFU (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact7MBE5QM3AHDX : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact6GFQAZL5XJ4F : ¬(Subsingleton Bool) :=
  have h38 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h38
  (by
    let X := Bool
    let h_nontrivial := h38
    exact (not_subsingleton X))
theorem factL2AEPAGEGLDJ : ¬(PreconnectedSpace Bool) :=
  propLogicNXLAYIACK4BU _ _ _ fact7MBE5QM3AHDX fact6GFQAZL5XJ4F (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem factLM2BJ5YAEWDI : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogicBTI3WTX5LYSO _ _ factL2AEPAGEGLDJ (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem factBGKIYVHWXL4T : ¬(PreirreducibleSpace Bool) :=
  propLogicHSOW4744KAQM _ _ factLM2BJ5YAEWDI (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Bool)))
theorem factYROHH5PF4ZNI : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ factBGKIYVHWXL4T («conditional_rule.countable-power-extremally-disconnected» (X := (Bool)))
theorem factSX74XAKANO5S : ¬(ExtremallyDisconnected TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicFMFBO3QBI4TO _ _ factYROHH5PF4ZNI («conditional_rule.alexandroff-duplicate-extremally-disconnected» (X := (ℕ → Bool)))
theorem factDWDE2TH7222K : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem factHLFWBCIC7ETO : TotallySeparatedSpace Bool :=
  propLogic5YCGARLOECJA _ _ _ factDWDE2TH7222K factL2AEPAGEGLDJ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem factIAFE2CAOFEYF : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factHLFWBCIC7ETO (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
theorem factMZNJFDTAKARL : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factIAFE2CAOFEYF («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
theorem factMHTJD72XGWDD : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ factMZNJFDTAKARL («conditional_rule.alexandroff-duplicate-functionally-hausdorff» (X := (ℕ → Bool)))
theorem factDXS7A3AEBYTZ : TopologyByExample.ScatteredSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem factC3WPRN7K3TTP : SeqCompactSpace Bool :=
  propLogicVXPYTCAQVOBL _ _ _ factDQORMFDCDOSA factDXS7A3AEBYTZ (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem factFMHGCWFU3HG5 : SeqCompactSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factC3WPRN7K3TTP («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem factZIAOTL3BEJVR : ¬(Finite (ℕ → Bool)) :=
  propLogicBTI3WTX5LYSO _ _ factI4CIH7HY653J (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem fact7ZBMLWGZDK4F : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → Bool)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factFMHGCWFU3HG5 factZIAOTL3BEJVR (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (ℕ → Bool)))
theorem factKB7JTO5FV2AY : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic65OWCPMFE6TS _ _ fact7ZBMLWGZDK4F («conditional_rule.alexandroff-duplicate-sequentially-discrete» (X := (ℕ → Bool)))
theorem factMPTOXAF56HZH : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factMHTJD72XGWDD factKB7JTO5FV2AY (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem factUWVUJGGAAPKC : ¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic65OWCPMFE6TS _ _ factZIAOTL3BEJVR («conditional_rule.alexandroff-duplicate-finite» (X := (ℕ → Bool)))
theorem factGGJ36F4VEAKO : FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.firstCountableTopology
theorem factGPIYWK2LOKOY : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogicFEAQZA76HAL6 _ _ _ factFMHGCWFU3HG5 factZIAOTL3BEJVR (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
theorem fact6LADFWVW5UCH : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ factGPIYWK2LOKOY («conditional_rule.alexandroff-duplicate-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)))
theorem factGB5GQ6N5W554 : ¬(HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3J6L3TXIJNFU (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem factCXZM6464L3HT : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3J6L3TXIJNFU (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem factNWYNY2YDFVHN : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicHSOW4744KAQM _ _ factCXZM6464L3HT (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem fact67M2YIJSVZ5N : LindelofSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factBT7MKTLRPNFQ (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
theorem factKARI2OJD7JQ6 : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ fact67M2YIJSVZ5N («conditional_rule.alexandroff-duplicate-lindelof» (X := (ℕ → Bool)))
theorem factPAPHR2ZFGNVD : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder) := TopologyByExample.AlexandroffDuplicateCantor.not_linearlyOrderable
theorem factQSNBNAICVQZC : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factKARI2OJD7JQ6 factCXZM6464L3HT (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem factM4TM5SNPEIIX : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ factKARI2OJD7JQ6 factGB5GQ6N5W554 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem factNNXT7O6VL4F6 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ fact6GFQAZL5XJ4F («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact4ZP32X2YN4CC : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic65OWCPMFE6TS _ _ factNNXT7O6VL4F6 («conditional_rule.alexandroff-duplicate-scattered» (X := (ℕ → Bool)))
theorem factH2AHY6CG4IWW : SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ factFMHGCWFU3HG5 («conditional_rule.alexandroff-duplicate-sequentially-compact» (X := (ℕ → Bool)))
theorem factGV3FNNNYAAQM : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem factLKYBW25C66W2 : T2Space Bool :=
  propLogic2ONNXVYZFURY _ _ factGV3FNNNYAAQM (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem factE6LKLEVN3DST : T2Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factLKYBW25C66W2 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem factMTUEYHXTSV3W : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ factE6LKLEVN3DST («conditional_rule.alexandroff-duplicate-t2» (X := (ℕ → Bool)))
theorem factYLSRZDC6GL7L : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factGGJ36F4VEAKO factQAHRRFPIUSEZ (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h2 := h2))
theorem factC64RAF3DNLIU : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
theorem factCW2LSKM4JQHR : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem factEQH5WUTUZNOH : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factCW2LSKM4JQHR (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factU7327HKGUHSV : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem factQ5NARYJ4MMAP : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factU7327HKGUHSV (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factKKRTZSTH62TP : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact622PVBA4SBBF : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ factKKRTZSTH62TP (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factM77YA4CW3QPO : ¬(TopologyByExample.AnticompactSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic7L4ZFDP6ZX4U _ _ _ _ factEQH5WUTUZNOH factQ5NARYJ4MMAP fact622PVBA4SBBF (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factYCSOWUEIGPXK : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem factHE6LE45Y37F6 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factYCSOWUEIGPXK (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact3L4STHWN7LEC : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factHE6LE45Y37F6 factQ5NARYJ4MMAP (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factUV4KA7RV6MZG : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem factQM3XS4CFQSZK : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factYCSOWUEIGPXK (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factMVCELT3VKN66 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h120 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h119 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) factUV4KA7RV6MZG factKKRTZSTH62TP h120
  exact h119
theorem factCILXCDWPQ42C : ¬(Countable TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factU7327HKGUHSV factQM3XS4CFQSZK factMVCELT3VKN66 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factAUU37Q44PXNP : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem factZUY77FSDSHP3 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factAUU37Q44PXNP (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factOIQMZOSHLQFZ : ∀ S : Set (Set TopologyByExample.SineInsertionConstruction.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factZUY77FSDSHP3 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factTPWDQDKYGIOL : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact66JHX22PKZGQ : ¬(PreirreducibleSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ factKKRTZSTH62TP (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factY7MUKWWJAOC2 : ¬(ExtremallyDisconnected TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factUV4KA7RV6MZG fact66JHX22PKZGQ (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factFQIKYRLOKIAU : ¬(TopologyByExample.FSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicHCJW77YT22FH _ _ _ _ fact3L4STHWN7LEC factOIQMZOSHLQFZ factY7MUKWWJAOC2 (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h3 := h3))
theorem factOEBXAOVA6WNF : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factAUU37Q44PXNP (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact564KUAYGATCE : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.SineInsertionConstruction.Space :=
  propLogicOW3YLCBCYJKC _ _ _ factOEBXAOVA6WNF factM77YA4CW3QPO (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h2 := h2))
theorem factJIUE7I6OIGDZ : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factUV4KA7RV6MZG fact622PVBA4SBBF (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factEUAVOGUMJNTK : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factEQH5WUTUZNOH factJIUE7I6OIGDZ (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factDQJI6F5T3IRJ : TopologyByExample.WeightAtMostContinuum TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factAUU37Q44PXNP (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factSFOY7CFT7Z7L : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogicUUQU4HMOJRAE _ _ _ _ factAUU37Q44PXNP factEQH5WUTUZNOH factTPWDQDKYGIOL (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem factLVPXP7RK2KSF : SecondCountableTopology TopologyByExample.BucketHandle.Space := inferInstance
theorem fact4VM65YVNSZMI : TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space := TopologyByExample.BucketHandle.fixedPointProperty
theorem factVX3GQV7RF4BM : T0Space TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ fact4VM65YVNSZMI (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (TopologyByExample.BucketHandle.Space)))
theorem fact7VAL5Y3C2AM7 : Cardinal.mk TopologyByExample.BucketHandle.Space ≤ Cardinal.continuum :=
  propLogicNA4FZDH3CX7X _ _ _ factLVPXP7RK2KSF factVX3GQV7RF4BM (fun _ _ ↦ «conditional_rule.second-countable-t0-implies-cardinality-at-most-c» (X := (TopologyByExample.BucketHandle.Space)))
theorem factEBSWG6JQ4BLC : CompactSpace TopologyByExample.BucketHandle.Space := inferInstance
theorem factB455A4ID6JH2 : PreconnectedSpace TopologyByExample.BucketHandle.Space := inferInstance
theorem factZ6LQ47EQJG3A : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) := TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
theorem factZVL22WAS2YCP : ¬(Countable TopologyByExample.BucketHandle.Space) :=
  propLogicHSOW4744KAQM _ _ factZ6LQ47EQJG3A (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.BucketHandle.Space)))
theorem factMG2KFZRD65CD : TopologyByExample.HereditarilySeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factLVPXP7RK2KSF (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.BucketHandle.Space)))
theorem fact55WWCSHVCDMI : TopologyByExample.CountablyTightSpace TopologyByExample.BucketHandle.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factMG2KFZRD65CD (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.BucketHandle.Space)))
theorem factP7EQ67Z3VXNH : CountablyCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ factEBSWG6JQ4BLC (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BucketHandle.Space)))
theorem factNRUA6YPAACKN : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space := inferInstance
theorem fact43CIMYUXFNVP : T2Space TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ factNRUA6YPAACKN (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BucketHandle.Space)))
theorem factIKAOX4UUVOP3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
theorem fact74ZTS6JNUN7F : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BucketHandle.Space) :=
  propLogicHSOW4744KAQM _ _ factIKAOX4UUVOP3 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.BucketHandle.Space)))
theorem factK62F5IBDMIPC : ¬(ExtremallyDisconnected TopologyByExample.BucketHandle.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact43CIMYUXFNVP fact74ZTS6JNUN7F (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.BucketHandle.Space)))
theorem factGVVWYUGXQ4JG : TopologyByExample.SubmetrizableSpace TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ factNRUA6YPAACKN (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BucketHandle.Space)))
theorem factYHK5A24WLKNC : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BucketHandle.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factGVVWYUGXQ4JG (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BucketHandle.Space)))
theorem fact4TO44WBDH47H : ¬(TopologyByExample.FSpace TopologyByExample.BucketHandle.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factYHK5A24WLKNC fact74ZTS6JNUN7F (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (TopologyByExample.BucketHandle.Space)))
theorem factHVK3HWDK7EEW : ¬(Finite TopologyByExample.BucketHandle.Space) :=
  propLogicBTI3WTX5LYSO _ _ factZVL22WAS2YCP (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
theorem fact2PTWVBL4V5AZ : FirstCountableTopology TopologyByExample.BucketHandle.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factLVPXP7RK2KSF (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BucketHandle.Space)))
theorem factM3CORGA2OYCR : FrechetUrysohnSpace TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ fact2PTWVBL4V5AZ (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.BucketHandle.Space)))
theorem fact7URDSSAG2TM4 : T1Space TopologyByExample.BucketHandle.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact43CIMYUXFNVP (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BucketHandle.Space)))
theorem factVMIITXTTAOJG : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BucketHandle.Space :=
  propLogic64LFZQ3K5FAQ _ _ _ fact7URDSSAG2TM4 fact74ZTS6JNUN7F (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.BucketHandle.Space)) (h2 := h2))
theorem factOWZNM2W7PFWC : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_pathPreconnectedSpace
theorem factXOF7XXAWPEO4 : ¬(IndiscreteTopology TopologyByExample.BucketHandle.Space) :=
  propLogicHSOW4744KAQM _ _ factOWZNM2W7PFWC (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.BucketHandle.Space)))
theorem fact6W2JIJCMZYKB : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := TopologyByExample.BucketHandle.not_locallyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factRL274OXG3ED2 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := by
  have h181 : (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.BucketHandle.Space) → (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BucketHandle.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.BucketHandle.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.BucketHandle.Space)
  have h180 : ¬(∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) := propLogicYBXLQPAK6EFF (PreconnectedSpace TopologyByExample.BucketHandle.Space) (∃ o : LinearOrder TopologyByExample.BucketHandle.Space, @OrderTopology TopologyByExample.BucketHandle.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.BucketHandle.Space) factB455A4ID6JH2 fact6W2JIJCMZYKB h181
  exact h180
theorem factRX3DR46FZQPO : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BucketHandle.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factLVPXP7RK2KSF factZVL22WAS2YCP (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.BucketHandle.Space)))
theorem factSPWEUUAAIKAH : TopologicalSpace.SeparableSpace TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ factLVPXP7RK2KSF (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.BucketHandle.Space)))
theorem factEE6CP5DRI5OQ : SequentialSpace TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ factM3CORGA2OYCR (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.BucketHandle.Space)))
theorem fact4RZFVR5V2TGZ : SeqCompactSpace TopologyByExample.BucketHandle.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factEE6CP5DRI5OQ factP7EQ67Z3VXNH (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.BucketHandle.Space)))
theorem factY5APFRY7QGDI : TopologyByExample.WeightAtMostContinuum TopologyByExample.BucketHandle.Space :=
  propLogic2ONNXVYZFURY _ _ factLVPXP7RK2KSF (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.BucketHandle.Space)))
theorem factUKZ4ZSRKKNH4 : ¬(ZeroDimensionalSpace TopologyByExample.BucketHandle.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factB455A4ID6JH2 factXOF7XXAWPEO4 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BucketHandle.Space)))
theorem fact5RWTF7NYENFW : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factKSLWHEGVZ7VW : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h195 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h194 : CompletelyNormalSpace (ℕ → Bool) := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact5RWTF7NYENFW h195
    exact h194
theorem factR65YE3TFKFCS : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ factL2AEPAGEGLDJ («conditional_rule.countable-power-connected» (X := (Bool)))
theorem factEREFWQ6V76DC : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogicMWKKQGY7A2YT _ _ factKSLWHEGVZ7VW (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
theorem factM6MNJHGZ2VKI : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ fact6GFQAZL5XJ4F («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact6JGW7JXF7SEC : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogicFMFBO3QBI4TO _ _ factLM2BJ5YAEWDI («conditional_rule.countable-power-f-space» (X := (Bool)))
theorem factFTT4A2X52POO : FirstCountableTopology Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factXPUREMU64WBM (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem factRNSTAMWE3J3H : FirstCountableTopology (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factFTT4A2X52POO («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem factRVTVRTLUXKZB : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factRNSTAMWE3J3H (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factGHDVPNCEIFKI : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h211 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h210 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic2ONNXVYZFURY (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact5RWTF7NYENFW h211
    exact h210
theorem factHBQD4VHIGSBB : TopologicalSpace.SeparableSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factXPUREMU64WBM (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem factK6ZP6FDQYJS2 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factHBQD4VHIGSBB («conditional_rule.countable-power-separable» (X := (Bool)))
theorem factXCM3CNSFADM4 : SequentialSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factRVTVRTLUXKZB (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → Bool)))
theorem factOUEST6CZUD25 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogicVXPYTCAQVOBL _ _ _ fact7MBE5QM3AHDX fact5IWEQYX7BZJ7 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem factIVLTXHFEXM4G : T1Space Bool :=
  propLogic2ONNXVYZFURY _ _ factOUEST6CZUD25 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact5GLI347YJ3VN : T1Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factIVLTXHFEXM4G («conditional_rule.countable-power-t1» (X := (Bool)))
theorem factJOI4EJFBTMPL : TopologyByExample.WeightAtMostContinuum Bool :=
  propLogic2ONNXVYZFURY _ _ factXPUREMU64WBM (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (Bool)))
theorem fact4QQPIY6UIRTA : TopologyByExample.WeightAtMostContinuum (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factJOI4EJFBTMPL (fun _ ↦ «conditional_rule.countable-power-weight-at-most-c» (X := (Bool)))
theorem factI6M7N4X37LMJ : ZeroDimensionalSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem factGEQMZFXENIYF : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factI6M7N4X37LMJ («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem factUGFSLWTW37TR : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem factZDGZINGKFVX6 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem factJETZUMMSPDJB : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem factKTKS7KQLGVJY : ¬(TopologyByExample.AnticompactSpace Circle) :=
  propLogicPO62FX7M2V75 _ _ _ factZDGZINGKFVX6 factJETZUMMSPDJB (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (Circle)))
theorem factIY3QLZ5QH3WA : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem factWAWTMTDH57HF : T2Space Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem factKYHRFZJUFH7A : FirstCountableTopology Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact4OMJWGQB52JK : Cardinal.mk Circle ≤ Cardinal.continuum :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ factZDGZINGKFVX6 factWAWTMTDH57HF factKYHRFZJUFH7A (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (Circle)))
theorem fact5BWAV6W2AMRC : CompletelyRegularSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factUGFSLWTW37TR (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Circle)))
theorem fact5IR7TU5H3NMR : TopologyByExample.EberleinCompactSpace Circle :=
  propLogicB6XQEAJICZUX _ _ _ factZDGZINGKFVX6 factIY3QLZ5QH3WA (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)))
theorem factDGVY4QSE4H6D : TopologyByExample.CorsonCompactSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IR7TU5H3NMR (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)))
theorem factZBOTCV46LJ37 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h248 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h248
theorem factQXCBVKXH47MD : ¬(ZeroDimensionalSpace Circle) :=
  have _h249 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicMWKKQGY7A2YT _ _ factZBOTCV46LJ37 (fun _ ↦ «conditional_rule.nonempty-zero-dimensional-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact2PKR7OFCGQRC : ¬(Countable Circle) :=
  propLogicYBXLQPAK6EFF _ _ _ fact5BWAV6W2AMRC factQXCBVKXH47MD (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (Circle)))
theorem factBWDBZK2R3JOV : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem factWTZG65JWWGJQ : SequentialSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factBWDBZK2R3JOV (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Circle)))
theorem factBCSK4AP5S37X : TopologyByExample.CountablyTightSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factWTZG65JWWGJQ (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Circle)))
theorem factFGOTL4JO656V : CountablyCompactSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factZDGZINGKFVX6 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem factHX7DJF3KQS3K : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem factUJDPTQDS4S74 : ¬(DiscreteTopology Circle) :=
  propLogicHSOW4744KAQM _ _ factHX7DJF3KQS3K (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem factYXUGHMYWRI77 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem factSBM5QDAJRNIY : ¬(TotallyDisconnectedSpace Circle) :=
  propLogicBTI3WTX5LYSO _ _ factYXUGHMYWRI77 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact53BZCRRL74LC : ¬(TotallySeparatedSpace Circle) :=
  propLogicBTI3WTX5LYSO _ _ factSBM5QDAJRNIY (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem factPOWGB4AUKFSZ : ¬(ExtremallyDisconnected Circle) :=
  propLogicPO62FX7M2V75 _ _ _ factWAWTMTDH57HF fact53BZCRRL74LC (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (Circle)))
theorem factYPJRQY3PVBXI : TopologyByExample.SubmetrizableSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Circle)))
theorem factAP6LHEUVMO4V : TopologyByExample.FunctionallyHausdorffSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factYPJRQY3PVBXI (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (Circle)))
theorem factE5O74DQ6ZXEW : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h273 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicMWKKQGY7A2YT _ _ factZBOTCV46LJ37 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem factKERS4CTTGX5K : ¬(TopologyByExample.SequentiallyDiscreteSpace Circle) :=
  propLogicHSOW4744KAQM _ _ factE5O74DQ6ZXEW (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Circle)))
theorem factBJWUOZIXA3HI : ¬(TopologyByExample.FSpace Circle) :=
  propLogicNXLAYIACK4BU _ _ _ factAP6LHEUVMO4V factKERS4CTTGX5K (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (Circle)))
theorem factA7247NBVPTEW : FrechetUrysohnSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factKYHRFZJUFH7A (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Circle)))
theorem factP4RYFTBNYFES : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogicOW3YLCBCYJKC _ _ _ factKYHRFZJUFH7A factKTKS7KQLGVJY (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» (X := (Circle)) (h2 := h2))
theorem fact3PQXF2TLSPZ4 : PerfectlyNormalSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem factICC7UWVIMQXP : TopologyByExample.RadialSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factA7247NBVPTEW (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (Circle)))
theorem factF4RIIKJRLRUL : RegularSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem factS7TSYJ6LNJIU : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogicYBXLQPAK6EFF _ _ _ factIY3QLZ5QH3WA factQXCBVKXH47MD (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (Circle)))
theorem factTGINRJEPPBZW : TopologicalSpace.SeparableSpace Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factBWDBZK2R3JOV factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem factYQ4BY4LAWPVG : SeqCompactSpace Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factWTZG65JWWGJQ factFGOTL4JO656V (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)))
theorem factOVXCWNN4WN4W : T1Space Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factWAWTMTDH57HF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem factUKNK7ELM27IC : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factTGINRJEPPBZW factF4RIIKJRLRUL (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Circle)))
theorem factNDQ53TSBUXHU : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
theorem fact6HUXWP45RCCZ : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factCFKXWTVWWK5X : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h299 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h298 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) fact6HUXWP45RCCZ h299
    exact h298
theorem factUCP4KUT76PMN : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
theorem factWC3BLUILH223 : ¬(Cardinal.mk TopologyByExample.ClosedOrdinalCPlus.Space ≤ Cardinal.continuum) :=
  propLogicSGO4Y4KIK3P4 _ _ _ _ factNDQ53TSBUXHU factCFKXWTVWWK5X factUCP4KUT76PMN (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact3R37JMNHRGKU : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h302 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h301 : CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact6HUXWP45RCCZ h302
    exact h301
theorem factFI3U2AZJSOAV : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
theorem factMGROI6TS6VYG : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2LID34P6SCUI _ _ factFI3U2AZJSOAV (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factT4RNSPEEPU7F : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
theorem factGW3PWAKDWMXW : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ factT4RNSPEEPU7F (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factF7FJU3ZAUPIR : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h308 : (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h305 : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogicPO62FX7M2V75 (TopologyByExample.CorsonCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) fact6HUXWP45RCCZ factGW3PWAKDWMXW h308
  exact h305
theorem fact24UXJHF6T2GU : ¬(Countable TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ factUCP4KUT76PMN (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact7DDDC6CMZVUL : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h313 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h312 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogicFWRLLQ4LAOT4 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) factNDQ53TSBUXHU fact6HUXWP45RCCZ factT4RNSPEEPU7F h313
  exact h312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact5CRK32YYBDWA : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h314 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h311 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogicNDFIW4KYMVYV (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact6HUXWP45RCCZ fact7DDDC6CMZVUL h314
  exact h311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factPEEJ4AJ35MHI : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h316 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h315 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) := propLogicNDFIW4KYMVYV (TopologyByExample.CountablyTightSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact6HUXWP45RCCZ fact7DDDC6CMZVUL h316
  exact h315
theorem fact6JYRPHDE4BGZ : CountablyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic2ONNXVYZFURY _ _ factNDQ53TSBUXHU (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factPR4KSJUQ6IKC : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_finiteRank
theorem factSJ6HWXWMFZT3 : ¬(DiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ factPR4KSJUQ6IKC (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factB5E6FHQN75WR : ¬(TopologyByExample.DyadicSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ fact3R37JMNHRGKU factGW3PWAKDWMXW (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact4O4WRQWK5ECZ : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ factF7FJU3ZAUPIR (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact3QPC7TSPPBCH : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h326 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) → (DiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    let : ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-extremally-disconnected-implies-discrete» (X := X) (h1 := h1) : DiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-extremally-disconnected-implies-discrete» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : DiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h325 : ¬(ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic7P4VMALEVM6E (DiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) (ExtremallyDisconnected TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact6HUXWP45RCCZ factSJ6HWXWMFZT3 h326
  exact h325
theorem factPO3CHGZ4KQ2Y : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ factT4RNSPEEPU7F (fun _ ↦ «conditional_rule.finite-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factXQ2PFDZYLPOO : ¬(TopologyByExample.FSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ factNDQ53TSBUXHU factCFKXWTVWWK5X factPO3CHGZ4KQ2Y factMGROI6TS6VYG (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h4 := h4))
theorem factRFCCHNRIFVT5 : ¬(SequentialSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ factPEEJ4AJ35MHI (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factZ4U6367FUL5I : ¬(FrechetUrysohnSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ factRFCCHNRIFVT5 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact2PASNVZOFM5D : SeqCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factNDQ53TSBUXHU factFI3U2AZJSOAV (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact2F3ZPCOCDNUF : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogicFEAQZA76HAL6 _ _ _ fact2PASNVZOFM5D factPO3CHGZ4KQ2Y (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (h2 := h2))
theorem factJU4JHWOSARPQ : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ factPEEJ4AJ35MHI (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factJFRICU77LFRU : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic2ONNXVYZFURY _ _ factNDQ53TSBUXHU (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factGGAFOKVAVQ36 : ¬(PerfectlyNormalSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ fact6JYRPHDE4BGZ fact7DDDC6CMZVUL (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factUV3DJFL5DEQC : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h346 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    have h345 : TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.ClosedOrdinalCPlus.Space) fact6HUXWP45RCCZ h346
    exact h345
theorem factS2AF2R5BT6WS : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicHSOW4744KAQM _ _ factUCP4KUT76PMN (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factQCXVDIWNNY3G : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact5CRK32YYBDWA (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factX5YXNEM6WMTG : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogicDPJCKFJ5PK3S _ _ _ _ factJFRICU77LFRU factCFKXWTVWWK5X factFI3U2AZJSOAV (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem factNJR4IMLVUAUX : Cardinal.mk TopologyByExample.FranklinRajagopalan ≤ Cardinal.continuum := TopologyByExample.franklinRajagopalan_cardinalityAtMostContinuum
theorem factHGF65HDQAKS4 : Cardinal.mk TopologyByExample.CompactFranklinRajagopalan ≤ Cardinal.continuum :=
  propLogicKYWSBY647C7G _ _ factNJR4IMLVUAUX («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factO445VATANYZJ : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factDPNIEKTVHKSV : ¬(TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_radial
theorem factMBDVUZNHZOTQ : ¬(FrechetUrysohnSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicHSOW4744KAQM _ _ factDPNIEKTVHKSV (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem factCKZ3AVH6AB7U : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicHSOW4744KAQM _ _ factMBDVUZNHZOTQ (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact43LLYZ2WW7CP : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.franklinRajagopalan_not_hereditarilySeparable
theorem factCQITX2E2RH2Y : ¬(Countable TopologyByExample.FranklinRajagopalan) :=
  propLogicHSOW4744KAQM _ _ fact43LLYZ2WW7CP (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factVKFLQPQGO26D : ¬(Countable TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic65OWCPMFE6TS _ _ factCQITX2E2RH2Y («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factEQCBW64HFZFP : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem factNQC2YJARMKCF : ∀ S : Set (Set TopologyByExample.FranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factEQCBW64HFZFP (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factYYYPXZTNBLGE : ∀ S : Set (Set TopologyByExample.CompactFranklinRajagopalan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicKYWSBY647C7G _ _ factNQC2YJARMKCF («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factAXD7VYVZPXDE : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CompactFranklinRajagopalan) := TopologyByExample.onePoint_franklinRajagopalan_not_countableTightness
theorem factA66YXWCH26SL : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem factIOXQCF5P3DU3 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogicKYWSBY647C7G _ _ factA66YXWCH26SL («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factK7L3XBTEXBQX : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic4UB2S7LKD7V7 _ _ _ factIOXQCF5P3DU3 factVKFLQPQGO26D (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact4PON6NPAMEL2 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem factUK6N566DNC6N : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicFMFBO3QBI4TO _ _ fact4PON6NPAMEL2 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factSE22TKL353DF : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicHSOW4744KAQM _ _ factUK6N566DNC6N (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem factGA76UEGRBJY6 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicYBXLQPAK6EFF _ _ _ factYYYPXZTNBLGE factSE22TKL353DF (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.CompactFranklinRajagopalan)) (h2 := h2))
theorem factO3DJVCGIHRQY : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem factP3XD7JAP36L4 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogicOVQ5B3QYRHE2 _ _ factO3DJVCGIHRQY (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factDE6JH3X5INBY : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem factASWGJKN5QULD : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogicOVQ5B3QYRHE2 _ _ factDE6JH3X5INBY (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factR7NK6W53YBFP : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem factIM2QXKUWKMXY : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factASWGJKN5QULD factR7NK6W53YBFP (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact6NH4QYKVK46R : ¬(FirstCountableTopology TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicTEVUGE4BC52B _ _ _ factP3XD7JAP36L4 factIM2QXKUWKMXY («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factSGDQZJMKT6KX : ¬(ParacompactSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factASWGJKN5QULD factR7NK6W53YBFP (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factBK7SSQ5UMH7F : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicFMFBO3QBI4TO _ _ factSGDQZJMKT6KX («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factAAAD4UGH2S7A : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicBTI3WTX5LYSO _ _ factAXD7VYVZPXDE (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factOETJ272FSCSX : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := by
  have h394 : (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactFranklinRajagopalan
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
    | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan)
  have h393 : ¬(∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder TopologyByExample.CompactFranklinRajagopalan, @OrderTopology TopologyByExample.CompactFranklinRajagopalan _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.CompactFranklinRajagopalan) factDPNIEKTVHKSV h394
  exact h393
theorem factRHFU2UAJOLJB : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogicKYWSBY647C7G _ _ factEQCBW64HFZFP («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factQCEI55TO5PZI : ¬(SequentialSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogicBTI3WTX5LYSO _ _ factAXD7VYVZPXDE (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem factPJENHMDZTZWO : SeqCompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogicOVQ5B3QYRHE2 _ _ factDE6JH3X5INBY (fun _ ↦ «conditional_rule.one-point-compactification-sequentially-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factTHXCEZCHINTB : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem factEIYDYXU2YZQM : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogicEKXBWKHCEO2D _ _ _ factO3DJVCGIHRQY factTHXCEZCHINTB («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factRJM7QJI7PCSZ : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinRajagopalan := TopologyByExample.franklinRajagopalan_weightAtMostContinuum
theorem fact3W6LMGO3HFBY : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactFranklinRajagopalan :=
  propLogicS44743EOISYS _ _ _ _ factTHXCEZCHINTB factO3DJVCGIHRQY factRJM7QJI7PCSZ («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factT6R5NIZB25K2 : TotallySeparatedSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instTotallySeparatedSpace
theorem factCLJWBTBK2QDY : TotallyDisconnectedSpace TopologyByExample.FranklinRajagopalan :=
  propLogicOVQ5B3QYRHE2 _ _ factT6R5NIZB25K2 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact6TVO5UIIGIZ4 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalan :=
  propLogicQKUOGBVUO4YN _ _ _ _ factO3DJVCGIHRQY factCLJWBTBK2QDY factTHXCEZCHINTB (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factCO7TJSF5MVCX : ZeroDimensionalSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogicVSDGXN4GWEPC _ _ _ fact6TVO5UIIGIZ4 factTHXCEZCHINTB («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem factIZB2NACPOOJC : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
theorem fact2K5BQJCQYRUR : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factIZB2NACPOOJC (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factG5LSWRJ6WG7V : T2Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2ONNXVYZFURY _ _ fact2K5BQJCQYRUR (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factGS5LLJKJLRTH : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
theorem factDJVSQMCECWSP : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.MediumCluster5MainClosures.CompactSupercontinuumStarClosures.locallyArcConnectedSpace
theorem factGI7CC2Z6X7VP : LocallyPathConnectedSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2ONNXVYZFURY _ _ factDJVSQMCECWSP (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factZ62XLZ5BTEUM : TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factGS5LLJKJLRTH factGI7CC2Z6X7VP (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact6IAVVMMF6RI6 : TopologyByExample.ArcConnectedSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicZ5QG5UVBVFQI _ _ _ factG5LSWRJ6WG7V factZ62XLZ5BTEUM (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factKGSUQBCJKTGS : ¬(TopologyByExample.Cardinals.density TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) := TopologyByExample.CompactSupercontinuumStar.not_smallDensity
theorem factJAUUCSAAW7HR : ¬(Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
  propLogicHSOW4744KAQM _ _ factKGSUQBCJKTGS (fun h1 ↦ «conditional_rule.cardinality-at-most-c-implies-density-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h1 := h1))
theorem factBZONAKATQRLH : CompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact2K5BQJCQYRUR (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factGN75ZKUNOEBO : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
theorem factXEGG5ADLQP7O : CompletelyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factGN75ZKUNOEBO factG5LSWRJ6WG7V (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factNIPWRXSF7Q33 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic2LID34P6SCUI _ _ factGN75ZKUNOEBO (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factCZWNRMI7H5NC : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.MediumCluster5MainClosures.CompactSupercontinuumStarClosures.not_hasCountableDispersionSet
theorem fact7TPOASQWI2FK : ¬(Countable TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicHSOW4744KAQM _ _ factCZWNRMI7H5NC (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factYDULGU4GFM3X : FrechetUrysohnSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2ONNXVYZFURY _ _ fact2K5BQJCQYRUR (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factPTGROHKRHX5E : ¬(∀ S : Set (Set TopologyByExample.CompactSupercontinuumStar.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicYCMM5BW4C75D _ _ _ _ _ factBZONAKATQRLH factG5LSWRJ6WG7V factYDULGU4GFM3X factJAUUCSAAW7HR (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4))
theorem factQKGXO2KY2NZV : SequentialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2ONNXVYZFURY _ _ factYDULGU4GFM3X (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact6ZMCNJTUCLQF : TopologyByExample.CountablyTightSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factQKGXO2KY2NZV (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factJBXTROKX2JJX : CountablyCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2ONNXVYZFURY _ _ factBZONAKATQRLH (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factXWYCVWYRWMX5 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) := TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
theorem factQUNFW24RO4ZI : ¬(TopologyByExample.DyadicSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicMOXRQAPASZVF _ _ _ factXWYCVWYRWMX5 factNIPWRXSF7Q33 (fun _ h2 ↦ «conditional_rule.dyadic-not-weight-at-most-c-implies-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h2 := h2))
theorem factUQ4545XVMR22 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factCZWNRMI7H5NC (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factG4ESDLEFKBBI : ¬(TotallySeparatedSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factUQ4545XVMR22 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factMTNAZHGDXLEA : ¬(ExtremallyDisconnected TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factG5LSWRJ6WG7V factG4ESDLEFKBBI (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factVRVS3VZZGT5D : ¬(SecondCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicHSOW4744KAQM _ _ factXWYCVWYRWMX5 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factKPQNMXQPI4ON : ¬(Finite TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicHSOW4744KAQM _ _ factVRVS3VZZGT5D (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factDHNFSXN7MKMX : ¬(TopologyByExample.FSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ factBZONAKATQRLH factG5LSWRJ6WG7V factKPQNMXQPI4ON factNIPWRXSF7Q33 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h4 := h4))
theorem factOKC7UMYRLBZA : ¬(FirstCountableTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicKLNOMKWJHMBL _ _ _ _ factBZONAKATQRLH factG5LSWRJ6WG7V factJAUUCSAAW7HR (fun _ _ _ ↦ «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factSBNROG4D4LHI : T1Space TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factG5LSWRJ6WG7V (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionQTKPFTTYH322 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := by
  have h460 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := TopologyByExample.CompactSupercontinuumStar.nonempty
  exact h460
theorem factBI3ZXBUNPWKE : TopologyByExample.HasClosedPoint TopologyByExample.CompactSupercontinuumStar.Space :=
  have _h461 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  propLogicOVQ5B3QYRHE2 _ _ factSBNROG4D4LHI (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact6KPMFCWQW45F : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factCZWNRMI7H5NC (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factQYXO3G3TZNAX : ¬(Subsingleton TopologyByExample.CompactSupercontinuumStar.Space) :=
  have _h467 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space := conditionQTKPFTTYH322
  propLogicBTI3WTX5LYSO _ _ fact6KPMFCWQW45F (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact7OQG47BTPYZH : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicL24EAP73GNCN _ _ _ fact6IAVVMMF6RI6 factQYXO3G3TZNAX (fun _ h2 ↦ «conditional_rule.arc-connected-no-nontrivial-convergent-sequence-implies-subsingleton» (X := (TopologyByExample.CompactSupercontinuumStar.Space)) (h2 := h2))
theorem factQG6BMXCF7JUF : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicBTI3WTX5LYSO _ _ factKGSUQBCJKTGS (fun _ ↦ «conditional_rule.separable-implies-density-at-most-c» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factBKC3FESAINLV : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicHSOW4744KAQM _ _ factQG6BMXCF7JUF (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factREOGGSKJPBOD : ¬(IndiscreteTopology TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicHSOW4744KAQM _ _ factVRVS3VZZGT5D (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact6DA6N4C2DQ5K : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := by
  have h477 : (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) → (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) → (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactSupercontinuumStar.Space
    intro h1 h2 h3
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space := h1
    let : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space := h2
    first
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := h3) : TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)
    | exact («conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X := X) (h3 := ⟨inferInstance, h3.choose_spec⟩) : TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space)
  have h476 : ¬(∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) := propLogicEE4JCWCB7VBZ (PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space) (TopologyByExample.CorsonCompactSpace TopologyByExample.CompactSupercontinuumStar.Space) (∃ o : LinearOrder TopologyByExample.CompactSupercontinuumStar.Space, @OrderTopology TopologyByExample.CompactSupercontinuumStar.Space _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.CompactSupercontinuumStar.Space) fact2K5BQJCQYRUR factGS5LLJKJLRTH factQG6BMXCF7JUF h477
  exact h476
theorem factJ7HHOPYS5DLJ : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factBZONAKATQRLH factQUNFW24RO4ZI (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact2FEILW4WWLTP : ¬(PerfectlyNormalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factJBXTROKX2JJX factOKC7UMYRLBZA (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem fact3HX56MQAQOA2 : TopologyByExample.RadialSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogic2ONNXVYZFURY _ _ factYDULGU4GFM3X (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factRXP7OFOLLJO6 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factSBNROG4D4LHI factUQ4545XVMR22 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factNMGHZNL5JFJB : SeqCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factQKGXO2KY2NZV factJBXTROKX2JJX (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factAW6NKRMRU25I : ¬(ZeroDimensionalSpace TopologyByExample.CompactSupercontinuumStar.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factGS5LLJKJLRTH factREOGGSKJPBOD (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CompactSupercontinuumStar.Space)))
theorem factAUB4YSGQA2PG : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
theorem factM3H5PIHFB7P2 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factAUB4YSGQA2PG (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1))
theorem fact74RGDEXZJQW6 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow inferInstance o.toLinearOrder.toPartialOrder.toPreorder := by first | exact TopologyByExample.DoubleArrow.completeOrderWitness | exact ⟨inferInstance, inferInstance⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factWYYTXTCRNNG4 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h493 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow inferInstance o.toLinearOrder.toPartialOrder.toPreorder) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h492 : CompactSpace TopologyByExample.DoubleArrow := propLogicOVQ5B3QYRHE2 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow inferInstance o.toLinearOrder.toPartialOrder.toPreorder) fact74RGDEXZJQW6 h493
    exact h492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factU3PRJYDN7N5L : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h496 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow inferInstance o.toLinearOrder.toPartialOrder.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h495 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic2ONNXVYZFURY (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow inferInstance o.toLinearOrder.toPartialOrder.toPreorder) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact74RGDEXZJQW6 h496
    exact h495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact6HYWVTPH4SIL : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h497 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h494 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) factU3PRJYDN7N5L h497
    exact h494
theorem factF4U4SHSJAJP7 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
theorem factVF3U2OJLET55 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic2LID34P6SCUI _ _ factF4U4SHSJAJP7 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem factNGROP5SNKD6D : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem factPRFJLNI6W5SF : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem factCNZIATXH7RDD : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factNGROP5SNKD6D factPRFJLNI6W5SF (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem factJ6C33BNT56MB : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factNGROP5SNKD6D factCNZIATXH7RDD (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem factV5VTJHSSN3P3 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factNGROP5SNKD6D (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem factHEXU44SQF4N3 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem factEQVGDS6AE6EQ : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic2ONNXVYZFURY _ _ factHEXU44SQF4N3 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem factJX3FBDEXTSWK : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic2ONNXVYZFURY _ _ factEQVGDS6AE6EQ (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)))
theorem factE6XCIZ3EPA4N : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow :=
  propLogicOVQ5B3QYRHE2 _ _ factJX3FBDEXTSWK (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.DoubleArrow)))
theorem fact6ZMYBR56GSU5 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2ONNXVYZFURY _ _ factWYYTXTCRNNG4 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
theorem factZHM3WHVCBBU4 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogicYBXLQPAK6EFF _ _ _ factV5VTJHSSN3P3 factCNZIATXH7RDD (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact3PCUU5SJFOXK : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h517 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h516 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogicXGS5HABBK3YX (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) factWYYTXTCRNNG4 factU3PRJYDN7N5L factHEXU44SQF4N3 h517
    exact h516
theorem factVHFYORSRS3CG : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow :=
  propLogic2ONNXVYZFURY _ _ factEQVGDS6AE6EQ (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.DoubleArrow)))
theorem factLC3GA4QODHDO : SeqCompactSpace TopologyByExample.DoubleArrow :=
  propLogicIRMZMUXRMMDI _ _ _ factJX3FBDEXTSWK fact6ZMYBR56GSU5 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
theorem factLLKCDQ2JHLPR : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact6RFMG6WABC4G : T2Space TopologyByExample.DoubleArrow :=
  propLogicOVQ5B3QYRHE2 _ _ factLLKCDQ2JHLPR (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem factPI6UDWACMIBI : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogicOVQ5B3QYRHE2 _ _ factLLKCDQ2JHLPR (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem factDGU55P33JTTY : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2ONNXVYZFURY _ _ factWYYTXTCRNNG4 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact35X5PUNVS27S : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow :=
  propLogicIRMZMUXRMMDI _ _ _ factHEXU44SQF4N3 factM3H5PIHFB7P2 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact7VR2GSCPEPBW : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogicQKUOGBVUO4YN _ _ _ _ fact6RFMG6WABC4G factPI6UDWACMIBI factDGU55P33JTTY (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem factR6PMGY3QPG7G : Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space = Cardinal.continuum := TopologyByExample.CardinalityOnlyMainClosures.firstCountableCorsonNonEberlein_cardinalityContinuum
theorem factCYVZILQG7AEW : Cardinal.mk TopologyByExample.FirstCountableCorsonNonEberlein.Space ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factR6PMGY3QPG7G (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h1 := h1))
theorem factGJW6IU2KCVDK : CompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.compactSpace
theorem factKPUZ3ISKC2JU : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.hereditarilyParacompactSpace
theorem factE3BJSZGHRY5Y : T2Space TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.t2Space
theorem factA5OLWYSGIUUI : CompletelyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factKPUZ3ISKC2JU factE3BJSZGHRY5Y (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem factFSLCPN4TRY3Q : ¬(PreconnectedSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := TopologyByExample.FirstCountableCorsonNonEberlein.not_preconnectedSpace
theorem fact4BSGAUJBJ664 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic2LID34P6SCUI _ _ factKPUZ3ISKC2JU (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem factU6QFYDYQNJN7 : TopologyByExample.CorsonCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.corsonCompactSpace
theorem factJCHATGQTPS6J : ¬(∀ S : Set (Set TopologyByExample.FirstCountableCorsonNonEberlein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FirstCountableCorsonNonEberlein.not_ccc
theorem factZNEMMCUDOVCW : ¬(TopologyByExample.CountableSpread TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogicBTI3WTX5LYSO _ _ factJCHATGQTPS6J (fun _ ↦ «conditional_rule.countable-spread-implies-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem factFNNJWAXQC2Q2 : FirstCountableTopology TopologyByExample.FirstCountableCorsonNonEberlein.Space := TopologyByExample.FirstCountableCorsonNonEberlein.firstCountableTopology
theorem fact2I6SZU4R3EIH : FrechetUrysohnSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic2ONNXVYZFURY _ _ factFNNJWAXQC2Q2 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem factQX44ME3CKP6Y : SequentialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic2ONNXVYZFURY _ _ fact2I6SZU4R3EIH (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact33AEKCBGGCXX : TopologyByExample.CountablyTightSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factQX44ME3CKP6Y (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem factXVNCKHT5HIQO : CountablyCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic2ONNXVYZFURY _ _ factGJW6IU2KCVDK (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem fact6NTU7QQ6BJCC : ¬(TopologyByExample.DyadicSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogicBTI3WTX5LYSO _ _ factJCHATGQTPS6J (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem factTVZJ523JGDEX : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) := TopologyByExample.FirstCountableCorsonNonEberlein.not_eberleinCompactSpace
theorem factH6YGRYUHWE73 : ¬(Finite TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factE3BJSZGHRY5Y factTVZJ523JGDEX (fun _ _ ↦ «conditional_rule.finite-t2-implies-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem factL6A2F23BXM2Q : TopologyByExample.CompactTests.KOmega false TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic2ONNXVYZFURY _ _ factGJW6IU2KCVDK (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem factOBMG5NEVGI6U : ¬(TopologyByExample.GDeltaSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factL6A2F23BXM2Q factZNEMMCUDOVCW (fun _ h2 ↦ «conditional_rule.gdelta-space-k-omega-1-space-implies-countable-spread» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h2 := h2))
theorem factRJL4VBGKKJWQ : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogicBTI3WTX5LYSO _ _ factJCHATGQTPS6J (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem factCXX4A2CTGG75 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogicHSOW4744KAQM _ _ factRJL4VBGKKJWQ (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem factVNQIBCC2NA5P : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factGJW6IU2KCVDK factTVZJ523JGDEX (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem factH26SBHIV6C4Q : ¬(PerfectlyNormalSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space) :=
  propLogicBTI3WTX5LYSO _ _ factOBMG5NEVGI6U (fun _ ↦ «conditional_rule.perfectly-normal-implies-gdelta-space» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem factYMC6UMJVD2Z3 : TopologyByExample.RadialSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogic2ONNXVYZFURY _ _ fact2I6SZU4R3EIH (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem factDI2RCENWXP75 : SeqCompactSpace TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factQX44ME3CKP6Y factXVNCKHT5HIQO (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)))
theorem factPUKIBX7QNL2U : TopologyByExample.WeightAtMostContinuum TopologyByExample.FirstCountableCorsonNonEberlein.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factFNNJWAXQC2Q2 factCYVZILQG7AEW (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FirstCountableCorsonNonEberlein.Space)) (h2 := h2))
theorem factI7OFAYUYKGHR : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
theorem factKDFL6T4CERYX : Cardinal.mk TopologyByExample.FortTwoToC.Space = 2 ^ Cardinal.continuum := TopologyByExample.FortTwoToC.cardinality
theorem factZIKALGEEBL6E : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space < 2 ^ Cardinal.continuum) :=
  propLogic5WFBFOOQH3TN _ _ factKDFL6T4CERYX (fun h1 ↦ «conditional_rule.cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c» (X := (TopologyByExample.FortTwoToC.Space)) (h1 := h1))
theorem factDEBE6IUXNGFQ : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogicHSOW4744KAQM _ _ factZIKALGEEBL6E (fun h1 ↦ «conditional_rule.at-most-c-implies-less-than-2-to-c» (X := (TopologyByExample.FortTwoToC.Space)) (h1 := h1))
theorem factD2LAZ6SLI7FY : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem factC2LD6EID6CN2 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factD2LAZ6SLI7FY (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact4WJLSJXGPYTC : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factC2LD6EID6CN2 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factPQHVF2AGLFBD : CompletelyNormalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factI7OFAYUYKGHR (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factDBSYJAJKVQFR : TopologyByExample.UltraparacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factI7OFAYUYKGHR (fun _ ↦ «conditional_rule.almost-discrete-implies-ultraparacompact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factAHY4HSGRXRY3 : TotallySeparatedSpace TopologyByExample.FortTwoToC.Space :=
  propLogicB6XQEAJICZUX _ _ _ factC2LD6EID6CN2 factDBSYJAJKVQFR (fun _ _ ↦ «conditional_rule.corson-compact-ultraparacompact-implies-totally-separated» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factFPHELOTEZLCO : TotallyDisconnectedSpace TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factAHY4HSGRXRY3 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factY44TPLLBPOZS : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic5WFBFOOQH3TN _ _ factI7OFAYUYKGHR (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factYNUVKO4TE2EY : ¬(PreconnectedSpace TopologyByExample.FortTwoToC.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factFPHELOTEZLCO factY44TPLLBPOZS (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factJNCWB67SN4MT : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact6OWNHUPOCXLM : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FortTwoToC.Space) :=
  propLogic2LID34P6SCUI _ _ factJNCWB67SN4MT (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact6DWMH6SKLV7F : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem factWH6HOEJ2V4Q6 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ fact6DWMH6SKLV7F (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factZVCKO4AFFPXF : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic35ABAMOZBBM3 _ _ _ factI7OFAYUYKGHR factWH6HOEJ2V4Q6 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact2F43EBUMJVVB : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factC2LD6EID6CN2 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factDCC4QNC222MC : SequentialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ fact2F43EBUMJVVB (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factB5EROFDRKRVN : TopologyByExample.CountablyTightSpace TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factDCC4QNC222MC (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factUNHH6USWRCSQ : CountablyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ fact4WJLSJXGPYTC (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factXL5FRITCNBE5 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factJNCWB67SN4MT factWH6HOEJ2V4Q6 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factCYRCHJDVSCFT : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factC2LD6EID6CN2 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact44XH3O3ZOPJ4 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact2F43EBUMJVVB factY44TPLLBPOZS (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact4TQE5EMTVIBU : ¬(ExtremallyDisconnected TopologyByExample.FortTwoToC.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factCYRCHJDVSCFT fact44XH3O3ZOPJ4 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factCE5UAIGJQ7HE : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ fact6DWMH6SKLV7F (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factFQKAQDVCYZC7 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factCE5UAIGJQ7HE (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factQJ3OAQK5RQHC : ¬(TopologyByExample.FSpace TopologyByExample.FortTwoToC.Space) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ fact4WJLSJXGPYTC factCYRCHJDVSCFT factFQKAQDVCYZC7 fact6OWNHUPOCXLM (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (h4 := h4))
theorem factDTVAOUG7MAUL : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogicEMO6OAIAHIKJ _ _ _ _ _ fact4WJLSJXGPYTC factCYRCHJDVSCFT factJNCWB67SN4MT factWH6HOEJ2V4Q6 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factFQRKGSYNHZJO : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factCYRCHJDVSCFT (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factSRRF2PPWFUPQ : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FortTwoToC.Space :=
  propLogic64LFZQ3K5FAQ _ _ _ factFQRKGSYNHZJO fact44XH3O3ZOPJ4 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem factGHTAYTMPYPSB : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
theorem factER7QJZGDO7KY : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factZVCKO4AFFPXF (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factZHB4VHYFTL2F : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogicHSOW4744KAQM _ _ factER7QJZGDO7KY (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factPR5S4H7ZNX2D : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ fact4WJLSJXGPYTC factXL5FRITCNBE5 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factZWXI3AVTVBPE : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h631 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
  have h628 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogicZZGHTQPGM6GV (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) factC2LD6EID6CN2 factPR5S4H7ZNX2D h631
  exact h628
theorem fact5LKO5SUSXEU2 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factGHTAYTMPYPSB (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factEQKV4KHPLLF3 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factUNHH6USWRCSQ factDTVAOUG7MAUL (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factDW5VBLM4TWIX : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ fact2F43EBUMJVVB (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factYGZG7QJKMZ7F : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogicVXPYTCAQVOBL _ _ _ fact4WJLSJXGPYTC factJNCWB67SN4MT (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factVNEYAVCNQRSQ : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogicDPJCKFJ5PK3S _ _ _ _ fact5LKO5SUSXEU2 factCYRCHJDVSCFT factJNCWB67SN4MT (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factJIIPJCNEI63Y : Cardinal.mk TopologyByExample.FranklinCompact.Space ≤ Cardinal.continuum := TopologyByExample.FranklinCompact.cardinalityAtMostContinuum
theorem factRC3FUE2NFOHG : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem factFAQIG5DQJV4H : ¬(CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_completelyNormalSpace
theorem factUWOM2CZDALP3 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem factBXZE7NGBNAYX : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem fact7GPQMHMZ2FWU : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factBXZE7NGBNAYX (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factRHHUEEHVIU3S : TotallyDisconnectedSpace TopologyByExample.FranklinCompact.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factUWOM2CZDALP3 fact7GPQMHMZ2FWU (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factTNUGHZRTCVX6 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
theorem factUO6I45WEVW4M : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factRC3FUE2NFOHG factTNUGHZRTCVX6 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact2CT6LYGHURXK : ¬(DiscreteTopology TopologyByExample.FranklinCompact.Space) :=
  propLogicHSOW4744KAQM _ _ factUO6I45WEVW4M (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factMCMRDRU3ELGX : ¬(PreconnectedSpace TopologyByExample.FranklinCompact.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factRHHUEEHVIU3S fact2CT6LYGHURXK (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact5VU652EE3NVX : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.FranklinCompact.Space) :=
  propLogic2LID34P6SCUI _ _ factUWOM2CZDALP3 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factNYM7LZU4CV6S : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact2C3Y6Q7X4HUX : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogicHSOW4744KAQM _ _ factNYM7LZU4CV6S (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factAEOQW4B4QPH7 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
theorem fact7REO7X5VBPRO : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogicHSOW4744KAQM _ _ factAEOQW4B4QPH7 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factC3TI6OPIVH46 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.separableSpace
theorem fact5RBRYQTI42O5 : ∀ S : Set (Set TopologyByExample.FranklinCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factC3TI6OPIVH46 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factVLPGSHHQMWD3 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem factTEJQOTZ3D6ZQ : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factVLPGSHHQMWD3 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factEZ3MOJN4UPKM : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ fact5RBRYQTI42O5 factUO6I45WEVW4M (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2))
theorem factRA7XJQW73JG6 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factRC3FUE2NFOHG factUWOM2CZDALP3 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factRYLFTEEO3W5O : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factBXZE7NGBNAYX factTNUGHZRTCVX6 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factITQXECPRCPI5 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factRA7XJQW73JG6 factRYLFTEEO3W5O (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factUD4YVGD7Q5L4 : ¬(ExtremallyDisconnected TopologyByExample.FranklinCompact.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factBXZE7NGBNAYX factITQXECPRCPI5 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factLWF364ITCI4I : ¬(TopologyByExample.FSpace TopologyByExample.FranklinCompact.Space) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ factRC3FUE2NFOHG factBXZE7NGBNAYX factRYLFTEEO3W5O fact5VU652EE3NVX (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.FranklinCompact.Space)) (h4 := h4))
theorem factEIF6WO4HPCG6 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogicHSOW4744KAQM _ _ factNYM7LZU4CV6S (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factKOSUUJDHOPB6 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FranklinCompact.Space :=
  propLogicFEAQZA76HAL6 _ _ _ factRA7XJQW73JG6 factRYLFTEEO3W5O (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.FranklinCompact.Space)) (h2 := h2))
theorem factSPKR4ATCU4V4 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factBXZE7NGBNAYX factFAQIG5DQJV4H (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factBRMAT63EQX53 : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := by
  have h681 : (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FranklinCompact.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.FranklinCompact.Space)
  have h680 : ¬(∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.FranklinCompact.Space) (∃ o : LinearOrder TopologyByExample.FranklinCompact.Space, @OrderTopology TopologyByExample.FranklinCompact.Space _ o.toPreorder) factFAQIG5DQJV4H h681
  exact h680
theorem factJ2AOR2TJVROL : ParacompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2ONNXVYZFURY _ _ factRC3FUE2NFOHG (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factFBROMSH5GSO3 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinCompact.Space) :=
  propLogicBTI3WTX5LYSO _ _ factFAQIG5DQJV4H (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factO7UQWY7RDTW3 : ¬(TopologyByExample.RadialSpace TopologyByExample.FranklinCompact.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factTEJQOTZ3D6ZQ factNYM7LZU4CV6S (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact2A2KWPDAAIQD : TopologyByExample.WeightAtMostContinuum TopologyByExample.FranklinCompact.Space :=
  propLogic6OOMF226FIUI _ _ _ _ factRC3FUE2NFOHG factBXZE7NGBNAYX factJIIPJCNEI63Y (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FranklinCompact.Space)) (h3 := h3))
theorem factWKO3QUECFLR2 : ZeroDimensionalSpace TopologyByExample.FranklinCompact.Space :=
  propLogicDPJCKFJ5PK3S _ _ _ _ factJ2AOR2TJVROL factBXZE7NGBNAYX factUWOM2CZDALP3 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FranklinCompact.Space)))
theorem factQ7HNBHGAPOPF : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
theorem factEMGS4N55NZXA : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factQ7HNBHGAPOPF (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact3IBJFTWI3RUR : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem factK7EQZ7JVTK5G : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem factQVCHBRIFVZHN : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogicMWKKQGY7A2YT _ _ factEMGS4N55NZXA (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)))
theorem factSSZ5MT6TJ7TC : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem factER6KDFUKZQIX : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factSSZ5MT6TJ7TC (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem factO766KS7GUQ2U : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2ONNXVYZFURY _ _ fact3IBJFTWI3RUR (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem factA63NVSGGRKAG : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem factNLV2U3WPK5HJ : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogicBTI3WTX5LYSO _ _ factK7EQZ7JVTK5G (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact65CBKLQEFMP6 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogicHSOW4744KAQM _ _ factNLV2U3WPK5HJ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem factGFBWPIXXCZBY : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factA63NVSGGRKAG fact65CBKLQEFMP6 (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space)))
theorem factJ6JPJ3RSHJNV : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic2ONNXVYZFURY _ _ factA63NVSGGRKAG (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem factMBSSATQUVHVW : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Helly.Space) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.helly_not_hasCountableDispersionSet
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factGPLGFUPIBT24 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := by
  have h709 : (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.Helly.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.Helly.Space)
  have h708 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.Helly.Space) (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) factK7EQZ7JVTK5G h709
  exact h708
theorem fact3QMZTUJTHBIP : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic2ONNXVYZFURY _ _ factJ6JPJ3RSHJNV (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space)))
theorem factCD4GP2WXJEGX : T2Space TopologyByExample.Helly.Space := inferInstance
theorem factJDXJ3TEIZWEV : T1Space TopologyByExample.Helly.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factCD4GP2WXJEGX (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
theorem factWQ5VZUXZBYHU : ¬(TotallyDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogicBTI3WTX5LYSO _ _ factMBSSATQUVHVW (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.Helly.Space)))
theorem factKFBHHXQGKG22 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factJDXJ3TEIZWEV factWQ5VZUXZBYHU (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)))
theorem factP4NTPMIEM6TP : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic2ONNXVYZFURY _ _ factJ6JPJ3RSHJNV (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem factVYGS5PGUWMYV : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factP4NTPMIEM6TP factO766KS7GUQ2U (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem factQCESBJOYM7GX : T0Space TopologyByExample.Helly.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factJDXJ3TEIZWEV (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact52YTN6KII44T : ¬(TotallySeparatedSpace TopologyByExample.Helly.Space) :=
  propLogicBTI3WTX5LYSO _ _ factWQ5VZUXZBYHU (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)))
theorem factIHLEG57BBU3F : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factQCESBJOYM7GX fact52YTN6KII44T (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Helly.Space)))
theorem fact7YDBE7P2X2UL : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem factDIAN5KLJY6EM : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factVK35K63J6UJA : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h732 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h731 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) factDIAN5KLJY6EM h732
    exact h731
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factHRVL7DIBQ5TE : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h734 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h733 : T2Space TopologyByExample.OpenLongRay := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) factDIAN5KLJY6EM h734
    exact h733
theorem factSSSCJYWGMKME : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem factO6TREBAM5TBR : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicZ5XGN2NQFVB3 _ _ _ _ factVK35K63J6UJA factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
theorem factI4UP2RVT34DS : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem factDN735ZKS3CKJ : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ factI4UP2RVT34DS (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem factRUQ65EJIT5I4 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem factXDMCQXA3HQ2V : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factRUQ65EJIT5I4 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact2IA6JFPZ7FDZ : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicCKJA4JJI635J _ _ _ factDN735ZKS3CKJ factXDMCQXA3HQ2V («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem factXDSGXKHRDHY7 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.CompactHausdorff.longCircle_radial
theorem factTH4KO2XCZMLJ : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic2LID34P6SCUI _ _ factXDSGXKHRDHY7 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-radial» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factU3GB6ULNG6PR : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
theorem factE763N4FKNJ4K : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
theorem factPKUXGHPLNBNU : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicHSOW4744KAQM _ _ factE763N4FKNJ4K (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factUNCEYRTH5C7K : T1Space TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factHRVL7DIBQ5TE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTMWPOO24U676 : Nonempty TopologyByExample.OpenLongRay := by
  have h750 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h750
theorem factCQ32UEHTP5IS : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h751 : Nonempty TopologyByExample.OpenLongRay := conditionTMWPOO24U676
  propLogicOVQ5B3QYRHE2 _ _ factUNCEYRTH5C7K (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact4OMAANSW3OAS : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicQM2ZADIZB74N _ _ factCQ32UEHTP5IS («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem factAGN26JBZK2DK : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
theorem fact6ROQQOQTFA5G : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factAGN26JBZK2DK («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OpenLongRay)))
theorem factDKR2ACZWJNJ2 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
theorem factO4I6DT6P2TF2 : SeqCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicDA662PRTXB2T _ _ factDKR2ACZWJNJ2 («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OpenLongRay)))
theorem factCPTUS6S7DHNH : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicEKXBWKHCEO2D _ _ _ factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
theorem factXQT64KS3H5WM : Cardinal.mk TopologyByExample.TodorcevicCorsonCompact.Space ≤ Cardinal.continuum := TopologyByExample.TodorcevicCorsonCompact.cardinalityAtMostContinuum
theorem factM33S2KCVV6J3 : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace
theorem factUHX3CKDXZGQT : CompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factM33S2KCVV6J3 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factEOFKXCTBDSBC : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.todorcevicCorsonCompact_hereditarilyParacompact
theorem fact35TTTOQQ5CBK : T2Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic2ONNXVYZFURY _ _ factM33S2KCVV6J3 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact3XEHBRR3G7V6 : CompletelyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factEOFKXCTBDSBC fact35TTTOQQ5CBK (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factXUEG7OMK5XSB : ZeroDimensionalSpace TopologyByExample.TodorcevicCorsonCompact.Space := TopologyByExample.TodorcevicCorsonCompact.zeroDimensionalSpace
theorem factIFPJB2Z3LQLX : ¬(FirstCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_firstCountableTopology
theorem factJFNVS63RNPON : ¬(SecondCountableTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogicBTI3WTX5LYSO _ _ factIFPJB2Z3LQLX (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factUXKL3F2NWDVT : ¬(IndiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogicHSOW4744KAQM _ _ factJFNVS63RNPON (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factCNDEEBMXWIKN : ¬(PreconnectedSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factXUEG7OMK5XSB factUXKL3F2NWDVT (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factWQB4N7NTSDOJ : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogicMWKKQGY7A2YT _ _ factXQT64KS3H5WM (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factPNXELAO5WYXN : ¬(∀ S : Set (Set TopologyByExample.TodorcevicCorsonCompact.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.TodorcevicCorsonCompact.not_ccc
theorem factBO75LXCZDR3H : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogicBTI3WTX5LYSO _ _ factPNXELAO5WYXN (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factJFYLOFJCH2RW : ¬(Countable TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogicHSOW4744KAQM _ _ factBO75LXCZDR3H (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factHSIALLMPTG4P : FrechetUrysohnSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic2ONNXVYZFURY _ _ factM33S2KCVV6J3 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact3AT6M5Q4NR7G : SequentialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic2ONNXVYZFURY _ _ factHSIALLMPTG4P (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact5WT5PUKGMA66 : TopologyByExample.CountablyTightSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact3AT6M5Q4NR7G (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factX5PVS5KX5ZPC : CountablyCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic2ONNXVYZFURY _ _ factUHX3CKDXZGQT (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factG42R7KV5B3VX : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_scatteredSpace
theorem factW7TYKALBJRUQ : ¬(DiscreteTopology TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogicHSOW4744KAQM _ _ factG42R7KV5B3VX (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factO7MMJ35N4TRV : ¬(TopologyByExample.DyadicSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogicBTI3WTX5LYSO _ _ factPNXELAO5WYXN (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factK7PRFQM6XFGO : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) := TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace
theorem factORQHPNG27EPW : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factHSIALLMPTG4P factW7TYKALBJRUQ (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factL2FLUMEBM2TB : ¬(ExtremallyDisconnected TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact35TTTOQQ5CBK factORQHPNG27EPW (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factWEE2DUH4ITTT : ¬(Finite TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogicHSOW4744KAQM _ _ factJFNVS63RNPON (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factJGNAH6463LB3 : ¬(TopologyByExample.FSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ factUHX3CKDXZGQT fact35TTTOQQ5CBK factWEE2DUH4ITTT factWQB4N7NTSDOJ (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h4 := h4))
theorem factZGBE2VVJVIKB : T1Space TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact35TTTOQQ5CBK (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factTOZJBMCKTLDH : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic64LFZQ3K5FAQ _ _ _ factZGBE2VVJVIKB factORQHPNG27EPW (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h2 := h2))
theorem factYV3JXZBOPG4Z : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogicHSOW4744KAQM _ _ factBO75LXCZDR3H (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factDFAVH6T74FZ5 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogicBTI3WTX5LYSO _ _ factIFPJB2Z3LQLX (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factULD36UL2A3DN : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := by
  have h807 : (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) → (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.TodorcevicCorsonCompact.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space)
  have h804 : ¬(∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) := propLogicZZGHTQPGM6GV (TopologyByExample.CorsonCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space) (∃ o : LinearOrder TopologyByExample.TodorcevicCorsonCompact.Space, @OrderTopology TopologyByExample.TodorcevicCorsonCompact.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.TodorcevicCorsonCompact.Space) factM33S2KCVV6J3 factDFAVH6T74FZ5 h807
  exact h804
theorem factYZ4FTDVUEHOR : ¬(PerfectlyNormalSpace TopologyByExample.TodorcevicCorsonCompact.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factX5PVS5KX5ZPC factIFPJB2Z3LQLX (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem factYTY6OKMB6ZAX : TopologyByExample.RadialSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic2ONNXVYZFURY _ _ factHSIALLMPTG4P (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact5IGXPOMJMYQC : SeqCompactSpace TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogicIRMZMUXRMMDI _ _ _ fact3AT6M5Q4NR7G factX5PVS5KX5ZPC (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)))
theorem fact26UEWSXVTFQF : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicCorsonCompact.Space :=
  propLogic6OOMF226FIUI _ _ _ _ factUHX3CKDXZGQT fact35TTTOQQ5CBK factXQT64KS3H5WM (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.TodorcevicCorsonCompact.Space)) (h3 := h3))
theorem factKOVPRFOR4KDD : Cardinal.mk (Circle × Circle) ≤ Cardinal.continuum :=
  propLogic42THJ6MRAORO _ _ fact4OMJWGQB52JK fact4OMJWGQB52JK (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (Circle)) (Y := (Circle)) (h1 := h1) (h2 := h2))
theorem factV64C2AT5MJKR : CompactSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factZDGZINGKFVX6 factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact7FJLRXFWQ66R : TopologyByExample.CorsonCompactSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factDGVY4QSE4H6D factDGVY4QSE4H6D (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact5QYCSIQXLGQL : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogicJV2H6D6THNJR _ _ _ _ factZDGZINGKFVX6 factWAWTMTDH57HF factBCSK4AP5S37X factBCSK4AP5S37X («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
theorem factTKO6SGY7NYV3 : ¬(DiscreteTopology (Circle × Circle)) :=
  have _h825 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicAHLBXSEGHYIE _ _ factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (Circle)))
theorem factA6JNWXPNA5SC : FirstCountableTopology (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factKYHRFZJUFH7A factKYHRFZJUFH7A (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
theorem fact5BGILKK75WWC : SeqCompactSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factYQ4BY4LAWPVG factYQ4BY4LAWPVG (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem factW4GWKEEKABAF : T1Space (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factOVXCWNN4WN4W factOVXCWNN4WN4W (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem factDOUG2WRTL3ZT : T2Space (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factWAWTMTDH57HF factWAWTMTDH57HF (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem factHHU6G7QOPSUU : TopologyByExample.WeightAtMostContinuum (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factUKNK7ELM27IC factUKNK7ELM27IC (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (Circle)))
theorem factS6JBHC3XODHW : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h838 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h839 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicZ3UQKDYSAYKN _ _ factQXCBVKXH47MD («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared00
