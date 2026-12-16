/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.CompactHausdorff.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.StandardCubeValues
public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Cardinals.StandardStoneCofinality
public import TopologyByExample.Cardinals.StandardStoneValues
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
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
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NoetherianTests
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.SuslinCantorCone
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BetaPairs
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalityBoundCoverage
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
public import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.Consolidated.AffineRotations
import TopologyByExample.Theorems.Consolidated.CantorOrbit
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import TopologyByExample.Theorems.Consolidated.FreeBoolean
import TopologyByExample.Theorems.Consolidated.FreeGroups
import TopologyByExample.Theorems.Consolidated.HomogeneousED
import TopologyByExample.Theorems.Consolidated.OcaTrivial
import TopologyByExample.Theorems.Consolidated.OkunevProduct
import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
import TopologyByExample.Theorems.Consolidated.SobolewskiContinuum
import TopologyByExample.Theorems.Consolidated.TbeOp0172
import TopologyByExample.Theorems.Consolidated.TbeOp0221
import TopologyByExample.Theorems.Consolidated.TbeOp0322
import TopologyByExample.Theorems.Consolidated.TbeOp0838
import TopologyByExample.Theorems.Consolidated.TbeOp0932
import TopologyByExample.Theorems.Consolidated.TbeOp1003
import TopologyByExample.Theorems.Consolidated.TbeOp3236
import TopologyByExample.Theorems.Consolidated.TbeOp3311
import TopologyByExample.Theorems.Consolidated.TbeOp4000
import TopologyByExample.Theorems.Consolidated.TbeOp4204
import TopologyByExample.Theorems.Consolidated.TreeLike
import TopologyByExample.Theorems.Consolidated.TreeLikePart02
import TopologyByExample.Theorems.Consolidated.WijsmanBaire
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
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
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomotopyMore
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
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
import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrdinalClosure
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PiCharacterTransfers
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealCardinalities
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationQuotientProduct
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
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
public import TopologyByExample.Theorems.UltranormalAndRealcompact
import TopologyByExample.Theorems.UniformCone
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
namespace TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared01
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
theorem fact3J6L3TXIJNFU : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
theorem factH2QKYGLQH4PR : SigmaCompactSpace (ℕ → Bool) :=
  propLogicLDO37SWA2XSL _ _ factDQORMFDCDOSA («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact7MBE5QM3AHDX : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem factGV3FNNNYAAQM : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem factWLNOF4B3FWBZ : TopologyByExample.SubmetrizableSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factGV3FNNNYAAQM (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (Bool)))
theorem factUYUA7RJ2GPNJ : TopologyByExample.SubmetrizableSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factWLNOF4B3FWBZ («conditional_rule.countable-power-submetrizable» (X := (Bool)))
theorem factUUCO5DOJGJFC : TopologyByExample.CountablyTightSpace (ℕ → Bool) :=
  propLogicNA4FZDH3CX7X _ _ _ factH2QKYGLQH4PR factUYUA7RJ2GPNJ (fun _ _ ↦ «conditional_rule.sigma-compact-submetrizable-implies-countable-tightness» (X := (ℕ → Bool)))
theorem factIJJXE2CG42CZ : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ factUUCO5DOJGJFC («conditional_rule.alexandroff-duplicate-countable-tightness» (X := (ℕ → Bool)))
theorem factMRAG3HFSXI6Z : ¬(TopologyByExample.DyadicSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3J6L3TXIJNFU (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem factGGJ36F4VEAKO : FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.firstCountableTopology
theorem factGB5GQ6N5W554 : ¬(HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3J6L3TXIJNFU (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem factCXZM6464L3HT : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3J6L3TXIJNFU (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem factNWYNY2YDFVHN : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicHSOW4744KAQM _ _ factCXZM6464L3HT (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem factUALHLJXZ5F6V : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem factXPUREMU64WBM : SecondCountableTopology Bool :=
  propLogic2ONNXVYZFURY _ _ factUALHLJXZ5F6V (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem factBT7MKTLRPNFQ : SecondCountableTopology (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factXPUREMU64WBM («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact67M2YIJSVZ5N : LindelofSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factBT7MKTLRPNFQ (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
theorem factKARI2OJD7JQ6 : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ fact67M2YIJSVZ5N («conditional_rule.alexandroff-duplicate-lindelof» (X := (ℕ → Bool)))
theorem factPAPHR2ZFGNVD : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder) := TopologyByExample.AlexandroffDuplicateCantor.not_linearlyOrderable
theorem factQSNBNAICVQZC : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factKARI2OJD7JQ6 factCXZM6464L3HT (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem factM4TM5SNPEIIX : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ factKARI2OJD7JQ6 factGB5GQ6N5W554 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
theorem factDXS7A3AEBYTZ : TopologyByExample.ScatteredSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem factC3WPRN7K3TTP : SeqCompactSpace Bool :=
  propLogicVXPYTCAQVOBL _ _ _ factDQORMFDCDOSA factDXS7A3AEBYTZ (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (Bool)))
theorem factFMHGCWFU3HG5 : SeqCompactSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factC3WPRN7K3TTP («conditional_rule.countable-power-sequentially-compact» (X := (Bool)))
theorem factH2AHY6CG4IWW : SeqCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ factFMHGCWFU3HG5 («conditional_rule.alexandroff-duplicate-sequentially-compact» (X := (ℕ → Bool)))
theorem factLKYBW25C66W2 : T2Space Bool :=
  propLogic2ONNXVYZFURY _ _ factGV3FNNNYAAQM (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem factE6LKLEVN3DST : T2Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factLKYBW25C66W2 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem factMTUEYHXTSV3W : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicKYWSBY647C7G _ _ factE6LKLEVN3DST («conditional_rule.alexandroff-duplicate-t2» (X := (ℕ → Bool)))
theorem factYLSRZDC6GL7L : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factGGJ36F4VEAKO factQAHRRFPIUSEZ (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h2 := h2))
theorem factC64RAF3DNLIU : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
theorem factGWOTX2T5WLQL : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.injectivelyPathConnectedSpace
theorem fact4S52U4AITTSC : Cardinal.mk TopologyByExample.AlexandroffSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.alexandroffSquare
theorem factEWCMZ7W3NYDV : Cardinal.mk TopologyByExample.AlexandroffSquare ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ fact4S52U4AITTSC (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h1 := h1))
theorem factZZVARKLDOYBJ : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem factXF4ZGH2DA7LT : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem factWPNR6GI5GQJW : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic2ONNXVYZFURY _ _ factGWOTX2T5WLQL (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem factWNPUHJW43KAM : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factWPNR6GI5GQJW (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem factSVU3IUWO4PRK : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact4QIM27B2EO2E : SeqCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.seqCompactSpace
theorem fact6MBT7K2KFH3G : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.AlexandroffSquare) :=
  propLogicZGL55DEJL2HQ _ _ _ factSVU3IUWO4PRK fact4QIM27B2EO2E (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact453N2PEUYAEX : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.CompactHausdorff.alexandroffSquare_eberleinCompact
theorem factLJAHRVGJU5AL : TopologyByExample.CorsonCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogicOVQ5B3QYRHE2 _ _ fact453N2PEUYAEX (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem factEGZG6ZQIZQP7 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.AlexandroffSquare) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.alexandroffSquare_not_hasCountableDispersionSet
theorem fact3J3WBB5FV576 : ¬(Countable TopologyByExample.AlexandroffSquare) :=
  propLogicHSOW4744KAQM _ _ factEGZG6ZQIZQP7 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.AlexandroffSquare)))
theorem factUX2ETHJ7NYSX : ¬(∀ S : Set (Set TopologyByExample.AlexandroffSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffSquare.not_countableChainCondition
theorem fact2BPWZXOFLPLL : FrechetUrysohnSpace TopologyByExample.AlexandroffSquare :=
  propLogic2ONNXVYZFURY _ _ factLJAHRVGJU5AL (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffSquare)))
theorem factJJNK7CLPF6B3 : SequentialSpace TopologyByExample.AlexandroffSquare :=
  propLogic2ONNXVYZFURY _ _ fact2BPWZXOFLPLL (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.AlexandroffSquare)))
theorem factGEFAVG6FBZHR : TopologyByExample.CountablyTightSpace TopologyByExample.AlexandroffSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factJJNK7CLPF6B3 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.AlexandroffSquare)))
theorem factALWHARIXWMZN : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
theorem factDQ3ODNGGHPG7 : ¬(SecondCountableTopology TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factALWHARIXWMZN (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem factTK4SHPQ3ON7N : ¬(Finite TopologyByExample.AlexandroffSquare) :=
  propLogicHSOW4744KAQM _ _ factDQ3ODNGGHPG7 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem factMWAYUFYM7ND5 : ¬(TopologyByExample.FSpace TopologyByExample.AlexandroffSquare) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ factZZVARKLDOYBJ factSVU3IUWO4PRK factTK4SHPQ3ON7N fact6MBT7K2KFH3G (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.AlexandroffSquare)) (h4 := h4))
theorem factYMZMCC7GCRIO : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.AlexandroffSquare :=
  propLogicFEAQZA76HAL6 _ _ _ fact4QIM27B2EO2E factTK4SHPQ3ON7N (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.AlexandroffSquare)) (h2 := h2))
theorem factLUJRQX5JUUFF : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4UB2S7LKD7V7 _ _ _ factSVU3IUWO4PRK factXF4ZGH2DA7LT (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem factPPHTEE5VIXSR : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factUX2ETHJ7NYSX (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact4K6OHSZU25KL : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.AlexandroffSquare) :=
  propLogicHSOW4744KAQM _ _ factPPHTEE5VIXSR (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.AlexandroffSquare)))
theorem factIVQHR6TJ2TEY : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factALWHARIXWMZN (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem factA2QEQBUWDNCX : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factXF4ZGH2DA7LT (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem factUV4ANKHM5FVD : TopologyByExample.RadialSpace TopologyByExample.AlexandroffSquare :=
  propLogic2ONNXVYZFURY _ _ fact2BPWZXOFLPLL (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.AlexandroffSquare)))
theorem factZQX6IDYA3CIK : T1Space TopologyByExample.AlexandroffSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factSVU3IUWO4PRK (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
theorem factPPDSJWS7PQNU : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factEGZG6ZQIZQP7 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.AlexandroffSquare)))
theorem factFSHEHO4ZJESH : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) :=
  propLogicPO62FX7M2V75 _ _ _ factZQX6IDYA3CIK factPPDSJWS7PQNU (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem factG332UYQGEQXY : T0Space TopologyByExample.AlexandroffSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factZQX6IDYA3CIK (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffSquare)))
theorem factTMZH3H2Q7M4L : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factPPDSJWS7PQNU (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem factMNOKCKFFB3NS : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlexandroffSquare :=
  propLogic6OOMF226FIUI _ _ _ _ factZZVARKLDOYBJ factSVU3IUWO4PRK factEWCMZ7W3NYDV (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.AlexandroffSquare)) (h3 := h3))
