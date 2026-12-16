/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public meta import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Generated.SliceCheckConditionalWeakSeparationCore
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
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
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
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
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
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
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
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
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.PairVectors
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Conditional witness shard 00 for `weak-separation`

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

namespace TopologyByExample.Generated.SliceCheckConditionalWeakSeparation00
open TopologyByExample.Generated.SliceCheckConditionalWeakSeparationCore

namespace conditionalProof4
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space ℝ :=
  propLogic0 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ℝ :=
  propLogic1 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (ℝ × ℝ) :=
  propLogic2 _ _ (fact2 branchAxiom1) (fact2 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coSequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic0 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic1 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic3 _ _ _ (fact3 branchAxiom1) (fact6 branchAxiom1) («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace ℝ :=
  propLogic1 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ℝ :=
  propLogic0 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ) :=
  propLogic2 _ _ (fact9 branchAxiom1) (fact9 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-unique-sequential-limits.forward» (X := (ℝ)) (Y := (ℝ)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic0 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic3 _ _ _ (fact10 branchAxiom1) (fact11 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) := TopologyByExample.PuncturedFedorchuk.coNot_kcSpace branchAxiom1
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic4 _ _ _ (fact13 branchAxiom1) («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic5 _ _ (fact13 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic4 _ _ _ (fact15 branchAxiom1) («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic5 _ _ (fact13 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic4 _ _ _ (fact17 branchAxiom1) («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
@[nolint unusedArguments]
theorem condition20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty ℝ := by
  have h35 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h35
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h36 : Nonempty ℝ := (condition20 branchAxiom1)
  have _h37 : Nonempty ℝ := (condition20 branchAxiom1)
  propLogic6 _ _ (fact19 branchAxiom1) («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic7 _ _ _ (fact21 branchAxiom1) («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.RealcompactSpace ℝ := inferInstance
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic8 _ _ _ (fact23 branchAxiom1) (fact19 branchAxiom1) (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace ℝ) :=
  propLogic9 _ _ (fact24 branchAxiom1) (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace (ℝ × ℝ)) :=
  have _h46 : Nonempty ℝ := (condition20 branchAxiom1)
  propLogic10 _ _ (fact25 branchAxiom1) («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (ℝ)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic7 _ _ _ (fact26 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SigmaCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic0 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) := TopologyByExample.PuncturedFedorchuk.coNot_hasCountableDispersionSet branchAxiom1
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic9 _ _ (fact30 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic11 _ _ _ (fact29 branchAxiom1) (fact31 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic4 _ _ _ (fact32 branchAxiom1) («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocalModels.Charts ℝ ℝ := TopologyByExample.LocalModels.line
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocalModels.Charts ℝ (Set.Ici (0 : ℝ)) :=
  propLogic1 _ _ (fact34 branchAxiom1) (fun h1 ↦ «conditional_rule.locally-one-euclidean-implies-locally-half-line» (X := (ℝ)) (h1 := h1))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace ℝ :=
  propLogic1 _ _ (fact35 branchAxiom1) (fun h1 ↦ «conditional_rule.locally-half-line-implies-locally-compact» (X := (ℝ)) (h1 := h1))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic2 _ _ (fact36 branchAxiom1) (fact36 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coLocallyCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic3 _ _ _ (fact37 branchAxiom1) (fact38 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ (fact40 branchAxiom1) (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace ℝ :=
  propLogic0 _ _ (fact41 branchAxiom1) (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (ℝ × ℝ) :=
  propLogic2 _ _ (fact42 branchAxiom1) (fact42 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic1 _ _ (fact43 branchAxiom1) (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (ℝ × ℝ)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCoherentSpace branchAxiom1
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic3 _ _ _ (fact44 branchAxiom1) (fact45 branchAxiom1) («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic12 _ _ _ (fact11 branchAxiom1) (fact13 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic4 _ _ _ (fact47 branchAxiom1) («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic9 _ _ (fact47 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic4 _ _ _ (fact49 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic11 _ _ _ (fact11 branchAxiom1) (fact17 branchAxiom1) (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic4 _ _ _ (fact51 branchAxiom1) («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TorontoSpace ℝ) := TopologyByExample.real_not_toronto
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ℝ) :=
  propLogic9 _ _ (fact54 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-toronto» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic13 _ _ _ (fact53 branchAxiom1) (fact55 branchAxiom1) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h94 : Nonempty ℝ := (condition20 branchAxiom1)
  have _h95 : Nonempty ℝ := (condition20 branchAxiom1)
  propLogic6 _ _ (fact56 branchAxiom1) («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℝ × ℝ)) :=
  propLogic9 _ _ (fact57 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℝ × ℝ)))
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic7 _ _ _ (fact58 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact60 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
@[nolint unusedArguments]
theorem fact61 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology ℝ :=
  propLogic0 _ _ (fact60 branchAxiom1) (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact62 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace ℝ :=
  propLogic1 _ _ (fact61 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact63 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (ℝ × ℝ) :=
  propLogic14 _ _ _ (fact62 branchAxiom1) (fact61 branchAxiom1) («conditional_rule.product-hereditarily-separable-second-countable» (X := (ℝ)) (Y := (ℝ)))
@[nolint unusedArguments]
theorem fact64 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (ℝ × ℝ) :=
  propLogic1 _ _ (fact63 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℝ × ℝ)))
@[nolint unusedArguments]
theorem fact65 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCountablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact66 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic3 _ _ _ (fact64 branchAxiom1) (fact65 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
end conditionalProof4
open conditionalProof4 in
theorem conditionalWitness4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  ⟨(fact7 branchAxiom1), (fact12 branchAxiom1), (fact14 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact22 branchAxiom1), (fact27 branchAxiom1), (fact33 branchAxiom1), (fact39 branchAxiom1), (fact46 branchAxiom1), (fact48 branchAxiom1), (fact50 branchAxiom1), (fact52 branchAxiom1), (fact59 branchAxiom1), (fact66 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalWeakSeparation00
