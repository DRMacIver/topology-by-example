/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.ForbiddenTriples.Cardinals
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
public import TopologyByExample.ForbiddenTriples.SeparationSequences
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CoreDuplicateTransfers
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.DomainPowers
public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Operators.WedgeBlowUpCovering
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffBatch7Track1
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Theorems.AlexandrovCountablyParacompact
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcScattered
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BetaPairs
public import TopologyByExample.Theorems.BinaryCW
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactGroupCcc
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.CompactInterior
public import TopologyByExample.Theorems.CompactOrbitCounts
public import TopologyByExample.Theorems.CompactParacompactTransfers
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactRadialSeqCompact
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompatibleGroupSeparation
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Consolidated.AffineRotations
public import TopologyByExample.Theorems.Consolidated.CantorOrbit
public import TopologyByExample.Theorems.Consolidated.Dimension
public import TopologyByExample.Theorems.Consolidated.DoubleMidset
public import TopologyByExample.Theorems.Consolidated.FreeBoolean
public import TopologyByExample.Theorems.Consolidated.FreeGroups
public import TopologyByExample.Theorems.Consolidated.HomogeneousED
public import TopologyByExample.Theorems.Consolidated.OcaTrivial
public import TopologyByExample.Theorems.Consolidated.OkunevProduct
public import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
public import TopologyByExample.Theorems.Consolidated.SobolewskiContinuum
public import TopologyByExample.Theorems.Consolidated.TbeOp0172
public import TopologyByExample.Theorems.Consolidated.TbeOp0221
public import TopologyByExample.Theorems.Consolidated.TbeOp0322
public import TopologyByExample.Theorems.Consolidated.TbeOp0838
public import TopologyByExample.Theorems.Consolidated.TbeOp0932
public import TopologyByExample.Theorems.Consolidated.TbeOp1003
public import TopologyByExample.Theorems.Consolidated.TbeOp3236
public import TopologyByExample.Theorems.Consolidated.TbeOp3311
public import TopologyByExample.Theorems.Consolidated.TbeOp4000
public import TopologyByExample.Theorems.Consolidated.TbeOp4204
public import TopologyByExample.Theorems.Consolidated.TreeLike
public import TopologyByExample.Theorems.Consolidated.TreeLikePart02
public import TopologyByExample.Theorems.Consolidated.WijsmanBaire
public import TopologyByExample.Theorems.ContractibleOrder
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass2
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubleUltrafilterWeakHausdorff
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.DuplicateCovering
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.ExtremallyDisconnectedLocallyConnected
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.FewMapsConsequences
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HereditaryCovering
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomologyPairs
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.KatetovSequence
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalBaseBounds
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocallyConnectedZeroDimensional
public import TopologyByExample.Theorems.LocallyOneEuclideanConnected
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricSigmaBasis
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.OnePointCompactification
public import TopologyByExample.Theorems.OnePointCompletelyNormal
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderSeqCompact
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalPerfectNormality
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParacompactScattered
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PathlessDegreeZero
public import TopologyByExample.Theorems.PathsWithoutSequences
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PiCech
public import TopologyByExample.Theorems.PiCharts
public import TopologyByExample.Theorems.PiCompact4
public import TopologyByExample.Theorems.PiCompactHL
public import TopologyByExample.Theorems.PiDoors
public import TopologyByExample.Theorems.PiLimits
public import TopologyByExample.Theorems.PiOrdered
public import TopologyByExample.Theorems.PiOrdinals
public import TopologyByExample.Theorems.PiSeparation
public import TopologyByExample.Theorems.PiToronto
public import TopologyByExample.Theorems.PointClosureGDelta
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerContinuum
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PropertyCombinations
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealEmbeddings
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.SampleTrivialResolutions
public import TopologyByExample.Theorems.ScatteredZeroDimensional
public import TopologyByExample.Theorems.SeparableHereditarilyParacompact
public import TopologyByExample.Theorems.SeparablePSpaceLocallyConnected
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationPairs
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationQuotientProduct
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Theorems.SequentiallyDiscretePSpace
public import TopologyByExample.Theorems.SigmaCompactSubmetrizable
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TriageBatch10Theorems
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch3Theorems
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniformConeCompact
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.Theorems.UniformConeTightnessReflection
public import TopologyByExample.Theorems.UniformConeTransfers
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Shared conditional proof templates for `compact-hausdorff`

GENERATED by `tools/gen_content_check.py` from `content/`. Do not edit by hand.

The generator was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

set_option linter.style.longLine false
set_option linter.longDeclaration false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unusedVariables false
set_option maxRecDepth 20000
set_option Elab.async false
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

open Set Filter Topology Cardinal

namespace TopologyByExample.Generated.SliceCheckConditionalCompactHausdorffCore
theorem propLogic0 (P1 P2 P3 : Prop) : (P3) → (P2) → (((P1) ↔ (P3) ∧ (P2))) → (P1) := by
  classical
  tauto
theorem propLogic1 (P1 : Prop) : ((((P1)))) → (P1) := by
  classical
  tauto
theorem propLogic2 (P1 P2 P3 : Prop) : (P2) → (P3) → (((P1) ↔ (P2) ∧ (P3))) → (P1) := by
  classical
  tauto
theorem propLogic3 (P1 P2 : Prop) : (P2) → ((P2) → (P1)) → (P1) := by
  classical
  tauto
theorem propLogic4 (P1 P2 : Prop) : (P1) → ((P1) → (P2)) → (P2) := by
  classical
  tauto
theorem propLogic5 (P1 P2 P3 : Prop) : (P2) → (P3) → ((P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto
theorem propLogic6 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P2) → ((P1) → (P4) → (P2) → (P3)) → (P3) := by
  classical
  tauto
theorem propLogic7 (P1 P2 P3 : Prop) : (P2) → (P3) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P2) → (P3) → (P1)))) → (P1) := by
  classical
  tauto
