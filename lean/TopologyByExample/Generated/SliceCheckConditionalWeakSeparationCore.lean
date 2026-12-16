/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CocountableBouquet
public import TopologyByExample.Spaces.DoorPairs
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.AnticompactCoherent
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BinaryCW
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactCountablyCompact
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompatibleGroupSeparation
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
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountablyCompactFullNormality
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HalfLineCharts
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocallyConnectedOrder
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.PSpaceAnticompact
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathlessDegreeZero
public import TopologyByExample.Theorems.PiCharts
public import TopologyByExample.Theorems.PiCompact
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationQuotientProduct
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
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
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeakConvergence
public import TopologyByExample.Theorems.WeakConvergenceSum
public import TopologyByExample.Theorems.WeakSeparationSum
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Shared conditional proof templates for `weak-separation`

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

namespace TopologyByExample.Generated.SliceCheckConditionalWeakSeparationCore
theorem propLogic0 (P1 P2 : Prop) : (P1) → ((P1) → (P2)) → (P2) := by
  classical
  tauto
theorem propLogic1 (P1 P2 : Prop) : (P2) → ((P2) → (P1)) → (P1) := by
  classical
  tauto
theorem propLogic2 (P1 P2 : Prop) : (P1) → (P1) → ((P1) → (P1) → (P2)) → (P2) := by
  classical
  tauto
theorem propLogic3 (P1 P2 P3 : Prop) : (P3) → (P2) → (((P1) ↔ (P3) ∧ (P2))) → (P1) := by
  classical
  tauto