theorem fact36D2E5ILO3RR : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogicCEAWPNL42FWE _ _ _ factG332UYQGEQXY factTMZH3H2Q7M4L (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlexandroffSquare)))
theorem factYF3QPFF3ZK36 : CompactSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.compactSpace
theorem fact2WZK6DDREPIE : ¬(∀ S : Set (Set TopologyByExample.BetaHalfLineRemainder.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.BetaHalfLineRemainder.not_countableChainCondition
theorem fact5PFABXT7LS7S : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factYF3QPFF3ZK36 fact2WZK6DDREPIE (fun _ _ ↦ «conditional_rule.compact-admits-group-implies-ccc» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factYCI6JUKMKBUT : TopologyByExample.CompactTests.KOmega false TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogic2ONNXVYZFURY _ _ factYF3QPFF3ZK36 (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factIYOHYGBCZFT5 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact2WZK6DDREPIE (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factT7VVVHY5HSC2 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factYCI6JUKMKBUT factIYOHYGBCZFT5 (fun _ h2 ↦ «conditional_rule.anticompact-k-omega-1-space-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h2 := h2))
theorem factBST56MIXOPDZ : T2Space TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.t2Space
theorem factENNEMNVZOQEH : NormalSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogicB6XQEAJICZUX _ _ _ factYF3QPFF3ZK36 factBST56MIXOPDZ (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factFK2J7KDB7GYP : TopologyByExample.FSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.fSpace
theorem fact5BCZUPLRQAHN : TopologyByExample.ZeroSetFSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factENNEMNVZOQEH factFK2J7KDB7GYP (fun _ _ ↦ «conditional_rule.normal-f-space-implies-zero-set-f-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factEMBWUWRB7P5E : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact2WZK6DDREPIE (fun _ ↦ «conditional_rule.noetherian-implies-ccc» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factYWONGS2XB46K : ¬(Finite TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicHSOW4744KAQM _ _ factEMBWUWRB7P5E (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factIQVCZUHUIQNV : ¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space < 2 ^ Cardinal.continuum) :=
  propLogicX6PTU753N6GJ _ _ _ _ _ factYF3QPFF3ZK36 factBST56MIXOPDZ fact5BCZUPLRQAHN factYWONGS2XB46K (fun _ _ _ h4 ↦ «conditional_rule.compact-t2-zero-set-f-space-not-finite-implies-not-cardinality-less-than-2-to-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h4 := h4))
theorem factLDUFAPAM3I5C : ¬(Cardinal.mk TopologyByExample.BetaHalfLineRemainder.Space ≤ Cardinal.continuum) :=
  propLogicHSOW4744KAQM _ _ factIQVCZUHUIQNV (fun h1 ↦ «conditional_rule.at-most-c-implies-less-than-2-to-c» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h1 := h1))
theorem factQM7LJYLPAXTZ : TopologyByExample.ContainsBetaNat TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogicGNMDZKDMK7SW _ _ _ _ _ factFK2J7KDB7GYP factYF3QPFF3ZK36 factBST56MIXOPDZ factYWONGS2XB46K (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h4 := h4))
theorem factV3XHENGWA7VN : ¬(CompletelyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic27A7SAUGIGCQ _ _ factQM7LJYLPAXTZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factUV2YJDZISID6 : TopologyByExample.RealcompactSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogicB6XQEAJICZUX _ _ _ factYF3QPFF3ZK36 factBST56MIXOPDZ (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact5CCJ46C24GV5 : CompletelyRegularSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factUV2YJDZISID6 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factCRYOUV424E5M : PreconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.preconnectedSpace
theorem factIIMBVYR64XHB : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factYCI6JUKMKBUT factBST56MIXOPDZ (fun h1 _ ↦ «conditional_rule.k-omega-1-space-t2-implies-functionally-hausdorff» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h1 := h1))
theorem factNHCMBC2TONGQ : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factIIMBVYR64XHB factFK2J7KDB7GYP (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition3PDT2RZWJ7W4 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := by
  have h149 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.nonempty_space
  exact h149
theorem factR72RSG7W3DBD : ¬(DiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  have _h150 : Nonempty TopologyByExample.BetaHalfLineRemainder.Space := condition3PDT2RZWJ7W4
  propLogicBTI3WTX5LYSO _ _ fact5PFABXT7LS7S (fun _ ↦ «conditional_rule.discrete-nonempty-implies-admits-topological-group-structure» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factRYLNODNVMK5S : ¬(FrechetUrysohnSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factNHCMBC2TONGQ factR72RSG7W3DBD (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factPD7DTRLL22QM : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicHSOW4744KAQM _ _ factRYLNODNVMK5S (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factOPYQ2XGUG6CU : ¬(Countable TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicHSOW4744KAQM _ _ factIYOHYGBCZFT5 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factB447FXRMP3Z3 : ¬(TopologyByExample.CountableSpread TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact2WZK6DDREPIE (fun _ ↦ «conditional_rule.countable-spread-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factFUQF6AI3A2ZV : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic5WFBFOOQH3TN _ _ factQM7LJYLPAXTZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factXXXMNXU2HVAV : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact2WZK6DDREPIE (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factDJVDXO3VBQBF : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicBTI3WTX5LYSO _ _ factPD7DTRLL22QM (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factFKTZWI2O7HQU : ¬(PreirreducibleSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact2WZK6DDREPIE (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factAR45UHK7ASQW : ¬(ExtremallyDisconnected TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factCRYOUV424E5M factFKTZWI2O7HQU (fun _ _ ↦ «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factIJ2FEDPIVLHX : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicW4EMBPZ3VI3T _ _ _ _ factFK2J7KDB7GYP fact5CCJ46C24GV5 factBST56MIXOPDZ (fun _ _ _ ↦ «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factWN2IHFMOCTEK : ¬(FirstCountableTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicMOXRQAPASZVF _ _ _ factIJ2FEDPIVLHX factT7VVVHY5HSC2 (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h2 := h2))
theorem fact64JSQI3ATAS4 : ¬(TopologyByExample.GDeltaSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factYCI6JUKMKBUT factB447FXRMP3Z3 (fun _ h2 ↦ «conditional_rule.gdelta-space-k-omega-1-space-implies-countable-spread» (X := (TopologyByExample.BetaHalfLineRemainder.Space)) (h2 := h2))
theorem factTHN6RTHGBCSD : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic5WFBFOOQH3TN _ _ factQM7LJYLPAXTZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factINYKB3ILBRZE : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicHSOW4744KAQM _ _ factIYOHYGBCZFT5 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factUPKPQQA3KTOK : ¬(IndiscreteTopology TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicBTI3WTX5LYSO _ _ factFKTZWI2O7HQU (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factPKW2QZBW2HWJ : T1Space TopologyByExample.BetaHalfLineRemainder.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factBST56MIXOPDZ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact7LQL3IHCNAVX : ¬(TopologyByExample.PSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factPKW2QZBW2HWJ factT7VVVHY5HSC2 (fun _ _ ↦ «conditional_rule.p-space-t1-implies-anticompact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact4UPFUTRIQ7EK : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := by
  have h185 : (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space) → (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) → (TopologyByExample.PSpace TopologyByExample.BetaHalfLineRemainder.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaHalfLineRemainder.Space
    intro h1 h2
    let : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space := h1
    first
    | exact («conditional_rule.sequentially-discrete-linearly-orderable-implies-p-space» (X := X) (h2 := h2) : TopologyByExample.PSpace TopologyByExample.BetaHalfLineRemainder.Space)
    | exact («conditional_rule.sequentially-discrete-linearly-orderable-implies-p-space» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.PSpace TopologyByExample.BetaHalfLineRemainder.Space)
  have h180 : ¬(∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) := propLogicNDFIW4KYMVYV (∃ o : LinearOrder TopologyByExample.BetaHalfLineRemainder.Space, @OrderTopology TopologyByExample.BetaHalfLineRemainder.Space _ o.toPreorder) (TopologyByExample.PSpace TopologyByExample.BetaHalfLineRemainder.Space) (TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BetaHalfLineRemainder.Space) factNHCMBC2TONGQ fact7LQL3IHCNAVX h185
  exact h180
theorem factIGFKL4OGMKC7 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factYF3QPFF3ZK36 factXXXMNXU2HVAV (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factUO7JYCBHTNE3 : ¬(PerfectlyNormalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact64JSQI3ATAS4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-gdelta-space» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact2I3JZDNPGHU3 : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic5WFBFOOQH3TN _ _ factQM7LJYLPAXTZ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-radial» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factI7JP5ZWWKY3U : ¬(TotallyDisconnectedSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factCRYOUV424E5M factR72RSG7W3DBD (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factHPQOSYN2RFFD : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factPKW2QZBW2HWJ factI7JP5ZWWKY3U (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem fact3CZKVQJ7OKOS : ¬(SequentialSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factNHCMBC2TONGQ factR72RSG7W3DBD (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factT3APC5R6AON6 : ¬(SeqCompactSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogicAMRZNMI74BUA _ _ _ factQM7LJYLPAXTZ factBST56MIXOPDZ (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factSYSANJY3JUSN : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaHalfLineRemainder.Space := TopologyByExample.BetaHalfLineRemainder.weightAtMostContinuum
theorem factK7I6FMAOFC6K : ¬(ZeroDimensionalSpace TopologyByExample.BetaHalfLineRemainder.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factCRYOUV424E5M factUPKPQQA3KTOK (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BetaHalfLineRemainder.Space)))
theorem factOJAJUNFMVFHD : TopologyByExample.ContainsBetaNat TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.containsBetaNat
theorem factBAMQ2XO5ER4W : ¬(Cardinal.mk TopologyByExample.BetaNatIdentifiedPair.Space ≤ Cardinal.continuum) :=
  propLogic27A7SAUGIGCQ _ _ factOJAJUNFMVFHD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem factM7BUSHEF6DDP : CompactSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.compactSpace
theorem fact3GRTISVV4AZD : ¬(CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic27A7SAUGIGCQ _ _ factOJAJUNFMVFHD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact5BRSFUA2NHEN : ¬(TopologyByExample.RadialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic5WFBFOOQH3TN _ _ factOJAJUNFMVFHD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem factTEWNLTYGZT6S : ¬(FrechetUrysohnSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicHSOW4744KAQM _ _ fact5BRSFUA2NHEN (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem factNW37YO6KWKOF : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicHSOW4744KAQM _ _ factTEWNLTYGZT6S (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact36FBSPNMDF4R : T2Space TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.t2Space
theorem factX7TCQBDTIWNS : ¬(SeqCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicAMRZNMI74BUA _ _ _ factOJAJUNFMVFHD fact36FBSPNMDF4R (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem factD7QUAD73OWKW : ¬(Countable TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factM7BUSHEF6DDP factX7TCQBDTIWNS (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact33455CIW4SBV : TopologicalSpace.SeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.separableSpace
theorem factCQLZPRKDMRNG : ∀ S : Set (Set TopologyByExample.BetaNatIdentifiedPair.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ fact33455CIW4SBV (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem factQ7H3CQQNAACT : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic5WFBFOOQH3TN _ _ factOJAJUNFMVFHD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact3OII5DAZIVAR : ¬(TopologyByExample.FSpace TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_fSpace
theorem fact3CE6M4MMPAFG : ¬(Finite TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3OII5DAZIVAR (fun _ ↦ «conditional_rule.finite-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact4XXTBPXU3VPN : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BetaNatIdentifiedPair.Space) := TopologyByExample.BetaNatIdentifiedPair.not_hasNontrivialConvergentSequence
theorem factVWIFJT76DP4D : ¬(TopologyByExample.DyadicSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicVAIWCZCIORJ4 _ _ _ fact3CE6M4MMPAFG fact4XXTBPXU3VPN (fun _ h2 ↦ «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2))
theorem fact7MNS5FRTBD63 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic5WFBFOOQH3TN _ _ factOJAJUNFMVFHD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem factB2NZ7ORCGMRI : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact7MNS5FRTBD63 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem factBYHPA7PYVZQI : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factCQLZPRKDMRNG factB2NZ7ORCGMRI (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)) (h2 := h2))
theorem factNOUEDAWUNIOE : ¬(ExtremallyDisconnected TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicHSOW4744KAQM _ _ fact3OII5DAZIVAR (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem factK3MWZJNWDFYW : T1Space TopologyByExample.BetaNatIdentifiedPair.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact36FBSPNMDF4R (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem factSJNLWY4USEXL : ¬(∀ x : TopologyByExample.BetaNatIdentifiedPair.Space, IsGδ ({x} : Set TopologyByExample.BetaNatIdentifiedPair.Space)) :=
  propLogic5WFBFOOQH3TN _ _ factOJAJUNFMVFHD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-gdelta-points» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem factENIQA4ZVMHKO : ¬(FirstCountableTopology TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factK3MWZJNWDFYW factSJNLWY4USEXL (fun _ _ ↦ «conditional_rule.first-countable-t1-implies-gdelta-points» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem factTDRBNWLGCOLS : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ factQ7H3CQQNAACT (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factNT6KIWTQVDKC : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := by
  have h241 : (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.BetaNatIdentifiedPair.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space)
  have h240 : ¬(∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) (∃ o : LinearOrder TopologyByExample.BetaNatIdentifiedPair.Space, @OrderTopology TopologyByExample.BetaNatIdentifiedPair.Space _ o.toPreorder) fact3GRTISVV4AZD h241
  exact h240
theorem factGMTL7KC43W6P : ¬(PerfectlyNormalSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3GRTISVV4AZD (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem fact75MDZNUD2WJT : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogic5WFBFOOQH3TN _ _ factOJAJUNFMVFHD (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem factY3XHL4YY2AIQ : ¬(SequentialSpace TopologyByExample.BetaNatIdentifiedPair.Space) :=
  propLogicBTI3WTX5LYSO _ _ factQ7H3CQQNAACT (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.BetaNatIdentifiedPair.Space)))
theorem factIBHINF43JPSX : ZeroDimensionalSpace TopologyByExample.BetaNatIdentifiedPair.Space := TopologyByExample.BetaNatIdentifiedPair.zeroDimensionalSpace
theorem fact5RWTF7NYENFW : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factKSLWHEGVZ7VW : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h249 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h248 : CompletelyNormalSpace (ℕ → Bool) := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact5RWTF7NYENFW h249
    exact h248
theorem fact6GFQAZL5XJ4F : ¬(Subsingleton Bool) :=
  have h253 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h253
  (by
    let X := Bool
    let h_nontrivial := h253
    exact (not_subsingleton X))
theorem factL2AEPAGEGLDJ : ¬(PreconnectedSpace Bool) :=
  propLogicNXLAYIACK4BU _ _ _ fact7MBE5QM3AHDX fact6GFQAZL5XJ4F (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem factR65YE3TFKFCS : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ factL2AEPAGEGLDJ («conditional_rule.countable-power-connected» (X := (Bool)))
theorem factEREFWQ6V76DC : ¬(TopologyByExample.ContainsBetaNat (ℕ → Bool)) :=
  propLogicMWKKQGY7A2YT _ _ factKSLWHEGVZ7VW (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (ℕ → Bool)))
theorem factHRTVXKA3AJGW : TopologyByExample.EberleinCompactSpace Bool :=
  propLogicB6XQEAJICZUX _ _ _ factDQORMFDCDOSA factGV3FNNNYAAQM (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Bool)))
theorem factHIU4YM3B2XH2 : TopologyByExample.CorsonCompactSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factHRTVXKA3AJGW (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Bool)))
theorem fact4JYKWYJPG7LA : TopologyByExample.CorsonCompactSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factHIU4YM3B2XH2 (fun _ ↦ «conditional_rule.countable-power-corson-compact» (X := (Bool)))
theorem factI4CIH7HY653J : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem factM6MNJHGZ2VKI : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ fact6GFQAZL5XJ4F («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem factZAKMKN2Y7EEF : TopologyByExample.EberleinCompactSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factHRTVXKA3AJGW (fun _ ↦ «conditional_rule.countable-power-eberlein-compact» (X := (Bool)))
theorem factLM2BJ5YAEWDI : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogicBTI3WTX5LYSO _ _ factL2AEPAGEGLDJ (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem factBGKIYVHWXL4T : ¬(PreirreducibleSpace Bool) :=
  propLogicHSOW4744KAQM _ _ factLM2BJ5YAEWDI (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Bool)))
theorem factYROHH5PF4ZNI : ¬(ExtremallyDisconnected (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ factBGKIYVHWXL4T («conditional_rule.countable-power-extremally-disconnected» (X := (Bool)))
theorem fact6JGW7JXF7SEC : ¬(TopologyByExample.FSpace (ℕ → Bool)) :=
  propLogicFMFBO3QBI4TO _ _ factLM2BJ5YAEWDI («conditional_rule.countable-power-f-space» (X := (Bool)))
theorem factZIAOTL3BEJVR : ¬(Finite (ℕ → Bool)) :=
  propLogicBTI3WTX5LYSO _ _ factI4CIH7HY653J (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
theorem factFTT4A2X52POO : FirstCountableTopology Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factXPUREMU64WBM (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem factRNSTAMWE3J3H : FirstCountableTopology (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factFTT4A2X52POO («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem factRVTVRTLUXKZB : FrechetUrysohnSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factRNSTAMWE3J3H (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → Bool)))
theorem factGPIYWK2LOKOY : TopologyByExample.HasNontrivialConvergentSequence (ℕ → Bool) :=
  propLogicFEAQZA76HAL6 _ _ _ factFMHGCWFU3HG5 factZIAOTL3BEJVR (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (ℕ → Bool)) (h2 := h2))
theorem factIFD54UPLY4ZX : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factGV3FNNNYAAQM («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem factX2VNRG3JJ6VV : TopologyByExample.HereditarilyParacompactSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factIFD54UPLY4ZX (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factGHDVPNCEIFKI : TopologyByExample.RadialSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h291 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (TopologyByExample.RadialSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (ℕ → Bool))
    have h290 : TopologyByExample.RadialSpace (ℕ → Bool) := propLogic2ONNXVYZFURY (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) (TopologyByExample.RadialSpace (ℕ → Bool)) fact5RWTF7NYENFW h291
    exact h290
theorem factNNXT7O6VL4F6 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ fact6GFQAZL5XJ4F («conditional_rule.countable-power-scattered» (X := (Bool)))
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
theorem fact5IR7TU5H3NMR : TopologyByExample.EberleinCompactSpace Circle :=
  propLogicB6XQEAJICZUX _ _ _ factZDGZINGKFVX6 factIY3QLZ5QH3WA (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (Circle)))
theorem factDGVY4QSE4H6D : TopologyByExample.CorsonCompactSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IR7TU5H3NMR (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (Circle)))
theorem factBWDBZK2R3JOV : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem factWTZG65JWWGJQ : SequentialSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factBWDBZK2R3JOV (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Circle)))
theorem factBCSK4AP5S37X : TopologyByExample.CountablyTightSpace Circle :=
  propLogicOVQ5B3QYRHE2 _ _ factWTZG65JWWGJQ (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Circle)))
theorem factFGOTL4JO656V : CountablyCompactSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factZDGZINGKFVX6 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem factWSKYWD4CNVIJ : TopologyByExample.DyadicSpace Circle :=
  propLogicB6XQEAJICZUX _ _ _ factZDGZINGKFVX6 factIY3QLZ5QH3WA (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Circle)))
theorem factZBOTCV46LJ37 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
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
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h347 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h347
theorem factE5O74DQ6ZXEW : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h348 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicMWKKQGY7A2YT _ _ factZBOTCV46LJ37 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem factKERS4CTTGX5K : ¬(TopologyByExample.SequentiallyDiscreteSpace Circle) :=
  propLogicHSOW4744KAQM _ _ factE5O74DQ6ZXEW (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Circle)))
theorem factBJWUOZIXA3HI : ¬(TopologyByExample.FSpace Circle) :=
  propLogicNXLAYIACK4BU _ _ _ factAP6LHEUVMO4V factKERS4CTTGX5K (fun _ _ ↦ «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X := (Circle)))
theorem fact3PQXF2TLSPZ4 : PerfectlyNormalSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem factP4RYFTBNYFES : TopologyByExample.HasNontrivialConvergentSequence Circle :=
  propLogicFEAQZA76HAL6 _ _ _ fact3PQXF2TLSPZ4 factKTKS7KQLGVJY (fun _ h2 ↦ «conditional_rule.perfectly-normal-not-anticompact-implies-has-nontrivial-convergent-sequence» (X := (Circle)) (h2 := h2))
theorem factTEVRI4M5X6D6 : SigmaCompactSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factZDGZINGKFVX6 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem factQDQZJ7COMZLJ : TopologyByExample.HereditarilySeparableSpace Circle :=
  propLogicNA4FZDH3CX7X _ _ _ factTEVRI4M5X6D6 factYPJRQY3PVBXI (fun _ _ ↦ «conditional_rule.sigma-compact-submetrizable-implies-hereditarily-separable» (X := (Circle)))
theorem factHX7DJF3KQS3K : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem factF4RIIKJRLRUL : RegularSpace Circle :=
  propLogic2ONNXVYZFURY _ _ factIY3QLZ5QH3WA (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem factQXCBVKXH47MD : ¬(ZeroDimensionalSpace Circle) :=
  have _h364 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicMWKKQGY7A2YT _ _ factZBOTCV46LJ37 (fun _ ↦ «conditional_rule.nonempty-zero-dimensional-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem factS7TSYJ6LNJIU : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogicYBXLQPAK6EFF _ _ _ factIY3QLZ5QH3WA factQXCBVKXH47MD (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (Circle)))
theorem factTGINRJEPPBZW : TopologicalSpace.SeparableSpace Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factBWDBZK2R3JOV factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem factYQ4BY4LAWPVG : SeqCompactSpace Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factWTZG65JWWGJQ factFGOTL4JO656V (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Circle)))
theorem factUKNK7ELM27IC : TopologyByExample.WeightAtMostContinuum Circle :=
  propLogicIRMZMUXRMMDI _ _ _ factTGINRJEPPBZW factF4RIIKJRLRUL (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (Circle)))
theorem factKEF2QZ6V3CES : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.injectivelyPathConnectedSpace
theorem fact3OGWXK7UZYFB : Cardinal.mk TopologyByExample.CompactUncountableStar ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.compactUncountableStar_cardinalityAtMostContinuum
theorem factEWQRZQBN7PUB : CompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.compactSpace
theorem factRTBRELEV4TKA : CompletelyNormalSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.completelyNormalSpace
theorem factELKJGZSSA2HW : TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic2ONNXVYZFURY _ _ factKEF2QZ6V3CES (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CompactUncountableStar)))
theorem factQFPAA4GTPKVC : PreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogicOVQ5B3QYRHE2 _ _ factELKJGZSSA2HW (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactUncountableStar)))
theorem factKW5IQ5Y355AG : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.CompactUncountableStar) :=
  propLogicMWKKQGY7A2YT _ _ factRTBRELEV4TKA (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CompactUncountableStar)))
theorem factZ6XMMDYQARVO : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactUncountableStar) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.compactUncountableStar_not_hasCountableDispersionSet
theorem fact4SK4IFARULU3 : ¬(Countable TopologyByExample.CompactUncountableStar) :=
  propLogicHSOW4744KAQM _ _ factZ6XMMDYQARVO (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.CompactUncountableStar)))
theorem factRKK3KT7ZCLPV : ¬(∀ S : Set (Set TopologyByExample.CompactUncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_ccc
theorem factJ7GO4QUMDJW6 : T2Space TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.t2Space
theorem factPNE3XBZZVBLZ : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactHausdorff.compactUncountableStar_hereditarilyParacompact
theorem factNVVAFW3PQ733 : FrechetUrysohnSpace TopologyByExample.CompactUncountableStar :=
  propLogicDNML6GFQF5Z4 _ _ _ _ factEWQRZQBN7PUB factJ7GO4QUMDJW6 factPNE3XBZZVBLZ (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.CompactUncountableStar)))
theorem factUWJXSEPDCOPW : SequentialSpace TopologyByExample.CompactUncountableStar :=
  propLogic2ONNXVYZFURY _ _ factNVVAFW3PQ733 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.CompactUncountableStar)))
theorem factZNO5RORIWHNK : TopologyByExample.CountablyTightSpace TopologyByExample.CompactUncountableStar :=
  propLogicOVQ5B3QYRHE2 _ _ factUWJXSEPDCOPW (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.CompactUncountableStar)))
theorem factKMEVDBHDENQU : CountablyCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic2ONNXVYZFURY _ _ factEWQRZQBN7PUB (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactUncountableStar)))
theorem factBYQNVQCHXNCG : ¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactUncountableStar.not_perfectlyNormalSpace
theorem factKWRMVFIHS4TL : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) :=
  propLogicHSOW4744KAQM _ _ factBYQNVQCHXNCG (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)))
theorem factAUUHMFBHX2RI : ¬(DiscreteTopology TopologyByExample.CompactUncountableStar) :=
  propLogicHSOW4744KAQM _ _ factKWRMVFIHS4TL (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CompactUncountableStar)))
theorem factSKH4VOVNCPJ6 : ¬(FirstCountableTopology TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactHausdorff.compactUncountableStar_not_firstCountable
theorem factMPZJ2VF6WR7V : ¬(SecondCountableTopology TopologyByExample.CompactUncountableStar) :=
  propLogicBTI3WTX5LYSO _ _ factSKH4VOVNCPJ6 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CompactUncountableStar)))
theorem factSB4JKP3GMOZ7 : ¬(Finite TopologyByExample.CompactUncountableStar) :=
  propLogicHSOW4744KAQM _ _ factMPZJ2VF6WR7V (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CompactUncountableStar)))
theorem factCXRNJOREPHGM : ¬(TopologyByExample.FSpace TopologyByExample.CompactUncountableStar) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ factEWQRZQBN7PUB factJ7GO4QUMDJW6 factSB4JKP3GMOZ7 factKW5IQ5Y355AG (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.CompactUncountableStar)) (h4 := h4))
theorem factVGW2BT3SVZPI : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.locallyInjectivelyPathConnectedSpace
theorem fact2C5KM7FNG662 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CompactUncountableStar :=
  propLogicX473YDSLEZCU _ _ _ factVGW2BT3SVZPI factAUUHMFBHX2RI (fun _ h2 ↦ «conditional_rule.locally-arc-connected-not-has-nontrivial-convergent-sequence-implies-discrete» (X := (TopologyByExample.CompactUncountableStar)) (h2 := h2))
theorem fact44KEY54SEEUM : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogicBTI3WTX5LYSO _ _ factRKK3KT7ZCLPV (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.CompactUncountableStar)))
theorem factNO3ORHT66NGP : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.CompactUncountableStar) :=
  propLogicHSOW4744KAQM _ _ fact44KEY54SEEUM (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.CompactUncountableStar)))
theorem factAZNUW7NH3TQC : TopologyByExample.RadialSpace TopologyByExample.CompactUncountableStar :=
  propLogic2ONNXVYZFURY _ _ factNVVAFW3PQ733 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.CompactUncountableStar)))
theorem factOWH5NEQNTGSW : T1Space TopologyByExample.CompactUncountableStar :=
  propLogicOVQ5B3QYRHE2 _ _ factJ7GO4QUMDJW6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactUncountableStar)))
theorem factZXFTHPD74X5B : ¬(TotallyDisconnectedSpace TopologyByExample.CompactUncountableStar) :=
  propLogicBTI3WTX5LYSO _ _ factZ6XMMDYQARVO (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.CompactUncountableStar)))
theorem factJX34WYCF53ZC : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar) :=
  propLogicPO62FX7M2V75 _ _ _ factOWH5NEQNTGSW factZXFTHPD74X5B (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactUncountableStar)))