theorem propLogic8 (P1 P2 : Prop) : (¬(P1)) → ((P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic9 (P1 P2 : Prop) : (¬(P2)) → (((P1) ↔ (P2))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic10 (P1 P2 P3 : Prop) : (¬(P3)) → (((P1) ↔ (P2) ∧ (P3))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic11 (P1 P2 : Prop) : (¬(P2)) → ((P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic12 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto
theorem propLogic13 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (P4) → ((P2) → (P3) → (P4) → (P1)) → (P1) := by
  classical
  tauto
theorem propLogic14 (P1 P2 : Prop) : (P2) → (((P1) ↔ (P2))) → (P1) := by
  classical
  tauto
theorem propLogic15 (P1 P2 P3 : Prop) : (P1) → (P2) → ((P1) → (P2) → (P3)) → (P3) := by
  classical
  tauto
theorem propLogic16 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (P1) → ((P2) → (P3) → (P1) → (P4)) → (P4) := by
  classical
  tauto
theorem propLogic17 (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (P4) → ((((P2) → (P1) → (P4) → (P3)) ∧ ((P2) → (P1) → (P3) → (P4)))) → (P3) := by
  classical
  tauto
theorem propLogic18 (P1 P2 : Prop) : (¬(P2)) → ((((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic19 (P1 P2 P3 : Prop) : (¬(P3)) → (((P1) ↔ (P3) ∧ (P2))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic20 (P1 P2 P3 : Prop) : (¬(P2)) → (((P1) ↔ (P2) ∧ (P3))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic21 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic22 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((((P3) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic23 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (¬(P1)) → (P2)) → (P2) := by
  classical
  tauto
theorem propLogic24 (P1 P2 P3 : Prop) : (P3) → ((((P2) → (P1)) ∧ ((P3) → (P1)) ∧ ((P1) → (P2) ∨ (P3)))) → (P1) := by
  classical
  tauto
theorem propLogic25 (P1 P2 : Prop) : (P1) → ((P2) → (¬(P1))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic26 (P1 P2 : Prop) : (P2) → ((P1) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic27 (P1 P2 P3 : Prop) : (¬(P3)) → (¬(P2)) → ((((P3) → (P1)) ∧ ((P2) → (P1)) ∧ ((P1) → (P3) ∨ (P2)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic28 (P1 P2 P3 : Prop) : (¬(P2)) → (¬(P3)) → ((((P2) → (P1)) ∧ ((P3) → (P1)) ∧ ((P1) → (P2) ∨ (P3)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic29 (P1 P2 P3 : Prop) : (¬(P2)) → (((P1) ↔ (P3) ∧ (P2))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic30 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic31 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic32 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic33 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → ((((P2) → (P1) → (P3)) ∧ ((P2) → (P1) → (P4)) ∧ ((P3) → (P4) → (P1)))) → (P1) := by
  classical
  tauto
theorem propLogic34 (P1 P2 P3 P4 : Prop) : (P1) → (P2) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P4)) := by
  classical
  tauto
theorem propLogic35 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P2) → (¬(P5)) → ((((P1) → (P2) → (P4) → (P5) → (P3)) ∧ ((P1) → (P2) → (P3) → (P4)) ∧ ((P1) → (P2) → (P3) → (P5)))) → (¬(P3)) := by
  classical
  tauto
theorem propLogic36 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic37 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic38 (P1 : Prop) : ((((P1) → False))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic39 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (P3) → (P2) → ((((P5) → (P4) → (P3) → (P2) → (P1)) ∧ ((P5) → (P4) → (P1) → (P3)) ∧ ((P5) → (P4) → (P1) → (P2)))) → (P1) := by
  classical
  tauto
theorem propLogic40 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (P5) → (P4) → ((((P2) → (P1) → (P5) → (P4) → (P3)) ∧ ((P2) → (P1) → (P3) → (P5)) ∧ ((P2) → (P1) → (P3) → (P4)))) → (P3) := by
  classical
  tauto
theorem propLogic41 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (¬(P4)) → ((((P2) → (P1) → (P5) → (P4) → (P3)) ∧ ((P2) → (P1) → (P3) → (P5)) ∧ ((P2) → (P1) → (P3) → (P4)))) → (¬(P3)) := by
  classical
  tauto
theorem propLogic42 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (¬(P2)) → ((((P5) → (P4) → (P3) → (P2) → (P1)) ∧ ((P5) → (P4) → (P1) → (P3)) ∧ ((P5) → (P4) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic43 (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto
theorem propLogic44 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (¬(P5)) → ((((P2) → (P1) → (P5) → (P4) → (P3)) ∧ ((P2) → (P1) → (P3) → (P5)) ∧ ((P2) → (P1) → (P3) → (P4)))) → (¬(P3)) := by
  classical
  tauto
theorem propLogic45 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (¬(P3)) → (P1)) → (P3) := by
  classical
  tauto
theorem propLogic46 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (P4) → ((((P2) → (P1) → (P5) → (P3)) ∧ ((P2) → (P1) → (P4) → (P3)) ∧ ((P2) → (P1) → (P3) → (P5) ∨ (P4)))) → (P3) := by
  classical
  tauto
theorem propLogic47 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (¬(P3)) → (¬(P2)) → ((((P5) → (P4) → (P3) → (P1)) ∧ ((P5) → (P4) → (P2) → (P1)) ∧ ((P5) → (P4) → (P1) → (P3) ∨ (P2)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic48 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P5) → (¬(P4)) → (¬(P2)) → ((P3) → (P1) → (P5) → (¬(P4)) → (P2)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic49 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (¬(P2)) → ((((P5) → (P4) → (P1) → (P3)) ∧ ((P5) → (P4) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic50 (P1 P2 : Prop) : (P1) → (((P2) ↔ (P1))) → (P2) := by
  classical
  tauto
theorem propLogic51 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (P2) → (P3) → ((((P4) → (P5) → (P2) → (P3) → (P1)) ∧ ((P4) → (P5) → (P1) → (P2)) ∧ ((P4) → (P5) → (P1) → (P3)))) → (P1) := by
  classical
  tauto
theorem propLogic52 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P2) → (P4) → (P5) → ((((P1) → (P2) → (P4) → (P5) → (P3)) ∧ ((P1) → (P2) → (P3) → (P4)) ∧ ((P1) → (P2) → (P3) → (P5)))) → (P3) := by
  classical
  tauto
theorem propLogic53 (P1 P2 : Prop) : (¬(P1)) → ((((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic54 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P2) → (¬(P4)) → ((((P1) → (P2) → (P4) → (P5) → (P3)) ∧ ((P1) → (P2) → (P3) → (P4)) ∧ ((P1) → (P2) → (P3) → (P5)))) → (¬(P3)) := by
  classical
  tauto
theorem propLogic55 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (¬(P3)) → ((((P4) → (P5) → (P2) → (P3) → (P1)) ∧ ((P4) → (P5) → (P1) → (P2)) ∧ ((P4) → (P5) → (P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic56 (P1 P2 : Prop) : (¬(P1)) → (((P2) ↔ (P1))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic57 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (¬(P2)) → ((((P4) → (P5) → (P2) → (P3) → (P1)) ∧ ((P4) → (P5) → (P1) → (P2)) ∧ ((P4) → (P5) → (P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic58 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P2) → ((((P1) → (P4) → (P2) → (P3)) ∧ ((P1) → (P4) → (P3) → (P2)))) → (P3) := by
  classical
  tauto
theorem propLogic59 (P1 P2 : Prop) : (P1) → ((((P2) → (P1)) ∧ ((P1) → (P2)))) → (P2) := by
  classical
  tauto
theorem propLogic60 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P2) → (P5) → ((((P1) → (P2) → (P4) → (P3)) ∧ ((P1) → (P2) → (P5) → (P3)) ∧ ((P1) → (P2) → (P3) → (P4) ∨ (P5)))) → (P3) := by
  classical
  tauto
theorem propLogic61 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (¬(P2)) → (¬(P3)) → ((((P4) → (P5) → (P2) → (P1)) ∧ ((P4) → (P5) → (P3) → (P1)) ∧ ((P4) → (P5) → (P1) → (P2) ∨ (P3)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic62 (P1 P2 : Prop) : (¬(P2)) → ((((P1) → (P2)) ∧ ((P2) → (P1)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic63 (P1 P2 : Prop) : (P1) → ((((P1) → (P2)) ∧ ((P2) → (P1)))) → (P2) := by
  classical
  tauto
theorem propLogic64 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P4)) → ((P1) → (P2) → (P3) → (P4)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic65 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic66 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (¬(P3)) → ((((P4) → (P5) → (P1) → (P2)) ∧ ((P4) → (P5) → (P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic67 (P1 P2 : Prop) : (P1) → ((P1) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic68 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic69 (P1 P2 P3 : Prop) : (¬(P2)) → ((((P1) → (P2)) ∧ ((P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic70 (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P2) → (P7) → (P4) → (P5) → ((((P1) → (P6) → (P4) → (P5) → (P3)) ∧ ((P2) → (P7) → (P4) → (P5) → (P3)))) → (P3) := by
  classical
  tauto
theorem propLogic71 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (¬(P1)) → (P2)) → (P1) := by
  classical
  tauto
theorem propLogic72 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P2)) → ((P1) → (P4) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic73 (P1 P2 P3 P4 P5 P6 P7 P8 P9 : Prop) : (¬(P6)) → (P9) → (P5) → (¬(P3)) → ((((P9) → (P5) → (P1) → (P6) ∨ (P3)) ∧ ((P8) → (P4) → (P1) → (P7) ∨ (P2)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic74 (P1 P2 P3 : Prop) : (¬(P3)) → ((((P1) → (P2)) ∧ ((P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic75 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (P2) → ((P1) → (P3) → (P2) → (P4)) → (P4) := by
  classical
  tauto
theorem propLogic76 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic77 (P1 P2 P3 P4 P5 : Prop) : (P2) → (¬(P5)) → ((((P1) → (P3) → (P4)) ∧ ((P2) → (P3) → (P5)))) → (¬(P3)) := by
  classical
  tauto
theorem propLogic78 (P1 P2 P3 : Prop) : (P3) → (P2) → ((P3) → (P2) → (P1)) → (P1) := by
  classical
  tauto
theorem propLogic79 (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (P1) → ((P4) → (P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto
theorem propLogic80 (P1 P2 : Prop) : (P1) → ((((P1) → (P2)))) → (P2) := by
  classical
  tauto
theorem propLogic81 (P1 P2 P3 : Prop) : (P3) → ((((P3) → (P1)) ∧ ((P2) → (P1)) ∧ ((P1) → (P3) ∨ (P2)))) → (P1) := by
  classical
  tauto
theorem propLogic82 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic83 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (P4) → ((((P2) → (P3) → (P4) → (P1)))) → (P1) := by
  classical
  tauto
theorem propLogic84 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P4)) → ((P2) → (P1) → (P3) → (P4)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic85 (P1 P2 P3 P4 : Prop) : (P2) → (P4) → (¬(P1)) → ((P2) → (P4) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic86 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P1)) → ((P3) → (P2) → (P4) → (P1)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic87 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P4) → (P2) → (¬(P5)) → ((P1) → (P4) → (P3) → (P2) → (P5)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic88 (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P1)) → ((P4) → (P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic89 (P1 P2 : Prop) : (P2) → ((P2) → (¬(P1))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic90 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P4) → (P3) → (¬(P5)) → ((P1) → (P4) → (P3) → (¬(P2)) → (P5)) → (P2) := by
  classical
  tauto
theorem propLogic91 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic92 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic93 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((P1) → (P3) → (P4) → (P2)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic94 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (¬(P1)) → ((P4) → (P2) → (P3) → (P1)) → (¬(P4)) := by
  classical
  tauto
theorem propLogic95 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P3) → ((P1) → (P4) → (P3) → (P2)) → (P2) := by
  classical
  tauto
theorem propLogic96 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (¬(P2)) → (P1)) → (P2) := by
  classical
  tauto
theorem propLogic97 (P1 P2 P3 : Prop) : (P2) → ((((P3) → (P1)) ∧ ((P2) → (P1)) ∧ ((P1) → (P3) ∨ (P2)))) → (P1) := by
  classical
  tauto
theorem propLogic98 (P1 P2 P3 : Prop) : (P3) → (P1) → ((((P3) → (P1) → (P2)))) → (P2) := by
  classical
  tauto
theorem propLogic99 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P3) → ((P2) → (P1) → (P4) → (¬(P3))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic100 (P1 P2 P3 P4 P5 : Prop) : (P1) → (¬(P4)) → ((((P1) → (P3) → (P4)) ∧ ((P2) → (P3) → (P5)))) → (¬(P3)) := by
  classical
  tauto
theorem propLogic101 (P1 P2 P3 : Prop) : (P2) → ((((P2) → (P1)) ∧ ((P3) → (P1)) ∧ ((P1) → (P2) ∨ (P3)))) → (P1) := by
  classical
  tauto
theorem propLogic102 (P1 P2 P3 P4 : Prop) : (P1) → (P2) → (P3) → ((P1) → (P2) → (P3) → (P4)) → (P4) := by
  classical
  tauto
theorem propLogic103 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (P3) → (P1) → ((((P5) → (P4) → (P3) → (P1) → (P2)) ∧ ((P5) → (P4) → (P2) → (P3)) ∧ ((P5) → (P4) → (P2) → (P1)))) → (P2) := by
  classical
  tauto
theorem propLogic104 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (P5) → (P3) → ((((P2) → (P1) → (P5) → (P3) → (P4)) ∧ ((P2) → (P1) → (P4) → (P5)) ∧ ((P2) → (P1) → (P4) → (P3)))) → (P4) := by
  classical
  tauto
theorem propLogic105 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (¬(P3)) → ((((P2) → (P1) → (P5) → (P3) → (P4)) ∧ ((P2) → (P1) → (P4) → (P5)) ∧ ((P2) → (P1) → (P4) → (P3)))) → (¬(P4)) := by
  classical
  tauto
theorem propLogic106 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (¬(P1)) → ((((P5) → (P4) → (P3) → (P1) → (P2)) ∧ ((P5) → (P4) → (P2) → (P3)) ∧ ((P5) → (P4) → (P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic107 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (¬(P5)) → ((((P2) → (P1) → (P5) → (P3) → (P4)) ∧ ((P2) → (P1) → (P4) → (P5)) ∧ ((P2) → (P1) → (P4) → (P3)))) → (¬(P4)) := by
  classical
  tauto
theorem propLogic108 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (P3) → ((((P2) → (P1) → (P5) → (P4)) ∧ ((P2) → (P1) → (P3) → (P4)) ∧ ((P2) → (P1) → (P4) → (P5) ∨ (P3)))) → (P4) := by
  classical
  tauto
theorem propLogic109 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (¬(P3)) → (¬(P1)) → ((((P5) → (P4) → (P3) → (P2)) ∧ ((P5) → (P4) → (P1) → (P2)) ∧ ((P5) → (P4) → (P2) → (P3) ∨ (P1)))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic110 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (¬(P3)) → ((((P5) → (P4) → (P3) → (P1) → (P2)) ∧ ((P5) → (P4) → (P2) → (P3)) ∧ ((P5) → (P4) → (P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic111 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (¬(P1)) → ((((P5) → (P4) → (P2) → (P3)) ∧ ((P5) → (P4) → (P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic112 (P1 P2 P3 : Prop) : (¬(P3)) → ((((P1) → (P3)) ∧ ((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic113 (P1 P2 P3 : Prop) : (P3) → (P2) → ((P1) → (P3) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic114 (P1 P2 P3 : Prop) : (¬(P2)) → ((((P1) → (P3)) ∧ ((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic115 (P1 P2 P3 P4 P5 : Prop) : (P1) → (¬(P4)) → ((((P2) → (P3) → (P5)) ∧ ((P1) → (P3) → (P4)))) → (¬(P3)) := by
  classical
  tauto
theorem propLogic116 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic117 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P2) → (P4) → ((((P1) → (P2) → (P4) → (P3)) ∧ ((P1) → (P2) → (P5) → (P3)) ∧ ((P1) → (P2) → (P3) → (P4) ∨ (P5)))) → (P3) := by
  classical
  tauto
theorem propLogic118 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (¬(P2)) → ((((P4) → (P5) → (P1) → (P2)) ∧ ((P4) → (P5) → (P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic119 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (¬(P4)) → ((P2) → (P3) → (P1) → (P4)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic120 (P1 P2 P3 P4 : Prop) : (P2) → (P4) → (¬(P1)) → ((P2) → (P3) → (P4) → (P1)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic121 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P1)) → ((P2) → (P3) → (P4) → (P1)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic122 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P5) → (P3) → (¬(P1)) → ((P2) → (P5) → (P4) → (P3) → (P1)) → (¬(P4)) := by
  classical
  tauto
theorem propLogic123 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P5) → (P4) → (P3) → ((P2) → (P5) → (P4) → (P3) → (P1)) → (P1) := by
  classical
  tauto
theorem propLogic124 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P5) → (P4) → (¬(P2)) → ((P1) → (P5) → (P4) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic125 (P1 P2 P3 P4 : Prop) : (P2) → (P4) → (P3) → ((P2) → (P4) → (P3) → (P1)) → (P1) := by
  classical
  tauto
theorem propLogic126 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (¬(P3)) → ((((P5) → (P4) → (P3) → (P2) → (P1)) ∧ ((P5) → (P4) → (P1) → (P3)) ∧ ((P5) → (P4) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic127 (P1 P2 P3 : Prop) : (¬(P1)) → (¬(P2)) → ((P3) → (¬(P1)) → (P2)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic128 (P1 P2 : Prop) : (¬(P1)) → ((¬(P2)) → (P1)) → (P2) := by
  classical
  tauto
theorem propLogic129 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P5) → (P3) → (¬(P2)) → ((P1) → (P5) → (P4) → (P3) → (P2)) → (¬(P4)) := by
  classical
  tauto
theorem propLogic130 (P1 P2 P3 : Prop) : (¬(P3)) → (¬(P1)) → ((P2) → (¬(P3)) → (P1)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic131 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P5) → (P4) → (¬(P1)) → ((P2) → (P5) → (P4) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic132 (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (¬(P4)) → ((P2) → (P1) → (P3) → (P4)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic133 (P1 P2 P3 : Prop) : (¬(P2)) → (¬(P3)) → ((P1) → (¬(P2)) → (P3)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic134 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto
theorem propLogic135 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic136 (P1 P2 P3 P4 : Prop) : (P4) → (P2) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic137 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic138 (P1 P2 P3 P4 P5 : Prop) : (P3) → (P1) → (P5) → (¬(P4)) → ((P3) → (P1) → (P5) → (¬(P4)) → (P2)) → (P2) := by
  classical
  tauto
theorem propLogic139 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (¬(P1)) → (P3)) → (P3) := by
  classical
  tauto
theorem propLogic140 (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P2)) → ((P1) → (P4) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic141 (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P1) → (P6) → (P4) → (P5) → ((((P1) → (P6) → (P4) → (P5) → (P3)) ∧ ((P2) → (P7) → (P4) → (P5) → (P3)))) → (P3) := by
  classical
  tauto
theorem propLogic142 (P1 P2 P3 P4 P5 P6 P7 P8 P9 : Prop) : (P1) → (P8) → (¬(P4)) → (¬(P7)) → ((((P2) → (P9) → (P3) → (P5) ∨ (P6)) ∧ ((P1) → (P8) → (P3) → (P4) ∨ (P7)))) → (¬(P3)) := by
  classical
  tauto
theorem propLogic143 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P4)) → ((P1) → (P3) → (P2) → (P4)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic144 (P1 P2 P3 P4 : Prop) : (P4) → (P2) → (¬(P1)) → ((P4) → (P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic145 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (P5) → ((((P2) → (P1) → (P5) → (P3)) ∧ ((P2) → (P1) → (P4) → (P3)) ∧ ((P2) → (P1) → (P3) → (P5) ∨ (P4)))) → (P3) := by
  classical
  tauto
theorem propLogic146 (P1 P2 : Prop) : (P2) → (P2) → ((P2) → (P2) → (P1)) → (P1) := by
  classical
  tauto
theorem propLogic147 (P1 P2 : Prop) : (¬(P2)) → (((P1) ↔ (P2) ∧ (P2))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic148 (P1 P2 : Prop) : (¬(P2)) → ((((P1) → (P2)) ∧ ((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic149 (P1 P2 : Prop) : (¬(P2)) → (¬(P2)) → ((((P2) → (P1)) ∧ ((P2) → (P1)) ∧ ((P1) → (P2) ∨ (P2)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic150 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P5) → (¬(P3)) → (¬(P4)) → ((((P1) → (P5) → (P2) → (P3) ∨ (P4)) ∧ ((P1) → (P5) → (P2) → (P3) ∨ (P4)))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic151 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((((P1) → (P2) → (P3)) ∧ ((P1) → (P2) → (P3)))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic152 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P5) → ((((P2) → (P5) → (P1)) ∧ ((P4) → (P3) → (P1)))) → (P1) := by
  classical
  tauto
theorem propLogic153 (P1 P2 P3 P4 P5 P6 P7 : Prop) : (P1) → (P6) → (P5) → (P4) → ((((P2) → (P7) → (P5) → (P4) → (P3)) ∧ ((P1) → (P6) → (P5) → (P4) → (P3)))) → (P3) := by
  classical
  tauto
theorem propLogic154 (P1 P2 P3 P4 P5 P6 P7 P8 P9 : Prop) : (¬(P7)) → (P8) → (P4) → (¬(P2)) → ((((P8) → (P4) → (P1) → (P7) ∨ (P2)) ∧ ((P9) → (P5) → (P1) → (P6) ∨ (P3)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic155 (P1 P2 P3 P4 P5 : Prop) : (P3) → (P4) → ((((P3) → (P4) → (P1)) ∧ ((P5) → (P2) → (P1)))) → (P1) := by
  classical
  tauto
theorem propLogic156 (P1 P2 P3 P4 P5 : Prop) : (P2) → (¬(P5)) → ((((P2) → (P3) → (P5)) ∧ ((P1) → (P3) → (P4)))) → (¬(P3)) := by
  classical
  tauto
theorem propLogic157 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (P3) → (¬(P2)) → ((P1) → (P5) → (P4) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic158 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (¬(P3)) → ((((P5) → (P4) → (P1) → (P3)) ∧ ((P5) → (P4) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic159 (P1 P2 : Prop) : (P2) → ((((P2) → (P1)))) → (P1) := by
  classical
  tauto
theorem propLogic160 (P1 P2 P3 : Prop) : (¬(P1)) → (P3) → ((((P3) → (P1) ∨ (P2)))) → (P2) := by
  classical
  tauto
theorem propLogic161 (P1 P2 P3 P4 P5 P6 P7 P8 P9 : Prop) : (P2) → (P9) → (¬(P5)) → (¬(P6)) → ((((P2) → (P9) → (P3) → (P5) ∨ (P6)) ∧ ((P1) → (P8) → (P3) → (P4) ∨ (P7)))) → (¬(P3)) := by
  classical
  tauto
theorem propLogic162 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P2) → (¬(P4)) → (¬(P5)) → ((((P1) → (P2) → (P4) → (P3)) ∧ ((P1) → (P2) → (P5) → (P3)) ∧ ((P1) → (P2) → (P3) → (P4) ∨ (P5)))) → (¬(P3)) := by
  classical
  tauto
theorem propLogic163 (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P2)) → ((P4) → (P1) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic164 (P1 P2 P3 P4 P5 P6 P7 P8 P9 : Prop) : (P1) → (P8) → (¬(P4)) → (¬(P7)) → ((((P1) → (P8) → (P3) → (P4) ∨ (P7)) ∧ ((P2) → (P9) → (P3) → (P5) ∨ (P6)))) → (¬(P3)) := by
  classical
  tauto

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.admits-group-implies-completely-regular» (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    CompletelyRegularSpace X :=
  TopologyByExample.completelyRegularSpace_of_admitsGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.AlexandroffDuplicate X) ≤ Cardinal.continuum) ↔ (Cardinal.mk X ≤ Cardinal.continuum) :=
  TopologyByExample.AlexandroffDuplicate.leContinuum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-compact» (X : Type _) [TopologicalSpace X] :
    (CompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (CompactSpace X) :=
  TopologyByExample.AlexandroffDuplicate.compactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-completely-normal» (X : Type _) [TopologicalSpace X] :
    (CompletelyNormalSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (CompletelyNormalSpace X) :=
  TopologyByExample.AlexandroffDuplicate.completelyNormalSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-countable» (X : Type _) [TopologicalSpace X] :
    (Countable (TopologyByExample.AlexandroffDuplicate X)) ↔ (Countable X) :=
  TopologyByExample.AlexandroffDuplicate.countable_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-countable-tightness» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.CountablyTightSpace X) :=
  TopologyByExample.AlexandroffDuplicate.tightness_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-extremally-disconnected» (X : Type _) [TopologicalSpace X] :
    ((ExtremallyDisconnected (TopologyByExample.AlexandroffDuplicate X)) → (ExtremallyDisconnected X)) :=
  TopologyByExample.AlexandroffDuplicate.extremallyDisconnected_of_duplicate

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-finite» (X : Type _) [TopologicalSpace X] :
    (Finite (TopologyByExample.AlexandroffDuplicate X)) ↔ (Finite X) :=
  TopologyByExample.AlexandroffDuplicate.finite_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-functionally-hausdorff» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.FunctionallyHausdorffSpace X) :=
  TopologyByExample.AlexandroffDuplicate.functionallyHausdorffSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-has-nontrivial-convergent-sequence» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.HasNontrivialConvergentSequence X) :=
  TopologyByExample.AlexandroffDuplicate.hasNontrivialConvergentSequence_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-lindelof» (X : Type _) [TopologicalSpace X] :
    (LindelofSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (LindelofSpace X) :=
  TopologyByExample.AlexandroffDuplicate.lindelofSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-radial» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.RadialSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.RadialSpace X) :=
  TopologyByExample.AlexandroffDuplicate.radial_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-scattered» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.ScatteredSpace X) :=
  TopologyByExample.AlexandroffDuplicate.scatteredSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-sequential» (X : Type _) [TopologicalSpace X] :
    (SequentialSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (SequentialSpace X) :=
  TopologyByExample.AlexandroffDuplicate.sequentialSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-sequentially-compact» (X : Type _) [TopologicalSpace X] :
    (SeqCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (SeqCompactSpace X) :=
  TopologyByExample.AlexandroffDuplicate.seqCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-sequentially-discrete» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.SequentiallyDiscreteSpace X) :=
  TopologyByExample.AlexandroffDuplicate.sequentiallyDiscreteSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-t2» (X : Type _) [TopologicalSpace X] :
    (T2Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T2Space X) :=
  TopologyByExample.AlexandroffDuplicate.t2Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-zero-dimensional» (X : Type _) [TopologicalSpace X] :
    (ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (ZeroDimensionalSpace X) :=
  TopologyByExample.AlexandroffDuplicate.zeroDimensionalSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-implies-first-countable» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyPathConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-locally-relatively-compact-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
  TopologyByExample.countablyParacompactSpace_of_alexandrovDiscrete_locallyRelativelyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Countable X :=
  TopologyByExample.AlmostDiscreteSpace.countable h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-completely-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    CompletelyNormalSpace X :=
  TopologyByExample.AlmostDiscreteSpace.completelyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-not-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    ¬(DiscreteTopology X) :=
  TopologyByExample.AlmostDiscreteSpace.not_discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-scattered» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.ScatteredSpace X :=
  TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-ultraparacompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
  TopologyByExample.AlmostDiscreteSpace.ultraparacompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-compact-implies-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [CompactSpace X] :
    Finite X :=
  TopologyByExample.AnticompactSpace.finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-k-omega-1-space-implies-countable-tightness» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CountablyTightSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T405 _ _ inferInstance hn h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-k-omega-1-space-implies-not-cardinality-c» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    ¬(Cardinal.mk X = Cardinal.continuum) :=
  (fun hn ↦ @TopologyByExample.ForbiddenTriples.T440 _ _ inferInstance hn h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-k-omega-1-space-implies-separable» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologicalSpace.SeparableSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T429 _ _ inferInstance h2 hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-sigma-compact-implies-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SigmaCompactSpace X] :
    Countable X :=
  TopologyByExample.AnticompactSpace.countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] [WeaklyLocallyCompactSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_anticompactSpace_of_t1Space_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.arc-connected-implies-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.at-most-c-implies-less-than-2-to-c» (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
  TopologyByExample.ltPowerContinuum_of_le_continuum h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c» (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X = 2 ^ Cardinal.continuum) :
    ¬(Cardinal.mk X < 2 ^ Cardinal.continuum) :=
  (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_3 _ h1 hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.cardinality-at-most-c-implies-density-at-most-c» (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum :=
  TopologyByExample.SmallDensity.of_card h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.cardinality-c-implies-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.cardinalityContinuum_le h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
  TopologyByExample.cardinalityContinuum_not_less h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.cardinalityLessThanContinuum_le h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-admits-group-implies-ccc» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.compact_admitsGroup_implies_ccc

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-countable-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] [Countable X] :
    SeqCompactSpace X :=
  TopologyByExample.seqCompactSpace_of_compactSpace_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] [CompactSpace X] [FirstCountableTopology X] [T1Space X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.OpenProblemTheorems.gryzlov_compact_firstCountable_t1_card_le_continuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-hausdorff-implies-realcompact» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.RealcompactSpace X :=
  TopologyByExample.RealcompactSpace.of_compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-hereditarily-lindelof-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] [HereditarilyLindelofSpace X] :
    SeqCompactSpace X :=
  TopologyByExample.SequenceLimits.compactHL

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-countably-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-k-omega-1-space» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    TopologyByExample.CompactTests.KOmega false X :=
  TopologyByExample.CompactTests.compact_omega

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-paracompact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
  TopologyByExample.paracompactSpace_of_compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-sigma-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [FirstCountableTopology X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
  TopologyByExample.CompactHausdorff.compact_linearlyOrderable_firstCountable_hereditarilyParacompact h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-linearly-orderable-hereditarily-paracompact-implies-first-countable» (X : Type _) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.HereditarilyParacompactSpace X] :
    FirstCountableTopology X :=
  TopologyByExample.CompactHausdorff.compact_linearlyOrderable_hereditarilyParacompact_firstCountable h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-metrizable-implies-dyadic» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.DyadicSpace X :=
  TopologyByExample.CompactHausdorff.compact_metrizable_dyadic

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-metrizable-implies-eberlein-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.EberleinCompactSpace X :=
  TopologyByExample.CompactHausdorff.compact_metrizable_eberleinCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-radial-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.RadialSpace X] :
    SeqCompactSpace X :=
  TopologyByExample.CompactRadialSeqCompact.seqCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-scattered-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.ScatteredSpace X] :
    SeqCompactSpace X :=
  TopologyByExample.OpenProblemTheorems.seqCompactSpace_of_compact_scattered

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] (h3 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.WeightAtMostContinuum X :=
  TopologyByExample.CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight h3

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-ccc-not-contains-beta-nat-implies-weight-at-most-c» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] (h3 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (h4 : ¬(TopologyByExample.ContainsBetaNat X)) :
    TopologyByExample.WeightAtMostContinuum X :=
  TopologyByExample.CompactHausdorff.compact_t2_ccc_not_containsBetaNat_weightAtMostContinuum h3 h4

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-countable-implies-scattered» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] :
    TopologyByExample.ScatteredSpace X :=
  TopologyByExample.CompactHausdorff.compact_t2_countable_scattered

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-countably-tight-ccc-implies-weight-at-most-c» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.CountablyTightSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeightAtMostContinuum X :=
  TopologyByExample.CompactHausdorff.compact_t2_countablyTight_ccc_weightAtMostContinuum h4

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FrechetUrysohnSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.compact_t2_frechetUrysohn_ccc_cardAtMostContinuum h4

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
  TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-implies-normal» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-radial-ccc-implies-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.RadialSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.compact_t2_radial_ccc_cardAtMostContinuum h4

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] [FirstCountableTopology X] :
    Countable X :=
  TopologyByExample.CompactHausdorff.compact_t2_scattered_firstCountable_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.complete-linearly-orderable-implies-compact» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_exists_completeLinearOrder h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  TopologyByExample.exists_linearOrder_of_exists_completeLinearOrder h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.completely-normal-implies-normal» (X : Type _) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-countable-chain-condition-implies-cozero-complemented» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.CozeroComplementedSpace X :=
  TopologyByExample.completelyRegular_ccc_cozeroComplemented h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.FSpace X] (h3 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ExtremallyDisconnected X :=
  TopologyByExample.CompactHausdorff.completelyRegular_fSpace_ccc_extremallyDisconnected h3

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-implies-regular» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-strongly-zero-dimensional-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensional_of_completelyRegular_strong

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] [LindelofSpace X] :
    TopologyByExample.RealcompactSpace X :=
  TopologyByExample.realcompactSpace_of_lindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.conditions-imply-perfectly-normal-t1» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] [T1Space X] :
    PerfectlyNormalSpace X ∧ T1Space X :=
  TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.connected-complete-linearly-orderable-implies-fixed-point-property» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    TopologyByExample.FixedPointProperty X :=
  TopologyByExample.fixedPointProperty_of_connected_completeLinearlyOrderable h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.connected-locally-path-connected-implies-path-connected» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  TopologyByExample.pathPreconnectedSpace_of_locallyPathConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.connected-totally-disconnected-implies-discrete» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [ZeroDimensionalSpace X] :
    IndiscreteTopology X :=
  TopologyByExample.indiscreteTopology_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.contains-beta-nat-implies-not-anticompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.AnticompactSpace X) :=
  TopologyByExample.SizeTwoGapResolutions.not_anticompactSpace_of_containsBetaNat

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(Cardinal.mk X ≤ Cardinal.continuum) :=
  TopologyByExample.CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
  TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.CountablyTightSpace X) :=
  TopologyByExample.CompactHausdorff.containsBetaNat_not_countablyTight

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.contains-beta-nat-implies-not-gdelta-points» (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(∀ x : X, IsGδ ({x} : Set X)) :=
  TopologyByExample.ContainsBetaNat.not_points

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.contains-beta-nat-implies-not-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(HereditarilyLindelofSpace X) :=
  TopologyByExample.SizeTwoGapResolutions.not_hereditarilyLindelofSpace_of_containsBetaNat

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.contains-beta-nat-implies-not-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.HereditarilyParacompactSpace X) :=
  TopologyByExample.containsBetaNat_not_hereditarilyParacompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.contains-beta-nat-implies-not-radial» (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.RadialSpace X) :=
  TopologyByExample.containsBetaNat_not_radialSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.contains-beta-nat-implies-not-scattered» (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.ScatteredSpace X) :=
  TopologyByExample.SizeTwoGapResolutions.not_scatteredSpace_of_containsBetaNat

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] [T2Space X] :
    ¬(SeqCompactSpace X) :=
  TopologyByExample.CompactHausdorff.containsBetaNat_t2_not_seqCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.contractible-implies-weakly-contractible» (X : Type _) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.LocalHomotopy.WeakContractible (X) :=
  TopologyByExample.LocalHomotopy.weakContractible_of_contractible

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-connected-linearly-orderable-implies-separable» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [PreconnectedSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologicalSpace.SeparableSpace X :=
  TopologyByExample.CompactHausdorff.corsonCompact_preconnected_linearlyOrderable_separable h3

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
  TopologyByExample.CompactHausdorff.corsonCompact_compact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-implies-frechet-urysohn» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    FrechetUrysohnSpace X :=
  TopologyByExample.CompactHausdorff.corsonCompact_frechetUrysohn

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-implies-proximal» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.ProximalSpace X :=
  TopologyByExample.PointGames.corson_proximal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-implies-t2» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    T2Space X :=
  TopologyByExample.CompactHausdorff.corsonCompact_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-linearly-orderable-implies-metrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologicalSpace.MetrizableSpace X :=
  TopologyByExample.CompactHausdorff.corsonCompact_linearlyOrderable_metrizable h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-separable-implies-metrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
  TopologyByExample.CompactHausdorff.corsonCompact_separable_metrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-ultraparacompact-implies-totally-separated» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T308 _ _ inferInstance hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-weight-at-most-c-implies-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.corsonCompact_weightAtMostContinuum_cardAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-chain-condition-discrete-implies-countable» (X : Type _) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [DiscreteTopology X] :
    Countable X :=
  TopologyByExample.countable_of_ccc_of_discreteTopology h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [Countable X] [CompletelyRegularSpace X] :
    ZeroDimensionalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-endomorphisms-implies-pseudocompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] :
    TopologyByExample.PseudocompactSpace X :=
  TopologyByExample.CountableEndomorphisms.pseudocompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-cardinality-less-than-c» (X : Type _) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
  TopologyByExample.countable_cardinalityLessThanContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-countable-dispersion-set» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HasCountableDispersionSet X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-hereditarily-separable» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HereditarilySeparableSpace X :=
  TopologyByExample.CompactHausdorff.countable_hereditarilySeparable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-separable» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologicalSpace.SeparableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-weight-at-most-c» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.WeightAtMostContinuum X :=
  TopologyByExample.countable_weightAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-pi-weight-implies-countable-pi-character» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] :
    TopologyByExample.CountablePiCharacter X :=
  TopologyByExample.CountablePiWeight.character

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-compact» (X : Type _) [TopologicalSpace X] :
    (CompactSpace (ℕ → X)) ↔ (CompactSpace X) :=
  TopologyByExample.compactSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-connected» (X : Type _) [TopologicalSpace X] :
    (PreconnectedSpace (ℕ → X)) ↔ (PreconnectedSpace X) :=
  TopologyByExample.preconnectedSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-corson-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.CorsonCompactSpace (ℕ → X) :=
  TopologyByExample.CompactHausdorff.countablePower_corsonCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-discrete» (X : Type _) [TopologicalSpace X] :
    ((DiscreteTopology (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (DiscreteTopology (ℕ → X))) :=
  ⟨TopologyByExample.discreteTopology_pi_nat_iff.1, TopologyByExample.discreteTopology_pi_nat_iff.2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-extremally-disconnected» (X : Type _) [TopologicalSpace X] :
    ((ExtremallyDisconnected (ℕ → X)) → (PreirreducibleSpace X)) ∧ ((PreirreducibleSpace X) → (ExtremallyDisconnected (ℕ → X))) :=
  ⟨TopologyByExample.extremallyDisconnected_countablePower_iff.mp, TopologyByExample.extremallyDisconnected_countablePower_iff.mpr⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-f-space» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.FSpace (ℕ → X)) → (TopologyByExample.StronglyConnectedSpace X)) :=
  TopologyByExample.stronglyConnected_of_fSpace_countablePower

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-first-countable» (X : Type _) [TopologicalSpace X] :
    (FirstCountableTopology (ℕ → X)) ↔ (FirstCountableTopology X) :=
  TopologyByExample.firstCountableTopology_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-functionally-hausdorff» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.FunctionallyHausdorffSpace (ℕ → X)) ↔ (TopologyByExample.FunctionallyHausdorffSpace X) :=
  TopologyByExample.functionallyHausdorffSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-has-closed-point» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.HasClosedPoint (ℕ → X)) ↔ (TopologyByExample.HasClosedPoint X) :=
  TopologyByExample.GapTransfers.hasClosedPoint_power_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-metrizable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.MetrizableSpace X) :=
  TopologyByExample.metrizableSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-scattered» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.ScatteredSpace (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (TopologyByExample.ScatteredSpace (ℕ → X))) :=
  ⟨TopologyByExample.scatteredSpace_pi_nat_iff.1, TopologyByExample.scatteredSpace_pi_nat_iff.2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-second-countable» (X : Type _) [TopologicalSpace X] :
    (SecondCountableTopology (ℕ → X)) ↔ (SecondCountableTopology X) :=
  TopologyByExample.secondCountableTopology_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-separable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (ℕ → X)) ↔ (TopologicalSpace.SeparableSpace X) :=
  TopologyByExample.separableSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-sequentially-compact» (X : Type _) [TopologicalSpace X] :
    (SeqCompactSpace (ℕ → X)) ↔ (SeqCompactSpace X) :=
  TopologyByExample.seqCompactSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-sigma-compact» (X : Type _) [TopologicalSpace X] :
    ((SigmaCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (SigmaCompactSpace (ℕ → X))) :=
  ⟨TopologyByExample.sigmaCompactSpace_pi_nat_iff.1, TopologyByExample.sigmaCompactSpace_pi_nat_iff.2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-submetrizable» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.SubmetrizableSpace (ℕ → X)) ↔ (TopologyByExample.SubmetrizableSpace X) :=
  TopologyByExample.Factors.Power.submetrizable_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-t1» (X : Type _) [TopologicalSpace X] :
    (T1Space (ℕ → X)) ↔ (T1Space X) :=
  TopologyByExample.t1Space_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-t2» (X : Type _) [TopologicalSpace X] :
    (T2Space (ℕ → X)) ↔ (T2Space X) :=
  TopologyByExample.t2Space_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-weight-at-most-c» (X : Type _) [TopologicalSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    TopologyByExample.WeightAtMostContinuum (ℕ → X) :=
  TopologyByExample.CompactHausdorff.countablePower_weightAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-zero-dimensional» (X : Type _) [TopologicalSpace X] :
    (ZeroDimensionalSpace (ℕ → X)) ↔ (ZeroDimensionalSpace X) :=
  TopologyByExample.zeroDimensionalSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-spread-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableSpread X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.ccc_of_countableSpread

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [Countable X] [T1Space X] [NormalSpace X] :
    PerfectlyNormalSpace X :=
  TopologyByExample.perfectlyNormalSpace_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
  TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-perfectly-normal-implies-weight-at-most-c» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.WeightAtMostContinuum X :=
  TopologyByExample.weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
  TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-compact-implies-separable» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologicalSpace.SeparableSpace X :=
  TopologyByExample.CWComplexes.cw_compact_separable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-implies-sequential» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    SequentialSpace X :=
  TopologyByExample.CWComplexes.cw_sequential

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-connected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [PreconnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_discreteTopology_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [Finite X] :
    TopologyByExample.HasCofiniteTopology X :=
  TopologyByExample.HasCofiniteTopology.of_finite_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-countable-dense-homogeneous» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
  TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-cw-complex» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CWComplexSpace X :=
  TopologyByExample.CWComplexes.discrete_cwComplexSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-door» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.DoorSpace X :=
  TopologyByExample.DoorSpace.of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
  TopologyByExample.finiteCantorBendixsonRankSpace_of_discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-fully-t4» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.FullyT4Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-linearly-orderable» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  TopologyByExample.discrete_linearlyOrderable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-locally-connected» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    LocallyConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-metrizable» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.MetrizableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-scattered» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.ScatteredSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-strongly-2-homogeneous» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
  TopologyByExample.HomeoGroups.discrete_stronglyTwoHomogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    ZeroDimensionalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-nonempty-implies-admits-topological-group-structure» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
  TopologyByExample.discrete_nonempty_admitsTopologicalGroupStructure

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.door-implies-has-closed-point» (X : Type _) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
  TopologyByExample.DoorSpace.hasClosedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-completely-normal-implies-metrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [CompletelyNormalSpace X] :
    TopologicalSpace.MetrizableSpace X :=
  TopologyByExample.CompactHausdorff.dyadic_completelyNormal_metrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-countable-tightness-implies-metrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.CountablyTightSpace X] :
    TopologicalSpace.MetrizableSpace X :=
  TopologyByExample.CompactHausdorff.dyadic_countableTightness_metrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-first-countable-implies-metrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [FirstCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
  TopologyByExample.CompactHausdorff.dyadic_firstCountable_metrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-implies-ccc» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.CompactHausdorff.dyadic_ccc

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-infinite-implies-has-nontrivial-convergent-sequence» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] (h2 : ¬(Finite X)) :
    TopologyByExample.HasNontrivialConvergentSequence X :=
  TopologyByExample.CompactHausdorff.dyadic_infinite_hasNontrivialConvergentSequence h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-not-weight-at-most-c-implies-contains-beta-nat» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    TopologyByExample.ContainsBetaNat X :=
  TopologyByExample.CompactHausdorff.dyadic_not_weightAtMostContinuum_containsBetaNat h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-radial-implies-metrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.RadialSpace X] :
    TopologicalSpace.MetrizableSpace X :=
  TopologyByExample.CompactHausdorff.dyadic_radial_metrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-scattered-implies-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
  TopologyByExample.CompactHausdorff.dyadic_scattered_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-weight-at-most-c-implies-separable» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    TopologicalSpace.SeparableSpace X :=
  TopologyByExample.CompactHausdorff.dyadic_weightAtMostContinuum_separable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.eberlein-compact-ccc-implies-metrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologicalSpace.MetrizableSpace X :=
  TopologyByExample.CompactHausdorff.eberleinCompact_ccc_metrizable h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.eberlein-compact-implies-corson-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] :
    TopologyByExample.CorsonCompactSpace X :=
  TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.embeddable-in-real-line-implies-metrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologicalSpace.MetrizableSpace X :=
  TopologyByExample.embeddableInRealLine_metrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.embeddable-in-real-line-implies-second-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    SecondCountableTopology X :=
  TopologyByExample.embeddableInRealLine_secondCountable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.embeds-in-w-group-implies-completely-regular» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] :
    CompletelyRegularSpace X :=
  TopologyByExample.EmbedsInWGroup.completelyRegular

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [PreconnectedSpace X] :
    PreirreducibleSpace X :=
  TopologyByExample.preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-implies-f-space» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] :
    TopologyByExample.FSpace X :=
  TopologyByExample.CompactHausdorff.extremallyDisconnected_fSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.SemiregularSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensionalSpace_of_extremallyDisconnected_of_semiregularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-sequentially-compact-implies-locally-connected» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [SeqCompactSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.locallyConnectedSpace_of_extremallyDisconnected_seqCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
  TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] :
    TotallySeparatedSpace X :=
  TopologyByExample.ExtremallyDisconnected.totallySeparatedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-weakly-contractible-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T435 _ _ hn inferInstance h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X : Type _) [TopologicalSpace X] [TopologyByExample.FSpace X] [CompactSpace X] [T2Space X] (h4 : ¬(Finite X)) :
    TopologyByExample.ContainsBetaNat X :=
  TopologyByExample.CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat h4

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence» (X : Type _) [TopologicalSpace X] [TopologyByExample.FSpace X] [CompletelyRegularSpace X] [T2Space X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
  TopologyByExample.CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.f-space-perfectly-normal-implies-extremally-disconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.FSpace X] [PerfectlyNormalSpace X] :
    ExtremallyDisconnected X :=
  TopologyByExample.extremal_of_perfect_f

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.f-space-perfectly-normal-t1-implies-has-countable-dispersion-set» (X : Type _) [TopologicalSpace X] [TopologyByExample.FSpace X] (h2 : PerfectlyNormalSpace X ∧ T1Space X) :
    TopologyByExample.HasCountableDispersionSet X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T326 _ _ inferInstance hn h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-anticompact» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.AnticompactSpace X :=
  TopologyByExample.AnticompactSpace.of_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-compact» (X : Type _) [TopologicalSpace X] [Finite X] :
    CompactSpace X :=
  Finite.compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-countable» (X : Type _) [TopologicalSpace X] [Finite X] :
    Countable X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-countable-endomorphisms» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.CountableEndomorphisms X :=
  TopologyByExample.countableEndomorphisms_of_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-f-space» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.FSpace X :=
  TopologyByExample.finite_fSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-finitely-many-orbits» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
  TopologyByExample.HomeoGroups.finite_finitelyManyOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
  TopologyByExample.finite_hereditarilyParacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-noetherian» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologicalSpace.NoetherianSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X : Type _) [TopologicalSpace X] [Finite X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
  TopologyByExample.CompactHausdorff.finite_not_hasNontrivialConvergentSequence

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-second-countable» (X : Type _) [TopologicalSpace X] [Finite X] :
    SecondCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-toronto» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.TorontoSpace X :=
  TopologyByExample.TorontoSpace.of_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.finite-t2-implies-dyadic» (X : Type _) [TopologicalSpace X] [Finite X] [T2Space X] :
    TopologyByExample.DyadicSpace X :=
  TopologyByExample.CompactHausdorff.finite_t2_dyadic

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.finite-t2-implies-eberlein-compact» (X : Type _) [TopologicalSpace X] [Finite X] [T2Space X] :
    TopologyByExample.EberleinCompactSpace X :=
  TopologyByExample.CompactHausdorff.finite_t2_eberleinCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-cardinality-at-most-c-implies-weight-at-most-c» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] (h2 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.WeightAtMostContinuum X :=
  TopologyByExample.firstCountable_cardAtMostContinuum_weightAtMostContinuum h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-implies-countable-pi-character» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.CountablePiCharacter X :=
  TopologyByExample.CountablePiCharacter.of_first

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-implies-frechet-urysohn» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] :
    FrechetUrysohnSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
  TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.AnticompactSpace X :=
  TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_anticompact h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-t1-implies-gdelta-points» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
  TopologyByExample.gdeltaPoints_of_firstCountable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.fixed-point-property-implies-has-closed-point» (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    TopologyByExample.HasClosedPoint X :=
  TopologyByExample.FixedPointProperty.hasClosedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.fixed-point-property-implies-t0» (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    T0Space X :=
  TopologyByExample.fixedPointProperty_t0Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.frechet-urysohn-implies-radial» (X : Type _) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
  TopologyByExample.CompactHausdorff.frechetUrysohn_radial

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.frechet-urysohn-implies-sequential» (X : Type _) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.fully-t4-implies-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    NormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.functionally-hausdorff-f-space-implies-sequentially-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] [TopologyByExample.FSpace X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f1_1 _ _ inferInstance inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.gdelta-space-k-omega-1-space-implies-countable-spread» (X : Type _) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CountableSpread X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T122 _ _ hn inferInstance h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.go-space-countable-chain-condition-implies-first-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    FirstCountableTopology X :=
  TopologyByExample.GeneralizedOrderedSpace.first_of_ccc h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.go-space-countable-tightness-implies-first-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [TopologyByExample.CountablyTightSpace X] :
    FirstCountableTopology X :=
  TopologyByExample.GeneralizedOrderedSpace.first_of_tight

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.go-space-extremally-disconnected-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [ExtremallyDisconnected X] :
    DiscreteTopology X :=
  TopologyByExample.GeneralizedOrderedSpace.discrete_of_extremallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.has-cofinite-topology-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    T1Space X :=
  TopologyByExample.HasCofiniteTopology.t1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X : Type _) [TopologicalSpace X] [T2Space X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
  TopologyByExample.locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.countableChainCondition_of_hereditarilyLindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-lindelof-scattered-implies-countable» (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
  TopologyByExample.ScatteredSpace.countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-paracompact-implies-paracompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    ParacompactSpace X :=
  TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [T2Space X] :
    CompletelyNormalSpace X :=
  TopologyByExample.CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-separable-hereditarily-paracompact-implies-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    HereditarilyLindelofSpace X :=
  TopologyByExample.hereditarilyLindelofSpace_of_hereditarilySeparableSpace_of_hereditarilyParacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-separable-implies-countable-tightness» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
  TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-separable-implies-separable» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
  TopologyByExample.CompactHausdorff.hereditarilySeparable_separable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.countableChainCondition_of_preirreducibleSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-regular-implies-indiscrete» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [RegularSpace X] :
    IndiscreteTopology X :=
  TopologyByExample.indiscreteTopology_of_preirreducibleSpace_of_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-hyperconnected» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    PreirreducibleSpace X :=
  TopologyByExample.preirreducibleSpace_of_indiscreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-path-connected» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.PathPreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-second-countable» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    SecondCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    SeqCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-toronto» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.TorontoSpace X :=
  TopologyByExample.TorontoSpace.of_indiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    ZeroDimensionalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-perfectly-normal» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    PerfectlyNormalSpace X :=
  TopologyByExample.IndiscreteTopology.perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(TopologyByExample.CountablyParacompactSpace X) :=
  TopologyByExample.not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.jones-lemma-implies-not-normal» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(NormalSpace X) :=
  TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.k-omega-1-space-kc-square-implies-semiregular» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    TopologyByExample.SemiregularSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T054 _ _ h1 inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.k-omega-1-space-t2-implies-functionally-hausdorff» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [T2Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T310 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-countably-compact-implies-compact» (X : Type _) [TopologicalSpace X] [LindelofSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
  LindelofSpace.compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X : Type _) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
  TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-implies-weakly-lindelof» (X : Type _) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
  TopologyByExample.WeaklyLindelofSpace.of_lindelof

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-metrizable-implies-separable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [LindelofSpace X] :
    TopologicalSpace.SeparableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
  TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-ccc-implies-first-countable» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    FirstCountableTopology X :=
  TopologyByExample.firstCountableTopology_of_linearlyOrderable_of_ccc h1 h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-ccc-implies-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    HereditarilyLindelofSpace X :=
  TopologyByExample.hereditarilyLindelofSpace_of_linearlyOrderable_of_ccc h1 h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-connected-implies-locally-connected» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [PreconnectedSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.locallyConnectedSpace_of_exists_linearOrder h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.CountablyTightSpace X] :
    FirstCountableTopology X :=
  TopologyByExample.CompactHausdorff.linearlyOrderable_countablyTight_firstCountable h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [CountablyCompactSpace X] :
    SeqCompactSpace X :=
  TopologyByExample.seqCompactSpace_of_exists_linearOrder h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-extremally-disconnected-implies-discrete» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [ExtremallyDisconnected X] :
    DiscreteTopology X :=
  by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.discreteTopology_of_extremallyDisconnected_orderTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-implies-completely-normal» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    CompletelyNormalSpace X :=
  by obtain ⟨o, h⟩ := h1; exact @OrderTopology.completelyNormalSpace X o _ h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-implies-go-space» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.GeneralizedOrderedSpace X :=
  TopologyByExample.generalizedOrdered_of_orderable h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-implies-locally-orderable» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.LocallyOrderableSpace X :=
  TopologyByExample.LocallyOrderableSpace.of_orderable h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-implies-radial» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.RadialSpace X :=
  TopologyByExample.CompactHausdorff.linearlyOrderable_radial h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-implies-t2» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    T2Space X :=
  TopologyByExample.t2Space_of_exists_linearOrder h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-perfectly-normal-implies-first-countable» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X :=
  TopologyByExample.firstCountable_of_linearlyOrderable_perfectlyNormal h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-separable-implies-hereditarily-separable» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
  TopologyByExample.CompactHausdorff.linearlyOrderable_separable_hereditarilySeparable h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    LocallyPathConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-arc-connected-linearly-orderable-implies-first-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X :=
  by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.firstCountableTopology_of_locallyInjectivelyPathConnected_orderTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-arc-connected-not-has-nontrivial-convergent-sequence-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_locallyConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    LocallyPathConnectedSpace X :=
  TopologyByExample.locallyPathConnectedSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    PerfectlyNormalSpace X :=
  TopologyByExample.perfectlyNormalSpace_of_locallyConnected_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-sigma-locally-finite-base» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
  TopologyByExample.LocalBaseBounds.sigmaLocallyFiniteBase

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
  TopologyByExample.HarvestedImplications.secondCountable_of_locallyConnected_zeroDimensional_separable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-half-line-implies-not-has-isolated-point» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    ¬(TopologyByExample.HasIsolatedPoint X) :=
  TopologyByExample.LocalModels.charts_no_isolated h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-one-euclidean-implies-locally-connected» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    LocallyConnectedSpace X :=
  TopologyByExample.locallyConnectedSpace_of_charts h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  TopologyByExample.CompactHausdorff.mazurkiewicz_sierpinski_countable_compact_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-first-countable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
  TopologyByExample.CompactHausdorff.metrizable_hereditarilyParacompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    PerfectlyNormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-regular» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
  TopologyByExample.sigmaLocallyFiniteBase_of_metrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-submetrizable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
  TopologyByExample.SubmetrizableSpace.of_metrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-t2» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    T2Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-implies-ccc» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.SizeTwoGapResolutions.countableChainCondition_of_noetherian

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-implies-locally-connected» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.SizeTwoGapResolutions.locallyConnectedSpace_of_noetherian

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
  TopologyByExample.TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [Nonempty X] :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
  TopologyByExample.not_nowhere_of_weaklyLocallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-zero-dimensional-implies-not-euler-characteristic-zero» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
  TopologyByExample.LocalHomotopy.noEulerZero_of_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.normal-r0-implies-completely-regular» (X : Type _) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X : Type _) [TopologicalSpace X] [T1Space X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
  TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X : Type _) [TopologicalSpace X] (h1 : ¬(TopologicalSpace.SeparableSpace X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
  TopologyByExample.not_separable_countableDenseHomogeneous h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.omega-bounded-implies-countably-compact» (X : Type _) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CountablyCompactSpace X :=
  TopologyByExample.countablyCompactSpace_of_omegaBounded h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] :
    (Cardinal.mk (OnePoint X) ≤ Cardinal.continuum) ↔ (Cardinal.mk X ≤ Cardinal.continuum) :=
  TopologyByExample.CompactHausdorff.onePoint_cardinalityAtMostContinuum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-compact» (X : Type _) [TopologicalSpace X] :
    ((CompactSpace (OnePoint X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-completely-normal-of-t2» (X : Type _) [TopologicalSpace X] :
    ((CompletelyNormalSpace X) → (T2Space X) → (WeaklyLocallyCompactSpace X) → (CompletelyNormalSpace (OnePoint X))) :=
  fun _ _ _ ↦ TopologyByExample.completelyNormalSpace_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-completely-regular-iff» (X : Type _) [TopologicalSpace X] :
    ((T1Space X) → (CompletelyRegularSpace (OnePoint X)) → (T2Space X)) ∧ ((T1Space X) → (CompletelyRegularSpace (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (CompletelyRegularSpace (OnePoint X))) :=
  ⟨fun _ h ↦ (TopologyByExample.completelyRegularSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.completelyRegularSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.completelyRegularSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-connected» (X : Type _) [TopologicalSpace X] :
    ((PreconnectedSpace X) → (CompactSpace X) ∨ (PreconnectedSpace (OnePoint X))) :=
  fun _ ↦ TopologyByExample.compactSpace_or_preconnectedSpace_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-contains-beta-nat-reflects» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.ContainsBetaNat (OnePoint X)) → (TopologyByExample.ContainsBetaNat X)) :=
  TopologyByExample.onePoint_containsBetaNat_reflects

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-countable» (X : Type _) [TopologicalSpace X] :
    (Countable (OnePoint X)) ↔ (Countable X) :=
  TopologyByExample.countable_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-countable-chain-condition» (X : Type _) [TopologicalSpace X] :
    (∀ S : Set (Set (OnePoint X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  TopologyByExample.ccc_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-extremally-disconnected» (X : Type _) [TopologicalSpace X] :
    ((ExtremallyDisconnected (OnePoint X)) → (ExtremallyDisconnected X)) :=
  fun _ ↦ TopologyByExample.extremallyDisconnected_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-finite» (X : Type _) [TopologicalSpace X] :
    (Finite (OnePoint X)) ↔ (Finite X) :=
  TopologyByExample.OnePoint.finite_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X : Type _) [TopologicalSpace X] :
    ((FirstCountableTopology X) → (SeqCompactSpace (OnePoint X))) :=
  fun _ ↦ TopologyByExample.seqCompactSpace_onePoint_of_firstCountableTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-has-closed-point» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint (OnePoint X))) :=
  TopologyByExample.onePoint_hasClosedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-has-nontrivial-convergent-sequence» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasNontrivialConvergentSequence X] :
    TopologyByExample.HasNontrivialConvergentSequence (OnePoint X) :=
  TopologyByExample.CompactHausdorff.onePoint_hasNontrivialConvergentSequence_of_arg

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-hereditarily-separable» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.HereditarilySeparableSpace (OnePoint X)) ↔ (TopologyByExample.HereditarilySeparableSpace X) :=
  TopologyByExample.CompactHausdorff.onePoint_hereditarilySeparable_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-locally-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyConnectedSpace (OnePoint X)) → (LocallyConnectedSpace X)) :=
  fun _ ↦ TopologyByExample.locallyConnectedSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-not-completely-normal» (X : Type _) [TopologicalSpace X] :
    ((CompletelyNormalSpace (OnePoint X)) → (NormalSpace X)) :=
  fun h ↦ by_contra fun hn ↦ TopologyByExample.not_completelyNormalSpace_onePoint hn h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-not-discrete» (X : Type _) [TopologicalSpace X] :
    ((DiscreteTopology (OnePoint X)) → (CompactSpace X)) :=
  fun h ↦ by_contra fun hc ↦ TopologyByExample.not_discreteTopology_onePoint_of_not_compactSpace hc h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-not-first-countable» (X : Type _) [TopologicalSpace X] :
    ((T1Space X) → (FirstCountableTopology (OnePoint X)) → (LindelofSpace X)) :=
  fun _ hfc ↦ by_contra fun hnl ↦ TopologyByExample.CompactHausdorff.onePoint_not_firstCountable_of_not_lindelof hnl hfc

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-not-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HereditarilyParacompactSpace (OnePoint X)) → (ParacompactSpace X)) :=
  fun hHP ↦ Classical.byContradiction fun hP ↦ TopologyByExample.CompactHausdorff.onePoint_not_hereditarilyParacompact_of_not_paracompact hP hHP

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-perfectly-normal» (X : Type _) [TopologicalSpace X] :
    ((PerfectlyNormalSpace (OnePoint X)) → (PerfectlyNormalSpace X)) :=
  fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-scattered» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (OnePoint X)) ↔ (TopologyByExample.ScatteredSpace X) :=
  TopologyByExample.scatteredSpace_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-second-countable» (X : Type _) [TopologicalSpace X] :
    ((SecondCountableTopology (OnePoint X)) → (SecondCountableTopology X)) :=
  fun _ ↦ TopologyByExample.secondCountableTopology_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-separable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (OnePoint X)) ↔ (TopologicalSpace.SeparableSpace X) :=
  TopologyByExample.separableSpace_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-sequentially-compact» (X : Type _) [TopologicalSpace X] [SeqCompactSpace X] :
    SeqCompactSpace (OnePoint X) :=
  TopologyByExample.seqCompactSpace_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-t1» (X : Type _) [TopologicalSpace X] :
    (T1Space (OnePoint X)) ↔ (T1Space X) :=
  TopologyByExample.t1Space_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-t2» (X : Type _) [TopologicalSpace X] :
    ((T2Space (OnePoint X)) → (T2Space X)) ∧ ((T2Space (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (T2Space (OnePoint X))) :=
  ⟨fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).1, fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.t2Space_onePoint_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-totally-separated» (X : Type _) [TopologicalSpace X] :
    ((TotallySeparatedSpace (OnePoint X)) → (TotallySeparatedSpace X)) :=
  fun _ ↦ TopologyByExample.totallySeparatedSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-weight-at-most-c» (X : Type _) [TopologicalSpace X] :
    ((WeaklyLocallyCompactSpace X) → (T2Space X) → (TopologyByExample.WeightAtMostContinuum X) → (TopologyByExample.WeightAtMostContinuum (OnePoint X))) ∧ ((WeaklyLocallyCompactSpace X) → (T2Space X) → (TopologyByExample.WeightAtMostContinuum (OnePoint X)) → (TopologyByExample.WeightAtMostContinuum X)) :=
  ⟨fun _ _ h ↦ TopologyByExample.CompactHausdorff.onePoint_weightAtMostContinuum_iff_of_locallyCompact_t2.2 h, fun _ _ h ↦ TopologyByExample.CompactHausdorff.onePoint_weightAtMostContinuum_iff_of_locallyCompact_t2.1 h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-zero-dimensional» (X : Type _) [TopologicalSpace X] :
    ((ZeroDimensionalSpace (OnePoint X)) → (ZeroDimensionalSpace X)) :=
  fun _ ↦ TopologyByExample.zeroDimensionalSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X : Type _) [TopologicalSpace X] :
    ((ZeroDimensionalSpace X) → (WeaklyLocallyCompactSpace X) → (ZeroDimensionalSpace (OnePoint X))) :=
  fun _ _ ↦ TopologyByExample.zeroDimensionalSpace_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.open-sets-meet-locally-connected» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.locallyConnectedSpace_of_preirreducibleSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.ordinal-space-sequentially-discrete-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    DiscreteTopology X :=
  TopologyByExample.OrdinalTopologySpace.discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.ordinal-space-toronto-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] [TopologyByExample.TorontoSpace X] :
    DiscreteTopology X :=
  TopologyByExample.TorontoSpace.discrete_of_ordinal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-separable-implies-locally-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [TopologicalSpace.SeparableSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.SeparablePSpaceLocallyConnected.locallyConnectedSpace_of_pSpace_of_separable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-t1-implies-anticompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] :
    TopologyByExample.AnticompactSpace X :=
  TopologyByExample.anticompactSpace_of_pSpace_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-weakly-locally-compact-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] [WeaklyLocallyCompactSpace X] :
    DiscreteTopology X :=
  TopologyByExample.PSpace.discreteTopology_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-countably-compact-implies-compact» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_paracompactSpace_of_countablyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-implies-metacompact» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-perfectly-normal-implies-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
  TopologyByExample.hereditarilyParacompact_of_paracompact_perfectlyNormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.path-connected-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    PreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.path-connected-linearly-orderable-implies-first-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X :=
  by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.firstCountableTopology_of_pathPreconnected_orderTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-completely-normal» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
  TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-cozero-complemented» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
  TopologyByExample.perfectlyNormal_cozeroComplemented

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-gdelta-space» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.GDeltaSpace X :=
  TopologyByExample.GDeltaSpace.of_perfectlyNormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-r0» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
  TopologyByExample.r0Space_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-not-anticompact-implies-has-nontrivial-convergent-sequence» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] (h2 : ¬(TopologyByExample.AnticompactSpace X)) :
    TopologyByExample.HasNontrivialConvergentSequence X :=
  TopologyByExample.hasNontrivialConvergentSequence_of_not_anticompactSpace h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-cardinality-at-most-c» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (Cardinal.mk (X × Y) ≤ Cardinal.continuum) ↔ (Cardinal.mk X ≤ Cardinal.continuum) ∧ (Cardinal.mk Y ≤ Cardinal.continuum) :=
  TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-cardinality-at-most-c.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] (h1 : Cardinal.mk X ≤ Cardinal.continuum) (h2 : Cardinal.mk Y ≤ Cardinal.continuum) :
    Cardinal.mk (X × Y) ≤ Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_prod h1 h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (CompactSpace (X × Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y) :=
  TopologyByExample.compactSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-compact.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [CompactSpace Y] :
    CompactSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-completely-normal-compact-t1-infinite» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CompactSpace Y) → (T1Space Y) → (CompletelyNormalSpace (X × Y)) → (Finite Y) ∨ (PerfectlyNormalSpace X)) ∧ ((CompactSpace X) → (T1Space X) → (CompletelyNormalSpace (X × Y)) → (Finite X) ∨ (PerfectlyNormalSpace Y)) :=
  ⟨fun h1 h2 h3 ↦ by_cases Or.inl fun hinf ↦ Or.inr (by let := h1; let := h2; let := h3; exact TopologyByExample.CompactHausdorff.product_completelyNormal_compact_t1_infinite_perfectlyNormal hinf), fun h1 h2 h3 ↦ by_cases Or.inl fun hinf ↦ Or.inr (by let := h1; let := h2; let : CompletelyNormalSpace (Y × X) := (TopologyByExample.Homeomorph.completelyNormalSpace_iff (Homeomorph.prodComm X Y)).mp h3; exact TopologyByExample.CompactHausdorff.product_completelyNormal_compact_t1_infinite_perfectlyNormal hinf)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-completely-normal-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace X)) :=
  fun _ ↦ TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (PreconnectedSpace (X × Y)) ↔ (PreconnectedSpace X) ∧ (PreconnectedSpace Y) :=
  TopologyByExample.preconnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-connected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [PreconnectedSpace X] [PreconnectedSpace Y] :
    PreconnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-corson-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.CorsonCompactSpace (X × Y)) ↔ (TopologyByExample.CorsonCompactSpace X) ∧ (TopologyByExample.CorsonCompactSpace Y) :=
  TopologyByExample.CompactHausdorff.corsonCompactSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-corson-compact.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.CorsonCompactSpace X] [TopologyByExample.CorsonCompactSpace Y] :
    TopologyByExample.CorsonCompactSpace (X × Y) :=
  TopologyByExample.CompactHausdorff.corsonCompactSpace_prod

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (Countable (X × Y)) ↔ (Countable X) ∧ (Countable Y) :=
  TopologyByExample.countable_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-countable.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Countable X] [Countable Y] :
    Countable (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-countable-chain-condition-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((∀ S : Set (Set (X × Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :=
  TopologyByExample.ccc_of_ccc_prod_left

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-countable-chain-condition-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((∀ S : Set (Set (X × Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :=
  TopologyByExample.ccc_of_ccc_prod_right

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-countable-tightness-compact-t2» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CompactSpace X) → (T2Space X) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace Y) → (TopologyByExample.CountablyTightSpace (X × Y))) ∧ ((CompactSpace Y) → (T2Space Y) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace Y) → (TopologyByExample.CountablyTightSpace (X × Y))) :=
  ⟨fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact TopologyByExample.CompactHausdorff.product_countablyTight_of_compact_t2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.Homeomorph.countablyTightSpace_iff (Homeomorph.prodComm X Y)).mpr TopologyByExample.CompactHausdorff.product_countablyTight_of_compact_t2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-countable-tightness-factors» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.CountablyTightSpace (X × Y)) → (TopologyByExample.CountablyTightSpace X)) ∧ ((TopologyByExample.CountablyTightSpace (X × Y)) → (TopologyByExample.CountablyTightSpace Y)) :=
  ⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_countablyTight_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_countablyTight_right (X := X)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-dyadic» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.DyadicSpace (X × Y)) ↔ (TopologyByExample.DyadicSpace X) ∧ (TopologyByExample.DyadicSpace Y) :=
  TopologyByExample.CompactHausdorff.dyadicSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-dyadic.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.DyadicSpace X] [TopologyByExample.DyadicSpace Y] :
    TopologyByExample.DyadicSpace (X × Y) :=
  TopologyByExample.CompactHausdorff.dyadicSpace_prod

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-eberlein-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.EberleinCompactSpace (X × Y)) ↔ (TopologyByExample.EberleinCompactSpace X) ∧ (TopologyByExample.EberleinCompactSpace Y) :=
  TopologyByExample.CompactHausdorff.eberleinCompactSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-eberlein-compact.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.EberleinCompactSpace X] [TopologyByExample.EberleinCompactSpace Y] :
    TopologyByExample.EberleinCompactSpace (X × Y) :=
  TopologyByExample.CompactHausdorff.eberleinCompactSpace_prod

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-extremally-disconnected-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((ExtremallyDisconnected (X × Y)) → (ExtremallyDisconnected X)) :=
  fun _ ↦ TopologyByExample.extremallyDisconnected_of_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-f-space-factors» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.FSpace (X × Y)) → (TopologyByExample.FSpace X)) ∧ ((TopologyByExample.FSpace (X × Y)) → (TopologyByExample.FSpace Y)) :=
  ⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_fSpace_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_fSpace_right (X := X)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-finite» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (Finite (X × Y)) ↔ (Finite X) ∧ (Finite Y) :=
  TopologyByExample.finite_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-finite.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Finite X] [Finite Y] :
    Finite (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-first-countable-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((FirstCountableTopology (X × Y)) → (FirstCountableTopology X)) :=
  fun _ ↦ TopologyByExample.firstCountableTopology_of_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-first-countable-not-completely-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((T1Space Y) → (FirstCountableTopology Y) → (CompletelyNormalSpace (X × Y)) → (PerfectlyNormalSpace X) ∨ (DiscreteTopology Y)) ∧ ((T1Space X) → (FirstCountableTopology X) → (CompletelyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y) ∨ (DiscreteTopology X)) :=
  ⟨fun _ _ h ↦ by
  by_contra! hbad
  exact TopologyByExample.not_completelyNormalSpace_prod_of_firstCountable hbad.1 hbad.2 h,
 fun _ _ h ↦ by
  by_contra! hbad
  exact TopologyByExample.not_completelyNormalSpace_prod_of_firstCountable_left hbad.1 hbad.2 h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-frechet-urysohn-not-completely-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((T1Space Y) → (FrechetUrysohnSpace Y) → (CompletelyNormalSpace (X × Y)) → (PerfectlyNormalSpace X) ∨ (DiscreteTopology Y)) ∧ ((T1Space X) → (FrechetUrysohnSpace X) → (CompletelyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y) ∨ (DiscreteTopology X)) :=
  ⟨fun _ _ h ↦ by
  by_contra! hbad
  exact TopologyByExample.not_completelyNormalSpace_prod_of_frechetUrysohn hbad.1 hbad.2 h,
 fun _ _ h ↦ by
  by_contra! hbad
  exact TopologyByExample.not_completelyNormalSpace_prod_of_frechetUrysohn_left hbad.1 hbad.2 h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-has-nontrivial-convergent-sequence» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HasNontrivialConvergentSequence X) → (TopologyByExample.HasNontrivialConvergentSequence (X × Y))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence Y) → (TopologyByExample.HasNontrivialConvergentSequence (X × Y))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (X × Y)) → (TopologyByExample.HasNontrivialConvergentSequence X) ∨ (TopologyByExample.HasNontrivialConvergentSequence Y)) :=
  ⟨fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff.2 (Or.inl h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff.2 (Or.inr h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff.1 h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-hereditarily-paracompact-factors» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HereditarilyParacompactSpace (X × Y)) → (TopologyByExample.HereditarilyParacompactSpace X)) ∧ ((TopologyByExample.HereditarilyParacompactSpace (X × Y)) → (TopologyByExample.HereditarilyParacompactSpace Y)) :=
  ⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_hereditarilyParacompact_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_hereditarilyParacompact_right (X := X)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-hereditarily-separable-factors» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HereditarilySeparableSpace (X × Y)) → (TopologyByExample.HereditarilySeparableSpace X)) ∧ ((TopologyByExample.HereditarilySeparableSpace (X × Y)) → (TopologyByExample.HereditarilySeparableSpace Y)) :=
  ⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_hereditarilySeparable_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_hereditarilySeparable_right (X := X)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-hereditarily-separable-second-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HereditarilySeparableSpace X) → (SecondCountableTopology Y) → (TopologyByExample.HereditarilySeparableSpace (X × Y))) ∧ ((SecondCountableTopology X) → (TopologyByExample.HereditarilySeparableSpace Y) → (TopologyByExample.HereditarilySeparableSpace (X × Y))) :=
  ⟨fun _ _ ↦ TopologyByExample.CompactHausdorff.product_hereditarilySeparable_of_secondCountable_right, fun _ _ ↦ TopologyByExample.CompactHausdorff.product_hereditarilySeparable_of_secondCountable_left⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-linearly-orderable-compact-factors» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((CompactSpace X) → (∃ o : LinearOrder (X × Y), @OrderTopology (X × Y) _ o.toPreorder) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧ ((CompactSpace Y) → (∃ o : LinearOrder (X × Y), @OrderTopology (X × Y) _ o.toPreorder) → (∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder)) :=
  ⟨fun h1 h ↦ by let := h1; exact TopologyByExample.CompactHausdorff.product_linearlyOrderable_left h, fun h2 h ↦ by let := h2; exact TopologyByExample.CompactHausdorff.product_linearlyOrderable_right h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-metrizable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologicalSpace.MetrizableSpace (X × Y)) ↔ (TopologicalSpace.MetrizableSpace X) ∧ (TopologicalSpace.MetrizableSpace Y) :=
  TopologyByExample.metrizableSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-metrizable.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.MetrizableSpace Y] :
    TopologicalSpace.MetrizableSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-perfectly-normal-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace X)) :=
  fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-radial-factors» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.RadialSpace (X × Y)) → (TopologyByExample.RadialSpace X)) ∧ ((TopologyByExample.RadialSpace (X × Y)) → (TopologyByExample.RadialSpace Y)) :=
  ⟨fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_radial_left (Y := Y), fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.product_radial_right (X := X)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-scattered» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.ScatteredSpace (X × Y)) ↔ (TopologyByExample.ScatteredSpace X) ∧ (TopologyByExample.ScatteredSpace Y) :=
  TopologyByExample.scatteredSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-scattered.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.ScatteredSpace X] [TopologyByExample.ScatteredSpace Y] :
    TopologyByExample.ScatteredSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-separable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.SeparableSpace X] [TopologicalSpace.SeparableSpace Y] :
    TopologicalSpace.SeparableSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-separable-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologicalSpace.SeparableSpace (X × Y)) → (TopologicalSpace.SeparableSpace X)) :=
  fun _ ↦ TopologyByExample.separableSpace_of_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-separable-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologicalSpace.SeparableSpace (X × Y)) → (TopologicalSpace.SeparableSpace Y)) :=
  fun _ ↦ TopologyByExample.separableSpace_of_prod_right (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-sequential-factors» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((SequentialSpace (X × Y)) → (SequentialSpace X)) ∧ ((SequentialSpace (X × Y)) → (SequentialSpace Y)) :=
  ⟨fun _ ↦ TopologyByExample.CompactHausdorff.product_sequential_left (Y := Y), fun _ ↦ TopologyByExample.CompactHausdorff.product_sequential_right (X := X)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-sequentially-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (SeqCompactSpace (X × Y)) ↔ (SeqCompactSpace X) ∧ (SeqCompactSpace Y) :=
  TopologyByExample.CoreProductTransfers.seqCompactSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-sequentially-compact.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [SeqCompactSpace X] [SeqCompactSpace Y] :
    SeqCompactSpace (X × Y) :=
  TopologyByExample.instSeqCompactSpaceProd

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-t2» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T2Space (X × Y)) ↔ (T2Space X) ∧ (T2Space Y) :=
  TopologyByExample.t2Space_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-t2.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y] :
    T2Space (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-weight-at-most-c» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.WeightAtMostContinuum (X × Y)) ↔ (TopologyByExample.WeightAtMostContinuum X) ∧ (TopologyByExample.WeightAtMostContinuum Y) :=
  TopologyByExample.CompactHausdorff.weightAtMostContinuum_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-weight-at-most-c.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.WeightAtMostContinuum X] [TopologyByExample.WeightAtMostContinuum Y] :
    TopologyByExample.WeightAtMostContinuum (X × Y) :=
  TopologyByExample.CompactHausdorff.weightAtMostContinuum_prod

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-zero-dimensional» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (ZeroDimensionalSpace (X × Y)) ↔ (ZeroDimensionalSpace X) ∧ (ZeroDimensionalSpace Y) :=
  TopologyByExample.zeroDimensionalSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-zero-dimensional.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] :
    ZeroDimensionalSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.proximal-separable-implies-second-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
  TopologyByExample.ProximalSpace.second_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.pseudoradial-sequentially-discrete-implies-p-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialMore.Pseudo X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.PSpace X :=
  TopologyByExample.SequenceLimits.pspace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.r1-hyperconnected-implies-indiscrete» (X : Type _) [TopologicalSpace X] [R1Space X] [PreirreducibleSpace X] :
    IndiscreteTopology X :=
  TopologyByExample.indiscrete_of_r1_preirreducible

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [TopologyByExample.CountablyTightSpace X] :
    FrechetUrysohnSpace X :=
  TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.radial-implies-pseudoradial» (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialSpace X] :
    TopologyByExample.RadialMore.Pseudo X :=
  TopologyByExample.RadialMore.pseudo_radial

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.realcompact-implies-completely-regular» (X : Type _) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    CompletelyRegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.realcompact-implies-hausdorff» (X : Type _) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.regular-t2-second-countable-implies-metrizable» (X : Type _) [TopologicalSpace X] [RegularSpace X] [T2Space X] [SecondCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.regular-weakly-locally-compact-implies-locally-relatively-compact» (X : Type _) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
  TopologyByExample.LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-ccc-implies-separable» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologicalSpace.SeparableSpace X :=
  TopologyByExample.CompactHausdorff.scattered_ccc_separable h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.MetrizableSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensionalSpace_of_scatteredSpace_of_metrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
  TopologyByExample.PolishSpaces.scattered_no_isolated_nowhereLocallyCompact h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-separable-implies-countable-pi-weight» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.CountablePiWeight X :=
  TopologyByExample.CountablePiWeight.of_scattered

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-t1-implies-totally-disconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] :
    TotallyDisconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-weight-at-most-c-implies-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.scattered_weightAtMostContinuum_cardAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-first-countable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    HereditarilyLindelofSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-hereditarily-separable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.HereditarilySeparableSpace X :=
  TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-lindelof» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-separable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologicalSpace.SeparableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-weight-at-most-c» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.WeightAtMostContinuum X :=
  TopologyByExample.CompactHausdorff.secondCountable_weightAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-t0-implies-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.separable-hereditarily-paracompact-implies-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    HereditarilyLindelofSpace X :=
  TopologyByExample.hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.separable-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.countableChainCondition_of_separableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.separable-implies-density-at-most-c» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum :=
  TopologyByExample.SmallDensity.of_separable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.separable-metacompact-implies-lindelof» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.MetacompactSpace X] :
    LindelofSpace X :=
  TopologyByExample.lindelofSpace_of_separableSpace_of_metacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.separable-metrizable-implies-second-countable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
  letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; UniformSpace.secondCountable_of_separable X

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.separable-regular-implies-weight-at-most-c» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [RegularSpace X] :
    TopologyByExample.WeightAtMostContinuum X :=
  TopologyByExample.CompactHausdorff.separable_regular_weightAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [SequentialSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sequential-implies-countable-tightness» (X : Type _) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
  TopologyByExample.CompactHausdorff.sequential_countablyTight

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X : Type _) [TopologicalSpace X] [SequentialSpace X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
  TopologyByExample.alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X : Type _) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-compact-implies-countably-compact» (X : Type _) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X : Type _) [TopologicalSpace X] [SeqCompactSpace X] (h2 : ¬(Finite X)) :
    TopologyByExample.HasNontrivialConvergentSequence X :=
  TopologyByExample.CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
  TopologyByExample.SequentiallyDiscreteSpace.discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
  TopologyByExample.CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-discrete-radial-implies-p-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.RadialSpace X] :
    TopologyByExample.PSpace X :=
  TopologyByExample.SequentiallyDiscreteSpace.pSpace_of_radialSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-discrete-scattered-implies-anticompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.AnticompactSpace X :=
  TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [SeqCompactSpace X] :
    Finite X :=
  TopologyByExample.SequentiallyDiscreteSpace.finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-compact-implies-lindelof» (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-compact-submetrizable-implies-countable-tightness» (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
  TopologyByExample.countablyTightSpace_of_sigmaCompactSpace_of_submetrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-compact-submetrizable-implies-hereditarily-separable» (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
  TopologyByExample.hereditarilySeparableSpace_of_sigmaCompactSpace_of_submetrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(PreconnectedSpace X)) :
    TotallySeparatedSpace X :=
  TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_not_connected_totallySeparated h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-connected-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    PreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.submetrizable-implies-functionally-hausdorff» (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
  TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-finite» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    Finite X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-cardinality-at-most-c» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (Cardinal.mk (X ⊕ Y) ≤ Cardinal.continuum) ↔ (Cardinal.mk X ≤ Cardinal.continuum) ∧ (Cardinal.mk Y ≤ Cardinal.continuum) :=
  TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompactSpace (X ⊕ Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y) :=
  TopologyByExample.compactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-completely-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompletelyNormalSpace (X ⊕ Y)) ↔ (CompletelyNormalSpace X) ∧ (CompletelyNormalSpace Y) :=
  TopologyByExample.completelyNormalSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-completely-regular» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompletelyRegularSpace (X ⊕ Y)) ↔ (CompletelyRegularSpace X) ∧ (CompletelyRegularSpace Y) :=
  TopologyByExample.completelyRegularSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-contains-beta-nat» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.ContainsBetaNat X) → (TopologyByExample.ContainsBetaNat (X ⊕ Y))) ∧ ((TopologyByExample.ContainsBetaNat Y) → (TopologyByExample.ContainsBetaNat (X ⊕ Y))) ∧ ((TopologyByExample.ContainsBetaNat (X ⊕ Y)) → (TopologyByExample.ContainsBetaNat X) ∨ (TopologyByExample.ContainsBetaNat Y)) :=
  ⟨fun h ↦ TopologyByExample.CompactHausdorff.containsBetaNat_sum_iff.2 (Or.inl h), fun h ↦ TopologyByExample.CompactHausdorff.containsBetaNat_sum_iff.2 (Or.inr h), fun h ↦ TopologyByExample.CompactHausdorff.containsBetaNat_sum_iff.1 h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-corson-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CorsonCompactSpace (X ⊕ Y)) ↔ (TopologyByExample.CorsonCompactSpace X) ∧ (TopologyByExample.CorsonCompactSpace Y) :=
  TopologyByExample.CompactHausdorff.corsonCompactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (Countable (X ⊕ Y)) ↔ (Countable X) ∧ (Countable Y) :=
  TopologyByExample.countable_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-countable-chain-condition» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (∀ S : Set (Set (X ⊕ Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧ (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  TopologyByExample.ccc_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-countable-tightness» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CountablyTightSpace (X ⊕ Y)) ↔ (TopologyByExample.CountablyTightSpace X) ∧ (TopologyByExample.CountablyTightSpace Y) :=
  TopologyByExample.CompactHausdorff.countablyTightSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-dyadic» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.DyadicSpace (X ⊕ Y)) ↔ (TopologyByExample.DyadicSpace X) ∧ (TopologyByExample.DyadicSpace Y) :=
  TopologyByExample.CompactHausdorff.dyadicSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-eberlein-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.EberleinCompactSpace (X ⊕ Y)) ↔ (TopologyByExample.EberleinCompactSpace X) ∧ (TopologyByExample.EberleinCompactSpace Y) :=
  TopologyByExample.CompactHausdorff.eberleinCompactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-extremally-disconnected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (ExtremallyDisconnected (X ⊕ Y)) ↔ (ExtremallyDisconnected X) ∧ (ExtremallyDisconnected Y) :=
  TopologyByExample.extremallyDisconnected_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-f-space» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.FSpace (X ⊕ Y)) ↔ (TopologyByExample.FSpace X) ∧ (TopologyByExample.FSpace Y) :=
  TopologyByExample.CompactHausdorff.fSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-finite» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (Finite (X ⊕ Y)) ↔ (Finite X) ∧ (Finite Y) :=
  TopologyByExample.CompactHausdorff.sum_finite_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-first-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (FirstCountableTopology (X ⊕ Y)) ↔ (FirstCountableTopology X) ∧ (FirstCountableTopology Y) :=
  TopologyByExample.firstCountableTopology_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-frechet-urysohn» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (FrechetUrysohnSpace (X ⊕ Y)) ↔ (FrechetUrysohnSpace X) ∧ (FrechetUrysohnSpace Y) :=
  TopologyByExample.CompactHausdorff.sum_frechetUrysohn_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-has-nontrivial-convergent-sequence» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasNontrivialConvergentSequence X) → (TopologyByExample.HasNontrivialConvergentSequence (X ⊕ Y))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence Y) → (TopologyByExample.HasNontrivialConvergentSequence (X ⊕ Y))) ∧ ((TopologyByExample.HasNontrivialConvergentSequence (X ⊕ Y)) → (TopologyByExample.HasNontrivialConvergentSequence X) ∨ (TopologyByExample.HasNontrivialConvergentSequence Y)) :=
  ⟨fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_sum_iff.2 (Or.inl h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_sum_iff.2 (Or.inr h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_sum_iff.1 h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-hereditarily-paracompact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.HereditarilyParacompactSpace (X ⊕ Y)) ↔ (TopologyByExample.HereditarilyParacompactSpace X) ∧ (TopologyByExample.HereditarilyParacompactSpace Y) :=
  TopologyByExample.CompactHausdorff.hereditarilyParacompactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-hereditarily-separable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.HereditarilySeparableSpace (X ⊕ Y)) ↔ (TopologyByExample.HereditarilySeparableSpace X) ∧ (TopologyByExample.HereditarilySeparableSpace Y) :=
  TopologyByExample.CompactHausdorff.hereditarilySeparableSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-linearly-orderable-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CompactSpace X) → (CompactSpace Y) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder) → (∃ o : LinearOrder (X ⊕ Y), @OrderTopology (X ⊕ Y) _ o.toPreorder)) ∧ ((CompactSpace X) → (CompactSpace Y) → (∃ o : LinearOrder (X ⊕ Y), @OrderTopology (X ⊕ Y) _ o.toPreorder) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧ ((CompactSpace X) → (CompactSpace Y) → (∃ o : LinearOrder (X ⊕ Y), @OrderTopology (X ⊕ Y) _ o.toPreorder) → (∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder)) :=
  ⟨fun h1 h2 hX hY ↦ by let := h1; let := h2; exact (TopologyByExample.CompactHausdorff.sum_linearlyOrderable_iff_of_compact).mpr ⟨hX, hY⟩, fun h1 h2 h ↦ by let := h1; let := h2; exact ((TopologyByExample.CompactHausdorff.sum_linearlyOrderable_iff_of_compact).mp h).1, fun h1 h2 h ↦ by let := h1; let := h2; exact ((TopologyByExample.CompactHausdorff.sum_linearlyOrderable_iff_of_compact).mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-locally-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (LocallyConnectedSpace (X ⊕ Y)) ↔ (LocallyConnectedSpace X) ∧ (LocallyConnectedSpace Y) :=
  TopologyByExample.locallyConnectedSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-metrizable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologicalSpace.MetrizableSpace (X ⊕ Y)) ↔ (TopologicalSpace.MetrizableSpace X) ∧ (TopologicalSpace.MetrizableSpace Y) :=
  TopologyByExample.metrizableSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-not-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((PreconnectedSpace (X ⊕ Y)) → False) :=
  TopologyByExample.not_preconnectedSpace_sum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-perfectly-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (PerfectlyNormalSpace (X ⊕ Y)) ↔ (PerfectlyNormalSpace X) ∧ (PerfectlyNormalSpace Y) :=
  TopologyByExample.perfectlyNormalSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-radial» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.RadialSpace (X ⊕ Y)) ↔ (TopologyByExample.RadialSpace X) ∧ (TopologyByExample.RadialSpace Y) :=
  TopologyByExample.CompactHausdorff.radialSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-scattered» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.ScatteredSpace (X ⊕ Y)) ↔ (TopologyByExample.ScatteredSpace X) ∧ (TopologyByExample.ScatteredSpace Y) :=
  TopologyByExample.scatteredSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-second-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (SecondCountableTopology (X ⊕ Y)) ↔ (SecondCountableTopology X) ∧ (SecondCountableTopology Y) :=
  TopologyByExample.secondCountableTopology_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-separable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologicalSpace.SeparableSpace (X ⊕ Y)) ↔ (TopologicalSpace.SeparableSpace X) ∧ (TopologicalSpace.SeparableSpace Y) :=
  TopologicalSpace.separableSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-sequential» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (SequentialSpace (X ⊕ Y)) ↔ (SequentialSpace X) ∧ (SequentialSpace Y) :=
  TopologyByExample.CompactHausdorff.sum_sequential_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-sequentially-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (SeqCompactSpace (X ⊕ Y)) ↔ (SeqCompactSpace X) ∧ (SeqCompactSpace Y) :=
  TopologyByExample.seqCompactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-t2» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (T2Space (X ⊕ Y)) ↔ (T2Space X) ∧ (T2Space Y) :=
  TopologyByExample.t2Space_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-weight-at-most-c» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.WeightAtMostContinuum (X ⊕ Y)) ↔ (TopologyByExample.WeightAtMostContinuum X) ∧ (TopologyByExample.WeightAtMostContinuum Y) :=
  TopologyByExample.CompactHausdorff.weightAtMostContinuum_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-zero-dimensional» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (ZeroDimensionalSpace (X ⊕ Y)) ↔ (ZeroDimensionalSpace X) ∧ (ZeroDimensionalSpace Y) :=
  TopologyByExample.zeroDimensionalSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t1-implies-t0» (X : Type _) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t1-nonempty-implies-has-closed-point» (X : Type _) [TopologicalSpace X] [T1Space X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
  TopologyByExample.hasClosedPoint_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-kc-square» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.KCSquare X :=
  TopologyByExample.kcSquare_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-r1» (X : Type _) [TopologicalSpace X] [T2Space X] :
    R1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-t1» (X : Type _) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] [T2Space X] [TopologyByExample.RadialSpace X] [TopologicalSpace.SeparableSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.t2_radial_separable_cardAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] [T2Space X] [SequentialSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.t2_sequential_weightAtMostContinuum_cardAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [T2Space X] [TotallyDisconnectedSpace X] [WeaklyLocallyCompactSpace X] :
    ZeroDimensionalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t2-weakly-locally-compact-implies-regular» (X : Type _) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-implies-punctiform» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.PunctiformSpace X :=
  TopologyByExample.PolishSpaces.totallyDisconnected_punctiform

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.totally-path-disconnected-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-implies-functionally-hausdorff» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-implies-totally-disconnected» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TotallyDisconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.ultranormal-implies-strongly-zero-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
  TopologyByExample.strong_of_ultranormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.ultraparacompact-connected-t1-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [PreconnectedSpace X] [T1Space X] :
    Subsingleton X :=
  TopologyByExample.SatV1.subsingleton_of_ultraparacompact_preconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] :
    (Cardinal.mk (TopologyByExample.UniformCone X) ≤ Cardinal.continuum) ↔ (Cardinal.mk X ≤ Cardinal.continuum) :=
  TopologyByExample.CompactHausdorff.uniformCone_cardinalityAtMostContinuum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-compact» (X : Type _) [TopologicalSpace X] [Nonempty X] [CompactSpace X] :
    CompactSpace (TopologyByExample.UniformCone X) :=
  TopologyByExample.UniformCone.compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-completely-normal-reflection» (X : Type _) [TopologicalSpace X] :
    ((CompletelyNormalSpace (TopologyByExample.UniformCone X)) → (CompletelyNormalSpace X)) :=
  fun _ ↦ TopologyByExample.UniformCone.completelyNormalSpace_of

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-completely-regular» (X : Type _) [TopologicalSpace X] :
    ((CompletelyRegularSpace X) → (CompletelyRegularSpace (TopologyByExample.UniformCone X))) ∧ ((CompletelyRegularSpace (TopologyByExample.UniformCone X)) → (CompletelyRegularSpace X)) :=
  ⟨fun _ ↦ TopologyByExample.UniformCone.completelyRegularSpace, fun _ ↦ TopologyByExample.UniformCone.completelyRegularSpace_of⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-contains-beta-nat» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.ContainsBetaNat (TopologyByExample.UniformCone X)) ↔ (TopologyByExample.ContainsBetaNat X) :=
  TopologyByExample.CompactHausdorff.uniformCone_containsBetaNat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-corson-compact» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CorsonCompactSpace (TopologyByExample.UniformCone X)) ↔ (TopologyByExample.CorsonCompactSpace X) :=
  TopologyByExample.CompactHausdorff.uniformCone_corsonCompact_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-countable-chain-condition» (X : Type _) [TopologicalSpace X] :
    (∀ S : Set (Set (TopologyByExample.UniformCone X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  TopologyByExample.CompactHausdorff.uniformCone_ccc_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-countable-tightness» (X : Type _) [TopologicalSpace X] :
    ((CompactSpace X) → (T2Space X) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone X))) ∧ ((CompactSpace X) → (T2Space X) → (TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.CountablyTightSpace X)) :=
  ⟨fun h1 h2 h3 ↦ by let := h1; let := h2; exact (TopologyByExample.CompactHausdorff.uniformCone_countablyTight_iff).mpr h3, fun h1 h2 h3 ↦ by let := h1; let := h2; exact (TopologyByExample.CompactHausdorff.uniformCone_countablyTight_iff).mp h3⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-countable-tightness-reflection» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.CountablyTightSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.CountablyTightSpace X)) :=
  fun h ↦ by let := h; exact TopologyByExample.SatV3.countablyTightSpace_of_uniformCone

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-dyadic» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    TopologyByExample.DyadicSpace (TopologyByExample.UniformCone X) :=
  TopologyByExample.CompactHausdorff.uniformCone_dyadic

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-dyadic-reflection» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.DyadicSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.DyadicSpace X)) :=
  fun _ ↦ TopologyByExample.CompactHausdorff.dyadic_of_uniformCone_dyadic

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-eberlein-compact» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.EberleinCompactSpace (TopologyByExample.UniformCone X)) ↔ (TopologyByExample.EberleinCompactSpace X) :=
  TopologyByExample.CompactHausdorff.uniformCone_eberleinCompact_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-first-countable» (X : Type _) [TopologicalSpace X] :
    (FirstCountableTopology (TopologyByExample.UniformCone X)) ↔ (FirstCountableTopology X) :=
  TopologyByExample.UniformCone.firstCountableTopology_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-frechet-urysohn-reflection» (X : Type _) [TopologicalSpace X] :
    ((FrechetUrysohnSpace (TopologyByExample.UniformCone X)) → (FrechetUrysohnSpace X)) :=
  fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.uniformCone_frechetUrysohn_mp

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-has-closed-point» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone X))) :=
  TopologyByExample.hasClosedPoint_uniformCone

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-has-nontrivial-convergent-sequence» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.UniformCone X))) :=
  TopologyByExample.CompactHausdorff.uniformCone_hasNontrivialConvergentSequence

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-hereditarily-separable» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.UniformCone X)) ↔ (TopologyByExample.HereditarilySeparableSpace X) :=
  TopologyByExample.CompactHausdorff.uniformCone_hereditarilySeparable_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-locally-connected-reflection» (X : Type _) [TopologicalSpace X] :
    ((LocallyConnectedSpace (TopologyByExample.UniformCone X)) → (LocallyConnectedSpace X)) :=
  fun _ ↦ TopologyByExample.UniformCone.locallyConnectedSpace_of

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-metrizable-reflection» (X : Type _) [TopologicalSpace X] :
    ((TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone X)) → (TopologicalSpace.MetrizableSpace X)) :=
  fun _ ↦ TopologyByExample.UniformCone.metrizableSpace_of

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-not-completely-normal» (X : Type _) [TopologicalSpace X] :
    ((CompletelyNormalSpace (TopologyByExample.UniformCone X)) → (PerfectlyNormalSpace X)) :=
  fun hq ↦ by_contra fun hnp ↦ TopologyByExample.CompactHausdorff.uniformCone_not_completelyNormal_of_not_perfectlyNormal hnp hq

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-not-f-space» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.FSpace (TopologyByExample.UniformCone X)) → False) :=
  TopologyByExample.CompactHausdorff.uniformCone_not_fSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-not-linearly-orderable» (X : Type _) [TopologicalSpace X] :
    ((∃ o : LinearOrder (TopologyByExample.UniformCone X), @OrderTopology (TopologyByExample.UniformCone X) _ o.toPreorder) → (Finite X)) :=
  fun hq ↦ by_contra fun hnp ↦ TopologyByExample.CompactHausdorff.uniformCone_not_linearlyOrderable_of_not_finite hnp hq

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-not-radial-non-countably-tight» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.RadialSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.CountablyTightSpace X)) :=
  fun hq ↦ by_contra fun hnp ↦ TopologyByExample.CompactHausdorff.uniformCone_not_radial_of_not_countablyTight hnp hq

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-not-scattered» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone X)) → False) :=
  TopologyByExample.CompactHausdorff.uniformCone_not_scattered

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-not-zero-dimensional» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((ZeroDimensionalSpace (TopologyByExample.UniformCone X)) → False) :=
  TopologyByExample.CompactHausdorff.uniformCone_not_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-paracompact» (X : Type _) [TopologicalSpace X] :
    (ParacompactSpace (TopologyByExample.UniformCone X)) ↔ (ParacompactSpace X) :=
  TopologyByExample.UniformCone.paracompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-path-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-perfectly-normal» (X : Type _) [TopologicalSpace X] :
    (PerfectlyNormalSpace (TopologyByExample.UniformCone X)) ↔ (PerfectlyNormalSpace X) :=
  TopologyByExample.UniformCone.perfectlyNormalSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-radial-reflection» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.RadialSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.RadialSpace X)) :=
  fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.uniformCone_radial_mp

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-second-countable-reflection» (X : Type _) [TopologicalSpace X] :
    ((SecondCountableTopology (TopologyByExample.UniformCone X)) → (SecondCountableTopology X)) :=
  fun _ ↦ TopologyByExample.UniformCone.secondCountableTopology_of_uniformCone

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-separable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone X)) ↔ (TopologicalSpace.SeparableSpace X) :=
  TopologyByExample.UniformCone.separableSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-sequential» (X : Type _) [TopologicalSpace X] :
    (SequentialSpace (TopologyByExample.UniformCone X)) ↔ (SequentialSpace X) :=
  TopologyByExample.CompactHausdorff.uniformCone_sequential_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-sequentially-compact» (X : Type _) [TopologicalSpace X] :
    (SeqCompactSpace (TopologyByExample.UniformCone X)) ↔ (SeqCompactSpace X) :=
  TopologyByExample.UniformCone.seqCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-t2» (X : Type _) [TopologicalSpace X] [T2Space X] :
    T2Space (TopologyByExample.UniformCone X) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-weakly-locally-compact» (X : Type _) [TopologicalSpace X] :
    ((CompactSpace X) → (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone X))) ∧ ((WeaklyLocallyCompactSpace (TopologyByExample.UniformCone X)) → (CompactSpace X)) :=
  ⟨TopologyByExample.UniformCone.weaklyLocallyCompactSpace_iff.mpr, TopologyByExample.UniformCone.weaklyLocallyCompactSpace_iff.mp⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-weight-at-most-c» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.WeightAtMostContinuum (TopologyByExample.UniformCone X)) ↔ (TopologyByExample.WeightAtMostContinuum X) :=
  TopologyByExample.CompactHausdorff.uniformCone_weightAtMostContinuum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-contractible-zero-dimensional-implies-homogeneous» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.HomogeneousSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T276 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-contractible-zero-dimensional-implies-weakly-lindelof» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T214 _ _ h1 hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-locally-compact-regular-countable-spread-implies-countable-tightness» (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [RegularSpace X] [TopologyByExample.CountableSpread X] :
    TopologyByExample.CountablyTightSpace X :=
  TopologyByExample.CountableSpread.tight

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-cardinality-at-most-c» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Cardinal.mk X ≤ Cardinal.continuum) → (Cardinal.mk Y ≤ Cardinal.continuum) → (Cardinal.mk (TopologyByExample.ClosedPointWedge X Y) ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Cardinal.mk (TopologyByExample.ClosedPointWedge X Y) ≤ Cardinal.continuum) → (Cardinal.mk X ≤ Cardinal.continuum)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Cardinal.mk (TopologyByExample.ClosedPointWedge X Y) ≤ Cardinal.continuum) → (Cardinal.mk Y ≤ Cardinal.continuum)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_cardinalityAtMostContinuum_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_cardinalityAtMostContinuum_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_cardinalityAtMostContinuum_iff).mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompactSpace X) → (CompactSpace Y) → (CompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompactSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.compactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.compactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.compactSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-completely-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompletelyNormalSpace X) → (CompletelyNormalSpace Y) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompletelyNormalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompletelyNormalSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.completelyNormalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.completelyNormalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.completelyNormalSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreconnectedSpace X) → (PreconnectedSpace Y) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (PreconnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (PreconnectedSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.preconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.preconnectedSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-contains-beta-nat» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.ContainsBetaNat X) → (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.ContainsBetaNat Y) → (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.ContainsBetaNat X) ∨ (TopologyByExample.ContainsBetaNat Y)) :=
  ⟨fun hX hY h1 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_containsBetaNat_iff).mpr (Or.inl h1), fun hX hY h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_containsBetaNat_iff).mpr (Or.inr h2), fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_containsBetaNat_iff).mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-corson-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CorsonCompactSpace X) → (TopologyByExample.CorsonCompactSpace Y) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CorsonCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CorsonCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CorsonCompactSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_corsonCompact_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_corsonCompact_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_corsonCompact_iff).mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-countable».{uCarrier} (X Y : Type uCarrier) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Countable X) → (Countable Y) → (Countable (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Countable (TopologyByExample.ClosedPointWedge X Y)) → (Countable X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (Countable (TopologyByExample.ClosedPointWedge X Y)) → (Countable Y)) :=
  ⟨fun _ _ hx hy ↦ (TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).countable_iff.mpr ⟨hx,hy⟩, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).countable_iff.mp h).1, fun _ _ h ↦ ((TopologyByExample.Factors.ClosedCover.wedge (X := X) (Y := Y)).countable_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-countable-chain-condition» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge X Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge X Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (∀ S : Set (Set (TopologyByExample.ClosedPointWedge X Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_ccc_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_ccc_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_ccc_iff).mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-countable-tightness» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace Y) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CountablyTightSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyTightSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CountablyTightSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_countablyTight_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_countablyTight_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_countablyTight_iff).mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-countably-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CountablyCompactSpace X) → (CountablyCompactSpace Y) → (CountablyCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CountablyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (CountablyCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CountablyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (CountablyCompactSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-eberlein-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.EberleinCompactSpace X) → (TopologyByExample.EberleinCompactSpace Y) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.EberleinCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.EberleinCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.EberleinCompactSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_eberleinCompact_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_eberleinCompact_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_eberleinCompact_iff).mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-f-space-reflection» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.FSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.FSpace Y)) :=
  ⟨fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.CompactHausdorff.wedge_fSpace_left (Y := Y), fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.CompactHausdorff.wedge_fSpace_right (X := X)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-first-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FirstCountableTopology X) → (FirstCountableTopology Y) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge X Y)) → (FirstCountableTopology X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge X Y)) → (FirstCountableTopology Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.firstCountableTopology_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.firstCountableTopology_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.firstCountableTopology_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-frechet-urysohn» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FrechetUrysohnSpace X) → (FrechetUrysohnSpace Y) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge X Y)) → (FrechetUrysohnSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FrechetUrysohnSpace (TopologyByExample.ClosedPointWedge X Y)) → (FrechetUrysohnSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_frechetUrysohn_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_frechetUrysohn_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_frechetUrysohn_iff).mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-has-nontrivial-convergent-sequence» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HasNontrivialConvergentSequence X) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HasNontrivialConvergentSequence Y) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HasNontrivialConvergentSequence X) ∨ (TopologyByExample.HasNontrivialConvergentSequence Y)) :=
  ⟨fun hX hY h1 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_hasNontrivialConvergentSequence_iff).mpr (Or.inl h1), fun hX hY h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_hasNontrivialConvergentSequence_iff).mpr (Or.inr h2), fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_hasNontrivialConvergentSequence_iff).mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-hereditarily-paracompact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HereditarilyParacompactSpace X) → (TopologyByExample.HereditarilyParacompactSpace Y) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HereditarilyParacompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HereditarilyParacompactSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_hereditarilyParacompact_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_hereditarilyParacompact_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_hereditarilyParacompact_iff).mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-hereditarily-separable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HereditarilySeparableSpace X) → (TopologyByExample.HereditarilySeparableSpace Y) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HereditarilySeparableSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.HereditarilySeparableSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_hereditarilySeparable_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_hereditarilySeparable_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_hereditarilySeparable_iff).mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-locally-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyConnectedSpace X) → (LocallyConnectedSpace Y) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (LocallyConnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (LocallyConnectedSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.locallyConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyConnectedSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-metrizable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.MetrizableSpace X) → (TopologicalSpace.MetrizableSpace Y) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.MetrizableSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.MetrizableSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.metrizableSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.metrizableSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.metrizableSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-path-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.PathPreconnectedSpace Y) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.PathPreconnectedSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.pathPreconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.pathPreconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.pathPreconnectedSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-perfectly-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace Y) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (PerfectlyNormalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (PerfectlyNormalSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.perfectlyNormalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.perfectlyNormalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.perfectlyNormalSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-radial» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.RadialSpace X) → (TopologyByExample.RadialSpace Y) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.RadialSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.RadialSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.RadialSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_radial_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_radial_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_radial_iff).mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-scattered» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.ScatteredSpace X) → (TopologyByExample.ScatteredSpace Y) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.ScatteredSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.ScatteredSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.scatteredSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.scatteredSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.scatteredSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-second-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SecondCountableTopology X) → (SecondCountableTopology Y) → (SecondCountableTopology (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SecondCountableTopology (TopologyByExample.ClosedPointWedge X Y)) → (SecondCountableTopology X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SecondCountableTopology (TopologyByExample.ClosedPointWedge X Y)) → (SecondCountableTopology Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.secondCountableTopology_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.secondCountableTopology_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.secondCountableTopology_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-separable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.SeparableSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.SeparableSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.separableSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.separableSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.separableSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-sequential» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SequentialSpace X) → (SequentialSpace Y) → (SequentialSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SequentialSpace (TopologyByExample.ClosedPointWedge X Y)) → (SequentialSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SequentialSpace (TopologyByExample.ClosedPointWedge X Y)) → (SequentialSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_sequential_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_sequential_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_sequential_iff).mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-sequentially-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SeqCompactSpace X) → (SeqCompactSpace Y) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (SeqCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (SeqCompactSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.seqCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.seqCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.seqCompactSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-t2» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space X) → (T2Space Y) → (T2Space (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space (TopologyByExample.ClosedPointWedge X Y)) → (T2Space X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space (TopologyByExample.ClosedPointWedge X Y)) → (T2Space Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t2Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t2Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t2Space_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-totally-separated» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallySeparatedSpace X) → (TotallySeparatedSpace Y) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TotallySeparatedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TotallySeparatedSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.totallySeparatedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallySeparatedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallySeparatedSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-weight-at-most-c» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WeightAtMostContinuum X) → (TopologyByExample.WeightAtMostContinuum Y) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.WeightAtMostContinuum X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.WeightAtMostContinuum (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.WeightAtMostContinuum Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_weightAtMostContinuum_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_weightAtMostContinuum_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_weightAtMostContinuum_iff).mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-zero-dimensional» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ZeroDimensionalSpace X) → (ZeroDimensionalSpace Y) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (ZeroDimensionalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (ZeroDimensionalSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-implies-completely-regular» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    CompletelyRegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] :
    TopologyByExample.EmbeddableInRealLine X :=
  TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_embeddableInRealLine

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_linearlyOrderable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
  inferInstance

end TopologyByExample.Generated.SliceCheckConditionalCompactHausdorffCore