theorem propLogic4 (P1 P2 P3 : Prop) : (¬(P2)) → (((P1) ↔ (P3) ∧ (P2))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic5 (P1 P2 : Prop) : (¬(P1)) → ((P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic6 (P1 P2 : Prop) : (¬(P1)) → (((P2) ↔ (P1) ∧ (P1))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic7 (P1 P2 P3 : Prop) : (¬(P3)) → (((P1) ↔ (P3) ∧ (P2))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic8 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic9 (P1 P2 : Prop) : (¬(P2)) → ((P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic10 (P1 P2 : Prop) : (¬(P1)) → ((((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic11 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic12 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic13 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic14 (P1 P2 P3 : Prop) : (P1) → (P3) → ((((P1) → (P3) → (P2)) ∧ ((P3) → (P1) → (P2)))) → (P2) := by
  classical
  tauto
theorem propLogic15 (P1 P2 : Prop) : (P2) → ((P2) → (¬(P1))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic16 (P1 P2 P3 : Prop) : (¬(P3)) → (¬(P1)) → ((P2) → (¬(P3)) → (P1)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic17 (P1 P2 P3 P4 P5 : Prop) : (P3) → (P5) → (P1) → (¬(P4)) → ((P3) → (P5) → (P1) → (P2) → (P4)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic18 (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto
theorem propLogic19 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto
theorem propLogic20 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic21 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic22 (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic23 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (¬(P1)) → (P2)) → (P2) := by
  classical
  tauto
theorem propLogic24 (P1 P2 P3 : Prop) : (P2) → (P3) → (((P1) ↔ (P2) ∧ (P3))) → (P1) := by
  classical
  tauto
theorem propLogic25 (P1 P2 P3 : Prop) : (¬(P3)) → (((P1) ↔ (P2) ∧ (P3))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic26 (P1 P2 P3 : Prop) : (¬(P2)) → (((P1) ↔ (P2) ∧ (P3))) → (¬(P1)) := by
  classical
  tauto
theorem propLogic27 (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic28 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P1)) → ((P3) → (P2) → (P4) → (P1)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic29 (P1 P2 P3 P4 : Prop) : (P2) → (P4) → (¬(P1)) → ((P2) → (P4) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic30 (P1 P2 P3 : Prop) : (P1) → (P2) → ((((P2) → (P1) → (P3)) ∧ ((P1) → (P2) → (P3)))) → (P3) := by
  classical
  tauto
theorem propLogic31 (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((P1) → (P3) → (P4) → (P2)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic32 (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto
theorem propLogic33 (P1 P2 P3 : Prop) : (¬(P3)) → (¬(P2)) → ((P1) → (¬(P3)) → (P2)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic34 (P1 P2 P3 P4 : Prop) : (P4) → (P2) → (¬(P1)) → ((P4) → (P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic35 (P1 P2 : Prop) : (P1) → ((P2) → (¬(P1))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic36 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P2) → (P2) → ((((P1) → (P4) → (P2) → (P2) → (P3)) ∧ ((P1) → (P4) → (P2) → (P2) → (P3)))) → (P3) := by
  classical
  tauto
theorem propLogic37 (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (¬(P3)) → (¬(P1))) → (P3) := by
  classical
  tauto
theorem propLogic38 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic39 (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic40 (P1 P2 P3 : Prop) : (P1) → (P2) → ((P1) → (P2) → (P3)) → (P3) := by
  classical
  tauto
theorem propLogic41 (P1 P2 P3 P4 : Prop) : (P4) → (P2) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto
theorem propLogic42 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P3)) → ((P1) → (P2) → (P4) → (P3)) → (¬(P2)) := by
  classical
  tauto
theorem propLogic43 (P1 P2 : Prop) : (P1) → ((P1) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto
theorem propLogic44 (P1 P2 P3 : Prop) : (¬(P2)) → (¬(P1)) → ((P3) → (¬(P2)) → (P1)) → (¬(P3)) := by
  classical
  tauto
theorem propLogic45 (P1 P2 P3 : Prop) : (P2) → (P3) → ((P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.admits-group-implies-completely-regular» (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    CompletelyRegularSpace X :=
  TopologyByExample.completelyRegularSpace_of_admitsGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-implies-first-countable» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-compact-implies-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [CompactSpace X] :
    Finite X :=
  TopologyByExample.AnticompactSpace.finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-implies-coherent» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.CoherentSpace X :=
  TopologyByExample.coherentSpace_of_anticompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
  TopologyByExample.not_hasNontrivialConvergentSequence_of_anticompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-implies-well-filtered» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.anticompact_wellFilteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-sequentially-compact-implies-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SeqCompactSpace X] :
    Finite X :=
  TopologyByExample.finite_of_anticompactSpace_of_seqCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-sigma-compact-implies-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SigmaCompactSpace X] :
    Countable X :=
  TopologyByExample.AnticompactSpace.countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-t1-implies-kc-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.KCSpace X :=
  TopologyByExample.kcSpace_of_anticompactSpace_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-t1-implies-kc-square» (X : Type _) [TopologicalSpace X] [T1Space X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.KCSquare X :=
  TopologyByExample.kcSquare_of_t1Space_of_anticompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
  TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] [WeaklyLocallyCompactSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_anticompactSpace_of_t1Space_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.arhangelskii-first-countable-compact-t2-cardinality» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    Cardinal.mk X = Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.cardinality-less-than-c-implies-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.cardinalityLessThanContinuum_le h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.closed-discrete-continuum-implies-has-closed-point» (X : Type _) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    TopologyByExample.HasClosedPoint X :=
  TopologyByExample.SizeTwoGapResolutions.hasClosedPoint_of_closedDiscreteContinuum h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.coherent-totally-disconnected-implies-unique-sequential-limits» (X : Type _) [TopologicalSpace X] [TopologyByExample.CoherentSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
  TopologyByExample.CoherentTotallyDisconnected.uniqueSequentialLimitsSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-hausdorff-countable-network-second-countable» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.CountableNetwork X] :
    SecondCountableTopology X :=
  TopologyByExample.Cardinals.Standard.secondCountable_of_compact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-countably-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
  inferInstance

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
theorem «conditional_rule.compact-kc-square-implies-t2» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.KCSquare X] :
    T2Space X :=
  TopologyByExample.t2Space_of_compactSpace_of_kcSquare

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.completely-normal-implies-coherent» (X : Type _) [TopologicalSpace X] [CompletelyNormalSpace X] :
    TopologyByExample.CoherentSpace X :=
  TopologyByExample.CompletelyNormalSpace.coherentSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-implies-regular» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
  inferInstance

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
theorem «conditional_rule.countable-implies-countable-network» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CountableNetwork X :=
  TopologyByExample.CountableNetwork.of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-hereditarily-separable» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HereditarilySeparableSpace X :=
  TopologyByExample.CompactHausdorff.countable_hereditarilySeparable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-lindelof» (X : Type _) [TopologicalSpace X] [Countable X] :
    LindelofSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countable-locally-compact-t2-implies-second-countable» (X : Type _) [TopologicalSpace X] [Countable X] [LocallyCompactSpace X] [T2Space X] :
    SecondCountableTopology X :=
  TopologyByExample.secondCountableTopology_of_countable_of_locallyCompact_of_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-fully-t4-implies-compact» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.FullyT4Space X] :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_countablyCompactSpace_of_fullyT4Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-implies-pseudocompact» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.PseudocompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-compact-implies-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    LocallyCompactSpace X :=
  TopologyByExample.CWComplexes.cw_compact_locallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-implies-sequential» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    SequentialSpace X :=
  TopologyByExample.CWComplexes.cw_sequential

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-implies-t2» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    T2Space X :=
  TopologyByExample.CWComplexes.cw_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-compact-implies-finite» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [CompactSpace X] :
    Finite X :=
  finite_of_compact_of_discrete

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
theorem «conditional_rule.discrete-implies-extremally-disconnected» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    ExtremallyDisconnected X :=
  inferInstance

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
theorem «conditional_rule.discrete-implies-locally-finite» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocallyFiniteSpace X :=
  TopologyByExample.LocallyFiniteSpace.of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-metrizable» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.MetrizableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-strongly-2-homogeneous» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
  TopologyByExample.HomeoGroups.discrete_stronglyTwoHomogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-toronto» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.TorontoSpace X :=
  TopologyByExample.TorontoSpace.of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.door-implies-coherent» (X : Type _) [TopologicalSpace X] [TopologyByExample.DoorSpace X] :
    TopologyByExample.CoherentSpace X :=
  TopologyByExample.DoorSpace.coherent

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.embeddable-in-real-line-implies-second-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    SecondCountableTopology X :=
  TopologyByExample.embeddableInRealLine_secondCountable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
  TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-ccc-hausdorff-cardinality» (X : Type _) [TopologicalSpace X] [T2Space X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.HarvestedImplications.cardinal_le_continuum_of_ccc_firstCountable h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-implies-frechet-urysohn» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] :
    FrechetUrysohnSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.AnticompactSpace X :=
  TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_anticompact h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T2Space X :=
  TopologyByExample.t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.frechet-urysohn-implies-sequential» (X : Type _) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-separable-implies-countable-tightness» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
  TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.kc-implies-coherent» (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.CoherentSpace X :=
  TopologyByExample.coherentSpace_of_kcSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.kc-implies-unique-sequential-limits» (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
  TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.kc-implies-well-filtered» (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.wellFilteredSpace_of_kcSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.kc-square-implies-kc» (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSquare X] :
    TopologyByExample.KCSpace X :=
  TopologyByExample.kcSpace_of_kcSquare

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-countably-compact-implies-compact» (X : Type _) [TopologicalSpace X] [LindelofSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
  LindelofSpace.compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-implies-completely-normal» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    CompletelyNormalSpace X :=
  by obtain ⟨o, h⟩ := h1; exact @OrderTopology.completelyNormalSpace X o _ h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-implies-t2» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    T2Space X :=
  TopologyByExample.t2Space_of_exists_linearOrder h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-compact-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [LocallyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
  TopologyByExample.weaklyLocallyCompactSpace_of_locallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-linearly-orderable-implies-locally-compact» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    LocallyCompactSpace X :=
  by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.locallyCompactSpace_of_locallyConnectedSpace_orderTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-finite-implies-anticompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.AnticompactSpace X :=
  TopologyByExample.LocallyFiniteSpace.anticompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-half-line-implies-locally-compact» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    LocallyCompactSpace X :=
  TopologyByExample.LocalModels.half_compact h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.locally-one-euclidean-implies-locally-half-line» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) :=
  TopologyByExample.LocalModels.charts_ray h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-regular» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-t2» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    T2Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
  TopologyByExample.TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X : Type _) [TopologicalSpace X] [T1Space X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
  TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2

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
theorem «conditional_rule.product-countable-tightness-compact-t2» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CompactSpace X) → (T2Space X) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace Y) → (TopologyByExample.CountablyTightSpace (X × Y))) ∧ ((CompactSpace Y) → (T2Space Y) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablyTightSpace Y) → (TopologyByExample.CountablyTightSpace (X × Y))) :=
  ⟨fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact TopologyByExample.CompactHausdorff.product_countablyTight_of_compact_t2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.Homeomorph.countablyTightSpace_iff (Homeomorph.prodComm X Y)).mpr TopologyByExample.CompactHausdorff.product_countablyTight_of_compact_t2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-countably-compact-compact-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CountablyCompactSpace X) → (CompactSpace Y) → (CountablyCompactSpace (X × Y))) ∧ ((CompactSpace X) → (CountablyCompactSpace Y) → (CountablyCompactSpace (X × Y))) :=
  ⟨fun _ _ ↦ TopologyByExample.countablyCompactSpace_prod_of_compact_right, fun _ _ ↦ TopologyByExample.countablyCompactSpace_prod_of_compact_left⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-countably-compact-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((CountablyCompactSpace (X × Y)) → (CountablyCompactSpace X)) :=
  fun _ ↦ TopologyByExample.countablyCompactSpace_of_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-hereditarily-separable-second-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HereditarilySeparableSpace X) → (SecondCountableTopology Y) → (TopologyByExample.HereditarilySeparableSpace (X × Y))) ∧ ((SecondCountableTopology X) → (TopologyByExample.HereditarilySeparableSpace Y) → (TopologyByExample.HereditarilySeparableSpace (X × Y))) :=
  ⟨fun _ _ ↦ TopologyByExample.CompactHausdorff.product_hereditarilySeparable_of_secondCountable_right, fun _ _ ↦ TopologyByExample.CompactHausdorff.product_hereditarilySeparable_of_secondCountable_left⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-kc-square» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.KCSquare (X × Y)) ↔ (TopologyByExample.KCSquare X) ∧ (TopologyByExample.KCSquare Y) :=
  TopologyByExample.CoreProductTransfers.kcSquare_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-kc-square.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.KCSquare X] [TopologyByExample.KCSquare Y] :
    TopologyByExample.KCSquare (X × Y) :=
  TopologyByExample.CoreProductTransfers.kcSquare_prod

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-locally-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [LocallyCompactSpace X] [LocallyCompactSpace Y] :
    LocallyCompactSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-regular» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (RegularSpace (X × Y)) ↔ (RegularSpace X) ∧ (RegularSpace Y) :=
  TopologyByExample.regularSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-regular.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [RegularSpace X] [RegularSpace Y] :
    RegularSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-t1» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T1Space (X × Y)) ↔ (T1Space X) ∧ (T1Space Y) :=
  TopologyByExample.t1Space_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-t1.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T1Space X] [T1Space Y] :
    T1Space (X × Y) :=
  inferInstance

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
theorem «conditional_rule.product-totally-path-disconnected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.TotallyPathDisconnectedSpace (X × Y)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) ∧ (TopologyByExample.TotallyPathDisconnectedSpace Y) :=
  TopologyByExample.totallyPathDisconnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-totally-path-disconnected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.TotallyPathDisconnectedSpace Y] :
    TopologyByExample.TotallyPathDisconnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-unique-sequential-limits» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.UniqueSequentialLimitsSpace (X × Y)) ↔ (TopologyByExample.UniqueSequentialLimitsSpace X) ∧ (TopologyByExample.UniqueSequentialLimitsSpace Y) :=
  TopologyByExample.Factors.Product.unique_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.product-unique-sequential-limits.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.UniqueSequentialLimitsSpace X] [TopologyByExample.UniqueSequentialLimitsSpace Y] :
    TopologyByExample.UniqueSequentialLimitsSpace (X × Y) :=
  TopologyByExample.Factors.Product.unique

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.realcompact-pseudocompact-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] [TopologyByExample.PseudocompactSpace X] :
    CompactSpace X :=
  TopologyByExample.RealcompactSpace.compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.regular-implies-coherent» (X : Type _) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.CoherentSpace X :=
  TopologyByExample.SizeTwoGapResolutions.coherentSpace_of_regular

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X : Type _) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    LocallyCompactSpace X :=
  TopologyByExample.locallyCompactSpace_of_regularSpace_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-first-countable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-hereditarily-separable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.HereditarilySeparableSpace X :=
  TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.separable-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.countableChainCondition_of_separableSpace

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
theorem «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X : Type _) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.KCSpace X :=
  TopologyByExample.kcSpace_of_sequentialSpace_uniqueSequentialLimitsSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-compact-implies-countably-compact» (X : Type _) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
  inferInstance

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
theorem «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
  TopologyByExample.uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-discrete-weakly-contractible-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T593 _ _ hn inferInstance h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-2-homogeneous-not-t1-implies-not-has-closed-point» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(T1Space X)) :
    ¬(TopologyByExample.HasClosedPoint X) :=
  (fun hn ↦ @TopologyByExample.ForbiddenTriples.T719 _ _ hn inferInstance h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-anticompact».{uCarrier} (X Y : Type uCarrier) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.AnticompactSpace (X ⊕ Y)) ↔ (TopologyByExample.AnticompactSpace X) ∧ (TopologyByExample.AnticompactSpace Y) :=
  (TopologyByExample.Factors.ClosedCover.sum (X := X) (Y := Y)).anti_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-coherent» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CoherentSpace (X ⊕ Y)) ↔ (TopologyByExample.CoherentSpace X) ∧ (TopologyByExample.CoherentSpace Y) :=
  TopologyByExample.coherentSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompactSpace (X ⊕ Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y) :=
  TopologyByExample.compactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-countable-tightness» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CountablyTightSpace (X ⊕ Y)) ↔ (TopologyByExample.CountablyTightSpace X) ∧ (TopologyByExample.CountablyTightSpace Y) :=
  TopologyByExample.CompactHausdorff.countablyTightSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-countably-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (CountablyCompactSpace (X ⊕ Y)) ↔ (CountablyCompactSpace X) ∧ (CountablyCompactSpace Y) :=
  TopologyByExample.countablyCompactSpace_sum_iff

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
theorem «conditional_rule.sum-kc-space» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.KCSpace (X ⊕ Y)) ↔ (TopologyByExample.KCSpace X) ∧ (TopologyByExample.KCSpace Y) :=
  TopologyByExample.kcSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-kc-square» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.KCSquare (X ⊕ Y)) ↔ (TopologyByExample.KCSquare X) ∧ (TopologyByExample.KCSquare Y) :=
  TopologyByExample.kcSquare_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-locally-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (LocallyCompactSpace (X ⊕ Y)) ↔ (LocallyCompactSpace X) ∧ (LocallyCompactSpace Y) :=
  TopologyByExample.locallyCompactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-sequential» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (SequentialSpace (X ⊕ Y)) ↔ (SequentialSpace X) ∧ (SequentialSpace Y) :=
  TopologyByExample.CompactHausdorff.sum_sequential_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-sequentially-discrete» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.SequentiallyDiscreteSpace (X ⊕ Y)) ↔ (TopologyByExample.SequentiallyDiscreteSpace X) ∧ (TopologyByExample.SequentiallyDiscreteSpace Y) :=
  TopologyByExample.sequentiallyDiscreteSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-t1» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (T1Space (X ⊕ Y)) ↔ (T1Space X) ∧ (T1Space Y) :=
  TopologyByExample.t1Space_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-t2» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (T2Space (X ⊕ Y)) ↔ (T2Space X) ∧ (T2Space Y) :=
  TopologyByExample.t2Space_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.sum-unique-sequential-limits».{uCarrier} (X Y : Type uCarrier) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.UniqueSequentialLimitsSpace (X ⊕ Y)) ↔ (TopologyByExample.UniqueSequentialLimitsSpace X) ∧ (TopologyByExample.UniqueSequentialLimitsSpace Y) :=
  (TopologyByExample.Factors.ClosedCover.sum (X := X) (Y := Y)).unique_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X : Type _) [TopologicalSpace X] [T1Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoherentSpace X] [LocallyCompactSpace X] :
    T2Space X :=
  TopologyByExample.t2Space_of_t1_of_wellFiltered_of_coherent_of_locallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-closed-retracts» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.ClosedRetracts X :=
  TopologyByExample.closedRetracts_of_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-kc» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.KCSpace X :=
  TopologyByExample.kcSpace_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-kc-square» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.KCSquare X :=
  TopologyByExample.kcSquare_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-t1» (X : Type _) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t2-sequential-weight-at-most-c-implies-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] [T2Space X] [SequentialSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.t2_sequential_weightAtMostContinuum_cardAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.t2-weakly-locally-compact-implies-regular» (X : Type _) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-implies-t1» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.totally-path-disconnected-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [LocallyPathConnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.TotallyPathDisconnectedSpace.discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-implies-t2» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T2Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-implies-totally-disconnected» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TotallyDisconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-implies-completely-regular» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    CompletelyRegularSpace X :=
  inferInstance

end TopologyByExample.Generated.SliceCheckConditionalWeakSeparationCore