theorem factIDTJYUKK6EFA : SeqCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogicIRMZMUXRMMDI _ _ _ factUWJXSEPDCOPW factKMEVDBHDENQU (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.CompactUncountableStar)))
theorem factSFMUETIICNX2 : T0Space TopologyByExample.CompactUncountableStar :=
  propLogicOVQ5B3QYRHE2 _ _ factOWH5NEQNTGSW (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompactUncountableStar)))
theorem factGBGUTNRFRY4Y : ¬(TotallySeparatedSpace TopologyByExample.CompactUncountableStar) :=
  propLogicBTI3WTX5LYSO _ _ factZXFTHPD74X5B (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactUncountableStar)))
theorem factP5JNZK6PNGCC : TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactUncountableStar :=
  propLogic6OOMF226FIUI _ _ _ _ factEWQRZQBN7PUB factJ7GO4QUMDJW6 fact3OGWXK7UZYFB (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.CompactUncountableStar)) (h3 := h3))
theorem factUAL6KRQK2ZJW : ¬(ZeroDimensionalSpace TopologyByExample.CompactUncountableStar) :=
  propLogicCEAWPNL42FWE _ _ _ factSFMUETIICNX2 factGBGUTNRFRY4Y (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact3CAIEHBB5KWS : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.injectivelyPathConnectedSpace
theorem factBFKT7AJ4ANJR : TopologyByExample.ContainsBetaNat TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_containsBetaNat
theorem fact2HO7HLY4YHD5 : ¬(Cardinal.mk TopologyByExample.ContinuumCube ≤ Cardinal.continuum) :=
  propLogic27A7SAUGIGCQ _ _ factBFKT7AJ4ANJR (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem factFOH5VJXEUVIA : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem factB4MSE6J7AVFC : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact6TF4HKLBOEV6 : TopologyByExample.FixedPointProperty TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.fixedPointProperty
theorem factJ4KGQ6XFB6NR : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogicOVQ5B3QYRHE2 _ _ fact6TF4HKLBOEV6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem factDZQDQE6RHVN7 : ContractibleSpace TopologyByExample.ContinuumCube := TopologyByExample.HomotopyMore.cube
theorem factEHPASVSTPCOC : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.ContinuumCube) := mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.continuumCube_tightness))
theorem factS6ABBSYRORPS : ¬(SequentialSpace TopologyByExample.ContinuumCube) :=
  propLogicBTI3WTX5LYSO _ _ factEHPASVSTPCOC (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ContinuumCube)))
theorem fact36KRYYJTUCPN : ¬(FrechetUrysohnSpace TopologyByExample.ContinuumCube) :=
  propLogicHSOW4744KAQM _ _ factS6ABBSYRORPS (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ContinuumCube)))
theorem factC32RDM2CHI6R : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.ContinuumCube) :=
  propLogicHSOW4744KAQM _ _ fact36KRYYJTUCPN (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact26VGSIWKKQY5 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ContinuumCube) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.continuumCube_not_hasCountableDispersionSet
theorem factXJDGACULZMVI : ¬(Countable TopologyByExample.ContinuumCube) :=
  propLogicHSOW4744KAQM _ _ fact26VGSIWKKQY5 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.ContinuumCube)))
theorem factJDOIUXKPDRIO : TopologicalSpace.SeparableSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.separableSpace
theorem factCR7FAA3VKYFN : ∀ S : Set (Set TopologyByExample.ContinuumCube), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factJDOIUXKPDRIO (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ContinuumCube)))
theorem factWPVOISQ3Y2GD : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.ContinuumCube) := mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.continuumCube_piCharacter))
theorem factQFX56N245EVT : ¬(TopologyByExample.DoorSpace TopologyByExample.ContinuumCube) :=
  propLogic5WFBFOOQH3TN _ _ factBFKT7AJ4ANJR (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-door» (X := (TopologyByExample.ContinuumCube)))
theorem factGKJEL4QTUVVQ : TopologyByExample.DyadicSpace TopologyByExample.ContinuumCube := TopologyByExample.CompactHausdorff.continuumCube_dyadic
theorem fact2HKYZ53EGEC6 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogicBTI3WTX5LYSO _ _ factB4MSE6J7AVFC (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem factKYGK5RDDCL2C : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogicHSOW4744KAQM _ _ fact2HKYZ53EGEC6 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem factFE22QDB5OKHF : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.ContinuumCube) :=
  propLogicYBXLQPAK6EFF _ _ _ factCR7FAA3VKYFN factKYGK5RDDCL2C (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.ContinuumCube)) (h2 := h2))
theorem factFAWZ44ORGYQK : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem factF5AHELAMB6PR : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogicBTI3WTX5LYSO _ _ fact26VGSIWKKQY5 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.ContinuumCube)))
theorem factUCDHJA574SW2 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogicBTI3WTX5LYSO _ _ factF5AHELAMB6PR (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem factMLJIFNBXEYDZ : ¬(ExtremallyDisconnected TopologyByExample.ContinuumCube) :=
  propLogicPO62FX7M2V75 _ _ _ factFAWZ44ORGYQK factUCDHJA574SW2 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.ContinuumCube)))
theorem fact4BDFHIYJC7BN : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2ONNXVYZFURY _ _ fact3CAIEHBB5KWS (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem factL4CAG4NH6NVQ : NormalSpace TopologyByExample.ContinuumCube :=
  propLogicB6XQEAJICZUX _ _ _ factFOH5VJXEUVIA factFAWZ44ORGYQK (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem factW4YYHW3DIBXH : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact7WPWRF2XPWV7 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic35ABAMOZBBM3 _ _ _ factFOH5VJXEUVIA factW4YYHW3DIBXH (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem factJDYDWC4MC2JB : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogicZZGHTQPGM6GV _ _ _ factL4CAG4NH6NVQ fact7WPWRF2XPWV7 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)))
