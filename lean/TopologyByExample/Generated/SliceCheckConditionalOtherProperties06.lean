/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public meta import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Generated.SliceCheckConditionalOtherPropertiesCore
public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.ForbiddenTriples.LocalTransitive
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointBlowUp
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosHomeomorphisms
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.ErdosClopen
public import TopologyByExample.Spaces.ErdosInfinity
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosSigmaCompact
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NyikosPart03
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.SuslinLine
public import TopologyByExample.Spaces.TodorcevicStrongS
public import TopologyByExample.Spaces.TodorcevicStrongSResults
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompactnessVariants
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
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NetworkKernels
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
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
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Conditional witness shard 06 for `other-properties`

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

namespace TopologyByExample.Generated.SliceCheckConditionalOtherProperties06
open TopologyByExample.Generated.SliceCheckConditionalOtherPropertiesCore

namespace conditionalProof6
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem condition2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h5 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
  exact h5
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasClosedPoint (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  have _h6 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := (condition2 branchAxiom1)
  propLogic0 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic2 _ _ (fact3 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic3 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic3 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic3 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic5 _ _ _ (fact10 branchAxiom1) (fact11 branchAxiom1) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic25 _ _ _ (fact3 branchAxiom1) (fact13 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic28 _ _ _ (fact3 branchAxiom1) (fact12 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic25 _ _ _ (fact3 branchAxiom1) (fact10 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic28 _ _ _ (fact3 branchAxiom1) (fact9 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic25 _ _ _ (fact3 branchAxiom1) (fact8 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic28 _ _ _ (fact3 branchAxiom1) (fact19 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_biconnectedSpace
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Subsingleton (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic3 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic18 _ _ _ (fact0 branchAxiom1) (fact22 branchAxiom1) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic33 _ _ _ (fact3 branchAxiom1) (fact23 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic33 _ _ _ (fact3 branchAxiom1) (fact25 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic3 _ _ (fact25 branchAxiom1) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic33 _ _ _ (fact3 branchAxiom1) (fact27 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic2 _ _ (fact3 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic16 _ _ (fact29 branchAxiom1) (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic3 _ _ (fact30 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic2 _ _ (fact3 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic26 _ _ _ (fact34 branchAxiom1) (fact8 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic28 _ _ _ (fact3 branchAxiom1) (fact35 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_separableSpace
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic16 _ _ (fact37 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic33 _ _ _ (fact3 branchAxiom1) (fact38 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic33 _ _ _ (fact3 branchAxiom1) (fact37 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 _ _ (fact41 branchAxiom1) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic25 _ _ _ (fact3 branchAxiom1) (fact42 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic31 _ _ _ (fact43 branchAxiom1) (fact40 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic28 _ _ _ (fact3 branchAxiom1) (fact33 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic25 _ _ _ (fact3 branchAxiom1) (fact41 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic28 _ _ _ (fact3 branchAxiom1) (fact34 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact35 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact48 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic42 _ _ _ (fact49 branchAxiom1) (fact34 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic25 _ _ _ (fact3 branchAxiom1) (fact50 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic25 _ _ _ (fact3 branchAxiom1) (fact52 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
end conditionalProof6
open conditionalProof6 in
theorem conditionalWitness6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) ∧ (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  ⟨(fact4 branchAxiom1), (fact5 branchAxiom1), (fact6 branchAxiom1), (fact7 branchAxiom1), (fact14 branchAxiom1), (fact15 branchAxiom1), (fact16 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact20 branchAxiom1), (fact24 branchAxiom1), (fact26 branchAxiom1), (fact28 branchAxiom1), (fact30 branchAxiom1), (fact31 branchAxiom1), (fact32 branchAxiom1), (fact36 branchAxiom1), (fact39 branchAxiom1), (fact40 branchAxiom1), (fact43 branchAxiom1), (fact44 branchAxiom1), (fact45 branchAxiom1), (fact46 branchAxiom1), (fact47 branchAxiom1), (fact51 branchAxiom1), (fact53 branchAxiom1)⟩

namespace conditionalProof8
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T1Space TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem condition2 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Nonempty TopologyByExample.TodorcevicStrongSSpace := by
  have h5 : Nonempty TopologyByExample.TodorcevicStrongSSpace := inferInstance
  exact h5
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HasClosedPoint TopologyByExample.TodorcevicStrongSSpace :=
  have _h6 : Nonempty TopologyByExample.TodorcevicStrongSSpace := (condition2 branchAxiom1)
  propLogic0 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic2 _ _ (fact3 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic3 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic3 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic3 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace TopologyByExample.TodorcevicStrongSSpace := by let := TopologyByExample.TodorcevicStrongSSpace.locallyCompactSpace branchAxiom1; infer_instance
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : RegularSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic5 _ _ _ (fact0 branchAxiom1) (fact8 branchAxiom1) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic25 _ _ _ (fact3 branchAxiom1) (fact9 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.zeroDimensionalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic28 _ _ _ (fact3 branchAxiom1) (fact12 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace branchAxiom1
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic0 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace TopologyByExample.TodorcevicStrongSSpace :=
  propLogic4 _ _ (fact15 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic25 _ _ _ (fact3 branchAxiom1) (fact16 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic28 _ _ _ (fact3 branchAxiom1) (fact15 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic25 _ _ _ (fact3 branchAxiom1) (fact14 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.scatteredSpace
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_pseudocompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic72 _ _ _ _ (fact15 branchAxiom1) (fact20 branchAxiom1) (fact22 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.completely-normal-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic39 _ _ _ (fact3 branchAxiom1) (fact23 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic64 _ _ _ (fact20 branchAxiom1) (fact22 branchAxiom1) (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ _ (fact3 branchAxiom1) (fact25 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_lindelofSpace
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic37 _ _ _ _ (fact11 branchAxiom1) (fact27 branchAxiom1) (fact29 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ _ (fact3 branchAxiom1) (fact30 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 _ _ (fact30 branchAxiom1) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ _ (fact3 branchAxiom1) (fact32 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic2 _ _ (fact3 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic16 _ _ (fact34 branchAxiom1) (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic3 _ _ (fact35 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic2 _ _ (fact3 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology TopologyByExample.TodorcevicStrongSSpace := TopologyByExample.TodorcevicStrongSSpace.firstCountableTopology
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic28 _ _ _ (fact3 branchAxiom1) (fact38 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ _ (fact3 branchAxiom1) (fact29 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic25 _ _ _ (fact3 branchAxiom1) (fact27 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ _ (fact3 branchAxiom1) (fact28 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.MetacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic15 _ _ _ (fact27 branchAxiom1) (fact28 branchAxiom1) (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ParacompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 _ _ (fact43 branchAxiom1) (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ _ (fact3 branchAxiom1) (fact44 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic16 _ _ (fact45 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(Countable TopologyByExample.TodorcevicStrongSSpace) := TopologyByExample.TodorcevicStrongSSpace.not_countable
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic38 _ _ _ _ _ (fact0 branchAxiom1) (fact20 branchAxiom1) (fact38 branchAxiom1) (fact47 branchAxiom1) (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic39 _ _ _ (fact3 branchAxiom1) (fact48 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ _ (fact3 branchAxiom1) (fact50 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CountablyCompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic16 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic39 _ _ _ (fact3 branchAxiom1) (fact52 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SeqCompactSpace TopologyByExample.TodorcevicStrongSSpace) :=
  propLogic3 _ _ (fact52 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  propLogic33 _ _ _ (fact3 branchAxiom1) (fact54 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)) :=
  propLogic25 _ _ _ (fact3 branchAxiom1) (fact8 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.TodorcevicStrongSSpace)))
end conditionalProof8
open conditionalProof8 in
theorem conditionalWitness8 (branchAxiom1 : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : (¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) ∧ (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) ∧ (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) ∧ (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) ∧ (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) ∧ (¬(PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) ∧ (¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) ∧ (¬(LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace)))) ∧ (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.TodorcevicStrongSSpace))) :=
  ⟨(fact4 branchAxiom1), (fact5 branchAxiom1), (fact6 branchAxiom1), (fact7 branchAxiom1), (fact10 branchAxiom1), (fact13 branchAxiom1), (fact17 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact24 branchAxiom1), (fact26 branchAxiom1), (fact31 branchAxiom1), (fact33 branchAxiom1), (fact35 branchAxiom1), (fact36 branchAxiom1), (fact37 branchAxiom1), (fact39 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact42 branchAxiom1), (fact46 branchAxiom1), (fact49 branchAxiom1), (fact51 branchAxiom1), (fact53 branchAxiom1), (fact55 branchAxiom1), (fact56 branchAxiom1)⟩

namespace conditionalProof11
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic24 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) :=
  propLogic2 _ _ (fact0 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) :=
  propLogic3 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) :=
  propLogic3 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) :=
  propLogic3 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic5 _ _ _ (fact7 branchAxiom1) (fact8 branchAxiom1) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic4 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact0 branchAxiom1) (fact11 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic27 _ _ (fact9 branchAxiom1) («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic28 _ _ _ (fact0 branchAxiom1) (fact13 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic29 _ _ _ (fact7 branchAxiom1) (fact15 branchAxiom1) («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact0 branchAxiom1) (fact16 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic30 _ _ (fact5 branchAxiom1) («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic0 _ _ (fact18 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic28 _ _ _ (fact0 branchAxiom1) (fact19 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact0 branchAxiom1) (fact18 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic24 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic0 _ _ (fact22 branchAxiom1) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic28 _ _ _ (fact0 branchAxiom1) (fact23 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact0 branchAxiom1) (fact22 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic32 _ _ (fact26 branchAxiom1) («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) :=
  propLogic33 _ _ _ (fact0 branchAxiom1) (fact27 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic3 _ _ (fact26 branchAxiom1) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic32 _ _ (fact29 branchAxiom1) («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) :=
  propLogic33 _ _ _ (fact0 branchAxiom1) (fact30 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) :=
  propLogic2 _ _ (fact0 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) :=
  propLogic16 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) :=
  propLogic3 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) :=
  propLogic2 _ _ (fact0 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact36 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic26 _ _ _ (fact37 branchAxiom1) (fact5 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic30 _ _ (fact38 branchAxiom1) («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic28 _ _ _ (fact0 branchAxiom1) (fact39 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_separableSpace
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic16 _ _ (fact41 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic32 _ _ (fact42 branchAxiom1) («conditional_rule.uniform-cone-second-countable-reflection» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) :=
  propLogic33 _ _ _ (fact0 branchAxiom1) (fact43 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic35 _ _ (fact41 branchAxiom1) («conditional_rule.uniform-cone-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) :=
  propLogic33 _ _ _ (fact0 branchAxiom1) (fact45 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact36 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 _ _ (fact47 branchAxiom1) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic30 _ _ (fact48 branchAxiom1) («conditional_rule.uniform-cone-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact0 branchAxiom1) (fact49 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) :=
  propLogic31 _ _ _ (fact50 branchAxiom1) (fact46 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))))
@[nolint unusedArguments]
theorem condition52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h99 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
  exact h99
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  have _h100 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := (condition52 branchAxiom1)
  propLogic4 _ _ (fact36 branchAxiom1) (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic28 _ _ _ (fact0 branchAxiom1) (fact53 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic30 _ _ (fact47 branchAxiom1) («conditional_rule.uniform-cone-sigma-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact0 branchAxiom1) (fact55 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic30 _ _ (fact37 branchAxiom1) («conditional_rule.uniform-cone-countably-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic28 _ _ _ (fact0 branchAxiom1) (fact57 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FrechetUrysohnSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact38 branchAxiom1) (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SequentialSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact59 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic42 _ _ _ (fact60 branchAxiom1) (fact37 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic30 _ _ (fact61 branchAxiom1) («conditional_rule.uniform-cone-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact0 branchAxiom1) (fact62 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic27 _ _ (fact36 branchAxiom1) («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact0 branchAxiom1) (fact64 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))
end conditionalProof11
open conditionalProof11 in
theorem conditionalWitness11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))) ∧ (¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))) ∧ (¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))) ∧ (¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))) ∧ (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))) ∧ (FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))) ∧ (LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1))))) ∧ (CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) ∧ (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.UniformCone (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))) :=
  ⟨(fact1 branchAxiom1), (fact2 branchAxiom1), (fact3 branchAxiom1), (fact4 branchAxiom1), (fact12 branchAxiom1), (fact14 branchAxiom1), (fact17 branchAxiom1), (fact20 branchAxiom1), (fact21 branchAxiom1), (fact24 branchAxiom1), (fact25 branchAxiom1), (fact28 branchAxiom1), (fact31 branchAxiom1), (fact33 branchAxiom1), (fact34 branchAxiom1), (fact35 branchAxiom1), (fact40 branchAxiom1), (fact44 branchAxiom1), (fact46 branchAxiom1), (fact50 branchAxiom1), (fact51 branchAxiom1), (fact54 branchAxiom1), (fact56 branchAxiom1), (fact58 branchAxiom1), (fact63 branchAxiom1), (fact65 branchAxiom1)⟩

namespace conditionalProof14
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic24 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic2 _ _ (fact0 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic3 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic3 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic3 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem condition7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinLine.Space branchAxiom1) := by
  have h16 : Nonempty (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
  exact h16
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  have _h17 : Nonempty (TopologyByExample.SuslinLine.Space branchAxiom1) := (condition7 branchAxiom1)
  propLogic0 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem condition11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h22 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h22
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasClosedPoint TopologyByExample.SineInsertionConstruction.Space :=
  have _h23 : Nonempty TopologyByExample.SineInsertionConstruction.Space := (condition11 branchAxiom1)
  propLogic0 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder := by exact ⟨inferInstance, inferInstance⟩
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := by
  first
  | infer_instance
  |
    have h27 : (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) → (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinLine.Space branchAxiom1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
    have h26 : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := propLogic4 (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (fact13 branchAxiom1) h27
    exact h26
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic5 _ _ _ (fact14 branchAxiom1) (fact15 branchAxiom1) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ (fact17 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact16 branchAxiom1) (fact18 branchAxiom1) («conditional_rule.wedge-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic7 _ _ _ (fact0 branchAxiom1) (fact19 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic5 _ _ _ (fact16 branchAxiom1) (fact15 branchAxiom1) (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ (fact22 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ _ (fact18 branchAxiom1) (fact23 branchAxiom1) (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic74 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact21 branchAxiom1) (fact24 branchAxiom1) («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic8 _ _ _ (fact0 branchAxiom1) (fact25 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 _ _ (fact27 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic4 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ (fact17 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic26 _ _ _ (fact22 branchAxiom1) (fact30 branchAxiom1) (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact29 branchAxiom1) (fact31 branchAxiom1) («conditional_rule.wedge-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic7 _ _ _ (fact0 branchAxiom1) (fact32 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ (fact17 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ (fact34 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic74 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact28 branchAxiom1) (fact35 branchAxiom1) («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic8 _ _ _ (fact0 branchAxiom1) (fact36 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact27 branchAxiom1) (fact34 branchAxiom1) («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic7 _ _ _ (fact0 branchAxiom1) (fact38 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic74 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact40 branchAxiom1) (fact41 branchAxiom1) («conditional_rule.wedge-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic8 _ _ _ (fact0 branchAxiom1) (fact42 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic3 _ _ (fact44 branchAxiom1) (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic18 _ _ _ (fact9 branchAxiom1) (fact45 branchAxiom1) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic75 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact46 branchAxiom1) («conditional_rule.wedge-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic10 _ _ _ (fact0 branchAxiom1) (fact47 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic75 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact49 branchAxiom1) («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic10 _ _ _ (fact0 branchAxiom1) (fact50 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic3 _ _ (fact49 branchAxiom1) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic75 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact52 branchAxiom1) («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic10 _ _ _ (fact0 branchAxiom1) (fact53 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic2 _ _ (fact0 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic16 _ _ (fact55 branchAxiom1) (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic3 _ _ (fact56 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic2 _ _ (fact0 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic34 _ _ _ (fact15 branchAxiom1) (fact27 branchAxiom1) (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ (fact60 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic74 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact59 branchAxiom1) (fact61 branchAxiom1) («conditional_rule.wedge-first-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic8 _ _ _ (fact0 branchAxiom1) (fact62 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic16 _ _ (fact64 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic76 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact65 branchAxiom1) («conditional_rule.wedge-second-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic10 _ _ _ (fact0 branchAxiom1) (fact66 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-second-countable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic76 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact64 branchAxiom1) («conditional_rule.wedge-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic10 _ _ _ (fact0 branchAxiom1) (fact68 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-separable» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 _ _ (fact70 branchAxiom1) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ (fact60 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact71 branchAxiom1) (fact72 branchAxiom1) («conditional_rule.wedge-lindelof» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic7 _ _ _ (fact0 branchAxiom1) (fact73 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-lindelof» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic31 _ _ _ (fact74 branchAxiom1) (fact69 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic77 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact76 branchAxiom1) («conditional_rule.wedge-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic12 _ _ _ (fact0 branchAxiom1) (fact77 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ (fact22 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact70 branchAxiom1) (fact79 branchAxiom1) («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic7 _ _ _ (fact0 branchAxiom1) (fact80 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-sigma-compact» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact71 branchAxiom1) (fact76 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic77 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact82 branchAxiom1) («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic12 _ _ _ (fact0 branchAxiom1) (fact83 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-countably-compact» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 _ _ (fact82 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic76 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact85 branchAxiom1) («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  propLogic10 _ _ _ (fact0 branchAxiom1) (fact86 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact8 branchAxiom1) (fact12 branchAxiom1) (fact15 branchAxiom1) (fact23 branchAxiom1) («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic7 _ _ _ (fact0 branchAxiom1) (fact88 branchAxiom1) («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))
end conditionalProof14
open conditionalProof14 in
theorem conditionalWitness14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (¬(SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))))) ∧ (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) :=
  ⟨(fact1 branchAxiom1), (fact2 branchAxiom1), (fact3 branchAxiom1), (fact4 branchAxiom1), (fact20 branchAxiom1), (fact26 branchAxiom1), (fact33 branchAxiom1), (fact37 branchAxiom1), (fact39 branchAxiom1), (fact43 branchAxiom1), (fact48 branchAxiom1), (fact51 branchAxiom1), (fact54 branchAxiom1), (fact56 branchAxiom1), (fact57 branchAxiom1), (fact58 branchAxiom1), (fact63 branchAxiom1), (fact67 branchAxiom1), (fact69 branchAxiom1), (fact74 branchAxiom1), (fact75 branchAxiom1), (fact78 branchAxiom1), (fact81 branchAxiom1), (fact84 branchAxiom1), (fact87 branchAxiom1), (fact89 branchAxiom1)⟩

namespace conditionalProof17
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h5 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h5
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h5
    exact (not_subsingleton X))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic44 _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem condition3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h7 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  exact h7
@[nolint unusedArguments]
theorem condition4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (WithTopology Bool ⊤) := by
  have h10 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h10
  have h9 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h10
    exact (inferInstance))
  exact h9
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h8 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h11 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic9 _ _ _ (fact2 branchAxiom1) («conditional_rule.product-t0» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic3 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h16 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h17 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic9 _ _ _ (fact6 branchAxiom1) («conditional_rule.product-t1» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable (WithTopology Bool ⊤) := inferInstance
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ (fact9 branchAxiom1) (fact1 branchAxiom1) (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic54 _ _ _ (fact8 branchAxiom1) (fact10 branchAxiom1) (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h26 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h27 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic9 _ _ _ (fact11 branchAxiom1) («conditional_rule.product-t2» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic3 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h32 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h33 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic9 _ _ _ (fact13 branchAxiom1) («conditional_rule.product-urysohn» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic5 _ _ _ (fact15 branchAxiom1) (fact16 branchAxiom1) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ (fact18 branchAxiom1) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)) :=
  propLogic5 _ _ _ (fact17 branchAxiom1) (fact20 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 _ _ (fact22 branchAxiom1) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)) :=
  propLogic5 _ _ _ (fact23 branchAxiom1) (fact19 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic4 _ _ (fact25 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)) :=
  have _h52 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic25 _ _ _ (fact0 branchAxiom1) (fact26 branchAxiom1) («conditional_rule.product-indiscrete-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)) :=
  have _h55 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic28 _ _ _ (fact0 branchAxiom1) (fact25 branchAxiom1) («conditional_rule.product-indiscrete-completely-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 _ _ (fact29 branchAxiom1) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 _ _ (fact30 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h62 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic49 _ _ (fact31 branchAxiom1) («conditional_rule.product-perfectly-normal-first-factor» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 _ _ (fact15 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic36 _ _ _ (fact33 branchAxiom1) (fact34 branchAxiom1) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.NyikosDowker.Space branchAxiom1), @OrderTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) _ o.toPreorder) := by
  have h72 : (∃ o : LinearOrder (TopologyByExample.NyikosDowker.Space branchAxiom1), @OrderTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) _ o.toPreorder) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-countably-metacompact» (X := X) (h1 := h1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
    | exact («conditional_rule.linearly-orderable-implies-countably-metacompact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h71 : ¬(∃ o : LinearOrder (TopologyByExample.NyikosDowker.Space branchAxiom1), @OrderTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) _ o.toPreorder) := propLogic3 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.NyikosDowker.Space branchAxiom1), @OrderTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) _ o.toPreorder) (fact29 branchAxiom1) h72
  exact h71
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic16 _ _ (fact36 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic19 _ _ _ (fact35 branchAxiom1) (fact37 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h75 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h76 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic14 _ _ _ (fact38 branchAxiom1) («conditional_rule.product-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 _ _ (fact22 branchAxiom1) (fun _ ↦ «conditional_rule.zero-dimensional-implies-abelian-fundamental-group» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 _ _ (fact22 branchAxiom1) (fun _ ↦ «conditional_rule.zero-dimensional-implies-trivial-first-homology» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.AsphericalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 _ _ (fact22 branchAxiom1) (fun _ ↦ «conditional_rule.zero-dimensional-implies-aspherical» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocalHomotopy.WeakContractible ((TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic13 _ _ _ (fact22 branchAxiom1) (fact29 branchAxiom1) (fun h1 _ ↦ «conditional_rule.weakly-contractible-zero-dimensional-implies-countably-metacompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (h1 := h1))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SimplyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic31 _ _ _ (fact42 branchAxiom1) (fact43 branchAxiom1) (fun _ _ ↦ «conditional_rule.simply-connected-aspherical-implies-weakly-contractible» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  have _h90 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  propLogic57 _ _ _ _ (fact40 branchAxiom1) (fact41 branchAxiom1) (fact44 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h92 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h93 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic14 _ _ _ (fact45 branchAxiom1) («conditional_rule.product-path-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic19 _ _ _ (fact22 branchAxiom1) (fact31 branchAxiom1) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h98 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h99 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic14 _ _ _ (fact47 branchAxiom1) («conditional_rule.product-locally-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyCountableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by exact TopologyByExample.NyikosDowker.locallyCountable branchAxiom1
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic42 _ _ _ (fact15 branchAxiom1) (fact49 branchAxiom1) (fun _ _ ↦ «conditional_rule.t2-locally-countable-implies-totally-path-disconnected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact50 branchAxiom1) (fact37 branchAxiom1) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h106 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h107 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic14 _ _ _ (fact51 branchAxiom1) («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic64 _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic44 _ _ _ (fact53 branchAxiom1) (fact54 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h116 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h117 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic9 _ _ _ (fact55 branchAxiom1) («conditional_rule.product-totally-disconnected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic3 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h122 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h123 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic9 _ _ _ (fact57 branchAxiom1) («conditional_rule.product-totally-separated» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)) :=
  propLogic5 _ _ _ (fact22 branchAxiom1) (fact18 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 _ _ (fact61 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)) :=
  propLogic5 _ _ _ (fact60 branchAxiom1) (fact62 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic17 _ _ _ _ (fact22 branchAxiom1) (fact34 branchAxiom1) (fact36 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h135 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic49 _ _ (fact64 branchAxiom1) («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ (fact61 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)) :=
  propLogic5 _ _ _ (fact66 branchAxiom1) (fact67 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-separable» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 _ _ (fact30 branchAxiom1) (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic18 _ _ _ (fact17 branchAxiom1) (fact69 branchAxiom1) (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h146 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic49 _ _ (fact70 branchAxiom1) («conditional_rule.product-lindelof-first-factor» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniquelyHomogeneousSpace (WithTopology Bool ⊤) := TopologyByExample.ForbiddenTriples.indiscrete_pair_uniquelyHomogeneous
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic68 _ _ _ _ (fact72 branchAxiom1) (fact73 branchAxiom1) (fact54 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h152 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h153 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic9 _ _ _ (fact74 branchAxiom1) («conditional_rule.product-metrizable» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.NyikosDowker.Space branchAxiom1) = Cardinal.continuum := by exact TopologyByExample.NyikosDowker.cardinal_space_continuum branchAxiom1
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CompactTests.KOmega false (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic45 _ _ _ (fact49 branchAxiom1) (fact76 branchAxiom1) (fun h1 _ ↦ «conditional_rule.k-omega-1-space-locally-countable-implies-not-cardinality-c» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (h1 := h1))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic16 _ _ (fact77 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h160 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h161 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic14 _ _ _ (fact78 branchAxiom1) («conditional_rule.product-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.MetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 _ _ (fact29 branchAxiom1) (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic13 _ _ _ (fact15 branchAxiom1) (fact80 branchAxiom1) (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h168 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h169 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic14 _ _ _ (fact81 branchAxiom1) («conditional_rule.product-sigma-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic16 _ _ (fact30 branchAxiom1) (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h174 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic49 _ _ (fact83 branchAxiom1) («conditional_rule.product-countably-compact-first-factor» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 _ _ (fact83 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  have _h179 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h180 : Nonempty (WithTopology Bool ⊤) := (condition4 branchAxiom1)
  propLogic14 _ _ _ (fact85 branchAxiom1) («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ (fact72 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)) :=
  propLogic5 _ _ _ (fact16 branchAxiom1) (fact87 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (WithTopology Bool ⊤)))
end conditionalProof17
open conditionalProof17 in
theorem conditionalWitness17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (¬(T0Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (¬(T1Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (¬(T2Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (¬(T25Space ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) ∧ (CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) ∧ (NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) ∧ (CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (¬(TotallyDisconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (¬(TotallySeparatedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) ∧ (FirstCountableTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) ∧ (¬(LindelofSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (¬(CompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤)))) ∧ (WeaklyLocallyCompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) × (WithTopology Bool ⊤))) :=
  ⟨(fact5 branchAxiom1), (fact7 branchAxiom1), (fact12 branchAxiom1), (fact14 branchAxiom1), (fact21 branchAxiom1), (fact24 branchAxiom1), (fact27 branchAxiom1), (fact28 branchAxiom1), (fact32 branchAxiom1), (fact39 branchAxiom1), (fact46 branchAxiom1), (fact48 branchAxiom1), (fact52 branchAxiom1), (fact56 branchAxiom1), (fact58 branchAxiom1), (fact59 branchAxiom1), (fact63 branchAxiom1), (fact65 branchAxiom1), (fact68 branchAxiom1), (fact71 branchAxiom1), (fact75 branchAxiom1), (fact79 branchAxiom1), (fact82 branchAxiom1), (fact84 branchAxiom1), (fact86 branchAxiom1), (fact88 branchAxiom1)⟩

namespace conditionalProof18
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h5 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h5
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h5
    exact (not_subsingleton X))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic44 _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem condition3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h8 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  exact h8
@[nolint unusedArguments]
theorem condition4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := by
  have h9 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  let : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := h9
  have h7 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := inferInstance
  exact h7
@[nolint unusedArguments]
theorem condition5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (WithTopology Bool ⊤) := by
  have h12 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h12
  have h11 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h12
    exact (inferInstance))
  exact h11
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T0Space (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h10 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := (condition4 branchAxiom1)
  have _h13 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic9 _ _ _ (fact2 branchAxiom1) («conditional_rule.product-t0» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic3 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T1Space (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h18 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := (condition4 branchAxiom1)
  have _h19 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic9 _ _ _ (fact7 branchAxiom1) («conditional_rule.product-t1» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable (WithTopology Bool ⊤) := inferInstance
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.InjectivelyPathConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ (fact10 branchAxiom1) (fact1 branchAxiom1) (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic54 _ _ _ (fact9 branchAxiom1) (fact11 branchAxiom1) (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h28 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := (condition4 branchAxiom1)
  have _h29 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic9 _ _ _ (fact12 branchAxiom1) («conditional_rule.product-t2» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic3 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h34 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := (condition4 branchAxiom1)
  have _h35 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic9 _ _ _ (fact14 branchAxiom1) («conditional_rule.product-urysohn» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic5 _ _ _ (fact16 branchAxiom1) (fact17 branchAxiom1) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace ℚ := inferInstance
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ℚ :=
  propLogic4 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) :=
  propLogic6 _ _ _ (fact18 branchAxiom1) (fact20 branchAxiom1) («conditional_rule.sum-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ (fact22 branchAxiom1) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ (fact23 branchAxiom1) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)) :=
  propLogic5 _ _ _ (fact21 branchAxiom1) (fact24 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 _ _ (fact26 branchAxiom1) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ℚ :=
  propLogic4 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) :=
  propLogic6 _ _ _ (fact27 branchAxiom1) (fact29 branchAxiom1) («conditional_rule.sum-completely-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)) :=
  propLogic5 _ _ _ (fact30 branchAxiom1) (fact23 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic4 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace ℚ :=
  propLogic4 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ℚ :=
  propLogic4 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ℚ :=
  propLogic5 _ _ _ (fact34 branchAxiom1) (fact35 branchAxiom1) (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) :=
  propLogic6 _ _ _ (fact33 branchAxiom1) (fact36 branchAxiom1) («conditional_rule.sum-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)) :=
  have _h70 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic25 _ _ _ (fact0 branchAxiom1) (fact37 branchAxiom1) («conditional_rule.product-indiscrete-normal» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace ℚ :=
  propLogic4 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ℚ :=
  propLogic0 _ _ (fact39 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) :=
  propLogic6 _ _ _ (fact32 branchAxiom1) (fact40 branchAxiom1) («conditional_rule.sum-completely-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)) :=
  have _h79 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic28 _ _ _ (fact0 branchAxiom1) (fact41 branchAxiom1) («conditional_rule.product-indiscrete-completely-normal» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 _ _ (fact43 branchAxiom1) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 _ _ (fact44 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) :=
  propLogic14 _ _ _ (fact45 branchAxiom1) («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h88 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic49 _ _ (fact46 branchAxiom1) («conditional_rule.product-perfectly-normal-first-factor» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem condition48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty ℚ := by
  have h93 : Nonempty ℚ := inferInstance
  exact h93
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) :=
  have _h92 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h94 : Nonempty ℚ := (condition48 branchAxiom1)
  propLogic11 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h96 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := (condition4 branchAxiom1)
  have _h97 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic14 _ _ _ (fact49 branchAxiom1) («conditional_rule.product-connected» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) :=
  have _h101 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition3 branchAxiom1)
  have _h102 : Nonempty ℚ := (condition48 branchAxiom1)
  propLogic11 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h104 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := (condition4 branchAxiom1)
  have _h105 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic14 _ _ _ (fact51 branchAxiom1) («conditional_rule.product-path-connected» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic19 _ _ _ (fact26 branchAxiom1) (fact45 branchAxiom1) (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) :=
  propLogic14 _ _ _ (fact53 branchAxiom1) («conditional_rule.sum-locally-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h112 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := (condition4 branchAxiom1)
  have _h113 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic14 _ _ _ (fact54 branchAxiom1) («conditional_rule.product-locally-connected» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyCountableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := by exact TopologyByExample.NyikosDowker.locallyCountable branchAxiom1
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic42 _ _ _ (fact16 branchAxiom1) (fact56 branchAxiom1) (fun _ _ ↦ «conditional_rule.t2-locally-countable-implies-totally-path-disconnected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.NyikosDowker.Space branchAxiom1), @OrderTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) _ o.toPreorder) := by
  have h122 : (∃ o : LinearOrder (TopologyByExample.NyikosDowker.Space branchAxiom1), @OrderTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) _ o.toPreorder) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-countably-metacompact» (X := X) (h1 := h1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
    | exact («conditional_rule.linearly-orderable-implies-countably-metacompact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h121 : ¬(∃ o : LinearOrder (TopologyByExample.NyikosDowker.Space branchAxiom1), @OrderTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) _ o.toPreorder) := propLogic3 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.NyikosDowker.Space branchAxiom1), @OrderTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) _ o.toPreorder) (fact43 branchAxiom1) h122
  exact h121
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic16 _ _ (fact58 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact57 branchAxiom1) (fact59 branchAxiom1) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) :=
  propLogic14 _ _ _ (fact60 branchAxiom1) («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h126 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := (condition4 branchAxiom1)
  have _h127 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic14 _ _ _ (fact61 branchAxiom1) («conditional_rule.product-locally-path-connected» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic64 _ _ _ (fact0 branchAxiom1) (fact1 branchAxiom1) (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic44 _ _ _ (fact63 branchAxiom1) (fact64 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallyDisconnectedSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h136 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := (condition4 branchAxiom1)
  have _h137 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic9 _ _ _ (fact65 branchAxiom1) («conditional_rule.product-totally-disconnected» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic3 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TotallySeparatedSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h142 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := (condition4 branchAxiom1)
  have _h143 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic9 _ _ _ (fact67 branchAxiom1) («conditional_rule.product-totally-separated» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable ℚ := inferInstance
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ℚ :=
  propLogic42 _ _ _ (fact69 branchAxiom1) (fact29 branchAxiom1) (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) :=
  propLogic6 _ _ _ (fact26 branchAxiom1) (fact70 branchAxiom1) («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)) :=
  propLogic5 _ _ _ (fact71 branchAxiom1) (fact22 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology ℚ :=
  propLogic0 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) :=
  propLogic6 _ _ _ (fact73 branchAxiom1) (fact74 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 _ _ (fact76 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)) :=
  propLogic5 _ _ _ (fact75 branchAxiom1) (fact77 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 _ _ (fact16 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic17 _ _ _ _ (fact26 branchAxiom1) (fact79 branchAxiom1) (fact58 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) :=
  propLogic14 _ _ _ (fact80 branchAxiom1) («conditional_rule.sum-second-countable» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h167 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic49 _ _ (fact81 branchAxiom1) («conditional_rule.product-second-countable-first-factor» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace ℚ :=
  propLogic4 _ _ (fact69 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) :=
  propLogic6 _ _ _ (fact83 branchAxiom1) (fact84 branchAxiom1) («conditional_rule.sum-separable» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ (fact76 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)) :=
  propLogic5 _ _ _ (fact85 branchAxiom1) (fact86 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-separable» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 _ _ (fact44 branchAxiom1) (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic18 _ _ _ (fact18 branchAxiom1) (fact88 branchAxiom1) (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) :=
  propLogic14 _ _ _ (fact89 branchAxiom1) («conditional_rule.sum-lindelof» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h184 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic49 _ _ (fact90 branchAxiom1) («conditional_rule.product-lindelof-first-factor» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniquelyHomogeneousSpace (WithTopology Bool ⊤) := TopologyByExample.ForbiddenTriples.indiscrete_pair_uniquelyHomogeneous
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic68 _ _ _ _ (fact92 branchAxiom1) (fact93 branchAxiom1) (fact64 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h190 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := (condition4 branchAxiom1)
  have _h191 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic9 _ _ _ (fact94 branchAxiom1) («conditional_rule.product-metrizable» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.NyikosDowker.Space branchAxiom1) = Cardinal.continuum := by exact TopologyByExample.NyikosDowker.cardinal_space_continuum branchAxiom1
@[nolint unusedArguments]
theorem fact97 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CompactTests.KOmega false (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic45 _ _ _ (fact56 branchAxiom1) (fact96 branchAxiom1) (fun h1 _ ↦ «conditional_rule.k-omega-1-space-locally-countable-implies-not-cardinality-c» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (h1 := h1))
@[nolint unusedArguments]
theorem fact98 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic16 _ _ (fact97 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-k-omega-1-space» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact99 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) :=
  propLogic14 _ _ _ (fact98 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact100 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h200 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := (condition4 branchAxiom1)
  have _h201 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic14 _ _ _ (fact99 branchAxiom1) («conditional_rule.product-compact» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact101 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.MetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 _ _ (fact43 branchAxiom1) (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact102 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic13 _ _ _ (fact16 branchAxiom1) (fact101 branchAxiom1) (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact103 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) :=
  propLogic14 _ _ _ (fact102 branchAxiom1) («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact104 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h210 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := (condition4 branchAxiom1)
  have _h211 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic14 _ _ _ (fact103 branchAxiom1) («conditional_rule.product-sigma-compact» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact105 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic16 _ _ (fact44 branchAxiom1) (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact106 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) :=
  propLogic14 _ _ _ (fact105 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact107 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h218 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic49 _ _ (fact106 branchAxiom1) («conditional_rule.product-countably-compact-first-factor» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact108 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 _ _ (fact105 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact109 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) :=
  propLogic14 _ _ _ (fact108 branchAxiom1) («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact110 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h225 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := (condition4 branchAxiom1)
  have _h226 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic14 _ _ _ (fact109 branchAxiom1) («conditional_rule.product-sequentially-compact» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
@[nolint unusedArguments]
theorem fact111 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
@[nolint unusedArguments]
theorem fact112 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) :=
  propLogic9 _ _ _ (fact111 branchAxiom1) («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)) (Y := (ℚ)))
@[nolint unusedArguments]
theorem fact113 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) :=
  have _h231 : Nonempty ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) := (condition4 branchAxiom1)
  have _h232 : Nonempty (WithTopology Bool ⊤) := (condition5 branchAxiom1)
  propLogic14 _ _ _ (fact112 branchAxiom1) («conditional_rule.product-weakly-locally-compact» (X := ((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ))) (Y := (WithTopology Bool ⊤)))
end conditionalProof18
open conditionalProof18 in
theorem conditionalWitness18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (¬(T0Space (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (¬(T1Space (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (¬(T2Space (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (¬(T25Space (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (RegularSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) ∧ (CompletelyRegularSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) ∧ (NormalSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) ∧ (CompletelyNormalSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) ∧ (¬(PerfectlyNormalSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (¬(LocallyConnectedSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (¬(LocallyPathConnectedSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (¬(TotallyDisconnectedSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (¬(TotallySeparatedSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (ZeroDimensionalSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) ∧ (FirstCountableTopology (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) ∧ (¬(SecondCountableTopology (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (TopologicalSpace.SeparableSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤))) ∧ (¬(LindelofSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (¬(CompactSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (¬(SigmaCompactSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (¬(CountablyCompactSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (¬(SeqCompactSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) ∧ (¬(WeaklyLocallyCompactSpace (((TopologyByExample.NyikosDowker.Space branchAxiom1) ⊕ (ℚ)) × (WithTopology Bool ⊤)))) :=
  ⟨(fact6 branchAxiom1), (fact8 branchAxiom1), (fact13 branchAxiom1), (fact15 branchAxiom1), (fact25 branchAxiom1), (fact31 branchAxiom1), (fact38 branchAxiom1), (fact42 branchAxiom1), (fact47 branchAxiom1), (fact50 branchAxiom1), (fact52 branchAxiom1), (fact55 branchAxiom1), (fact62 branchAxiom1), (fact66 branchAxiom1), (fact68 branchAxiom1), (fact72 branchAxiom1), (fact78 branchAxiom1), (fact82 branchAxiom1), (fact87 branchAxiom1), (fact91 branchAxiom1), (fact95 branchAxiom1), (fact100 branchAxiom1), (fact104 branchAxiom1), (fact107 branchAxiom1), (fact110 branchAxiom1), (fact113 branchAxiom1)⟩

namespace conditionalProof26
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.ErdosSpace :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.ErdosSpace :=
  propLogic0 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space TopologyByExample.ErdosSpace :=
  propLogic0 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic4 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T0Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ (fact3 branchAxiom1) (fact5 branchAxiom1) («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 _ _ (fact7 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ (fact2 branchAxiom1) (fact8 branchAxiom1) («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ (fact1 branchAxiom1) (fact7 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space TopologyByExample.ErdosSpace :=
  propLogic4 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic5 _ _ _ (fact7 branchAxiom1) (fact13 branchAxiom1) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic42 _ _ _ (fact5 branchAxiom1) (fact14 branchAxiom1) (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ (fact12 branchAxiom1) (fact15 branchAxiom1) («conditional_rule.sum-urysohn» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace TopologyByExample.ErdosSpace :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ (fact17 branchAxiom1) (fact14 branchAxiom1) («conditional_rule.sum-regular» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ErdosSpace := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace TopologyByExample.ErdosSpace :=
  propLogic4 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic0 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ (fact20 branchAxiom1) (fact22 branchAxiom1) («conditional_rule.sum-completely-regular» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace TopologyByExample.ErdosSpace :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace TopologyByExample.ErdosSpace :=
  propLogic5 _ _ _ (fact24 branchAxiom1) (fact1 branchAxiom1) (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic4 _ _ (fact26 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : NormalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ (fact25 branchAxiom1) (fact27 branchAxiom1) («conditional_rule.sum-normal» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : PerfectlyNormalSpace TopologyByExample.ErdosSpace :=
  propLogic4 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ (fact29 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ (fact30 branchAxiom1) (fact26 branchAxiom1) («conditional_rule.sum-completely-normal» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic9 _ _ _ (fact34 branchAxiom1) («conditional_rule.sum-perfectly-normal» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem condition36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty TopologyByExample.ErdosSpace := by
  have h56 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h56
@[nolint unusedArguments]
theorem condition37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := by
  have h58 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
  exact h58
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  have _h57 : Nonempty TopologyByExample.ErdosSpace := (condition36 branchAxiom1)
  have _h59 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition37 branchAxiom1)
  propLogic11 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  have _h62 : Nonempty TopologyByExample.ErdosSpace := (condition36 branchAxiom1)
  have _h63 : Nonempty (TopologyByExample.NyikosDowker.Space branchAxiom1) := (condition37 branchAxiom1)
  propLogic11 _ («conditional_rule.sum-not-path-connected» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ (fact11 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology TopologyByExample.ErdosSpace) :=
  propLogic16 _ _ (fact41 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic13 _ _ _ (fact40 branchAxiom1) (fact42 branchAxiom1) (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyConnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic14 _ _ _ (fact43 branchAxiom1) («conditional_rule.sum-locally-connected» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_compactOpenHomeoGroup
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.ErdosSpace)) :=
  propLogic13 _ _ _ (fact11 branchAxiom1) (fact45 branchAxiom1) (fun h1 _ ↦ «conditional_rule.open-path-components-totally-separated-implies-compact-open-homeo-group» (X := (TopologyByExample.ErdosSpace)) (h1 := h1))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic16 _ _ (fact46 branchAxiom1) (fun _ ↦ «conditional_rule.locally-path-connected-implies-open-path-components» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyPathConnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic14 _ _ _ (fact47 branchAxiom1) («conditional_rule.sum-locally-path-connected» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic36 _ _ _ (fact4 branchAxiom1) (fact8 branchAxiom1) (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ (fact40 branchAxiom1) (fact49 branchAxiom1) («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) :=
  propLogic46 _ _ _ (fact21 branchAxiom1) (fact5 branchAxiom1) (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ (fact11 branchAxiom1) (fact51 branchAxiom1) («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic14 _ _ _ (fact41 branchAxiom1) («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology TopologyByExample.ErdosSpace := inferInstance
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology TopologyByExample.ErdosSpace :=
  propLogic0 _ _ (fact54 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ (fact55 branchAxiom1) (fact56 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∃ o : LinearOrder (TopologyByExample.NyikosDowker.Space branchAxiom1), @OrderTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) _ o.toPreorder) := by
  have h96 : (∃ o : LinearOrder (TopologyByExample.NyikosDowker.Space branchAxiom1), @OrderTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) _ o.toPreorder) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) := by
    clear * -
    let X : Type _ := TopologyByExample.NyikosDowker.Space branchAxiom1
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-countably-metacompact» (X := X) (h1 := h1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
    | exact («conditional_rule.linearly-orderable-implies-countably-metacompact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1))
  have h95 : ¬(∃ o : LinearOrder (TopologyByExample.NyikosDowker.Space branchAxiom1), @OrderTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) _ o.toPreorder) := propLogic3 (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) (∃ o : LinearOrder (TopologyByExample.NyikosDowker.Space branchAxiom1), @OrderTopology (TopologyByExample.NyikosDowker.Space branchAxiom1) _ o.toPreorder) (fact32 branchAxiom1) h96
  exact h95
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic17 _ _ _ _ (fact21 branchAxiom1) (fact8 branchAxiom1) (fact58 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic9 _ _ _ (fact59 branchAxiom1) («conditional_rule.sum-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace TopologyByExample.ErdosSpace :=
  propLogic4 _ _ (fact54 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic6 _ _ _ (fact61 branchAxiom1) (fact62 branchAxiom1) («conditional_rule.sum-separable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ParacompactSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 _ _ (fact33 branchAxiom1) (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic18 _ _ _ (fact14 branchAxiom1) (fact64 branchAxiom1) (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic9 _ _ _ (fact65 branchAxiom1) («conditional_rule.sum-lindelof» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.MonotonicallyNormalSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic3 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.monotonically-normal-implies-countably-metacompact» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.NyikosDowker.Space branchAxiom1)) :=
  propLogic16 _ _ (fact67 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-monotonically-normal» (X := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic9 _ _ _ (fact68 branchAxiom1) («conditional_rule.sum-metrizable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_sigmaCompactSpace
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace TopologyByExample.ErdosSpace) :=
  propLogic16 _ _ (fact70 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic14 _ _ _ (fact71 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SigmaCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic14 _ _ _ (fact70 branchAxiom1) («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LindelofSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ (fact54 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic15 _ _ _ (fact74 branchAxiom1) (fact71 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic14 _ _ _ (fact75 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic22 _ _ _ (fact0 branchAxiom1) (fact71 branchAxiom1) (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SeqCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic14 _ _ _ (fact77 branchAxiom1) («conditional_rule.sum-sequentially-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic44 _ _ _ (fact74 branchAxiom1) (fact70 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(WeaklyLocallyCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) :=
  propLogic14 _ _ _ (fact79 branchAxiom1) («conditional_rule.sum-weakly-locally-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NyikosDowker.Space branchAxiom1)))
end conditionalProof26
open conditionalProof26 in
theorem conditionalWitness26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T0Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T1Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T2Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (T25Space ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (RegularSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompletelyRegularSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (NormalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (CompletelyNormalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(PerfectlyNormalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologyByExample.PathPreconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyConnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(LocallyPathConnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (TotallyDisconnectedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (TotallySeparatedSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (TopologicalSpace.SeparableSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1))) ∧ (¬(LindelofSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(SigmaCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(SeqCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) ∧ (¬(WeaklyLocallyCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (TopologyByExample.NyikosDowker.Space branchAxiom1)))) :=
  ⟨(fact6 branchAxiom1), (fact9 branchAxiom1), (fact10 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact23 branchAxiom1), (fact28 branchAxiom1), (fact31 branchAxiom1), (fact35 branchAxiom1), (fact38 branchAxiom1), (fact39 branchAxiom1), (fact44 branchAxiom1), (fact48 branchAxiom1), (fact50 branchAxiom1), (fact52 branchAxiom1), (fact53 branchAxiom1), (fact57 branchAxiom1), (fact60 branchAxiom1), (fact63 branchAxiom1), (fact66 branchAxiom1), (fact69 branchAxiom1), (fact72 branchAxiom1), (fact73 branchAxiom1), (fact76 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1)⟩

namespace conditionalProof46
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space ℕ :=
  propLogic4 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)) :=
  propLogic5 _ _ _ (fact2 branchAxiom1) (fact5 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  propLogic27 _ _ (fact6 branchAxiom1) («conditional_rule.uniform-cone-t0» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.StronglyTwoHomogeneousSpace ℕ :=
  propLogic4 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.VanDouwenDSpace (ℕ) :=
  propLogic4 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-van-douwen-d-space» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space ℕ :=
  propLogic26 _ _ _ (fact8 branchAxiom1) (fact9 branchAxiom1) (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-van-douwen-d-space-implies-t1» (X := (ℕ)) (h2 := h2))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)) :=
  propLogic5 _ _ _ (fact1 branchAxiom1) (fact10 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  propLogic27 _ _ (fact11 branchAxiom1) («conditional_rule.uniform-cone-t1» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 _ _ (fact13 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : R0Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact13 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic5 _ _ _ (fact15 branchAxiom1) (fact16 branchAxiom1) (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact18 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.RealcompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic58 _ _ _ _ (fact17 branchAxiom1) (fact2 branchAxiom1) (fact20 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.realcompact-implies-hausdorff» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space ℕ :=
  propLogic4 _ _ (fact23 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)) :=
  propLogic5 _ _ _ (fact22 branchAxiom1) (fact24 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  propLogic4 _ _ (fact25 branchAxiom1) (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic26 _ _ _ (fact17 branchAxiom1) (fact2 branchAxiom1) (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact27 branchAxiom1) (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace ℕ :=
  propLogic4 _ _ (fact29 branchAxiom1) (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace ℕ :=
  propLogic4 _ _ (fact30 branchAxiom1) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space ℕ :=
  propLogic42 _ _ _ (fact5 branchAxiom1) (fact31 branchAxiom1) (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)) :=
  propLogic5 _ _ _ (fact28 branchAxiom1) (fact32 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  propLogic27 _ _ (fact33 branchAxiom1) («conditional_rule.uniform-cone-urysohn» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact17 branchAxiom1) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)) :=
  propLogic5 _ _ _ (fact35 branchAxiom1) (fact31 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  propLogic4 _ _ (fact36 branchAxiom1) (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)) :=
  propLogic5 _ _ _ (fact17 branchAxiom1) (fact30 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  propLogic27 _ _ (fact38 branchAxiom1) («conditional_rule.uniform-cone-completely-regular» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem condition40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty ℕ := by
  have h75 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h75
  have h74 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h75
    exact (inferInstance))
  exact h74
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)) :=
  have _h76 : Nonempty ℕ := (condition40 branchAxiom1)
  propLogic25 _ _ _ (fact3 branchAxiom1) (fact15 branchAxiom1) («conditional_rule.product-with-discrete-second-factor-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyParacompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic0 _ _ (fact13 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.CountablyParacompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)) :=
  have _h81 : Nonempty ℕ := (condition40 branchAxiom1)
  propLogic28 _ _ _ (fact3 branchAxiom1) (fact42 branchAxiom1) («conditional_rule.product-with-discrete-second-factor-countably-paracompact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  propLogic29 _ _ _ (fact41 branchAxiom1) (fact43 branchAxiom1) («conditional_rule.uniform-cone-normal-countably-paracompact» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)) :=
  have _h87 : Nonempty ℕ := (condition40 branchAxiom1)
  propLogic25 _ _ _ (fact3 branchAxiom1) (fact13 branchAxiom1) («conditional_rule.product-with-discrete-second-factor-perfectly-normal» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  propLogic30 _ _ (fact45 branchAxiom1) («conditional_rule.uniform-cone-perfectly-normal» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  propLogic0 _ _ (fact46 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  propLogic24 _ («conditional_rule.uniform-cone-path-connected» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  propLogic0 _ _ (fact48 branchAxiom1) (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem condition51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := by
  have h97 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := inferInstance
  exact h97
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  have _h98 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := (condition51 branchAxiom1)
  have _h99 : Nonempty ℕ := (condition40 branchAxiom1)
  propLogic14 _ _ _ (fact50 branchAxiom1) («conditional_rule.product-locally-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) :=
  propLogic32 _ _ (fact52 branchAxiom1) («conditional_rule.uniform-cone-locally-connected-reflection» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic3 _ _ (fact50 branchAxiom1) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  have _h106 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := (condition51 branchAxiom1)
  have _h107 : Nonempty ℕ := (condition40 branchAxiom1)
  propLogic14 _ _ _ (fact54 branchAxiom1) («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) :=
  propLogic32 _ _ (fact55 branchAxiom1) («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Countable ℕ :=
  have h115 : Countable ℕ := inferInstance
  let : Countable ℕ := h115
  (by
    let X := ℕ
    let h_countable := h115
    exact (inferInstance))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace ℕ :=
  propLogic4 _ _ (fact57 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)) :=
  propLogic5 _ _ _ (fact19 branchAxiom1) (fact58 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  propLogic30 _ _ (fact59 branchAxiom1) («conditional_rule.uniform-cone-sigma-compact» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem condition61 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)) := by
  have h121 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := (condition51 branchAxiom1)
  let : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := h121
  have h122 : Nonempty ℕ := (condition40 branchAxiom1)
  let : Nonempty ℕ := h122
  have h120 : Nonempty ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)) := inferInstance
  exact h120
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) :=
  have _h123 : Nonempty ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)) := (condition61 branchAxiom1)
  propLogic11 _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) :=
  propLogic71 _ _ _ _ _ (fact44 branchAxiom1) (fact26 branchAxiom1) (fact60 branchAxiom1) (fact62 branchAxiom1) (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) :=
  propLogic3 _ _ (fact63 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CountablyCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic4 _ _ (fact18 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) :=
  propLogic26 _ _ _ (fact65 branchAxiom1) (fact13 branchAxiom1) (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SecondCountableTopology ℕ :=
  propLogic4 _ _ (fact67 branchAxiom1) (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology ℕ :=
  propLogic0 _ _ (fact68 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)) :=
  propLogic5 _ _ _ (fact66 branchAxiom1) (fact69 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  propLogic30 _ _ (fact70 branchAxiom1) («conditional_rule.uniform-cone-first-countable» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := TopologyByExample.SuslinCantorCone.Conditional.not_separableSpace
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic16 _ _ (fact72 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  have _h144 : Nonempty ℕ := (condition40 branchAxiom1)
  propLogic49 _ _ (fact73 branchAxiom1) («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) :=
  propLogic32 _ _ (fact74 branchAxiom1) («conditional_rule.uniform-cone-second-countable-reflection» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  have _h149 : Nonempty ℕ := (condition40 branchAxiom1)
  propLogic49 _ _ (fact72 branchAxiom1) («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) :=
  propLogic35 _ _ (fact76 branchAxiom1) («conditional_rule.uniform-cone-separable» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace ℕ :=
  propLogic4 _ _ (fact57 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)) :=
  propLogic60 _ _ _ _ _ (fact18 branchAxiom1) (fact78 branchAxiom1) («conditional_rule.product-lindelof-compact-factor» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  propLogic30 _ _ (fact79 branchAxiom1) («conditional_rule.uniform-cone-lindelof» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) := by exact TopologyByExample.CompactHausdorff.suslinCantorCone_not_corsonCompact branchAxiom1
@[nolint unusedArguments]
theorem fact82 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EberleinCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic3 _ _ (fact81 branchAxiom1) (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact83 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) :=
  propLogic44 _ _ _ (fact18 branchAxiom1) (fact82 branchAxiom1) (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-eberlein-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact84 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  have _h164 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := (condition51 branchAxiom1)
  have _h165 : Nonempty ℕ := (condition40 branchAxiom1)
  propLogic14 _ _ _ (fact83 branchAxiom1) («conditional_rule.product-metrizable» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact85 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) :=
  propLogic32 _ _ (fact84 branchAxiom1) («conditional_rule.uniform-cone-metrizable-reflection» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact86 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Finite ℕ) :=
  have h172 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h172
  (by
    let X := ℕ
    let h_infinite := h172
    exact (Infinite.not_finite))
@[nolint unusedArguments]
theorem fact87 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace ℕ) :=
  propLogic20 _ _ _ (fact3 branchAxiom1) (fact86 branchAxiom1) (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact88 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  have _h174 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := (condition51 branchAxiom1)
  have _h175 : Nonempty ℕ := (condition40 branchAxiom1)
  propLogic9 _ _ _ (fact87 branchAxiom1) («conditional_rule.product-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact89 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) :=
  propLogic32 _ _ (fact88 branchAxiom1) («conditional_rule.uniform-cone-compact-reflection» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact90 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace ℕ) :=
  propLogic15 _ _ _ (fact78 branchAxiom1) (fact87 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact91 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  have _h182 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := (condition51 branchAxiom1)
  propLogic49 _ _ (fact90 branchAxiom1) («conditional_rule.product-countably-compact-second-factor» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact92 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) :=
  propLogic35 _ _ (fact91 branchAxiom1) («conditional_rule.uniform-cone-countably-compact» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact93 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace ℕ) :=
  propLogic22 _ _ _ (fact23 branchAxiom1) (fact87 branchAxiom1) (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (ℕ)))
@[nolint unusedArguments]
theorem fact94 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))) :=
  have _h189 : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) := (condition51 branchAxiom1)
  have _h190 : Nonempty ℕ := (condition40 branchAxiom1)
  propLogic9 _ _ _ (fact93 branchAxiom1) («conditional_rule.product-sequentially-compact» (X := (TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1)) (Y := (ℕ)))
@[nolint unusedArguments]
theorem fact95 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) :=
  propLogic35 _ _ (fact94 branchAxiom1) («conditional_rule.uniform-cone-sequentially-compact» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
@[nolint unusedArguments]
theorem fact96 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) :=
  propLogic40 _ _ (fact88 branchAxiom1) («conditional_rule.uniform-cone-weakly-locally-compact» (X := ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))
end conditionalProof46
open conditionalProof46 in
theorem conditionalWitness46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (T0Space (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) ∧ (T1Space (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) ∧ (T2Space (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) ∧ (T25Space (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) ∧ (RegularSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) ∧ (CompletelyRegularSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) ∧ (NormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) ∧ (CompletelyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) ∧ (PerfectlyNormalSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) ∧ (PreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) ∧ (TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))) ∧ (LindelofSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))) ∧ (SigmaCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ)))) ∧ (¬(CountablyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))) ∧ (¬(SeqCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))) ∧ (¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone ((TopologyByExample.SuslinCantorCone.ConditionalSpace branchAxiom1) × (ℕ))))) :=
  ⟨(fact7 branchAxiom1), (fact12 branchAxiom1), (fact26 branchAxiom1), (fact34 branchAxiom1), (fact37 branchAxiom1), (fact39 branchAxiom1), (fact44 branchAxiom1), (fact47 branchAxiom1), (fact46 branchAxiom1), (fact49 branchAxiom1), (fact48 branchAxiom1), (fact53 branchAxiom1), (fact56 branchAxiom1), (fact63 branchAxiom1), (fact64 branchAxiom1), (fact62 branchAxiom1), (fact71 branchAxiom1), (fact75 branchAxiom1), (fact77 branchAxiom1), (fact80 branchAxiom1), (fact85 branchAxiom1), (fact89 branchAxiom1), (fact60 branchAxiom1), (fact92 branchAxiom1), (fact95 branchAxiom1), (fact96 branchAxiom1)⟩

namespace conditionalProof50
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem condition2 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinLine.Space branchAxiom1) := by
  have h5 : Nonempty (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
  exact h5
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasClosedPoint (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  have _h6 : Nonempty (TopologyByExample.SuslinLine.Space branchAxiom1) := (condition2 branchAxiom1)
  propLogic0 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem condition6 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h11 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h11
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.HasClosedPoint TopologyByExample.SineInsertionConstruction.Space :=
  have _h12 : Nonempty TopologyByExample.SineInsertionConstruction.Space := (condition6 branchAxiom1)
  propLogic0 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact8 branchAxiom1) (fact9 branchAxiom1) («conditional_rule.wedge-t0» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact1 branchAxiom1) (fact5 branchAxiom1) («conditional_rule.wedge-t1» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder := by exact ⟨inferInstance, inferInstance⟩
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := by
  first
  | infer_instance
  |
    have h23 : (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) → (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) := by
      clear * -
      let X : Type _ := TopologyByExample.SuslinLine.Space branchAxiom1
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1))
    have h22 : T2Space (TopologyByExample.SuslinLine.Space branchAxiom1) := propLogic4 (∃ o : LinearOrder (TopologyByExample.SuslinLine.Space branchAxiom1), @OrderTopology (TopologyByExample.SuslinLine.Space branchAxiom1) _ o.toPreorder) (T2Space (TopologyByExample.SuslinLine.Space branchAxiom1)) (fact12 branchAxiom1) h23
    exact h22
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact13 branchAxiom1) (fact15 branchAxiom1) («conditional_rule.wedge-t2» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic5 _ _ _ (fact13 branchAxiom1) (fact17 branchAxiom1) (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic42 _ _ _ (fact8 branchAxiom1) (fact18 branchAxiom1) (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.SubmetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ (fact20 branchAxiom1) (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact19 branchAxiom1) (fact22 branchAxiom1) («conditional_rule.wedge-urysohn» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact18 branchAxiom1) (fact24 branchAxiom1) («conditional_rule.wedge-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic5 _ _ _ (fact18 branchAxiom1) (fact17 branchAxiom1) (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ (fact27 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ _ (fact24 branchAxiom1) (fact28 branchAxiom1) (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic74 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact26 branchAxiom1) (fact29 branchAxiom1) («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 _ _ (fact31 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic4 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic26 _ _ _ (fact27 branchAxiom1) (fact15 branchAxiom1) (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact33 branchAxiom1) (fact34 branchAxiom1) («conditional_rule.wedge-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ (fact14 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ (fact36 branchAxiom1) (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic74 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact32 branchAxiom1) (fact37 branchAxiom1) («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact31 branchAxiom1) (fact36 branchAxiom1) («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic74 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact40 branchAxiom1) (fact41 branchAxiom1) («conditional_rule.wedge-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic3 _ _ (fact43 branchAxiom1) (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic18 _ _ _ (fact4 branchAxiom1) (fact44 branchAxiom1) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic75 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact45 branchAxiom1) («conditional_rule.wedge-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic75 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact47 branchAxiom1) («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic3 _ _ (fact47 branchAxiom1) (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic75 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact49 branchAxiom1) («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic16 _ _ (fact47 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic44 _ _ _ (fact41 branchAxiom1) (fact51 branchAxiom1) (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic75 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact52 branchAxiom1) («conditional_rule.wedge-totally-disconnected» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic3 _ _ (fact52 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic75 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact54 branchAxiom1) («conditional_rule.wedge-totally-separated» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic78 _ _ _ _ (fact56 branchAxiom1) (fact5 branchAxiom1) (fact57 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic75 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact58 branchAxiom1) («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic34 _ _ _ (fact17 branchAxiom1) (fact31 branchAxiom1) (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ (fact56 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic74 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact60 branchAxiom1) (fact61 branchAxiom1) («conditional_rule.wedge-first-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_separableSpace branchAxiom1
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic16 _ _ (fact63 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic76 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact64 branchAxiom1) («conditional_rule.wedge-second-countable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic76 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact63 branchAxiom1) («conditional_rule.wedge-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact67 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1) := inferInstance
@[nolint unusedArguments]
theorem fact68 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.SuslinLine.Space branchAxiom1) :=
  propLogic0 _ _ (fact67 branchAxiom1) (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact69 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ (fact56 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact70 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact68 branchAxiom1) (fact69 branchAxiom1) («conditional_rule.wedge-lindelof» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact71 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic31 _ _ _ (fact68 branchAxiom1) (fact63 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact72 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic76 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact71 branchAxiom1) («conditional_rule.wedge-metrizable» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact73 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) := by exact TopologyByExample.SuslinLine.not_compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact74 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic77 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact73 branchAxiom1) («conditional_rule.wedge-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact75 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ (fact27 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact76 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact67 branchAxiom1) (fact75 branchAxiom1) («conditional_rule.wedge-sigma-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact77 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic15 _ _ _ (fact68 branchAxiom1) (fact73 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact78 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic77 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact77 branchAxiom1) («conditional_rule.wedge-countably-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact79 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace (TopologyByExample.SuslinLine.Space branchAxiom1)) :=
  propLogic3 _ _ (fact77 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact80 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  propLogic76 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact79 branchAxiom1) («conditional_rule.wedge-sequentially-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
@[nolint unusedArguments]
theorem fact81 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)) :=
  propLogic73 _ _ _ _ _ (fact3 branchAxiom1) (fact7 branchAxiom1) (fact17 branchAxiom1) (fact28 branchAxiom1) («conditional_rule.wedge-weakly-locally-compact» (X := (TopologyByExample.SuslinLine.Space branchAxiom1)) (Y := (TopologyByExample.SineInsertionConstruction.Space)))
end conditionalProof50
open conditionalProof50 in
theorem conditionalWitness50 (branchAxiom1 : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : (T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TotallySeparatedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (LindelofSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (SigmaCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) ∧ (¬(CountablyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (¬(SeqCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space)))) ∧ (WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.SuslinLine.Space branchAxiom1) (TopologyByExample.SineInsertionConstruction.Space))) :=
  ⟨(fact10 branchAxiom1), (fact11 branchAxiom1), (fact16 branchAxiom1), (fact23 branchAxiom1), (fact25 branchAxiom1), (fact30 branchAxiom1), (fact35 branchAxiom1), (fact38 branchAxiom1), (fact39 branchAxiom1), (fact42 branchAxiom1), (fact46 branchAxiom1), (fact48 branchAxiom1), (fact50 branchAxiom1), (fact53 branchAxiom1), (fact55 branchAxiom1), (fact59 branchAxiom1), (fact62 branchAxiom1), (fact65 branchAxiom1), (fact66 branchAxiom1), (fact70 branchAxiom1), (fact72 branchAxiom1), (fact74 branchAxiom1), (fact76 branchAxiom1), (fact78 branchAxiom1), (fact80 branchAxiom1), (fact81 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalOtherProperties06
