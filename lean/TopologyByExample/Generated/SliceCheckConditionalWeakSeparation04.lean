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
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.StandardCountAppert
public import TopologyByExample.Cardinals.StandardCountDensityZero
public import TopologyByExample.Cardinals.StandardQualitative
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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.FedorchukSpine
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.SmallFedorchuk
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
public import TopologyByExample.Theorems.DispersionFedorchukMainClosures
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
public import TopologyByExample.Theorems.MediumCluster9MainClosures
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
# Conditional witness shard 04 for `weak-separation`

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

namespace TopologyByExample.Generated.SliceCheckConditionalWeakSeparation04
open TopologyByExample.Generated.SliceCheckConditionalWeakSeparationCore

namespace conditionalProof2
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
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.t1Space branchAxiom1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact3 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace ℝ :=
  propLogic1 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ℝ :=
  propLogic0 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ) :=
  propLogic2 _ _ (fact7 branchAxiom1) (fact7 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-unique-sequential-limits.forward» (X := (ℝ)) (Y := (ℝ)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.sequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) :=
  propLogic0 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact8 branchAxiom1) (fact10 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) := TopologyByExample.DoubleFedorchuk.not_coherentSpace branchAxiom1
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic5 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact13 branchAxiom1) («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic5 _ _ (fact13 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact15 branchAxiom1) («conditional_rule.sum-kc-square» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic5 _ _ (fact13 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact17 branchAxiom1) («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
@[nolint unusedArguments]
theorem condition20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty ℝ := by
  have h33 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h33
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h34 : Nonempty ℝ := (condition20 branchAxiom1)
  have _h35 : Nonempty ℝ := (condition20 branchAxiom1)
  propLogic6 _ _ (fact19 branchAxiom1) («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic7 _ _ _ (fact21 branchAxiom1) («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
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
  have _h44 : Nonempty ℝ := (condition20 branchAxiom1)
  propLogic10 _ _ (fact25 branchAxiom1) («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (ℝ)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic7 _ _ _ (fact26 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ (fact12 branchAxiom1) (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact28 branchAxiom1) («conditional_rule.sum-anticompact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocalModels.Charts ℝ ℝ := TopologyByExample.LocalModels.line
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocalModels.Charts ℝ (Set.Ici (0 : ℝ)) :=
  propLogic1 _ _ (fact30 branchAxiom1) (fun h1 ↦ «conditional_rule.locally-one-euclidean-implies-locally-half-line» (X := (ℝ)) (h1 := h1))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace ℝ :=
  propLogic1 _ _ (fact31 branchAxiom1) (fun h1 ↦ «conditional_rule.locally-half-line-implies-locally-compact» (X := (ℝ)) (h1 := h1))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic2 _ _ (fact32 branchAxiom1) (fact32 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.locallyCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact33 branchAxiom1) (fact34 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact12 branchAxiom1) («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) := TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.not_extremallyDisconnected branchAxiom1
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic9 _ _ (fact37 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic12 _ _ _ (fact9 branchAxiom1) (fact38 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact39 branchAxiom1) («conditional_rule.sum-sequential» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic8 _ _ _ (fact9 branchAxiom1) (fact38 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact41 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic15 _ _ (fact9 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic16 _ _ _ (fact43 branchAxiom1) (fact28 branchAxiom1) (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact» (X := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) (h2 := h2))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic4 _ _ _ (fact44 branchAxiom1) («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TorontoSpace ℝ) := TopologyByExample.real_not_toronto
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(DiscreteTopology ℝ) :=
  propLogic9 _ _ (fact47 branchAxiom1) (fun _ ↦ «conditional_rule.discrete-implies-toronto» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic13 _ _ _ (fact46 branchAxiom1) (fact48 branchAxiom1) (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h84 : Nonempty ℝ := (condition20 branchAxiom1)
  have _h85 : Nonempty ℝ := (condition20 branchAxiom1)
  propLogic6 _ _ (fact49 branchAxiom1) («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℝ × ℝ)) :=
  propLogic9 _ _ (fact50 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℝ × ℝ)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  propLogic7 _ _ _ (fact51 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SecondCountableTopology ℝ :=
  propLogic0 _ _ (fact53 branchAxiom1) (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace ℝ :=
  propLogic1 _ _ (fact54 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℝ)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (ℝ × ℝ) :=
  propLogic14 _ _ _ (fact55 branchAxiom1) (fact54 branchAxiom1) («conditional_rule.product-hereditarily-separable-second-countable» (X := (ℝ)) (Y := (ℝ)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (ℝ × ℝ) :=
  propLogic1 _ _ (fact56 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℝ × ℝ)))
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.DoubleFedorchuk.Space branchAxiom1) := TopologyByExample.DoubleFedorchuk.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact59 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)) :=
  propLogic3 _ _ _ (fact57 branchAxiom1) (fact58 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (ℝ × ℝ)) (Y := (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))
end conditionalProof2
open conditionalProof2 in
theorem conditionalWitness2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.KCSquare ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(CountablyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.AnticompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(SequentialSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1)))) ∧ (TopologyByExample.CountablyTightSpace ((ℝ × ℝ) ⊕ (TopologyByExample.DoubleFedorchuk.Space branchAxiom1))) :=
  ⟨(fact5 branchAxiom1), (fact11 branchAxiom1), (fact14 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact22 branchAxiom1), (fact27 branchAxiom1), (fact29 branchAxiom1), (fact35 branchAxiom1), (fact36 branchAxiom1), (fact40 branchAxiom1), (fact42 branchAxiom1), (fact45 branchAxiom1), (fact52 branchAxiom1), (fact59 branchAxiom1)⟩

namespace conditionalProof13
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_totallyDisconnectedSpace branchAxiom1
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic1 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coSequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic0 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic1 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic24 _ _ _ (fact1 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t1» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.kcSpace branchAxiom1
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic0 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic0 _ _ (fact2 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic24 _ _ _ (fact7 branchAxiom1) (fact8 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) := TopologyByExample.PuncturedFedorchuk.coNot_kcSpace branchAxiom1
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact10 branchAxiom1) («conditional_rule.sum-kc-space» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic5 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact12 branchAxiom1) («conditional_rule.sum-kc-square» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic5 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact14 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic24 _ _ _ (fact16 branchAxiom1) (fact17 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic0 _ _ (fact16 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic0 _ _ (fact17 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic24 _ _ _ (fact19 branchAxiom1) (fact20 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SigmaCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic0 _ _ (fact17 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) := TopologyByExample.PuncturedFedorchuk.coNot_hasCountableDispersionSet branchAxiom1
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic9 _ _ (fact23 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic11 _ _ _ (fact22 branchAxiom1) (fact24 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact25 branchAxiom1) («conditional_rule.sum-anticompact» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WellFilteredSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic0 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic1 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.FedorchukSpine.Space branchAxiom1)) := TopologyByExample.FedorchukSpine.not_t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic17 _ _ _ _ _ (fact1 branchAxiom1) (fact27 branchAxiom1) (fact28 branchAxiom1) (fact29 branchAxiom1) (fun _ _ _ _ ↦ «conditional_rule.t1-well-filtered-coherent-locally-compact-implies-t2» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic26 _ _ _ (fact30 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCoherentSpace branchAxiom1
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic24 _ _ _ (fact28 branchAxiom1) (fact32 branchAxiom1) («conditional_rule.sum-coherent» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic12 _ _ _ (fact8 branchAxiom1) (fact10 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact34 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic9 _ _ (fact34 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact36 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic11 _ _ _ (fact8 branchAxiom1) (fact14 branchAxiom1) (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact38 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.sequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic24 _ _ _ (fact40 branchAxiom1) (fact2 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCountablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic24 _ _ _ (fact42 branchAxiom1) (fact43 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
end conditionalProof13
open conditionalProof13 in
theorem conditionalWitness13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(T2Space ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (CompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (CountablyCompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(SequentialSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.FedorchukSpine.Space branchAxiom1) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  ⟨(fact5 branchAxiom1), (fact9 branchAxiom1), (fact11 branchAxiom1), (fact13 branchAxiom1), (fact15 branchAxiom1), (fact18 branchAxiom1), (fact21 branchAxiom1), (fact26 branchAxiom1), (fact31 branchAxiom1), (fact33 branchAxiom1), (fact35 branchAxiom1), (fact37 branchAxiom1), (fact39 branchAxiom1), (fact41 branchAxiom1), (fact44 branchAxiom1)⟩

namespace conditionalProof16
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space Circle :=
  propLogic0 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space Circle :=
  propLogic1 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (Circle × Circle) :=
  propLogic2 _ _ (fact2 branchAxiom1) (fact2 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coSequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic0 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic1 _ _ (fact5 branchAxiom1) (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic24 _ _ _ (fact3 branchAxiom1) (fact6 branchAxiom1) («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace Circle :=
  propLogic1 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace Circle :=
  propLogic0 _ _ (fact8 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Circle)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (Circle × Circle) :=
  propLogic2 _ _ (fact9 branchAxiom1) (fact9 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-unique-sequential-limits.forward» (X := (Circle)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic0 _ _ (fact4 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic24 _ _ _ (fact10 branchAxiom1) (fact11 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (Circle × Circle)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) := TopologyByExample.PuncturedFedorchuk.coNot_kcSpace branchAxiom1
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact13 branchAxiom1) («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic5 _ _ (fact13 branchAxiom1) (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact15 branchAxiom1) («conditional_rule.sum-kc-square» (X := (Circle × Circle)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic5 _ _ (fact13 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact17 branchAxiom1) («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace Circle := TopologyByExample.Circle.compactSpace
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (Circle × Circle) :=
  propLogic2 _ _ (fact19 branchAxiom1) (fact19 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic24 _ _ _ (fact20 branchAxiom1) (fact21 branchAxiom1) («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace Circle :=
  propLogic0 _ _ (fact19 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (Circle × Circle) :=
  propLogic30 _ _ _ (fact19 branchAxiom1) (fact23 branchAxiom1) («conditional_rule.product-countably-compact-compact-factor» (X := (Circle)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic0 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic24 _ _ _ (fact24 branchAxiom1) (fact25 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SigmaCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) :=
  propLogic0 _ _ (fact21 branchAxiom1) (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) := TopologyByExample.PuncturedFedorchuk.coNot_hasCountableDispersionSet branchAxiom1
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Countable (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic9 _ _ (fact28 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic11 _ _ _ (fact27 branchAxiom1) (fact29 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact30 branchAxiom1) («conditional_rule.sum-anticompact» (X := (Circle × Circle)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace Circle :=
  propLogic32 _ _ _ (fact32 branchAxiom1) (fact19 branchAxiom1) (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (Circle × Circle) :=
  propLogic2 _ _ (fact33 branchAxiom1) (fact33 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coLocallyCompactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic24 _ _ _ (fact34 branchAxiom1) (fact35 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace Circle :=
  propLogic0 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (Circle × Circle) :=
  propLogic2 _ _ (fact37 branchAxiom1) (fact37 branchAxiom1) (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (Circle)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogic1 _ _ (fact38 branchAxiom1) (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (Circle × Circle)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCoherentSpace branchAxiom1
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic24 _ _ _ (fact39 branchAxiom1) (fact40 branchAxiom1) («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic12 _ _ _ (fact11 branchAxiom1) (fact13 branchAxiom1) (fun _ _ ↦ «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact42 branchAxiom1) («conditional_rule.sum-sequential» (X := (Circle × Circle)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic9 _ _ (fact42 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact44 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (Circle × Circle)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic11 _ _ _ (fact11 branchAxiom1) (fact17 branchAxiom1) (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic25 _ _ _ (fact46 branchAxiom1) («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
@[nolint unusedArguments]
theorem condition49 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty Circle := by
  have h83 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h83
@[nolint unusedArguments]
theorem fact50 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h84 : Nonempty Circle := (condition49 branchAxiom1)
  propLogic35 _ _ (fact48 branchAxiom1) (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
@[nolint unusedArguments]
theorem fact51 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Circle × Circle)) :=
  have _h86 : Nonempty Circle := (condition49 branchAxiom1)
  have _h87 : Nonempty Circle := (condition49 branchAxiom1)
  propLogic6 _ _ (fact50 branchAxiom1) («conditional_rule.product-totally-path-disconnected» (X := (Circle)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact52 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace (Circle × Circle)) :=
  propLogic9 _ _ (fact51 branchAxiom1) (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (Circle × Circle)))
@[nolint unusedArguments]
theorem fact53 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  propLogic26 _ _ _ (fact52 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (Circle × Circle)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
@[nolint unusedArguments]
theorem fact54 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace Circle :=
  propLogic0 _ _ (fact32 branchAxiom1) (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Circle)))
@[nolint unusedArguments]
theorem fact55 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace Circle :=
  propLogic1 _ _ (fact54 branchAxiom1) (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Circle)))
@[nolint unusedArguments]
theorem fact56 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (Circle × Circle) :=
  propLogic36 _ _ _ _ (fact19 branchAxiom1) (fact1 branchAxiom1) (fact55 branchAxiom1) (fact55 branchAxiom1) («conditional_rule.product-countable-tightness-compact-t2» (X := (Circle)) (Y := (Circle)))
@[nolint unusedArguments]
theorem fact57 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1) := TopologyByExample.PuncturedFedorchuk.coCountablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact58 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)) :=
  propLogic24 _ _ _ (fact56 branchAxiom1) (fact57 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (Circle × Circle)) (Y := (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))
end conditionalProof16
open conditionalProof16 in
theorem conditionalWitness16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(TopologyByExample.KCSquare ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (CountablyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(TopologyByExample.AnticompactSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) ∧ (¬(SequentialSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (¬(TopologyByExample.SequentiallyDiscreteSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1)))) ∧ (TopologyByExample.CountablyTightSpace ((Circle × Circle) ⊕ (TopologyByExample.PuncturedFedorchuk.CoSpace branchAxiom1))) :=
  ⟨(fact7 branchAxiom1), (fact12 branchAxiom1), (fact14 branchAxiom1), (fact16 branchAxiom1), (fact18 branchAxiom1), (fact22 branchAxiom1), (fact26 branchAxiom1), (fact31 branchAxiom1), (fact36 branchAxiom1), (fact41 branchAxiom1), (fact43 branchAxiom1), (fact45 branchAxiom1), (fact47 branchAxiom1), (fact53 branchAxiom1), (fact58 branchAxiom1)⟩

namespace conditionalProof18
@[nolint unusedArguments]
theorem fact0 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
@[nolint unusedArguments]
theorem fact1 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space TopologyByExample.Appert :=
  propLogic1 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact2 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space TopologyByExample.Appert :=
  propLogic1 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact3 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.Theorems.MediumCluster9MainClosures.fedorchukSpine_totallyDisconnectedSpace branchAxiom1
@[nolint unusedArguments]
theorem fact4 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic1 _ _ (fact3 branchAxiom1) (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact5 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic24 _ _ _ (fact2 branchAxiom1) (fact4 branchAxiom1) («conditional_rule.sum-t1» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact6 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
@[nolint unusedArguments]
theorem fact7 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace TopologyByExample.Appert :=
  propLogic0 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact8 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic1 _ _ (fact0 branchAxiom1) (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact9 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Appert :=
  propLogic40 _ _ _ (fact7 branchAxiom1) (fact8 branchAxiom1) (fun _ _ ↦ «conditional_rule.coherent-totally-disconnected-implies-unique-sequential-limits» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact10 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.kcSpace branchAxiom1
@[nolint unusedArguments]
theorem fact11 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic0 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact12 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic24 _ _ _ (fact9 branchAxiom1) (fact11 branchAxiom1) («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact13 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace TopologyByExample.Appert :=
  propLogic1 _ _ (fact1 branchAxiom1) (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact14 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.KCSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic24 _ _ _ (fact13 branchAxiom1) (fact10 branchAxiom1) («conditional_rule.sum-kc-space» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact15 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.compactSpace branchAxiom1
@[nolint unusedArguments]
theorem fact16 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space (TopologyByExample.FedorchukSpine.Space branchAxiom1)) := TopologyByExample.FedorchukSpine.not_t2Space branchAxiom1
@[nolint unusedArguments]
theorem fact17 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic20 _ _ _ (fact15 branchAxiom1) (fact16 branchAxiom1) (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.KCSquare ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic25 _ _ _ (fact17 branchAxiom1) («conditional_rule.sum-kc-square» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact19 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T2Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic25 _ _ _ (fact16 branchAxiom1) («conditional_rule.sum-t2» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact20 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : Countable TopologyByExample.Appert := inferInstance
@[nolint unusedArguments]
theorem fact21 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountableNetwork TopologyByExample.Appert :=
  propLogic0 _ _ (fact20 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-countable-network» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact22 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology TopologyByExample.Appert) := mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one (TopologyByExample.Cardinals.Standard.aleph_one_le_dominating.trans TopologyByExample.Cardinals.Standard.dominating_le_densityZeroCof)) TopologyByExample.Cardinals.Standard.appert_character.ge))
@[nolint unusedArguments]
theorem fact23 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SecondCountableTopology TopologyByExample.Appert) :=
  propLogic5 _ _ (fact22 branchAxiom1) (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact24 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic41 _ _ _ _ (fact1 branchAxiom1) (fact21 branchAxiom1) (fact23 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.compact-hausdorff-countable-network-second-countable» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact25 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic26 _ _ _ (fact24 branchAxiom1) («conditional_rule.sum-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact26 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : LindelofSpace TopologyByExample.Appert :=
  propLogic0 _ _ (fact20 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact27 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace TopologyByExample.Appert) :=
  propLogic8 _ _ _ (fact26 branchAxiom1) (fact24 branchAxiom1) (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact28 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CountablyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic26 _ _ _ (fact27 branchAxiom1) («conditional_rule.sum-countably-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact29 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic27 _ _ _ (fact4 branchAxiom1) (fact17 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-square» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact30 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic25 _ _ _ (fact29 branchAxiom1) («conditional_rule.sum-anticompact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact31 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace TopologyByExample.Appert) :=
  propLogic42 _ _ _ _ (fact20 branchAxiom1) (fact1 branchAxiom1) (fact23 branchAxiom1) (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-second-countable» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact32 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LocallyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic26 _ _ _ (fact31 branchAxiom1) («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact33 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) :=
  propLogic1 _ _ (fact10 branchAxiom1) (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact34 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CoherentSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic24 _ _ _ (fact7 branchAxiom1) (fact33 branchAxiom1) («conditional_rule.sum-coherent» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact35 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Appert) :=
  propLogic43 _ _ (fact6 branchAxiom1) (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact36 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic9 _ _ (fact22 branchAxiom1) (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact37 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace TopologyByExample.Appert) :=
  propLogic44 _ _ _ (fact35 branchAxiom1) (fact36 branchAxiom1) (fun _ h2 ↦ «conditional_rule.sequential-no-injective-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.Appert)) (h2 := h2))
@[nolint unusedArguments]
theorem fact38 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic26 _ _ _ (fact37 branchAxiom1) («conditional_rule.sum-sequential» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact39 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic9 _ _ (fact37 branchAxiom1) (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact40 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic26 _ _ _ (fact39 branchAxiom1) («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact41 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FirstCountableTopology ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  propLogic26 _ _ _ (fact22 branchAxiom1) («conditional_rule.sum-first-countable» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact42 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic18 _ _ _ (fact6 branchAxiom1) (fact2 branchAxiom1) (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact43 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.sequentiallyDiscreteSpace branchAxiom1
@[nolint unusedArguments]
theorem fact44 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic24 _ _ _ (fact42 branchAxiom1) (fact43 branchAxiom1) («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
@[nolint unusedArguments]
theorem fact45 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Appert :=
  propLogic0 _ _ (fact20 branchAxiom1) (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact46 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace TopologyByExample.Appert :=
  propLogic1 _ _ (fact45 branchAxiom1) (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Appert)))
@[nolint unusedArguments]
theorem fact47 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukSpine.Space branchAxiom1) := TopologyByExample.FedorchukSpine.countablyTightSpace branchAxiom1
@[nolint unusedArguments]
theorem fact48 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)) :=
  propLogic24 _ _ _ (fact46 branchAxiom1) (fact47 branchAxiom1) («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.Appert)) (Y := (TopologyByExample.FedorchukSpine.Space branchAxiom1)))
end conditionalProof18
open conditionalProof18 in
theorem conditionalWitness18 (branchAxiom1 : TopologyByExample.OrdinalCombinatorics.Diamond) : (T1Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) ∧ (TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) ∧ (¬(TopologyByExample.KCSquare ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (¬(T2Space ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (¬(CountablyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (¬(TopologyByExample.AnticompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) ∧ (¬(SequentialSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (¬(FrechetUrysohnSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1)))) ∧ (TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) ∧ (TopologyByExample.CountablyTightSpace ((TopologyByExample.Appert) ⊕ (TopologyByExample.FedorchukSpine.Space branchAxiom1))) :=
  ⟨(fact5 branchAxiom1), (fact12 branchAxiom1), (fact14 branchAxiom1), (fact18 branchAxiom1), (fact19 branchAxiom1), (fact25 branchAxiom1), (fact28 branchAxiom1), (fact30 branchAxiom1), (fact32 branchAxiom1), (fact34 branchAxiom1), (fact38 branchAxiom1), (fact40 branchAxiom1), (fact41 branchAxiom1), (fact44 branchAxiom1), (fact48 branchAxiom1)⟩

end TopologyByExample.Generated.SliceCheckConditionalWeakSeparation04