theorem factMBYB7BLQAXG5 : ¬(TopologyByExample.FSpace TopologyByExample.ContinuumCube) :=
  propLogicPO62FX7M2V75 _ _ _ fact4BDFHIYJC7BN factJDYDWC4MC2JB (fun _ _ ↦ «conditional_rule.f-space-path-connected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)))
theorem factOHPRJDA7YIRE : ¬(Finite TopologyByExample.ContinuumCube) :=
  propLogicBTI3WTX5LYSO _ _ factXJDGACULZMVI (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ContinuumCube)))
theorem factE32VTQX4CQDC : ¬(FirstCountableTopology TopologyByExample.ContinuumCube) :=
  propLogicBTI3WTX5LYSO _ _ factWPVOISQ3Y2GD (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (TopologyByExample.ContinuumCube)))
theorem factQTJU6DHL4FHB : T1Space TopologyByExample.ContinuumCube :=
  propLogicOVQ5B3QYRHE2 _ _ factFAWZ44ORGYQK (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem factEMGMXS63VOWJ : TopologyByExample.LocalHomotopy.WeakContractible (TopologyByExample.ContinuumCube) :=
  propLogic2ONNXVYZFURY _ _ factDZQDQE6RHVN7 (fun _ ↦ «conditional_rule.contractible-implies-weakly-contractible» (X := (TopologyByExample.ContinuumCube)))
theorem factXW2D3MCWVU7N : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ContinuumCube) :=
  propLogic4UB2S7LKD7V7 _ _ _ factEMGMXS63VOWJ factQFX56N245EVT (fun _ h2 ↦ «conditional_rule.sequentially-discrete-weakly-contractible-implies-door» (X := (TopologyByExample.ContinuumCube)) (h2 := h2))
theorem factWY4UQR5BWIAG : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.ContinuumCube :=
  propLogic64LFZQ3K5FAQ _ _ _ factQTJU6DHL4FHB factXW2D3MCWVU7N (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.ContinuumCube)) (h2 := h2))
theorem factIU2LDTKF4KUE : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ContinuumCube) :=
  propLogic4UB2S7LKD7V7 _ _ _ factFAWZ44ORGYQK factB4MSE6J7AVFC (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem factLQXZBE3EB473 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.ContinuumCube) :=
  propLogicBTI3WTX5LYSO _ _ factEHPASVSTPCOC (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.ContinuumCube)))
theorem factYEM2YWUVUBRE : ¬(IndiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogicHSOW4744KAQM _ _ factW4YYHW3DIBXH (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factHK5TIWP6YFNR : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := by
  have h480 : (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.ContinuumCube) := by
    clear * -
    let X : Type _ := TopologyByExample.ContinuumCube
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.ContinuumCube)
  have h479 : ¬(∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.ContinuumCube) (∃ o : LinearOrder TopologyByExample.ContinuumCube, @OrderTopology TopologyByExample.ContinuumCube _ o.toPreorder) factB4MSE6J7AVFC h480
  exact h479
theorem fact6OKYGISUKMIL : ¬(TopologyByExample.RadialSpace TopologyByExample.ContinuumCube) :=
  propLogicZZGHTQPGM6GV _ _ _ factFOH5VJXEUVIA factW4YYHW3DIBXH (fun _ _ ↦ «conditional_rule.compact-radial-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem factPVPGEZATDZS6 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2ONNXVYZFURY _ _ factFOH5VJXEUVIA (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem factXBZTE6HEIZB2 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogicNA4FZDH3CX7X _ _ _ factFAWZ44ORGYQK factPVPGEZATDZS6 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact2RLT4PHHV6CK : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogicZZGHTQPGM6GV _ _ _ factFOH5VJXEUVIA factW4YYHW3DIBXH (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact7AN7E5FVROZP : TopologyByExample.WeightAtMostContinuum TopologyByExample.ContinuumCube :=
  propLogicIRMZMUXRMMDI _ _ _ factJDOIUXKPDRIO factXBZTE6HEIZB2 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.ContinuumCube)))
theorem factDJKT3LRN2HKN : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic35ABAMOZBBM3 _ _ _ factJ4KGQ6XFB6NR factYEM2YWUVUBRE (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact74RGDEXZJQW6 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow inferInstance o.toLinearOrder.toPartialOrder.toPreorder := by first | exact TopologyByExample.DoubleArrow.completeOrderWitness | exact ⟨inferInstance, inferInstance⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factWYYTXTCRNNG4 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h495 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow inferInstance o.toLinearOrder.toPartialOrder.toPreorder) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h494 : CompactSpace TopologyByExample.DoubleArrow := propLogicOVQ5B3QYRHE2 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow inferInstance o.toLinearOrder.toPartialOrder.toPreorder) fact74RGDEXZJQW6 h495
    exact h494
theorem factPRFJLNI6W5SF : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
theorem factGKZQF3ARLCCH : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogicHSOW4744KAQM _ _ factPRFJLNI6W5SF (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem factIM45NXMC536B : ¬(TopologyByExample.AnticompactSpace TopologyByExample.DoubleArrow) :=
  propLogicPO62FX7M2V75 _ _ _ factWYYTXTCRNNG4 factGKZQF3ARLCCH (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.DoubleArrow)))
theorem factAUB4YSGQA2PG : Cardinal.mk TopologyByExample.DoubleArrow = Cardinal.continuum := TopologyByExample.PowerCardinalities.doubleArrow
theorem factM3H5PIHFB7P2 : Cardinal.mk TopologyByExample.DoubleArrow ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factAUB4YSGQA2PG (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factU3PRJYDN7N5L : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h503 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow inferInstance o.toLinearOrder.toPartialOrder.toPreorder) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder)
    have h502 : ∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder := propLogic2ONNXVYZFURY (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow inferInstance o.toLinearOrder.toPartialOrder.toPreorder) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) fact74RGDEXZJQW6 h503
    exact h502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact6HYWVTPH4SIL : CompletelyNormalSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h504 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.DoubleArrow)
    have h501 : CompletelyNormalSpace TopologyByExample.DoubleArrow := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) factU3PRJYDN7N5L h504
    exact h501
theorem factF4U4SHSJAJP7 : HereditarilyLindelofSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instHereditarilyLindelofSpace
theorem factVF3U2OJLET55 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.DoubleArrow) :=
  propLogic2LID34P6SCUI _ _ factF4U4SHSJAJP7 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-hereditarily-lindelof» (X := (TopologyByExample.DoubleArrow)))
theorem factNGROP5SNKD6D : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
theorem factCNZIATXH7RDD : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factNGROP5SNKD6D factPRFJLNI6W5SF (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
theorem factJ6C33BNT56MB : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.DoubleArrow) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factNGROP5SNKD6D factCNZIATXH7RDD (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem factGXKMS3MVKV7M : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
theorem factV5VTJHSSN3P3 : ∀ S : Set (Set TopologyByExample.DoubleArrow), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factNGROP5SNKD6D (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.DoubleArrow)))
theorem factHEXU44SQF4N3 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
theorem factEQVGDS6AE6EQ : FrechetUrysohnSpace TopologyByExample.DoubleArrow :=
  propLogic2ONNXVYZFURY _ _ factHEXU44SQF4N3 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.DoubleArrow)))
theorem factJX3FBDEXTSWK : SequentialSpace TopologyByExample.DoubleArrow :=
  propLogic2ONNXVYZFURY _ _ factEQVGDS6AE6EQ (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleArrow)))
theorem factE6XCIZ3EPA4N : TopologyByExample.CountablyTightSpace TopologyByExample.DoubleArrow :=
  propLogicOVQ5B3QYRHE2 _ _ factJX3FBDEXTSWK (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.DoubleArrow)))
theorem factX4KCRGOCWSWG : ¬(TopologyByExample.DyadicSpace TopologyByExample.DoubleArrow) :=
  propLogicPO62FX7M2V75 _ _ _ factHEXU44SQF4N3 factCNZIATXH7RDD (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
theorem factZHM3WHVCBBU4 : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.DoubleArrow) :=
  propLogicYBXLQPAK6EFF _ _ _ factV5VTJHSSN3P3 factCNZIATXH7RDD (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem factLLKCDQ2JHLPR : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
theorem fact6RFMG6WABC4G : T2Space TopologyByExample.DoubleArrow :=
  propLogicOVQ5B3QYRHE2 _ _ factLLKCDQ2JHLPR (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
theorem factDLJ232FECOVJ : ¬(TopologyByExample.FSpace TopologyByExample.DoubleArrow) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ factWYYTXTCRNNG4 fact6RFMG6WABC4G factGKZQF3ARLCCH factVF3U2OJLET55 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.DoubleArrow)) (h4 := h4))
theorem factDOX6E3BB5WFO : ¬(ExtremallyDisconnected TopologyByExample.DoubleArrow) :=
  propLogicHSOW4744KAQM _ _ factDLJ232FECOVJ (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.DoubleArrow)))
theorem factOWUOFVWWDV4C : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.DoubleArrow :=
  propLogicOW3YLCBCYJKC _ _ _ factHEXU44SQF4N3 factIM45NXMC536B (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact3PCUU5SJFOXK : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h532 : (CompactSpace TopologyByExample.DoubleArrow) → (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (FirstCountableTopology TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.DoubleArrow := h1
      let : FirstCountableTopology TopologyByExample.DoubleArrow := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow)
    have h531 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow := propLogicXGS5HABBK3YX (CompactSpace TopologyByExample.DoubleArrow) (FirstCountableTopology TopologyByExample.DoubleArrow) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) factWYYTXTCRNNG4 factU3PRJYDN7N5L factHEXU44SQF4N3 h532
    exact h531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factVT6NVYSTNPYD : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h534 : (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) → (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) → (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1 h2
      let : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := h2
      first
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := h1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow)
    have h533 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow := propLogicNA4FZDH3CX7X (TopologyByExample.HereditarilySeparableSpace TopologyByExample.DoubleArrow) (∃ o : LinearOrder TopologyByExample.DoubleArrow, @OrderTopology TopologyByExample.DoubleArrow _ o.toPreorder) (TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow) factU3PRJYDN7N5L factNGROP5SNKD6D h534
    exact h533
theorem fact3EIDJNJ3IJOV : NormalSpace TopologyByExample.DoubleArrow :=
  propLogicB6XQEAJICZUX _ _ _ factWYYTXTCRNNG4 fact6RFMG6WABC4G (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.DoubleArrow)))
theorem factBJSHRXVHTKMW : T1Space TopologyByExample.DoubleArrow :=
  propLogicOVQ5B3QYRHE2 _ _ fact6RFMG6WABC4G (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
theorem fact45O62BFZJKVS : PerfectlyNormalSpace TopologyByExample.DoubleArrow :=
  propLogicJTYMEBWDRCVK _ _ _ _ _ fact3PCUU5SJFOXK factV5VTJHSSN3P3 fact3EIDJNJ3IJOV factBJSHRXVHTKMW (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem factVHFYORSRS3CG : TopologyByExample.RadialSpace TopologyByExample.DoubleArrow :=
  propLogic2ONNXVYZFURY _ _ factEQVGDS6AE6EQ (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.DoubleArrow)))
theorem factUC2XKORNQRYO : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DoubleArrow) :=
  propLogicHXGCY2TARWSJ _ _ _ factF4U4SHSJAJP7 factGXKMS3MVKV7M (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := (TopologyByExample.DoubleArrow)))
theorem factLC3GA4QODHDO : SeqCompactSpace TopologyByExample.DoubleArrow :=
  propLogicVXPYTCAQVOBL _ _ _ factWYYTXTCRNNG4 factF4U4SHSJAJP7 (fun _ _ ↦ «conditional_rule.compact-hereditarily-lindelof-implies-sequentially-compact» (X := (TopologyByExample.DoubleArrow)))
theorem factPI6UDWACMIBI : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogicOVQ5B3QYRHE2 _ _ factLLKCDQ2JHLPR (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
theorem factDGU55P33JTTY : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2ONNXVYZFURY _ _ factWYYTXTCRNNG4 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
theorem fact35X5PUNVS27S : TopologyByExample.WeightAtMostContinuum TopologyByExample.DoubleArrow :=
  propLogicIRMZMUXRMMDI _ _ _ factHEXU44SQF4N3 factM3H5PIHFB7P2 (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.DoubleArrow)) (h2 := h2))
theorem fact7VR2GSCPEPBW : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogicQKUOGBVUO4YN _ _ _ _ fact6RFMG6WABC4G factPI6UDWACMIBI factDGU55P33JTTY (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
theorem factDCUJ4DFITFDL : TopologyByExample.DyadicSpace Bool :=
  propLogicB6XQEAJICZUX _ _ _ factDQORMFDCDOSA factGV3FNNNYAAQM (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (Bool)))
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
theorem factYP753XTO4CBD : ¬(HereditarilyLindelofSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factJNCWB67SN4MT factWH6HOEJ2V4Q6 (fun _ _ ↦ «conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factGHTAYTMPYPSB : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
theorem factZHB4VHYFTL2F : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factGHTAYTMPYPSB factYP753XTO4CBD (fun _ _ ↦ «conditional_rule.hereditarily-separable-hereditarily-paracompact-implies-hereditarily-lindelof» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factPR5S4H7ZNX2D : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ fact4WJLSJXGPYTC factXL5FRITCNBE5 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factZWXI3AVTVBPE : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := by
  have h618 : (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) → (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) → (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.FortTwoToC.Space
    intro h1 h2
    let : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space := h1
    first
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := h2) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
    | exact («conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space)
  have h615 : ¬(∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) := propLogicZZGHTQPGM6GV (TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space) (∃ o : LinearOrder TopologyByExample.FortTwoToC.Space, @OrderTopology TopologyByExample.FortTwoToC.Space _ o.toPreorder) (TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) factC2LD6EID6CN2 factPR5S4H7ZNX2D h618
  exact h615
theorem fact5LKO5SUSXEU2 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ factGHTAYTMPYPSB (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factEQKV4KHPLLF3 : ¬(PerfectlyNormalSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factUNHH6USWRCSQ factDTVAOUG7MAUL (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factDW5VBLM4TWIX : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2ONNXVYZFURY _ _ fact2F43EBUMJVVB (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factER7QJZGDO7KY : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogicBTI3WTX5LYSO _ _ factZVCKO4AFFPXF (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factYGZG7QJKMZ7F : SeqCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogicVXPYTCAQVOBL _ _ _ fact4WJLSJXGPYTC factJNCWB67SN4MT (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem factVNEYAVCNQRSQ : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogicDPJCKFJ5PK3S _ _ _ _ fact5LKO5SUSXEU2 factCYRCHJDVSCFT factJNCWB67SN4MT (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact6GULTMIQBX7R : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h632 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h632
  have h633 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h632
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h633
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h632
    let h_infinite := h633
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem factTZHH6JI2E5QA : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) = Cardinal.continuum := TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
theorem factKCMSIYXW644X : Cardinal.mk (OnePoint (WithDiscreteTopology ℝ)) ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factTZHH6JI2E5QA (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1))
theorem factETN4BRUTGKJX : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact4UFAYPPJQZJG : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ fact6GULTMIQBX7R (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact6KNDTE6ONL4G : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem factE4GBCWWB6TQ6 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ fact6KNDTE6ONL4G (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factQFEUWTQOGMLB : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem factXGT2H3YXZO2Q : SeqCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.seqCompactSpace))
theorem factRW7Q33CBEOWE : ¬(TopologyByExample.ContainsBetaNat (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicZGL55DEJL2HQ _ _ _ factQFEUWTQOGMLB factXGT2H3YXZO2Q (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factLUJEPORA3BDK : TopologyByExample.CorsonCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.PointGames.fort))
theorem fact7CSN7YTYLMOM : ¬(TopologyByExample.CozeroComplementedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  have h649 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h649
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h649
    exact (TopologyByExample.CozeroMore.fort))
theorem factUAKDCMN7R2NS : ¬(∀ S : Set (Set (OnePoint (WithDiscreteTopology ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogicZZGHTQPGM6GV _ _ _ factE4GBCWWB6TQ6 fact7CSN7YTYLMOM (fun _ h2 ↦ «conditional_rule.completely-regular-countable-chain-condition-implies-cozero-complemented» (X := (OnePoint (WithDiscreteTopology ℝ))) (h2 := h2))
theorem factTHM5UX7HV42K : FrechetUrysohnSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factLUJEPORA3BDK (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factAYLDFLMK5VDH : SequentialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factTHM5UX7HV42K (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factGU5KZCBFTLNH : TopologyByExample.CountablyTightSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factAYLDFLMK5VDH (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factRZJS3TLA354M : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h660 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h660
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h660
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem factNFOBKWHH7JOP : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factRZJS3TLA354M (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factUGW2I5PJCV57 : ¬(TopologyByExample.DyadicSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicYBXLQPAK6EFF _ _ _ fact4UFAYPPJQZJG factNFOBKWHH7JOP (fun _ _ ↦ «conditional_rule.dyadic-completely-normal-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factTP5HOGYCI6LG : TopologyByExample.EberleinCompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_eberleinCompact
theorem factFQXN36DDGMLT : TopologyByExample.HereditarilyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) := TopologyByExample.CompactHausdorff.fort_hereditarilyParacompact
theorem factOCKNGKYP26I7 : TopologyByExample.ProximalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factLUJEPORA3BDK (fun _ ↦ «conditional_rule.corson-compact-implies-proximal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factS32NY5KBYKQ4 : ¬(SecondCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factRZJS3TLA354M (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factAS5EE7FQUA4R : ¬(TopologicalSpace.SeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic35ABAMOZBBM3 _ _ _ factOCKNGKYP26I7 factS32NY5KBYKQ4 (fun _ _ ↦ «conditional_rule.proximal-separable-implies-second-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factZRK4S3YKXPAF : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicHSOW4744KAQM _ _ factAS5EE7FQUA4R (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factZBMWXWFU4I3Y : ¬(TopologyByExample.LocallyOrderableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  have h673 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h673
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h673
    exact (TopologyByExample.LocalOrder.fort))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factKMKPKR3N6N4T : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := by
  have h674 : (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace (OnePoint (WithDiscreteTopology ℝ))) := by
    clear * -
    let X : Type _ := OnePoint (WithDiscreteTopology ℝ)
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := h1) : TopologyByExample.LocallyOrderableSpace (OnePoint (WithDiscreteTopology ℝ)))
    | exact («conditional_rule.linearly-orderable-implies-locally-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.LocallyOrderableSpace (OnePoint (WithDiscreteTopology ℝ)))
  have h671 : ¬(∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) := propLogicHSOW4744KAQM (∃ o : LinearOrder (OnePoint (WithDiscreteTopology ℝ)), @OrderTopology (OnePoint (WithDiscreteTopology ℝ)) _ o.toPreorder) (TopologyByExample.LocallyOrderableSpace (OnePoint (WithDiscreteTopology ℝ))) factZBMWXWFU4I3Y h674
  exact h671
theorem fact2JEIYKMIGJ3N : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ fact7CSN7YTYLMOM (fun _ ↦ «conditional_rule.perfectly-normal-implies-cozero-complemented» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factQA4ECVQTOUN4 : TopologyByExample.RadialSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factTHM5UX7HV42K (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factOUOUR2PIL5A7 : TopologyByExample.WeightAtMostContinuum (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic6OOMF226FIUI _ _ _ _ factETN4BRUTGKJX factQFEUWTQOGMLB factKCMSIYXW644X (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (OnePoint (WithDiscreteTopology ℝ))) (h3 := h3))
theorem fact3IBJFTWI3RUR : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem factCLQZWQEQ43YV : SigmaCompactSpace TopologyByExample.Helly.Space :=
  propLogic2ONNXVYZFURY _ _ fact3IBJFTWI3RUR (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Helly.Space)))
theorem factMBSSATQUVHVW : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Helly.Space) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.helly_not_hasCountableDispersionSet
theorem factRMK44LP7DE5L : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogicHSOW4744KAQM _ _ factMBSSATQUVHVW (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.Helly.Space)))
theorem factZADC6ZDGR7BN : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Helly.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factCLQZWQEQ43YV factRMK44LP7DE5L (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.Helly.Space)))
theorem factCMTKERZXCQRV : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.injectivelyPathConnectedSpace
theorem factQ7HNBHGAPOPF : Cardinal.mk TopologyByExample.Helly.Space = Cardinal.continuum := TopologyByExample.Helly.cardinalityContinuum
theorem factEMGS4N55NZXA : Cardinal.mk TopologyByExample.Helly.Space ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factQ7HNBHGAPOPF (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem factK7EQZ7JVTK5G : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem factX7BX2YS4PUDN : TopologyByExample.PathPreconnectedSpace TopologyByExample.Helly.Space :=
  propLogic2ONNXVYZFURY _ _ factCMTKERZXCQRV (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact6IRTXPYGLMN7 : PreconnectedSpace TopologyByExample.Helly.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factX7BX2YS4PUDN (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Helly.Space)))
theorem factQVCHBRIFVZHN : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.Helly.Space) :=
  propLogicMWKKQGY7A2YT _ _ factEMGS4N55NZXA (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.Helly.Space)))
theorem factSSZ5MT6TJ7TC : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem factNLV2U3WPK5HJ : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogicBTI3WTX5LYSO _ _ factK7EQZ7JVTK5G (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact65CBKLQEFMP6 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Helly.Space) :=
  propLogicHSOW4744KAQM _ _ factNLV2U3WPK5HJ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem factUWHX45Y3O24W : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.Helly.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factSSZ5MT6TJ7TC fact65CBKLQEFMP6 (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (TopologyByExample.Helly.Space)))
theorem factER6KDFUKZQIX : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factSSZ5MT6TJ7TC (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem factA63NVSGGRKAG : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem factJ6JPJ3RSHJNV : FrechetUrysohnSpace TopologyByExample.Helly.Space :=
  propLogic2ONNXVYZFURY _ _ factA63NVSGGRKAG (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Helly.Space)))
theorem factP4NTPMIEM6TP : SequentialSpace TopologyByExample.Helly.Space :=
  propLogic2ONNXVYZFURY _ _ factJ6JPJ3RSHJNV (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Helly.Space)))
theorem factI725FCJH3NVG : TopologyByExample.CountablyTightSpace TopologyByExample.Helly.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factP4NTPMIEM6TP (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.Helly.Space)))
theorem factO766KS7GUQ2U : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2ONNXVYZFURY _ _ fact3IBJFTWI3RUR (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
theorem factGFBWPIXXCZBY : ¬(TopologyByExample.DyadicSpace TopologyByExample.Helly.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factA63NVSGGRKAG fact65CBKLQEFMP6 (fun _ _ ↦ «conditional_rule.dyadic-first-countable-implies-metrizable» (X := (TopologyByExample.Helly.Space)))
theorem factIEKGLHO7YNQF : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.Helly.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factER6KDFUKZQIX fact65CBKLQEFMP6 (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
theorem factCD4GP2WXJEGX : T2Space TopologyByExample.Helly.Space := inferInstance
theorem factWQ5VZUXZBYHU : ¬(TotallyDisconnectedSpace TopologyByExample.Helly.Space) :=
  propLogicBTI3WTX5LYSO _ _ factMBSSATQUVHVW (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.Helly.Space)))
theorem fact52YTN6KII44T : ¬(TotallySeparatedSpace TopologyByExample.Helly.Space) :=
  propLogicBTI3WTX5LYSO _ _ factWQ5VZUXZBYHU (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)))
theorem fact5RDMA5SGTLY2 : ¬(ExtremallyDisconnected TopologyByExample.Helly.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factCD4GP2WXJEGX fact52YTN6KII44T (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X := (TopologyByExample.Helly.Space)))
theorem fact4DGTQ2BEY3LT : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem factDU54PNYRSXMA : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact4DGTQ2BEY3LT (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem factJZCPSUPY3D7S : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogicHSOW4744KAQM _ _ factDU54PNYRSXMA (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
theorem factKHRMCBE752CR : ¬(TopologyByExample.FSpace TopologyByExample.Helly.Space) :=
  propLogicC4LLWLEAFANP _ _ _ _ _ fact3IBJFTWI3RUR factCD4GP2WXJEGX factJZCPSUPY3D7S factQVCHBRIFVZHN (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.Helly.Space)) (h4 := h4))
theorem factWUNE4IIRDDG3 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Helly.Space :=
  propLogicOW3YLCBCYJKC _ _ _ factA63NVSGGRKAG factZADC6ZDGR7BN (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
theorem fact3LUOAQLE76T3 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factCD4GP2WXJEGX factK7EQZ7JVTK5G (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factGPLGFUPIBT24 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := by
  have h732 : (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.Helly.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.Helly.Space
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.Helly.Space)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.Helly.Space)
  have h731 : ¬(∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.Helly.Space) (∃ o : LinearOrder TopologyByExample.Helly.Space, @OrderTopology TopologyByExample.Helly.Space _ o.toPreorder) factK7EQZ7JVTK5G h732
  exact h731
theorem fact3QMZTUJTHBIP : TopologyByExample.RadialSpace TopologyByExample.Helly.Space :=
  propLogic2ONNXVYZFURY _ _ factJ6JPJ3RSHJNV (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.Helly.Space)))
theorem factJDXJ3TEIZWEV : T1Space TopologyByExample.Helly.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factCD4GP2WXJEGX (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
theorem factKFBHHXQGKG22 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Helly.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factJDXJ3TEIZWEV factWQ5VZUXZBYHU (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Helly.Space)))
theorem factVYGS5PGUWMYV : SeqCompactSpace TopologyByExample.Helly.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factP4NTPMIEM6TP factO766KS7GUQ2U (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.Helly.Space)))
theorem factQCESBJOYM7GX : T0Space TopologyByExample.Helly.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factJDXJ3TEIZWEV (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem factB7Q2SONAZNSJ : TopologyByExample.WeightAtMostContinuum TopologyByExample.Helly.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factA63NVSGGRKAG factEMGS4N55NZXA (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.Helly.Space)) (h2 := h2))
theorem factIHLEG57BBU3F : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factQCESBJOYM7GX fact52YTN6KII44T (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Helly.Space)))
theorem factYG37SNM23MXB : Cardinal.mk TopologyByExample.LexicographicSquare = Cardinal.continuum := TopologyByExample.CardinalityBoundCoverage.lexicographicSquare
theorem fact6DA7ZVJVMN6T : Cardinal.mk TopologyByExample.LexicographicSquare ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factYG37SNM23MXB (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h1 := h1))
theorem factONPAQ2QJK65R : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare inferInstance o.toLinearOrder.toPartialOrder.toPreorder := by first | exact TopologyByExample.LexicographicSquare.completeOrderWitness | exact ⟨inferInstance, inferInstance⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factVAPGUXWYMGFY : CompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h750 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare inferInstance o.toLinearOrder.toPartialOrder.toPreorder) → (CompactSpace TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicSquare)
    have h749 : CompactSpace TopologyByExample.LexicographicSquare := propLogicOVQ5B3QYRHE2 (CompactSpace TopologyByExample.LexicographicSquare) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare inferInstance o.toLinearOrder.toPartialOrder.toPreorder) factONPAQ2QJK65R h750
    exact h749
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factJ5O263T3T462 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h753 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare inferInstance o.toLinearOrder.toPartialOrder.toPreorder) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder)
    have h752 : ∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder := propLogic2ONNXVYZFURY (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare inferInstance o.toLinearOrder.toPartialOrder.toPreorder) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) factONPAQ2QJK65R h753
    exact h752
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact5JUGEJL4I5GY : CompletelyNormalSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h754 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LexicographicSquare)
    have h751 : CompletelyNormalSpace TopologyByExample.LexicographicSquare := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) factJ5O263T3T462 h754
    exact h751
theorem factR75275RWXWFY : PreconnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instConnectedSpace.toPreconnectedSpace
theorem factNJHGE6OI5GIS : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.LexicographicSquare) :=
  propLogicMWKKQGY7A2YT _ _ fact6DA7ZVJVMN6T (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.LexicographicSquare)))
theorem factAQOVQONYHSYZ : ¬(TopologyByExample.ProximalSpace TopologyByExample.LexicographicSquare) := TopologyByExample.ProximalSpace.not_lex_square
theorem factCI6VL4F4WODP : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.LexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ factAQOVQONYHSYZ (fun _ ↦ «conditional_rule.corson-compact-implies-proximal» (X := (TopologyByExample.LexicographicSquare)))
theorem factXMHSY6KLZIVK : ¬(∀ S : Set (Set TopologyByExample.LexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LexicographicSquare.not_countableChainCondition
theorem factSABXJKGNF5CE : FirstCountableTopology TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instFirstCountableTopology
theorem factWXPKS62Q7WON : FrechetUrysohnSpace TopologyByExample.LexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ factSABXJKGNF5CE (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicSquare)))
theorem fact73A2YDVWFGEL : SequentialSpace TopologyByExample.LexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ factWXPKS62Q7WON (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LexicographicSquare)))
theorem factWUWW5F5PLLSY : TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicSquare :=
  propLogicOVQ5B3QYRHE2 _ _ fact73A2YDVWFGEL (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LexicographicSquare)))
theorem factXYZ4MUBLZJGV : CountablyCompactSpace TopologyByExample.LexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ factVAPGUXWYMGFY (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicSquare)))
theorem factWCQVXE34FOGT : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.LexicographicSquare) := TopologyByExample.CozeroMore.not_lex_square
theorem factDFQYBYGFA3AR : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.LexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ factCI6VL4F4WODP (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factSUIO3MX3VLJJ : TopologyByExample.FixedPointProperty TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h770 : (PreconnectedSpace TopologyByExample.LexicographicSquare) → (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare inferInstance o.toLinearOrder.toPartialOrder.toPreorder) → (TopologyByExample.FixedPointProperty TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.LexicographicSquare := h1
      first
      | exact («conditional_rule.connected-complete-linearly-orderable-implies-fixed-point-property» (X := X) (h2 := h2) : TopologyByExample.FixedPointProperty TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.connected-complete-linearly-orderable-implies-fixed-point-property» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.FixedPointProperty TopologyByExample.LexicographicSquare)
    have h769 : TopologyByExample.FixedPointProperty TopologyByExample.LexicographicSquare := propLogicIRMZMUXRMMDI (∃ o : CompleteLinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare inferInstance o.toLinearOrder.toPartialOrder.toPreorder) (PreconnectedSpace TopologyByExample.LexicographicSquare) (TopologyByExample.FixedPointProperty TopologyByExample.LexicographicSquare) factR75275RWXWFY factONPAQ2QJK65R h770
    exact h769
theorem factRQXBCIJ7576Y : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ factSUIO3MX3VLJJ (fun _ ↦ «conditional_rule.fixed-point-property-implies-has-closed-point» (X := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factHTK4GAQM7FTH : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h774 : (CompactSpace TopologyByExample.LexicographicSquare) → (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (FirstCountableTopology TopologyByExample.LexicographicSquare) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1 h2 h3
      let : CompactSpace TopologyByExample.LexicographicSquare := h1
      let : FirstCountableTopology TopologyByExample.LexicographicSquare := h3
      first
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare)
    have h773 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare := propLogicXGS5HABBK3YX (CompactSpace TopologyByExample.LexicographicSquare) (FirstCountableTopology TopologyByExample.LexicographicSquare) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.LexicographicSquare) (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) factVAPGUXWYMGFY factJ5O263T3T462 factSABXJKGNF5CE h774
    exact h773
theorem factRFOIPKB3SASC : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ factXMHSY6KLZIVK (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LexicographicSquare)))
theorem fact2J54MOTLI527 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.LexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ factRFOIPKB3SASC (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.LexicographicSquare)))
theorem factZELYDKKWGACC : LocallyConnectedSpace TopologyByExample.LexicographicSquare := TopologyByExample.LexicographicSquare.instLocallyConnectedSpace
theorem factIWK7GRPR53PJ : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ factWCQVXE34FOGT (fun _ ↦ «conditional_rule.perfectly-normal-implies-cozero-complemented» (X := (TopologyByExample.LexicographicSquare)))
theorem fact7HCW6MERJF4L : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ factIWK7GRPR53PJ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LexicographicSquare)))
theorem fact4Y2HPLPKTPJ7 : ParacompactSpace TopologyByExample.LexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ factVAPGUXWYMGFY (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LexicographicSquare)))
theorem fact3OUHSBW5XRRP : TopologyByExample.RadialSpace TopologyByExample.LexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ factWXPKS62Q7WON (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.LexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factTMAJ4LVCAQHY : T2Space TopologyByExample.LexicographicSquare := by
  first
  | infer_instance
  |
    have h789 : (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) → (T2Space TopologyByExample.LexicographicSquare) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicSquare
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicSquare)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicSquare)
    have h788 : T2Space TopologyByExample.LexicographicSquare := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LexicographicSquare, @OrderTopology TopologyByExample.LexicographicSquare _ o.toPreorder) (T2Space TopologyByExample.LexicographicSquare) factJ5O263T3T462 h789
    exact h788
theorem factOY2RUHWNAYCK : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicSquare) :=
  propLogic35ABAMOZBBM3 _ _ _ factZELYDKKWGACC factIWK7GRPR53PJ (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.LexicographicSquare)))
theorem factWCDE3SLWKSBI : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicSquare) :=
  propLogic2VY7WH4Z3PC5 _ _ _ _ fact4Y2HPLPKTPJ7 factTMAJ4LVCAQHY factOY2RUHWNAYCK (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.LexicographicSquare)))
theorem factVZAZKBSYJXWU : SeqCompactSpace TopologyByExample.LexicographicSquare :=
  propLogicIRMZMUXRMMDI _ _ _ fact73A2YDVWFGEL factXYZ4MUBLZJGV (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.LexicographicSquare)))
theorem factFDD5YIK27DVA : TopologyByExample.WeightAtMostContinuum TopologyByExample.LexicographicSquare :=
  propLogicIRMZMUXRMMDI _ _ _ factSABXJKGNF5CE fact6DA7ZVJVMN6T (fun _ h2 ↦ «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.LexicographicSquare)) (h2 := h2))
theorem factFFB4FLLUSQ2K : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem factGSBMQ3UJGMFN : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factLZ62H76HFQFD : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h798 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h797 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) factGSBMQ3UJGMFN h798
    exact h797
theorem fact2SYIIM7GHO6C : TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne := TopologyByExample.PointGames.omegaOne.2
theorem factRCR7TN7KAGII : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ fact2SYIIM7GHO6C (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact243YVZU4OLM5 : ¬(∀ S : Set (Set TopologyByExample.OmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OmegaOne.not_countableChainCondition
theorem factNO77NSTZ6KHM : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem factAVAMQJU6MMT3 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factNO77NSTZ6KHM (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem factPFVCTJAWE3TN : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem factDUDRNMEDA4DZ : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ fact243YVZU4OLM5 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact6XXB5CVE72NX : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOne) :=
  propLogicHSOW4744KAQM _ _ factDUDRNMEDA4DZ (fun _ ↦ «conditional_rule.hereditarily-separable-implies-separable» (X := (TopologyByExample.OmegaOne)))
theorem factNQTXWWFPNQLI : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.OmegaOne) := TopologyByExample.WeaklyLindelofSpace.not_of_bounded TopologyByExample.OmegaOne.bddAbove_of_countable
theorem factHINXEOS2MYFW : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogicHSOW4744KAQM _ _ factNQTXWWFPNQLI (fun _ ↦ «conditional_rule.lindelof-implies-weakly-lindelof» (X := (TopologyByExample.OmegaOne)))
theorem factDX3HXASZPRLB : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factAVAMQJU6MMT3 factFFB4FLLUSQ2K (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem factMC2V5BRH4ELF : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem factMCNEPDYGSTKR : TopologyByExample.UltranormalSpace TopologyByExample.OmegaOne := TopologyByExample.SatV3.omegaOne_ultranormalSpace
theorem factV2G4PWJH4DC3 : TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factMCNEPDYGSTKR (fun _ ↦ «conditional_rule.ultranormal-implies-strongly-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factGH3LC7OEYI4T : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h815 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h814 : T2Space TopologyByExample.OmegaOne := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) factGSBMQ3UJGMFN h815
    exact h814
theorem factTRFS4PSNK5OC : T1Space TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factGH3LC7OEYI4T (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem factBTKGR7VPDLO2 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem factZORQET23CO7T : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogicVXPYTCAQVOBL _ _ _ factRCR7TN7KAGII factV2G4PWJH4DC3 (fun _ _ ↦ «conditional_rule.completely-regular-strongly-zero-dimensional-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem factLEKF6G35IW7T : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum := TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
theorem factAIZ67CZPNW6O : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
theorem factMTBWGPBT4Z2B : CompletelyNormalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogicZ5XGN2NQFVB3 _ _ _ _ factLZ62H76HFQFD factGH3LC7OEYI4T factBTKGR7VPDLO2 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OmegaOne)))
theorem factNPO35C7KRHRH : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicMWKKQGY7A2YT _ _ factLEKF6G35IW7T (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (OnePoint TopologyByExample.OmegaOne)))
theorem factVNYAJGND3PRA : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
theorem factHMB2O7T7IIU5 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicHSOW4744KAQM _ _ factVNYAJGND3PRA (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OmegaOne)))
theorem factEF3C7IA4MLBO : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicHSOW4744KAQM _ _ factHMB2O7T7IIU5 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (OnePoint TopologyByExample.OmegaOne)))
theorem factDD45PIVKUR2P : ¬(∀ S : Set (Set (OnePoint TopologyByExample.OmegaOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic65OWCPMFE6TS _ _ fact243YVZU4OLM5 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.OmegaOne)))
theorem fact5EG6BHBOUQGK : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factNPC4Q5N5DMT5 : TopologyByExample.GeneralizedOrderedSpace (OnePoint TopologyByExample.OmegaOne) := by
  first
  | infer_instance
  |
    have h833 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace (OnePoint TopologyByExample.OmegaOne)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := h1) : TopologyByExample.GeneralizedOrderedSpace (OnePoint TopologyByExample.OmegaOne))
      | exact («conditional_rule.linearly-orderable-implies-go-space» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.GeneralizedOrderedSpace (OnePoint TopologyByExample.OmegaOne))
    have h832 : TopologyByExample.GeneralizedOrderedSpace (OnePoint TopologyByExample.OmegaOne) := propLogicOVQ5B3QYRHE2 (TopologyByExample.GeneralizedOrderedSpace (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) fact5EG6BHBOUQGK h833
    exact h832
theorem factHSXXWUSJ7WKL : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicTEVUGE4BC52B _ _ _ factTRFS4PSNK5OC factHINXEOS2MYFW («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
theorem factZURRHSNF35KK : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicNDFIW4KYMVYV _ _ _ factNPC4Q5N5DMT5 factHSXXWUSJ7WKL (fun _ _ ↦ «conditional_rule.go-space-countable-tightness-implies-first-countable» (X := (OnePoint TopologyByExample.OmegaOne)))
theorem factSOFVYUDEPZTM : ¬(TopologyByExample.DyadicSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicBTI3WTX5LYSO _ _ factDD45PIVKUR2P (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (OnePoint TopologyByExample.OmegaOne)))
theorem factP5U5YBOY7O7Y : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicBTI3WTX5LYSO _ _ factEF3C7IA4MLBO (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
theorem factQRW5KGH2BUTU : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicFMFBO3QBI4TO _ _ factDX3HXASZPRLB («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem factCNBA7FKZPPHI : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic65OWCPMFE6TS _ _ fact6XXB5CVE72NX («conditional_rule.one-point-compactification-hereditarily-separable» (X := (TopologyByExample.OmegaOne)))
theorem factHZ6YPBRZK2WB : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicFMFBO3QBI4TO _ _ factMC2V5BRH4ELF («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem factGAC6U45AYHAH : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicHSOW4744KAQM _ _ factHZ6YPBRZK2WB (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2LH7U5PDNGNT : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := by
  first
  | infer_instance
  |
    have h850 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne))
    have h849 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne) := propLogic2ONNXVYZFURY (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) (TopologyByExample.RadialSpace (OnePoint TopologyByExample.OmegaOne)) fact5EG6BHBOUQGK h850
    exact h849
theorem factOBDQG3PBW3GX : ¬(TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic65OWCPMFE6TS _ _ factDUDRNMEDA4DZ («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.OmegaOne)))
theorem factMGP5QLGHJWZ5 : SeqCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogicDA662PRTXB2T _ _ factPFVCTJAWE3TN («conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem factL544KUHROBJD : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogicEKXBWKHCEO2D _ _ _ factGH3LC7OEYI4T factBTKGR7VPDLO2 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)))
theorem factP5HOSEHRKAKJ : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) := TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_omegaOnePlusOne.trans Cardinal.aleph_one_le_continuum)
theorem factZIPIIYJQBRDN : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogicVSDGXN4GWEPC _ _ _ factZORQET23CO7T factBTKGR7VPDLO2 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h860 : Nonempty (ℕ → Bool) := inferInstance
  exact h860
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition5OA4TI4T5EJ5 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h862 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h862
theorem factCHOMW66S57IZ : ¬(Cardinal.mk ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) ≤ Cardinal.continuum) :=
  have _h861 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h863 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicEORSNBC7IGRK _ _ _ factDEBE6IUXNGFQ («conditional_rule.product-cardinality-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem factJKHK3BGLW56W : CompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factD66FVHDWD7OV fact4WJLSJXGPYTC (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem factFDJNCNBSCINI : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogicQVZ43UGTFQBG _ _ _ _ _ _ _ _ _ factEQKV4KHPLLF3 fact5GLI347YJ3VN factRNSTAMWE3J3H factM6MNJHGZ2VKI («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem factRX3N37APHQEJ : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogicRRGHMM7ITHWL _ _ _ _ _ _ _ factD66FVHDWD7OV factE6LKLEVN3DST factUUCO5DOJGJFC factB5EROFDRKRVN («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem factMJJA5JFN4W4P : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic2LID34P6SCUI _ _ factRX3N37APHQEJ (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem factYIRLGJX6O2OJ : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact4JYKWYJPG7LA factC2LD6EID6CN2 (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact7G73HV75PJP2 : ¬(∀ S : Set (Set ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h876 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factZVCKO4AFFPXF («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact4G6IDHIOHXVW : ¬(FirstCountableTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h879 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factDTVAOUG7MAUL («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem factKAJ3IT4ZEJ2M : FrechetUrysohnSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic2ONNXVYZFURY _ _ factYIRLGJX6O2OJ (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem factV5KQBAL5PTXM : T2Space ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factE6LKLEVN3DST factCYRCHJDVSCFT (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem factRY4KED2UHQQH : ¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  propLogic4UB2S7LKD7V7 _ _ _ factV5KQBAL5PTXM factFDJNCNBSCINI (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem factVSIMJV7P3MBH : ¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h888 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h889 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicYVBQRYXDBRBZ _ _ _ factZHB4VHYFTL2F («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem factYTKKV7AVD4DS : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) _ o.toPreorder) :=
  have _h892 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h893 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicR6F25WCI4NXW _ _ _ _ _ fact4WJLSJXGPYTC factZWXI3AVTVBPE («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem factPZRTE5PXUBPI : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h896 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factEQKV4KHPLLF3 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact36IUZHOPSGJH : TopologyByExample.RadialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic2ONNXVYZFURY _ _ factKAJ3IT4ZEJ2M (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))))
theorem factN7MMZWOOBANB : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h901 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h902 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogic6LDRQV7FJAA5 _ _ _ factNNXT7O6VL4F6 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem factRNY2WU6NYWYP : ¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h905 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factER7QJZGDO7KY («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact3ZJHQ4RLGO45 : SequentialSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogic4QIHXSWCWTCT _ _ _ _ _ _ _ _ _ factD66FVHDWD7OV factE6LKLEVN3DST factRNSTAMWE3J3H factDCC4QNC222MC («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem factLG7IVIS3MV7U : SeqCompactSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factFMHGCWFU3HG5 factYGZG7QJKMZ7F (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem factMYXNTAFF26FD : ¬(TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space))) :=
  have _h912 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h913 : Nonempty TopologyByExample.FortTwoToC.Space := condition5OA4TI4T5EJ5
  propLogicEORSNBC7IGRK _ _ _ fact6DWMH6SKLV7F («conditional_rule.product-weight-at-most-c» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem factESWRAVVFAC3D : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.FortTwoToC.Space)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factGEQMZFXENIYF factVNEYAVCNQRSQ (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.FortTwoToC.Space)))
theorem fact7X4WIDNPUF67 : Cardinal.mk ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) ≤ Cardinal.continuum :=
  propLogicZ5QG5UVBVFQI _ _ _ factZAWA42PZE7XQ factKCMSIYXW644X (fun h1 h2 ↦ «conditional_rule.product-cardinality-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))) (h1 := h1) (h2 := h2))
theorem factV63OHN44EKMS : CompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicZ5QG5UVBVFQI _ _ _ factD66FVHDWD7OV factETN4BRUTGKJX (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact7R5TJZX6SMP3 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogicQVZ43UGTFQBG _ _ _ _ _ _ _ _ _ fact2JEIYKMIGJ3N fact5GLI347YJ3VN factRNSTAMWE3J3H factM6MNJHGZ2VKI («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem factMDRBPZCJJEFE : TopologyByExample.CountablyTightSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicRRGHMM7ITHWL _ _ _ _ _ _ _ factD66FVHDWD7OV factE6LKLEVN3DST factUUCO5DOJGJFC factGU5KZCBFTLNH («conditional_rule.product-countable-tightness-compact-t2» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact4P5LRPGKQMPI : ¬(TopologyByExample.ContainsBetaNat ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic2LID34P6SCUI _ _ factMDRBPZCJJEFE (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
theorem factH7GEMQPCCFYQ : TopologyByExample.CorsonCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact4JYKWYJPG7LA factLUJEPORA3BDK (fun _ _ ↦ «conditional_rule.product-corson-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem factXOVVW4L2YFEH : ¬(∀ S : Set (Set ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  have _h930 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factUAKDCMN7R2NS («conditional_rule.product-countable-chain-condition-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact7DVJU5Q5B7LJ : ¬(FirstCountableTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h933 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factRZJS3TLA354M («conditional_rule.product-first-countable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem factHJUGSN3LEIPW : FrechetUrysohnSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2ONNXVYZFURY _ _ factH7GEMQPCCFYQ (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
theorem factGYS4H66Z6SGM : T2Space ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicZ5QG5UVBVFQI _ _ _ factE6LKLEVN3DST factQFEUWTQOGMLB (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem factRIEPW6GPUQLO : ¬(TopologyByExample.HereditarilyParacompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  propLogic4UB2S7LKD7V7 _ _ _ factGYS4H66Z6SGM fact7R5TJZX6SMP3 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition33CIWE6LXOFH : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := by
  have h943 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h943
theorem factBT2E64VTLJWZ : ¬(TopologyByExample.HereditarilySeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h942 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h944 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicYVBQRYXDBRBZ _ _ _ factZRK4S3YKXPAF («conditional_rule.product-hereditarily-separable-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem factX6ZB4RHMUJJZ : ¬(∃ o : LinearOrder ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))), @OrderTopology ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) _ o.toPreorder) :=
  have _h947 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h948 : Nonempty (OnePoint (WithDiscreteTopology ℝ)) := condition33CIWE6LXOFH
  propLogicR6F25WCI4NXW _ _ _ _ _ factETN4BRUTGKJX factKMKPKR3N6N4T («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem factEJSJDG4FZTWW : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h951 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ fact2JEIYKMIGJ3N («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact5STVS6CQE5AA : TopologyByExample.RadialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic2ONNXVYZFURY _ _ factHJUGSN3LEIPW (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))))
theorem factK3G3YNEQOSFV : ¬(TopologicalSpace.SeparableSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ)))) :=
  have _h956 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factAS5EE7FQUA4R («conditional_rule.product-separable-second-factor» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem factN6AGRFY3Y64A : SequentialSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic4QIHXSWCWTCT _ _ _ _ _ _ _ _ _ factD66FVHDWD7OV factE6LKLEVN3DST factRNSTAMWE3J3H factAYLDFLMK5VDH («conditional_rule.product-sequential-compact-t2-first-countable» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem factERZN7FI3T52G : SeqCompactSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicZ5QG5UVBVFQI _ _ _ factFMHGCWFU3HG5 factXGT2H3YXZO2Q (fun _ _ ↦ «conditional_rule.product-sequentially-compact.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem factHYT7H5AF744G : TopologyByExample.WeightAtMostContinuum ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact4QQPIY6UIRTA factOUOUR2PIL5A7 (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem factP6NOIUMP6Q32 : ZeroDimensionalSpace ((ℕ → Bool) × (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicZ5QG5UVBVFQI _ _ _ factGEQMZFXENIYF fact6KNDTE6ONL4G (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact7GJCQ3HSD7BM : Cardinal.mk TopologyByExample.RationalSequence = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.rationalSequence
theorem factD22W3FXBYPSS : Cardinal.mk TopologyByExample.RationalSequence ≤ Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ fact7GJCQ3HSD7BM (fun h1 ↦ «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)) (h1 := h1))
theorem factGTJAR3KXT3VN : Cardinal.mk (OnePoint TopologyByExample.RationalSequence) ≤ Cardinal.continuum :=
  propLogicKYWSBY647C7G _ _ factD22W3FXBYPSS («conditional_rule.one-point-compactification-cardinality-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem factSSERX6OJ3MDK : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem factX24HUS7AQ3EM : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem factVLDLTORKW6FX : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem factUODPFGXCVTAR : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogicMCO6OSH4VP54 _ _ _ factX24HUS7AQ3EM factVLDLTORKW6FX (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem factREVVUPPF2BUM : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicFMFBO3QBI4TO _ _ factUODPFGXCVTAR («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem factJJDSSCSNEVS7 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem factEMAMKIZKL5A6 : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.RationalSequence) :=
  propLogic2LID34P6SCUI _ _ factJJDSSCSNEVS7 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-scattered» (X := (TopologyByExample.RationalSequence)))
theorem factQONBBEDA3U7E : ¬(TopologyByExample.ContainsBetaNat (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicFMFBO3QBI4TO _ _ factEMAMKIZKL5A6 («conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X := (TopologyByExample.RationalSequence)))
theorem factYAUB26GA7XYU : TopologicalSpace.SeparableSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicKYWSBY647C7G _ _ factX24HUS7AQ3EM («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.RationalSequence)))
theorem factJ5KKRQYMBUVX : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) := TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
theorem factDRUX7CJ6QQKO : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicBTI3WTX5LYSO _ _ factJ5KKRQYMBUVX (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factU4NFOSJJWL64 : ¬(TopologyByExample.CorsonCompactSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factYAUB26GA7XYU factDRUX7CJ6QQKO (fun _ _ ↦ «conditional_rule.corson-compact-separable-implies-metrizable» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factLKAHVYDMVQZ7 : ∀ S : Set (Set TopologyByExample.RationalSequence), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factX24HUS7AQ3EM (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RationalSequence)))
theorem fact3DVDV2XQHVI2 : ∀ S : Set (Set (OnePoint TopologyByExample.RationalSequence)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicKYWSBY647C7G _ _ factLKAHVYDMVQZ7 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.RationalSequence)))
theorem factXZIP5LACEELL : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.rationalSequenceCompactification_frechetUrysohn
theorem fact47BWTCDC3JVG : SequentialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2ONNXVYZFURY _ _ factXZIP5LACEELL (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factBSOQ5PSKCMYZ : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicOVQ5B3QYRHE2 _ _ fact47BWTCDC3JVG (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factVTY3UFGESGTH : ¬(TopologyByExample.EberleinCompactSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicYBXLQPAK6EFF _ _ _ fact3DVDV2XQHVI2 factDRUX7CJ6QQKO (fun _ h2 ↦ «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X := (OnePoint TopologyByExample.RationalSequence)) (h2 := h2))
theorem factE7RGF7NR27WT : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogicMCO6OSH4VP54 _ _ _ factX24HUS7AQ3EM factVLDLTORKW6FX (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem factWIXP7OG43WDY : ¬(ParacompactSpace TopologyByExample.RationalSequence) :=
  propLogicBTI3WTX5LYSO _ _ factE7RGF7NR27WT (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
theorem factDPQTADKK3JXN : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicFMFBO3QBI4TO _ _ factWIXP7OG43WDY («conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X := (TopologyByExample.RationalSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factBO27ON2A4VRX : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := by
  have h1003 : (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) → (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.RationalSequence
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence))
  have h1002 : ¬(∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) (∃ o : LinearOrder (OnePoint TopologyByExample.RationalSequence), @OrderTopology (OnePoint TopologyByExample.RationalSequence) _ o.toPreorder) factREVVUPPF2BUM h1003
  exact h1002
theorem factOLRQNDBD7INU : TopologyByExample.RadialSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2ONNXVYZFURY _ _ factXZIP5LACEELL (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factFL7ND5NHGCOP : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicKYWSBY647C7G _ _ factJJDSSCSNEVS7 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem factGSQCQCQ2XSOH : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem factK4I5IZFJDXWA : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem factJP3CNSI7QPDH : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem factJFY2NLAP5A33 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogicEKXBWKHCEO2D _ _ _ factK4I5IZFJDXWA factJP3CNSI7QPDH («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
theorem factVXOP4IWAGQ5R : RegularSpace TopologyByExample.RationalSequence :=
  propLogicNA4FZDH3CX7X _ _ _ factK4I5IZFJDXWA factJP3CNSI7QPDH (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RationalSequence)))
theorem factUBIARJWVSQ4Z : TopologyByExample.WeightAtMostContinuum TopologyByExample.RationalSequence :=
  propLogicIRMZMUXRMMDI _ _ _ factX24HUS7AQ3EM factVXOP4IWAGQ5R (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem fact4XXBESVIXLEP : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.RationalSequence) :=
  propLogicS44743EOISYS _ _ _ _ factJP3CNSI7QPDH factK4I5IZFJDXWA factUBIARJWVSQ4Z («conditional_rule.one-point-compactification-weight-at-most-c» (X := (TopologyByExample.RationalSequence)))
theorem factJX6WL6GL3M26 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem factQHJTCVCPLELB : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogicOVQ5B3QYRHE2 _ _ factJX6WL6GL3M26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem factESEJOVPUKAFP : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogicQKUOGBVUO4YN _ _ _ _ factK4I5IZFJDXWA factQHJTCVCPLELB factJP3CNSI7QPDH (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem fact24P3CFB27KDY : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicVSDGXN4GWEPC _ _ _ factESEJOVPUKAFP factJP3CNSI7QPDH («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem fact7VFMJL6SNFWY : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder < Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_less_than_continuum
theorem factXVKINJR5ERPB : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder = Cardinal.continuum) := TopologyByExample.StoneCechRemainder.not_cardinality_continuum
theorem factNEEIDRK6JTZ5 : ¬(Cardinal.mk TopologyByExample.StoneCechRemainder ≤ Cardinal.continuum) :=
  propLogicNBUBIG26CRZ5 _ _ _ fact7VFMJL6SNFWY factXVKINJR5ERPB (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (TopologyByExample.StoneCechRemainder)) (h1 := h1) (h2 := h2))
theorem factWHTSTPQ6AL3B : CompactSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem factIYC6CCBFHYWP : ¬(CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_completelyNormalSpace
theorem factQ77VRNGZ6ED6 : TopologyByExample.FSpace TopologyByExample.StoneCechRemainder := TopologyByExample.CompactHausdorff.stoneCechRemainder_fSpace
theorem factE7TZOPU76QGH : T2Space TopologyByExample.StoneCechRemainder := inferInstance
theorem factYD5XS5FNIGSB : ¬(Countable TopologyByExample.StoneCechRemainder) :=
  propLogicBTI3WTX5LYSO _ _ fact7VFMJL6SNFWY (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.StoneCechRemainder)))
theorem factSQ7BYM5GABHT : ¬(Finite TopologyByExample.StoneCechRemainder) :=
  propLogicBTI3WTX5LYSO _ _ factYD5XS5FNIGSB (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact5JUQDDUW7JQI : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechRemainder :=
  propLogicGNMDZKDMK7SW _ _ _ _ _ factQ77VRNGZ6ED6 factWHTSTPQ6AL3B factE7TZOPU76QGH factSQ7BYM5GABHT (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechRemainder)) (h4 := h4))
theorem factY5QPUHW3FPHS : TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechRemainder := TopologyByExample.CompactHausdorff.stoneCechRemainder_weightAtMostContinuum
theorem fact5NQK2Y6GMVFM : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic4UB2S7LKD7V7 _ _ _ factY5QPUHW3FPHS factNEEIDRK6JTZ5 (fun _ _ ↦ «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X := (TopologyByExample.StoneCechRemainder)))
theorem factZLAKA3WRIOOA : ¬(∀ S : Set (Set TopologyByExample.StoneCechRemainder), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechRemainder.not_countableChainCondition
theorem factFXITSXSYOLQQ : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.StoneCechRemainder) := mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_cofContinuum) TopologyByExample.Cardinals.Standard.remainder_piCharacter))
theorem fact3KCZQ3TIGQJ5 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechRemainder) := mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.remainder_tightness))
theorem factI4OTRX477V4I : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechRemainder) :=
  propLogicBTI3WTX5LYSO _ _ factZLAKA3WRIOOA (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechRemainder)))
theorem factZXG7HEQBMWXX : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogicBTI3WTX5LYSO _ _ fact5NQK2Y6GMVFM (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem factRLRITYPCVDB4 : ¬(ExtremallyDisconnected TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_extremallyDisconnected
theorem factI6ZDLDJRLTOP : ¬(FirstCountableTopology TopologyByExample.StoneCechRemainder) :=
  propLogicBTI3WTX5LYSO _ _ factFXITSXSYOLQQ (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (TopologyByExample.StoneCechRemainder)))
theorem factLQKDN5QCC7VF : ¬(SequentialSpace TopologyByExample.StoneCechRemainder) :=
  propLogicBTI3WTX5LYSO _ _ fact3KCZQ3TIGQJ5 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)))
theorem factCUHUVP2JVB72 : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechRemainder) :=
  propLogicHSOW4744KAQM _ _ factLQKDN5QCC7VF (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.StoneCechRemainder)))
theorem factOGE6WFA4RP7A : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem factSPAVVV7HNBWW : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechRemainder) :=
  propLogic27A7SAUGIGCQ _ _ factOGE6WFA4RP7A (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechRemainder)))
theorem factIH5FC42KACV7 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechRemainder) :=
  propLogic4UB2S7LKD7V7 _ _ _ factE7TZOPU76QGH factIYC6CCBFHYWP (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem factM3DZ4VUKNFQU : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogicBTI3WTX5LYSO _ _ fact3KCZQ3TIGQJ5 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.StoneCechRemainder)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact4H3SGKEVUZP6 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) := by
  have h1049 : (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) := by
    clear * -
    let X : Type _ := TopologyByExample.StoneCechRemainder
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.StoneCechRemainder)
  have h1048 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.StoneCechRemainder) (∃ o : LinearOrder TopologyByExample.StoneCechRemainder, @OrderTopology TopologyByExample.StoneCechRemainder _ o.toPreorder) factIYC6CCBFHYWP h1049
  exact h1048
theorem factXDZXKELHYUXS : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechRemainder) :=
  propLogicBTI3WTX5LYSO _ _ factIYC6CCBFHYWP (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem factJE5PNBF2CGDG : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechRemainder) :=
  propLogicHSOW4744KAQM _ _ factXDZXKELHYUXS (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact5NBAPGMBOVZT : ¬(SeqCompactSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_seqCompactSpace
theorem factZNAFD7IJFPEZ : ¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechRemainder) :=
  propLogicZZGHTQPGM6GV _ _ _ factWHTSTPQ6AL3B fact5NBAPGMBOVZT (fun _ _ ↦ «conditional_rule.compact-radial-implies-sequentially-compact» (X := (TopologyByExample.StoneCechRemainder)))
theorem fact4PBJJBY7DJ6M : ¬(TopologyByExample.ScatteredSpace TopologyByExample.StoneCechRemainder) := TopologyByExample.StoneCechRemainder.not_scatteredSpace
theorem factWRY7X774W73U : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechRemainder) :=
  propLogicBTI3WTX5LYSO _ _ factZLAKA3WRIOOA (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechRemainder)))
theorem factGVXWMFT5DXRW : ZeroDimensionalSpace TopologyByExample.StoneCechRemainder := inferInstance
theorem factXOAV2WCCAMPD : ¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ 2 ^ Cardinal.continuum) := TopologyByExample.CardinalityOnlyMainClosures.stoneCechUncountable_not_cardinalityAtMostTwoToC
theorem factTPUQI67NQBAT : ¬(Cardinal.mk TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum) :=
  propLogicBTI3WTX5LYSO _ _ factXOAV2WCCAMPD (fun h1 ↦ «conditional_rule.cardinality-at-most-c-implies-cardinality-at-most-2-to-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (h1 := h1))
theorem factZBKXOEQZICEU : CompactSpace TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.compactSpace
theorem factS7BCQGB6XVX4 : TopologyByExample.Cardinals.density TopologyByExample.StoneCechUncountable.Space ≤ Cardinal.continuum := (TopologyByExample.Cardinals.density_le_piWeight _).trans (TopologyByExample.Cardinals.Standard.beta_real_piWeight)
theorem factQSMPPXGHTVZ5 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechUncountable.Space) := TopologyByExample.StoneCechUncountable.not_weightAtMostContinuum
theorem factGTYUIPPLA2DF : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factS7BCQGB6XVX4 factQSMPPXGHTVZ5 (fun _ h2 ↦ «conditional_rule.completely-metrizable-density-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)) (h2 := h2))
theorem fact6SCC2KHDVEPZ : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.extremallyDisconnected
theorem factJBE5FVYTVOBR : TopologyByExample.FSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic2ONNXVYZFURY _ _ fact6SCC2KHDVEPZ (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factESDLUMQW6EXJ : T2Space TopologyByExample.StoneCechUncountable.Space := TopologyByExample.StoneCechUncountable.t2Space
theorem fact5HMKTJCJEYAI : ¬(SecondCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogicHSOW4744KAQM _ _ factQSMPPXGHTVZ5 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factACWH7BKGJE2X : ¬(Finite TopologyByExample.StoneCechUncountable.Space) :=
  propLogicHSOW4744KAQM _ _ fact5HMKTJCJEYAI (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factFSZBSLS5HKXI : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechUncountable.Space :=
  propLogicGNMDZKDMK7SW _ _ _ _ _ factJBE5FVYTVOBR factZBKXOEQZICEU factESDLUMQW6EXJ factACWH7BKGJE2X (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.StoneCechUncountable.Space)) (h4 := h4))
theorem fact2Y3CJHG7YLDK : ¬(CompletelyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic27A7SAUGIGCQ _ _ factFSZBSLS5HKXI (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factIQ65T7ZHIGQO : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechUncountable.Space) := mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.beta_real_tightness))
theorem factCNCB7GYTHDXT : ¬(SequentialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogicBTI3WTX5LYSO _ _ factIQ65T7ZHIGQO (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factCCA4BZFMNZVK : ¬(FrechetUrysohnSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogicHSOW4744KAQM _ _ factCNCB7GYTHDXT (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factI7EFDSN2Z2WP : ¬(TopologyByExample.CorsonCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogicHSOW4744KAQM _ _ factCCA4BZFMNZVK (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factCEQFIM6KGYUS : ¬(∀ S : Set (Set TopologyByExample.StoneCechUncountable.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.StoneCechUncountable.not_countableChainCondition
theorem factCA5O7RFZ7S5J : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.StoneCechUncountable.Space) := TopologyByExample.StoneCechUncountable.not_piCharacter
theorem factOVCSSG4VX3DL : CountablyCompactSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogic2ONNXVYZFURY _ _ factZBKXOEQZICEU (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact3XMSGI2VJCYI : ¬(DiscreteTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogicBTI3WTX5LYSO _ _ factGTYUIPPLA2DF (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact5VOQ62F4YPLH : ¬(TopologyByExample.DyadicSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogicBTI3WTX5LYSO _ _ factCEQFIM6KGYUS (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factKWIMZU7TZR5G : ¬(TopologyByExample.EberleinCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogicBTI3WTX5LYSO _ _ factI7EFDSN2Z2WP (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factX6PZP6577HQY : ¬(FirstCountableTopology TopologyByExample.StoneCechUncountable.Space) :=
  propLogicBTI3WTX5LYSO _ _ factCA5O7RFZ7S5J (fun _ ↦ «conditional_rule.first-countable-implies-countable-pi-character» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factRKTKDKRKRW43 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogicB6XQEAJICZUX _ _ _ fact6SCC2KHDVEPZ factESDLUMQW6EXJ (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factO3LMVCJVE75P : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.StoneCechUncountable.Space) :=
  propLogic27A7SAUGIGCQ _ _ factRKTKDKRKRW43 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem fact47ETQVO2S2LM : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogicJ54KLJ3CLPXU _ _ _ _ factZBKXOEQZICEU factESDLUMQW6EXJ factCCA4BZFMNZVK (fun _ _ _ ↦ «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factMQWKZXCZRCNU : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogicBTI3WTX5LYSO _ _ factIQ65T7ZHIGQO (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factSC5PTKQHBLWE : TopologyByExample.CompactTests.KOmega false TopologyByExample.StoneCechUncountable.Space :=
  propLogic2ONNXVYZFURY _ _ factZBKXOEQZICEU (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factHMSFGXX3E6M4 : TopologyByExample.KCSquare TopologyByExample.StoneCechUncountable.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factESDLUMQW6EXJ (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.StoneCechUncountable.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factGJWB7Q5BADCO : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := by
  have h1101 : (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) → (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) → (DiscreteTopology TopologyByExample.StoneCechUncountable.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.StoneCechUncountable.Space
    intro h1 h2
    let : ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-extremally-disconnected-implies-discrete» (X := X) (h1 := h1) : DiscreteTopology TopologyByExample.StoneCechUncountable.Space)
    | exact («conditional_rule.linearly-orderable-extremally-disconnected-implies-discrete» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : DiscreteTopology TopologyByExample.StoneCechUncountable.Space)
  have h1100 : ¬(∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) := propLogic4Y7JZ2XRXGXJ (DiscreteTopology TopologyByExample.StoneCechUncountable.Space) (ExtremallyDisconnected TopologyByExample.StoneCechUncountable.Space) (∃ o : LinearOrder TopologyByExample.StoneCechUncountable.Space, @OrderTopology TopologyByExample.StoneCechUncountable.Space _ o.toPreorder) fact6SCC2KHDVEPZ fact3XMSGI2VJCYI h1101
  exact h1100
theorem fact4KNO5KNGZKKL : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogicBTI3WTX5LYSO _ _ factX6PZP6577HQY (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factU4H6MKFACPT7 : ¬(PerfectlyNormalSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factOVCSSG4VX3DL factX6PZP6577HQY (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factWZEFGIL5NVIF : ¬(SeqCompactSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factRKTKDKRKRW43 factACWH7BKGJE2X (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factQWF4JM6IN6RB : ¬(TopologyByExample.RadialSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factZBKXOEQZICEU factWZEFGIL5NVIF (fun _ _ ↦ «conditional_rule.compact-radial-implies-sequentially-compact» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factZB2HBBAC54R7 : TopologyByExample.SemiregularSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factSC5PTKQHBLWE factHMSFGXX3E6M4 (fun h1 _ ↦ «conditional_rule.k-omega-1-space-kc-square-implies-semiregular» (X := (TopologyByExample.StoneCechUncountable.Space)) (h1 := h1))
theorem factNT2VC4KLYSOY : ¬(TopologicalSpace.SeparableSpace TopologyByExample.StoneCechUncountable.Space) :=
  propLogicBTI3WTX5LYSO _ _ factCEQFIM6KGYUS (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factFJYS3V52QELA : ZeroDimensionalSpace TopologyByExample.StoneCechUncountable.Space :=
  propLogicVXPYTCAQVOBL _ _ _ fact6SCC2KHDVEPZ factZB2HBBAC54R7 (fun _ _ ↦ «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X := (TopologyByExample.StoneCechUncountable.Space)))
theorem factNYJO34GWZUEZ : ¬(Cardinal.mk ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) ≤ Cardinal.continuum) :=
  propLogic6LDRQV7FJAA5 _ _ _ factDEBE6IUXNGFQ («conditional_rule.sum-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factLG6YCSK2LA6P : CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicWZFWVUAVDWQS _ _ _ fact4WJLSJXGPYTC factAIZ67CZPNW6O («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factEZSBPIMHYRNX : CompletelyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicWZFWVUAVDWQS _ _ _ factPQHVF2AGLFBD factMTBWGPBT4Z2B («conditional_rule.sum-completely-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact2BWIWUGMXA5K : ¬(TopologyByExample.ContainsBetaNat ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogicSDYYPOFVIXUN _ _ _ fact6OWNHUPOCXLM factNPO35C7KRHRH («conditional_rule.sum-contains-beta-nat» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factJLG5AZFGZMT2 : ¬(TopologyByExample.CorsonCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogicEORSNBC7IGRK _ _ _ factEF3C7IA4MLBO («conditional_rule.sum-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact2NFOSIXEIDZR : ¬(∀ S : Set (Set ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic6LDRQV7FJAA5 _ _ _ factZVCKO4AFFPXF («conditional_rule.sum-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factKZMQEVBT5TNY : ¬(TopologyByExample.CountablyTightSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogicEORSNBC7IGRK _ _ _ factZURRHSNF35KK («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factOJRYBSU4GOX2 : ¬(TopologyByExample.DyadicSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factXL5FRITCNBE5 («conditional_rule.sum-dyadic» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factIOA3GNBTDCYB : ¬(TopologyByExample.EberleinCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogicEORSNBC7IGRK _ _ _ factP5U5YBOY7O7Y («conditional_rule.sum-eberlein-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factL2WAII3MJK56 : ¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factDTVAOUG7MAUL («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factF42NMY2N4JIV : ¬(FrechetUrysohnSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogicEORSNBC7IGRK _ _ _ factHMB2O7T7IIU5 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factK6IEOVML4IIM : ¬(TopologyByExample.HereditarilyParacompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogicEORSNBC7IGRK _ _ _ factQRW5KGH2BUTU («conditional_rule.sum-hereditarily-paracompact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factRSX7KJA24Q45 : ¬(TopologyByExample.HereditarilySeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factZHB4VHYFTL2F («conditional_rule.sum-hereditarily-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact6U6QZAVHYWNP : ¬(∃ o : LinearOrder ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)), @OrderTopology ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) _ o.toPreorder) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ fact4WJLSJXGPYTC factAIZ67CZPNW6O factZWXI3AVTVBPE («conditional_rule.sum-linearly-orderable-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factGCAGJQERCYSW : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factPR5S4H7ZNX2D («conditional_rule.sum-metrizable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factBTEYCEFW4QQQ : ¬(PerfectlyNormalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factEQKV4KHPLLF3 («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact6KRODGVNXVJM : TopologyByExample.RadialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicWZFWVUAVDWQS _ _ _ factDW5VBLM4TWIX fact2LH7U5PDNGNT («conditional_rule.sum-radial» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factDPDRZAWTH7FS : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic6LDRQV7FJAA5 _ _ _ factER7QJZGDO7KY («conditional_rule.sum-separable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factBPHNV4U2EARN : ¬(SequentialSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogicEORSNBC7IGRK _ _ _ factVNYAJGND3PRA («conditional_rule.sum-sequential» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factY5UFCXZV2M3N : SeqCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicWZFWVUAVDWQS _ _ _ factYGZG7QJKMZ7F factMGP5QLGHJWZ5 («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factOWSKD5YBZ25H : T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicWZFWVUAVDWQS _ _ _ factCYRCHJDVSCFT factL544KUHROBJD («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factT2AUFA56DNSJ : ¬(TopologyByExample.WeightAtMostContinuum ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne))) :=
  propLogic6LDRQV7FJAA5 _ _ _ fact6DWMH6SKLV7F («conditional_rule.sum-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact6CCNVU4PXHJ7 : ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ (OnePoint TopologyByExample.OmegaOne)) :=
  propLogicWZFWVUAVDWQS _ _ _ factVNEYAVCNQRSQ factZIPIIYJQBRDN («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem factV64C2AT5MJKR : CompactSpace (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factZDGZINGKFVX6 factZDGZINGKFVX6 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem factDOUG2WRTL3ZT : T2Space (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factWAWTMTDH57HF factWAWTMTDH57HF (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem factHHU6G7QOPSUU : TopologyByExample.WeightAtMostContinuum (Circle × Circle) :=
  propLogic42THJ6MRAORO _ _ factUKNK7ELM27IC factUKNK7ELM27IC (fun _ _ ↦ «conditional_rule.product-weight-at-most-c.forward» (X := (Circle)) (Y := (Circle)))
theorem factS6JBHC3XODHW : ¬(ZeroDimensionalSpace (Circle × Circle)) :=
  have _h1169 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h1170 : Nonempty Circle := conditionTDZT5IY3ECRS
  propLogicZ3UQKDYSAYKN _ _ factQXCBVKXH47MD («conditional_rule.product-zero-dimensional» (X := (Circle)) (Y := (Circle)))
end TopologyByExample.Slices.CompactHausdorff.Witnesses.Shared01
